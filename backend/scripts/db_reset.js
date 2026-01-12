// scripts/db_reset.js
const fs = require("fs");
const path = require("path");
const { createPool } = require("mysql2");
require("dotenv").config({ path: path.join(__dirname, "..", ".env") });

const db = createPool({
  host: process.env.DB_HOST || "localhost",
  user: process.env.DB_USER || "root",
  password: process.env.DB_PASSWORD || "",
  database: process.env.DB_NAME || "grabngo_db",
  waitForConnections: true,
  connectionLimit: 20,
  queueLimit: 0,
});

async function main() {
  const schemaPath = path.join(__dirname, "..", "db", "schema.sql");
  const sql = fs.readFileSync(schemaPath, "utf8");

  db.getConnection(async (err, connection) => {
    if (err) {
      console.error("Failed to get a connection from the pool:", err);
      process.exit(1);
    }

    try {
      await connection.query(`CREATE DATABASE IF NOT EXISTS \
        \`${process.env.DB_NAME}\` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;`);
      await connection.changeUser({ database: process.env.DB_NAME });
      await connection.query(sql);
      console.log("Database reset complete.");
    } finally {
      connection.release();
    }
  });
}

main().catch((err) => {
  console.error("DB reset failed:", err);
  process.exit(1);
});
