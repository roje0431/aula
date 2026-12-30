import { Pool } from "pg";

const pool = globalThis.pool ?? (globalThis.pool = new Pool({
  connectionString: process.env.DATABASE_URL,
  max: Number(process.env.PG_MAX || 3),
}));

export async function q(text, params) {
  return (await pool.query(text, params)).rows;
}
