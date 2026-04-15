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

export const updateNewUser = onRequest({ 
  region: "asia-southeast2",
  cpu: 1,
  memory: "512MiB",
  maxInstances: 3,
  }, (req, res) => {
  cors(req, res, async () => {
    try {
        const { userId, newUser } = req.body;
        
        // 1. Ambil admin token dari Keycloak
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
        
        const { access_token } = await tokenResp.json();
        
        const userResp = await fetch(
          `${KEYCLOAK_BASE_URL}/admin/realms/${REALM}/users/${userId}`,
          { headers: { Authorization: `Bearer ${access_token}` } }
        );
        const existingUser = await userResp.json();

        // Update hanya attributes
        existingUser.attributes = { 
          ...existingUser.attributes, 
          newUser: [String(newUser)] 
        };

        // 2. Update user attribute newUser
        const kcResp = await fetch(
          `${KEYCLOAK_BASE_URL}/admin/realms/${REALM}/users/${userId}`,
          {
            method: "PUT",
            headers: {
              "Content-Type": "application/json",
              "Authorization": `Bearer ${access_token}`,
            },
            body: JSON.stringify(existingUser)
          }
        );

        if (kcResp.ok) {
          res.json({ success: true, message: "User profile updated" });
        } else {
          res.status(400).json({ success: false, error: await kcResp.text() });
        }
      } catch (err) {
        res.status(500).json({ success: false, error: err.message });
      }
  });
});
