import { onRequest } from "firebase-functions/v2/https";
import crypto from "crypto";
import fetch from "node-fetch";
import corsLib from "cors";
import keycloakConfig from '../config/keycloak-config.js';

const cors = corsLib({ origin: true });
const { 
  KEYCLOAK_BASE_URL, 
  REALM, 
  ADMIN_CLIENT_ID, 
  ADMIN_CLIENT_SECRET 
} = keycloakConfig;

// 🔐 Ambil token admin Keycloak
async function getAdminToken() {
  const res = await fetch(
    `${KEYCLOAK_BASE_URL}/realms/${REALM}/protocol/openid-connect/token`,
    {
      method: "POST",
      headers: { "Content-Type": "application/x-www-form-urlencoded" },
      body: new URLSearchParams({
        client_id: ADMIN_CLIENT_ID,
        client_secret: ADMIN_CLIENT_SECRET,
        grant_type: "client_credentials",
      }),
    }
  );
  const data = await res.json();
  return data.access_token;
}

// 🔢 Generate OTP acak 6 digit
function generateOtp() {
  return Math.floor(100000 + Math.random() * 900000).toString();
}

// 🧮 Hash OTP menggunakan SHA-256
function hashOtp(otp) {
  return crypto.createHash("sha256").update(otp).digest("hex");
}

// 🕒 Durasi OTP (3 menit)
const OTP_EXPIRATION_MS = 3 * 60 * 1000;

// ==================== REQUEST OTP ====================
export const requestOtp = onRequest({ 
  region: "asia-southeast2",
  cpu: 1,
  memory: "512MiB",
  maxInstances: 3,
  }, (req, res) => {
  cors(req, res, async () => {
    try {
      const { userId } = req.body;
      if (!userId) {
        return res.status(400).json({ error: "userId wajib diisi" });
      }

      const otp = generateOtp();
      const hashedOtp = hashOtp(otp);
      const expiresAt = new Date(Date.now() + OTP_EXPIRATION_MS).toISOString();

      const adminToken = await getAdminToken();

      const userResp = await fetch(
        `${KEYCLOAK_BASE_URL}/admin/realms/${REALM}/users/${userId}`,
        { headers: { Authorization: `Bearer ${adminToken}` } }
      );
      const existingUser = await userResp.json();

      // Update hanya attributes
      existingUser.attributes = { 
        ...existingUser.attributes, 
        otp_code: [String(hashedOtp)],
        otp_expired_at: [expiresAt],
      };

      // Simpan ke atribut Keycloak
      const updateRes = await fetch(
        `${KEYCLOAK_BASE_URL}/admin/realms/${REALM}/users/${userId}`,
        {
          method: "PUT",
          headers: {
            "Authorization": `Bearer ${adminToken}`,
            "Content-Type": "application/json",
          },
          body: JSON.stringify(existingUser)
        }
      );

      if (!updateRes.ok) {
        const text = await updateRes.text();
        console.error("Gagal update user:", text);
        return res.status(500).json({ error: "Gagal menyimpan OTP ke Keycloak" });
      }

      console.log(`🔐 OTP untuk user ${userId}: ${otp} (berlaku 3 menit)`);

      return res.json({ success: true, message: "OTP berhasil dibuat" });
    } catch (err) {
      console.error("Error:", err);
      return res.status(500).json({ error: "Terjadi kesalahan server" });
    }
  });
})

// ==================== VERIFY OTP ====================
export const verifyOtp = onRequest({ 
  region: "asia-southeast2",
  cpu: 1,
  memory: "512MiB",
  maxInstances: 3,
  }, (req, res) => {
  cors(req, res, async () => {
    try {
      const { userId, otp } = req.body;
      if (!userId || !otp) {
        return res.status(400).json({ error: "userId dan otp wajib diisi" });
      }

      const adminToken = await getAdminToken();

      // Ambil data user
      const userRes = await fetch(
        `${KEYCLOAK_BASE_URL}/admin/realms/${REALM}/users/${userId}`,
        {
          headers: { Authorization: `Bearer ${adminToken}` },
        }
      );
      const user = await userRes.json();

      const storedOtp = user.attributes?.otp_code?.[0];
      const expiredAt = new Date(user.attributes?.otp_expired_at?.[0]);

      if (!storedOtp || !expiredAt) {
        return res.status(400).json({ error: "OTP tidak ditemukan" });
      }

      if (Date.now() - 5000 > expiredAt.getTime()) {
        return res.status(400).json({ error: "OTP sudah kadaluarsa" });
      }

      const hashedInput = hashOtp(otp);
      if (hashedInput !== storedOtp) {
        return res.status(400).json({ error: "OTP tidak valid" });
      }

      const updatedAttributes = { ...user.attributes };
      delete updatedAttributes.otp_code;
      delete updatedAttributes.otp_expired_at;

      // Hapus OTP setelah verifikasi berhasil
      await fetch(`${KEYCLOAK_BASE_URL}/admin/realms/${REALM}/users/${userId}`, {
        method: "PUT",
        headers: {
          "Authorization": `Bearer ${adminToken}`,
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          ...user,
          attributes: updatedAttributes,
        }),
      });

      return res.json({ success: true, message: "OTP valid, verifikasi berhasil" });
    } catch (err) {
      console.error("Error:", err);
      return res.status(500).json({ error: "Terjadi kesalahan server" });
    }
  });
})
