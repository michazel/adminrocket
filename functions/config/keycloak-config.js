import "dotenv/config";

const keycloakConfig = {
  KEYCLOAK_BASE_URL: process.env.KC_BASE_URL,
  REALM: process.env.KC_REALM,
  ADMIN_CLIENT_ID: process.env.KC_CLIENT_ID,
  ADMIN_CLIENT_SECRET: process.env.KC_CLIENT_SECRET,
  MIDTRANS_SERVER_KEY: process.env.MIDTRANS_SERVER_KEY,
  MIDTRANS_CLIENT_KEY: process.env.MIDTRANS_CLIENT_KEY,
};

export default keycloakConfig;
