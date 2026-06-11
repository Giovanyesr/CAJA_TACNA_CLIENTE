const express = require('express');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const pool = require('../db');

const router = express.Router();

router.post('/login', async (req, res) => {
  const { identificador, password } = req.body;

  if (!identificador || !password) {
    return res.status(400).json({ error: 'Todos los campos son obligatorios' });
  }

  try {
    // Buscar por DNI o por número de tarjeta
    let result = await pool.query(
      'SELECT id, dni, nombre, password_hash FROM clientes WHERE dni = $1',
      [identificador]
    );

    if (result.rows.length === 0) {
      result = await pool.query(
        `SELECT c.id, c.dni, c.nombre, c.password_hash
         FROM clientes c
         JOIN tarjetas t ON t.cliente_id = c.id
         WHERE t.numero_tarjeta = $1`,
        [identificador]
      );
    }

    if (result.rows.length === 0) {
      return res.status(401).json({ error: 'Credenciales inválidas' });
    }

    const cliente = result.rows[0];
    const passwordValida = await bcrypt.compare(password, cliente.password_hash);

    if (!passwordValida) {
      return res.status(401).json({ error: 'Credenciales inválidas' });
    }

    const token = jwt.sign(
      { id: cliente.id, dni: cliente.dni, nombre: cliente.nombre },
      process.env.JWT_SECRET,
      { expiresIn: '24h' }
    );

    res.json({
      token,
      cliente: { id: cliente.id, dni: cliente.dni, nombre: cliente.nombre },
    });
  } catch (err) {
    console.error('Error en login:', err);
    res.status(500).json({ error: 'Error interno del servidor' });
  }
});

module.exports = router;
