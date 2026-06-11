const express = require('express');
const jwt = require('jsonwebtoken');
const pool = require('../db');

const router = express.Router();

function authenticateToken(req, res, next) {
  const authHeader = req.headers['authorization'];
  const token = authHeader && authHeader.split(' ')[1];

  if (!token) {
    return res.status(401).json({ error: 'Token requerido' });
  }

  jwt.verify(token, process.env.JWT_SECRET, (err, decoded) => {
    if (err) {
      return res.status(403).json({ error: 'Token inválido o expirado' });
    }
    req.cliente = decoded;
    next();
  });
}

router.get('/dashboard', authenticateToken, async (req, res) => {
  try {
    const clienteId = req.cliente.id;

    const cuentas = await pool.query(
      'SELECT numero_cuenta, saldo FROM cuentas_ahorro WHERE cliente_id = $1',
      [clienteId]
    );

    const tarjetasCredito = await pool.query(
      'SELECT numero_tarjeta, limite_credito, saldo_deuda FROM tarjetas_credito WHERE cliente_id = $1',
      [clienteId]
    );

    res.json({
      nombre: req.cliente.nombre,
      cuentas_ahorro: cuentas.rows,
      tarjetas_credito: tarjetasCredito.rows,
    });
  } catch (err) {
    console.error('Error en dashboard:', err);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
});

module.exports = router;
