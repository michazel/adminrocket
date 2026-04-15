import { onRequest } from "firebase-functions/v2/https";
import corsLib from "cors";
import keycloakConfig from '../config/keycloak-config.js';

const cors = corsLib({ origin: true });
const { 
  KEYCLOAK_BASE_URL, 
  REALM, 
  ADMIN_CLIENT_ID, 
  ADMIN_CLIENT_SECRET 
} = keycloakConfig;

export const setFcmToken = onRequest(
  {
    region: "asia-southeast2",
    cpu: 1,
    memory: "512MiB",
    maxInstances: 3,
  },
  (req, res) => {
    cors(req, res, async () => {
      try {
        const { userId, fcmToken } = req.body;

        if (!userId || !fcmToken) {
          return res.status(400).json({ success: false, message: "Missing userId or fcmToken" });
        }

        // 1️⃣ Ambil admin token dari Keycloak
        const tokenResp = await fetch(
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

        if (!tokenResp.ok) throw new Error("Gagal mendapatkan admin token Keycloak");

        const { access_token } = await tokenResp.json();
        
        const userResp = await fetch(
          `${KEYCLOAK_BASE_URL}/admin/realms/${REALM}/users/${userId}`,
          { headers: { Authorization: `Bearer ${access_token}` } }
        );
        const existingUser = await userResp.json();

        existingUser.attributes = { 
          ...existingUser.attributes, 
          fcmToken: [String(fcmToken)]
        };

        // 2️⃣ Update hanya attributes tanpa ambil semua data user
        const updateResp = await fetch(
          `${KEYCLOAK_BASE_URL}/admin/realms/${REALM}/users/${userId}`,
          {
            method: "PUT",
            headers: {
              "Content-Type": "application/json",
              Authorization: `Bearer ${access_token}`,
            },
            body: JSON.stringify(existingUser)
          }
        );

        if (!updateResp.ok) {
          const errorText = await updateResp.text();
          throw new Error(`Gagal update user: ${errorText}`);
        }

        res.json({ success: true, message: "FCM token disimpan ke Keycloak" });
      } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, error: err.message });
      }
    });
  }
);
