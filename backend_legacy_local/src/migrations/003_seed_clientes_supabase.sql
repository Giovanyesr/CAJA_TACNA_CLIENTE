-- Seed: Poblar datos de clientes para Banca Móvil
-- Ejecutar DESPUÉS de:
--   1. node backend/recreate_users.js  (crea auth.users)
--   2. Ejecutar migración 00009_m12_clientes_banca_movil.sql
--   3. Ejecutar supabase/seed.sql

-- ════════════════════════════════════════════════════════════
-- 1. AGREGAR DNI A PERFILES DE CLIENTES EXISTENTES
-- ════════════════════════════════════════════════════════════
UPDATE public.perfiles_clientes SET dni = '12345678' WHERE user_id = 'cccccccc-0001-0001-0001-000000000001' AND dni IS NULL;
UPDATE public.perfiles_clientes SET dni = '23456789' WHERE user_id = 'cccccccc-0001-0001-0001-000000000002' AND dni IS NULL;
UPDATE public.perfiles_clientes SET dni = '34567890' WHERE user_id = 'cccccccc-0001-0001-0001-000000000003' AND dni IS NULL;
UPDATE public.perfiles_clientes SET dni = '45678901' WHERE user_id = 'cccccccc-0001-0001-0001-000000000004' AND dni IS NULL;
UPDATE public.perfiles_clientes SET dni = '56789012' WHERE user_id = 'cccccccc-0001-0001-0001-000000000005' AND dni IS NULL;
UPDATE public.perfiles_clientes SET dni = '67890123' WHERE user_id = 'cccccccc-0001-0001-0001-000000000006' AND dni IS NULL;
UPDATE public.perfiles_clientes SET dni = '78901234' WHERE user_id = 'cccccccc-0001-0001-0001-000000000007' AND dni IS NULL;
UPDATE public.perfiles_clientes SET dni = '89012345' WHERE user_id = 'cccccccc-0001-0001-0001-000000000008' AND dni IS NULL;
UPDATE public.perfiles_clientes SET dni = '90123456' WHERE user_id = 'cccccccc-0001-0001-0001-000000000009' AND dni IS NULL;
UPDATE public.perfiles_clientes SET dni = '01234567' WHERE user_id = 'cccccccc-0001-0001-0001-000000000010' AND dni IS NULL;
UPDATE public.perfiles_clientes SET dni = '11223344' WHERE user_id = 'cccccccc-0001-0001-0001-000000000011' AND dni IS NULL;
UPDATE public.perfiles_clientes SET dni = '22334455' WHERE user_id = 'cccccccc-0001-0001-0001-000000000012' AND dni IS NULL;
UPDATE public.perfiles_clientes SET dni = '33445566' WHERE user_id = 'cccccccc-0001-0001-0001-000000000013' AND dni IS NULL;
UPDATE public.perfiles_clientes SET dni = '44556677' WHERE user_id = 'cccccccc-0001-0001-0001-000000000014' AND dni IS NULL;
UPDATE public.perfiles_clientes SET dni = '55667788' WHERE user_id = 'cccccccc-0001-0001-0001-000000000015' AND dni IS NULL;
UPDATE public.perfiles_clientes SET dni = '66778899' WHERE user_id = 'cccccccc-0001-0001-0001-000000000016' AND dni IS NULL;
UPDATE public.perfiles_clientes SET dni = '77889900' WHERE user_id = 'cccccccc-0001-0001-0001-000000000017' AND dni IS NULL;
UPDATE public.perfiles_clientes SET dni = '88990011' WHERE user_id = 'cccccccc-0001-0001-0001-000000000018' AND dni IS NULL;
UPDATE public.perfiles_clientes SET dni = '99001122' WHERE user_id = 'cccccccc-0001-0001-0001-000000000019' AND dni IS NULL;
UPDATE public.perfiles_clientes SET dni = '00112233' WHERE user_id = 'cccccccc-0001-0001-0001-000000000020' AND dni IS NULL;

-- ════════════════════════════════════════════════════════════
-- 2. CUENTAS DE AHORRO
-- ════════════════════════════════════════════════════════════
INSERT INTO public.cuentas_ahorro (user_id, numero_cuenta, saldo) VALUES
  ('cccccccc-0001-0001-0001-000000000001', 'CTA-001001', 15250.80),
  ('cccccccc-0001-0001-0001-000000000002', 'CTA-001002', 48500.00),
  ('cccccccc-0001-0001-0001-000000000003', 'CTA-001003', 22340.50),
  ('cccccccc-0001-0001-0001-000000000004', 'CTA-001004', 8900.00),
  ('cccccccc-0001-0001-0001-000000000005', 'CTA-001005', 12500.00),
  ('cccccccc-0001-0001-0001-000000000006', 'CTA-001006', 31200.00),
  ('cccccccc-0001-0001-0001-000000000007', 'CTA-001007', 5600.00),
  ('cccccccc-0001-0001-0001-000000000008', 'CTA-001008', 48900.00),
  ('cccccccc-0001-0001-0001-000000000009', 'CTA-001009', 7800.00),
  ('cccccccc-0001-0001-0001-000000000010', 'CTA-001010', 15600.00),
  ('cccccccc-0001-0001-0001-000000000011', 'CTA-001011', 3400.00),
  ('cccccccc-0001-0001-0001-000000000012', 'CTA-001012', 2500.00),
  ('cccccccc-0001-0001-0001-000000000013', 'CTA-001013', 1800.00),
  ('cccccccc-0001-0001-0001-000000000014', 'CTA-001014', 6200.00),
  ('cccccccc-0001-0001-0001-000000000015', 'CTA-001015', 4100.00),
  ('cccccccc-0001-0001-0001-000000000016', 'CTA-001016', 28400.00),
  ('cccccccc-0001-0001-0001-000000000017', 'CTA-001017', 19300.00),
  ('cccccccc-0001-0001-0001-000000000018', 'CTA-001018', 35700.00),
  ('cccccccc-0001-0001-0001-000000000019', 'CTA-001019', 8900.00),
  ('cccccccc-0001-0001-0001-000000000020', 'CTA-001020', 42100.00)
ON CONFLICT (numero_cuenta) DO NOTHING;

-- ════════════════════════════════════════════════════════════
-- 3. TARJETAS DE CRÉDITO
-- ════════════════════════════════════════════════════════════
INSERT INTO public.tarjetas_credito (user_id, numero_tarjeta, limite_credito, saldo_deuda) VALUES
  ('cccccccc-0001-0001-0001-000000000001', '4111111111111111', 3000.00, 450.00),
  ('cccccccc-0001-0001-0001-000000000002', '4111111111111112', 8000.00, 1200.00),
  ('cccccccc-0001-0001-0001-000000000003', '4111111111111113', 5000.00, 2300.00),
  ('cccccccc-0001-0001-0001-000000000004', '4111111111111114', 4000.00, 3500.00),
  ('cccccccc-0001-0001-0001-000000000005', '4111111111111115', 2500.00, 0.00),
  ('cccccccc-0001-0001-0001-000000000006', '4111111111111116', 6000.00, 1800.00),
  ('cccccccc-0001-0001-0001-000000000007', '4111111111111117', 2000.00, 750.00),
  ('cccccccc-0001-0001-0001-000000000008', '4111111111111118', 10000.00, 4200.00),
  ('cccccccc-0001-0001-0001-000000000009', '4111111111111119', 3000.00, 1500.00),
  ('cccccccc-0001-0001-0001-000000000010', '4111111111111120', 4500.00, 600.00),
  ('cccccccc-0001-0001-0001-000000000011', '4111111111111121', 1500.00, 1200.00),
  ('cccccccc-0001-0001-0001-000000000012', '4111111111111122', 2000.00, 1800.00),
  ('cccccccc-0001-0001-0001-000000000013', '4111111111111123', 1000.00, 900.00),
  ('cccccccc-0001-0001-0001-000000000014', '4111111111111124', 2500.00, 2000.00),
  ('cccccccc-0001-0001-0001-000000000015', '4111111111111125', 1000.00, 500.00),
  ('cccccccc-0001-0001-0001-000000000016', '4111111111111126', 7000.00, 0.00),
  ('cccccccc-0001-0001-0001-000000000017', '4111111111111127', 5000.00, 0.00),
  ('cccccccc-0001-0001-0001-000000000018', '4111111111111128', 4000.00, 0.00),
  ('cccccccc-0001-0001-0001-000000000019', '4111111111111129', 2000.00, 0.00),
  ('cccccccc-0001-0001-0001-000000000020', '4111111111111130', 8000.00, 2500.00)
ON CONFLICT (numero_tarjeta) DO NOTHING;

-- ════════════════════════════════════════════════════════════
-- VERIFICACIÓN
-- ════════════════════════════════════════════════════════════
SELECT 'perfiles_clientes con DNI' AS tabla, COUNT(*) AS registros FROM public.perfiles_clientes WHERE dni IS NOT NULL
UNION ALL SELECT 'cuentas_ahorro', COUNT(*) FROM public.cuentas_ahorro
UNION ALL SELECT 'tarjetas_credito', COUNT(*) FROM public.tarjetas_credito
ORDER BY tabla;
