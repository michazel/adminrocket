import { verifyAccessToken } from './verify-token.js';

export const verifyAuth = async (req, requiredRole = null) => {
  const authHeader = req.headers.authorization;

  if (!authHeader) {
    return { success: false, code: 401, error: "Authorization header missing" };
  }

  const token = authHeader.split(" ")[1];
  if (!token) {
    return { success: false, code: 401, error: "Token missing" };
  }

  const verify = await verifyAccessToken(token);
  if (!verify.success) {
    return { success: false, code: 403, error: verify.error };
  }

  const roles = verify.payload?.realm_access?.roles || [];

  if (requiredRole && !roles.includes(requiredRole)) {
    return {
      success: false,
      code: 403,
      error: `Only '${requiredRole}' role can access this`,
    };
  }

  return { success: true, payload: verify.payload };
};
