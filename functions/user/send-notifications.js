import { onRequest } from "firebase-functions/v2/https";
import corsLib from "cors";
import admin from "../firebase.js";
import { verifyAuth } from "../auth/middleware.js";
import { getRolesFromToken } from "../util/get-roles-from-token.js";
import keycloakConfig from '../config/keycloak-config.js';

  const cors = corsLib({ origin: true });
  const { 
    KEYCLOAK_BASE_URL, 
    REALM, 
    ADMIN_CLIENT_ID, 
    ADMIN_CLIENT_SECRET 
  } = keycloakConfig;

  const fetchPublicKey = async () => {
    const jwksResp = await fetch(`${KEYCLOAK_BASE_URL}/realms/${REALM}/protocol/openid-connect/certs`);
    const jwks = await jwksResp.json();
    const key = jwks.keys[0];

    const pubKey = `-----BEGIN CERTIFICATE-----\n${key.x5c[0]}\n-----END CERTIFICATE-----`;
    return pubKey;
  };

  // ================================
  // Helper: Ambil admin token dari Keycloak
  // ================================
  async function getAdminToken() {
    const resp = await fetch(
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
    const data = await resp.json();
    return data.access_token;
  }

  // ================================
  // Helper: Ambil semua user berdasarkan role
  // ================================
  async function getUsersByRole(roleName, adminToken) {
    const resp = await fetch(
      `${KEYCLOAK_BASE_URL}/admin/realms/${REALM}/roles/${roleName}/users`,
      { headers: { Authorization: `Bearer ${adminToken}` } }
    );
    if (!resp.ok) throw new Error("Gagal ambil user berdasarkan role");
    return resp.json();
  }

  // ================================
  // Helper: Ambil user berdasarkan ID
  // ================================
  async function getUserById(userId, adminToken) {
    const resp = await fetch(
      `${KEYCLOAK_BASE_URL}/admin/realms/${REALM}/users/${userId}`,
      { headers: { Authorization: `Bearer ${adminToken}` } }
    );
    if (!resp.ok) throw new Error("Gagal ambil user");
    return resp.json();
  }

  // ================================
  // Helper: Kirim FCM via Admin SDK
  // ================================
  async function sendFcmMessage(token, title, body) {
    const message = {
      token,
      notification: { title, body },
      data: { click_action: "FLUTTER_NOTIFICATION_CLICK" },
    };

    await admin.messaging().send(message);
  }

  // ================================
  // 1️⃣ Kirim ke semua user berdasarkan role
  // ================================
  export const sendNotificationByRole = onRequest(
    {
      region: "asia-southeast2",
      cpu: 1,
      memory: "512MiB",
      maxInstances: 3,
    }, (req, res) => {
      cors(req, res, async () => {
        try {
          const { roleName, title, body } = req.body;

          if (!roleName || !title || !body)
            return res
              .status(400)
              .json({ message: "roleName, title, body wajib diisi" });

          const auth = await verifyAuth(req, "admin", "owner");
          if (!auth.success) return res.status(auth.code).json(auth);

          // ✅ 2. Ambil user dengan role target
          const adminToken = await getAdminToken();
          const users = await getUsersByRole(roleName, adminToken);
          const now = new Date();
          const expiredAt = new Date(now.getTime() + 30 * 24 * 60 * 60 * 1000);

          const firestore = admin.firestore();
          const notifRef = firestore
            .collection("notifications")
            .doc();

          const notifData = {
            title,
            body,
            createdAt: admin.firestore.FieldValue.serverTimestamp(),
            expiredAt,
            roleName
          };

          await notifRef.set(notifData);

          // ✅ 3. Kirim notifikasi ke semua fcmToken
          let sent = 0;
          for (const u of users) {
            const token = u.attributes?.fcmToken?.[0];
            if (token) {
              await sendFcmMessage(token, title, body);
              sent++;
            }
          }

          res.json({ success: true, sent, total: users.length });
        } catch (err) {
          console.error(err);
          res.status(500).json({ success: false, error: err.message });
        }
      });
    }
  );

  // ================================
  // 2️⃣ Kirim ke 1 user tertentu
  // ================================
  export const sendNotificationForOneUser = onRequest(
    {
      region: "asia-southeast2",
      cpu: 1,
      memory: "512MiB",
      maxInstances: 3,
    }, (req, res) => {
      cors(req, res, async () => {
        try {
          const { userId, keycloakId, title, body } = req.body;
          const userToken = req.headers.authorization?.split(" ")[1];

          if (!keycloakId || !title || !body)
            return res
              .status(400)
              .json({ message: `keycloakId, title, body wajib diisi` });

          if (!userToken)
            return res
              .status(401)
              .json({ message: "Authorization header wajib dikirim" });

          // ✅ 1. Verifikasi role pengirim
          const { roles } = await getRolesFromToken(userToken);

          if (!roles.includes("admin") && !roles.includes("owner"))
            return res
              .status(403)
              .json({ message: `Akses ditolak, role tidak sesuai` });

          // ✅ 2. Ambil data user target dari Keycloak
          const adminToken = await getAdminToken();
          const targetUser = await getUserById(keycloakId, adminToken);
          const targetFcmToken = targetUser.attributes?.fcmToken?.[0];
          const now = new Date();
          const expiredAt = new Date(now.getTime() + 30 * 24 * 60 * 60 * 1000);

          const firestore = admin.firestore();
          const notifRef = firestore
            .collection("users")
            .doc(userId)
            .collection("notifications")
            .doc();

          const notifData = {
            title,
            body,
            createdAt: admin.firestore.FieldValue.serverTimestamp(),
            expiredAt
          };

          await notifRef.set(notifData);

          if (!targetFcmToken)
            return res
              .status(404)
              .json({ message: "User tidak memiliki fcmToken" });

          // ✅ 3. Kirim notifikasi ke user tersebut
          await sendFcmMessage(targetFcmToken, title, body);

          res.json({
            success: true,
            message: `Notifikasi terkirim ke ${targetUser.username}`,
          });
        } catch (err) {
          console.error(err);
          res.status(500).json({ success: false, error: err.message });
        }
      });
    }
  );
