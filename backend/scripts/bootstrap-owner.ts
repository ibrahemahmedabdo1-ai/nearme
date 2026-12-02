// One-time Owner creation. Run locally against the production DATABASE_URL.
// Keep OWNER_BOOTSTRAP_TOKEN and OWNER_BOOTSTRAP_TOKEN_SHA256 in a secret manager;
// never commit them or pass them on a command line.
import { createHash, timingSafeEqual } from "node:crypto";
import { spawnSync } from "node:child_process";
import { hashPassword, validatePasswordStrength } from "../src/domain/password.ts";
import { newTotpSecret } from "../src/lib/totp.ts";
import { encrypt } from "../src/lib/crypto.ts";

const fail = (message: string): never => {
  console.error(message);
  process.exit(1);
};
const need = (key: string): string => {
  const value = process.env[key];
  if (!value) fail(`missing ${key}`);
  return value;
};

// A supplied bearer token is checked against a SHA-256 digest stored separately.
const suppliedToken = need("OWNER_BOOTSTRAP_TOKEN");
const expectedHash = need("OWNER_BOOTSTRAP_TOKEN_SHA256");
if (suppliedToken.length < 32 || !/^[a-f0-9]{64}$/i.test(expectedHash)) {
  fail("invalid owner bootstrap configuration");
}
const suppliedHash = createHash("sha256").update(suppliedToken, "utf8").digest();
const expectedHashBytes = Buffer.from(expectedHash, "hex");
if (!timingSafeEqual(suppliedHash, expectedHashBytes)) {
  fail("owner bootstrap authorization failed");
}

const url = need("DATABASE_URL");
const key = need("DATA_ENCRYPTION_KEY");
const email = need("OWNER_EMAIL").trim().toLowerCase();
const pw = need("OWNER_PASSWORD");
if (!/^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$/.test(email)) fail("invalid OWNER_EMAIL");
const weak = validatePasswordStrength(pw);
if (weak || pw.length < 14) {
  fail("Owner password must be >= 14 chars with upper, lower, digit");
}

const secret = newTotpSecret();
const sql = "INSERT INTO users(email,email_verified_at,password_hash,role,display_name,birthdate,totp_secret_enc) VALUES (:'e', now(), :'h', 'owner', 'Owner', '1980-01-01', :'t')";
const r = spawnSync(
  "psql",
  [url, "-v", "ON_ERROR_STOP=1", "-q", "-v", `e=${email}`, "-v", `h=${await hashPassword(pw)}`, "-v", `t=${encrypt(secret, key)}`],
  { input: sql, encoding: "utf8", stdio: ["pipe", "ignore", "pipe"] },
);
if (r.status !== 0) {
  console.error("Owner creation failed. Check the database error and whether this email already exists.");
  process.exit(1);
}
console.log(`Owner created for ${email}. Add this TOTP secret to your authenticator app NOW (shown once):\\n${secret}\\notpauth://totp/NEARME:${encodeURIComponent(email)}?secret=${secret}&issuer=NEARME`);
