import { onRequest } from "firebase-functions/v2/https";
import corsLib from "cors";
import { verifyAuth } from "../auth/middleware.js";
import keycloakConfig from '../config/keycloak-config.js';

const cors = corsLib({ origin: true });
const { 
  KEYCLOAK_BASE_URL, 
  REALM, 
  ADMIN_CLIENT_ID, 
  ADMIN_CLIENT_SECRET 
} = keycloakConfig;

export const manageRole = onRequest(
  {
    region: "asia-southeast2",
    cpu: 1,
    memory: "512MiB",
    maxInstances: 3,
  },
  async (req, res) => {
    cors(req, res, async () => {
      try {
        if (req.method !== "POST") {
          return res.status(405).json({ success: false, error: "Method not allowed" });
        }

        const { userId, roleName, mode } = req.body;

        if (!userId || !roleName || !["assign", "remove"].includes(mode)) {
          return res.status(400).json({ success: false, error: "Missing userId, roleName, or invalid mode" });
        }

        // ✅ Verifikasi token JWT (owner harus yang melakukan)
        const authHeader = req.headers.authorization;
        if (!authHeader) {
          return res.status(401).json({ success: false, error: "Authorization header missing" });
        }

        const auth = await verifyAuth(req, "owner"); 
        if (!auth.success) return res.status(auth.code).json(auth);

        // ✅ Ambil admin token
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

        const tokenData = await tokenResp.json();
        const adminAccessToken = tokenData.access_token;
        if (!adminAccessToken) {
          return res.status(500).json({ success: false, error: "Failed to get admin token" });
        }

        // ✅ Ambil data role berdasarkan roleName
        const roleResp = await fetch(
          `${KEYCLOAK_BASE_URL}/admin/realms/${REALM}/roles/${roleName}`,
          {
            headers: { Authorization: `Bearer ${adminAccessToken}` },
          }
        );

        if (!roleResp.ok) {
          const errText = await roleResp.text();
          return res.status(roleResp.status).json({
            success: false,
            error: `Failed to fetch role '${roleName}': ${errText}`,
          });
        }

        const roleData = await roleResp.json();

        // ✅ Assign atau Remove Role
        const method = mode === "assign" ? "POST" : "DELETE";

        const manageResp = await fetch(
          `${KEYCLOAK_BASE_URL}/admin/realms/${REALM}/users/${userId}/role-mappings/realm`,
          {
            method,
            headers: {
              "Content-Type": "application/json",
              Authorization: `Bearer ${adminAccessToken}`,
            },
            body: JSON.stringify([roleData]),
          }
        );

        if (manageResp.ok) {
          res.json({
            success: true,
            message:
              mode === "assign"
                ? `✅ Role '${roleName}' assigned successfully to user ${userId}`
                : `🗑️ Role '${roleName}' removed successfully from user ${userId}`,
          });
        } else {
          const errMsg = await manageResp.text();
          res.status(400).json({
            success: false,
            error: `Failed to ${mode} role: ${errMsg}`,
          });
        }
      } catch (err) {
        console.error("Error managing role:", err);
        res.status(500).json({ success: false, error: err.message });
      }
    });
  }
);
