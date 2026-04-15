// functions/auth/exchange-token.js
import { onRequest } from "firebase-functions/v2/https";
import admin from "../firebase.js";
import { verifyAccessToken } from "../auth/verify-token.js"; // yang pakai jose
import corsLib from "cors";
const cors = corsLib({ origin: true });

export const exchangeKeycloakToken = onRequest({
    region: "asia-southeast2",
    cpu: 1,
    memory: "512MiB",   // bisa diganti misal 1GiB, 2GiB
    maxInstances: 3,    // tetap bisa dipakai
  }, async (req, res) => {
  cors(req, res, async () => {
    try {
      if (req.method !== "POST") return res.status(405).send({ error: "Method not allowed" });

      const { kc_token } = req.body;
      if (!kc_token) return res.status(400).json({ error: "kc_token required" });

      // 1. Verifikasi token Keycloak & ambil payload
      const verify = await verifyAccessToken(kc_token);
      if (!verify.success) return res.status(401).json({ error: verify.error });

      const payload = verify.payload;
      const keycloakId = payload.sub;
      const roles = payload.realm_access?.roles || [];

      // 2. Tentukan uid dan custom claims
      const uid = `kc:${keycloakId}`; // namespace supaya unik
      // Pilih claim yang diperlukan — keep it small
      const additionalClaims = {
        roles: roles,    // simpan role array (atau role string)
        isFunction: true
      };

      // 3. Buat custom token
      const firebaseToken = await admin.auth().createCustomToken(uid, additionalClaims);

      return res.json({ firebaseToken });
    } catch (err) {
      console.error("exchangeKeycloakToken error:", err);
      return res.status(500).json({ error: err.message });
    }
  });
});
