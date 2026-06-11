-- ============================================
-- Datos de prueba (coinciden con los mock S9)
-- ============================================
-- Password para todos: 123456
-- Hash bcrypt de "123456": $2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy

INSERT INTO clientes (dni, nombre, email, telefono, password_hash)
VALUES ('12345678', 'Juan Pérez', 'juan.perez@email.com', '987654321', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy')
ON CONFLICT (dni) DO NOTHING;

INSERT INTO tarjetas (cliente_id, numero_tarjeta, tipo)
VALUES (1, '4111111111111111', 'VISA')
ON CONFLICT (numero_tarjeta) DO NOTHING;

INSERT INTO cuentas_ahorro (cliente_id, numero_cuenta, saldo)
VALUES (1, 'CTA0011223344', 15250.80)
ON CONFLICT (numero_cuenta) DO NOTHING;

INSERT INTO tarjetas_credito (cliente_id, numero_tarjeta, limite_credito, saldo_deuda)
VALUES (1, '5111111111111111', 3000.00, 450.00)
ON CONFLICT (numero_tarjeta) DO NOTHING;
