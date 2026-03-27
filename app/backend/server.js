const express = require("express");
const { Pool } = require("pg");

const app = express();
const port = Number(process.env.BACKEND_PORT || process.env.PORT || 3000);

const pool = new Pool({
  host: process.env.DB_HOST || "db",
  port: Number(process.env.DB_PORT || 5432),
  database: process.env.POSTGRES_DB || "appdb",
  user: process.env.POSTGRES_USER || "appuser",
  password: process.env.POSTGRES_PASSWORD || "ChangeMe123!"
});

app.get("/api/health", async (_req, res) => {
  res.json({
    status: "ok",
    service: "backend",
    timestamp: new Date().toISOString()
  });
});

app.get("/api/db-check", async (_req, res) => {
  try {
    const result = await pool.query("SELECT NOW() AS current_time");

    res.json({
      status: "ok",
      database: "connected",
      currentTime: result.rows[0].current_time
    });
  } catch (error) {
    res.status(500).json({
      status: "error",
      database: "unreachable",
      message: error.message
    });
  }
});

app.listen(port, "0.0.0.0", () => {
  console.log(`Backend is running on port ${port}`);
});
