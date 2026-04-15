import jwt from "jsonwebtoken";
import jwksClient from "jwks-rsa";
import keycloakConfig from "../config/keycloak-config.js";

const { KEYCLOAK_BASE_URL } = keycloakConfig;

// Client JWKS untuk mengambil public key Keycloak
const client = jwksClient({
  jwksUri: `${KEYCLOAK_BASE_URL}/realms/coba/protocol/openid-connect/certs`,
});

// Ambil public key berdasarkan kid
function getKey(header, callback) {
  client.getSigningKey(header.kid, (err, key) => {
    if (err) return callback(err);
    callback(null, key.getPublicKey());
  });
}

/**
 * ✔ Return SELALU: { success, roles, payload?, error? }
 * ✔ roles SELALU berupa array → aman untuk .includes()
 */
export const getRolesFromToken = async (token) => {
  try {
    // 1. Verifikasi token
    const decoded = await new Promise((resolve, reject) => {
      jwt.verify(
        token,
        getKey,
        { algorithms: ["RS256"] },
        (err, decoded) => {
          if (err) return reject("Token tidak valid atau expired");
          resolve(decoded);
        }
      );
    });

    // 2. Ambil realm roles
    const realmRoles = Array.isArray(decoded.realm_access?.roles)
      ? decoded.realm_access.roles
      : [];

    const allRoles = [...realmRoles]

    return {
      success: true,
      payload: decoded,
      roles: allRoles, // SELALU ARRAY!
    };

  } catch (err) {
    return {
      success: false,
      roles: [], // Tetap array agar aman digunakan
      error: err.toString(),
    };
  }
};
