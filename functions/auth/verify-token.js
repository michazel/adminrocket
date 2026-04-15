import * as jose from 'jose';
import keycloakConfig from '../config/keycloak-config.js';

const { KEYCLOAK_BASE_URL, REALM } = keycloakConfig;

// Buat JWKS remote
const JWKS = new jose.createRemoteJWKSet(
  new URL(`${KEYCLOAK_BASE_URL}/realms/${REALM}/protocol/openid-connect/certs`)
);

export const verifyAccessToken = async (token) => {
  try {
    // jwtVerify otomatis akan decode header & pakai kid untuk ambil key
    const { payload } = await jose.jwtVerify(token, JWKS, {
      issuer: `${KEYCLOAK_BASE_URL}/realms/${REALM}`,
      audience: 'account' // pastikan sama seperti azp/aud token
    });

    return { success: true, payload };

  } catch (error) {
    console.error('Token verification failed:', error);
    return { success: false, error: error.message };
  }
};
