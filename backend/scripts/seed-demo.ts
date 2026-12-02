import { readFileSync } from "node:fs";
import { spawnSync } from "node:child_process";

const url = process.env.DATABASE_URL;
if (!url) throw new Error("DATABASE_URL is required");
if (process.env.NEARME_ENABLE_DEMO_SEED !== "true") throw new Error("Set NEARME_ENABLE_DEMO_SEED=true to explicitly enable demo seeding");
if (process.env.NODE_ENV === "production") throw new Error("Demo seeding is blocked when NODE_ENV=production");
const parsed = new URL(url);
const host = parsed.hostname.toLowerCase();
if (/(prod|production|live)/.test(host) || process.env.VERCEL_ENV === "production") {
  throw new Error("Refusing to seed a production-looking database or Vercel production environment");
}
const sql = readFileSync(new URL("./seed-demo.sql", import.meta.url), "utf8");
const result = spawnSync("psql", [url, "-v", "ON_ERROR_STOP=1", "-q"], { input: sql, encoding: "utf8" });
if (result.status !== 0) {
  process.stderr.write(result.stderr || "Demo seed failed\n");
  process.exit(result.status ?? 1);
}
console.log("Demo dataset seeded. 12 clearly flagged demo profiles, bilingual interests, 6 conversations, 14 messages and 5 notifications.");
