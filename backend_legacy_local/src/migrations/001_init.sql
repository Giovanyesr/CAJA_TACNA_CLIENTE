-- ============================================
-- Esquema de base de datos: Caja Tacna Clientes
-- ============================================

CREATE TABLE IF NOT EXISTS clientes (
    id SERIAL PRIMARY KEY,
    dni VARCHAR(8) UNIQUE NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    telefono VARCHAR(15),
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS tarjetas (
    id SERIAL PRIMARY KEY,
    cliente_id INT NOT NULL REFERENCES clientes(id) ON DELETE CASCADE,
    numero_tarjeta VARCHAR(16) UNIQUE NOT NULL,
    tipo VARCHAR(10) DEFAULT 'VISA',
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS cuentas_ahorro (
    id SERIAL PRIMARY KEY,
    cliente_id INT NOT NULL REFERENCES clientes(id) ON DELETE CASCADE,
    numero_cuenta VARCHAR(20) UNIQUE NOT NULL,
    saldo DECIMAL(12,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS tarjetas_credito (
    id SERIAL PRIMARY KEY,
    cliente_id INT NOT NULL REFERENCES clientes(id) ON DELETE CASCADE,
    numero_tarjeta VARCHAR(16) UNIQUE NOT NULL,
    limite_credito DECIMAL(12,2) DEFAULT 0.00,
    saldo_deuda DECIMAL(12,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT NOW()
);
