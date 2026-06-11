const fs = require('fs');
const path = require('path');
const pool = require('./db');

async function migrate() {
  const sqlPath = path.join(__dirname, 'migrations', '001_init.sql');
  const sql = fs.readFileSync(sqlPath, 'utf8');

  try {
    await pool.query(sql);
    console.log('Migración ejecutada correctamente.');
  } catch (err) {
    console.error('Error al ejecutar migración:', err);
  } finally {
    await pool.end();
  }
}

migrate();
