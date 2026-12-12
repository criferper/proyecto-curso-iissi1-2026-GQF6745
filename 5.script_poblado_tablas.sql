-- ALQUILERES VECA - IISSI-1 - Entregable 3
-- 5. Script de inserción de datos de prueba (MariaDB)
-- =====================================================================
-- Todos los datos son VÁLIDOS: cumplen las restricciones y las reglas de
-- negocio. Los casos que deben fallar se prueban aparte (6.script_pruebas.sql).
--
-- Los alquileres se insertan en orden cronológico y los finalizados se
-- insertan como activos y después se registra su devolución: así son los
-- triggers los que los finalizan y actualizan los dispositivos, igual que
-- ocurriría usando la aplicación.
-- =====================================================================
SET NAMES utf8mb4;
USE alquileresVeca;

-- Vaciar las tablas (en orden inverso a las FK) para poder repetir el script
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE Incidencias;
TRUNCATE TABLE Devoluciones;
TRUNCATE TABLE Alquileres;
TRUNCATE TABLE Dispositivos;
TRUNCATE TABLE ModelosDispositivo;
TRUNCATE TABLE Administradores;
TRUNCATE TABLE Clientes;
TRUNCATE TABLE Usuarios;
SET FOREIGN_KEY_CHECKS = 1;

-- ---------------------------------------------------------------------
-- USUARIOS
-- ---------------------------------------------------------------------
INSERT INTO Usuarios (usuarioId, nombre, apellidos, email, contraseña, telefono) VALUES
(1,  'Oscar',    'Casas Pérez',      'oscar.casas@gmail.com',    'oscarPass2026', '611111111'),
(2,  'Julia',    'Menú Díaz',        'juliamg@mail.com',         'juliaPass2026', '622222222'),
(3,  'Irene',    'Gómez Mayor',      'irenegoma@mail.com',       'irenePass2026', '633333333'),
(4,  'Mario',    'Vaquerizo Caro',   'mvaquerizate@gmail.com',   'marioPass2026', '644444444'),
(5,  'Jacobo',   'Rico Muela',       'jricomuela@mail.com',      'jacoboPass2026','655555555'),
(6,  'Lucía',    'Martín Ruiz',      'lucia.martin@mail.com',    'luciaPass2026', '666666666'),
(7,  'Pablo',    'Ortega Sanz',      'pablo.ortega@mail.com',    'pabloPass2026', '677777777'),
(8,  'Victoria', 'Cruz España',      'victoria.admin@veca.es',   'adminVeca2026', '954000001'),
(9,  'Elena',    'Gómez Núñez',      'elena.admin@veca.es',      'adminVeca2026', '954000002'),
-- Usuario registrado que aún no es cliente ni administrador (jerarquía incompleta)
(10, 'Carmen',   'Ruiz López',       'carmen.ruiz@mail.com',     'carmenPass26',  '688888888');

INSERT INTO Clientes (usuarioId, deuda) VALUES
(1, 0.00),     -- Oscar: sin deuda ni alquileres (E1: alquiler válido)
(2, 140.00),   -- Julia: deuda > 100 euros (E3: R.N.02)
(3, 0.00),     -- Irene: tiene un alquiler activo (E4: R.N.03)
(4, 0.00),     -- Mario: 3 alquileres en 2026 (E5: R.N.05)
(5, 0.00),     -- Jacobo: devolución con incidencia (E6)
(6, 35.50),    -- Lucía: alquiler activo próximo a vencer (R.F.06)
(7, 0.00);     -- Pablo: historial de alquileres de 2025 y 2026

INSERT INTO Administradores (usuarioId) VALUES
(8),
(9);

-- ---------------------------------------------------------------------
-- MODELOS Y DISPOSITIVOS
-- ---------------------------------------------------------------------
INSERT INTO ModelosDispositivo (modeloDispositivoId, marca, nombre) VALUES
(1, 'Lenovo',  'ThinkPad E14'),
(2, 'Apple',   'iPad Air'),
(3, 'HP',      'Pavilion 15'),
(4, 'Samsung', 'Galaxy S23'),
(5, 'Dell',    'XPS 13'),
(6, 'Apple',   'MacBook Air M2');

-- Todos se crean disponibles; los triggers cambian el estado según los alquileres e incidencias
INSERT INTO Dispositivos (dispositivoId, modeloDispositivoId, condicion) VALUES
(1, 1, 'excelente'),   -- Lenovo ThinkPad E14
(2, 1, 'bueno'),       -- Lenovo ThinkPad E14
(3, 2, 'excelente'),   -- iPad Air
(4, 2, 'bueno'),       -- iPad Air
(5, 3, 'bueno'),       -- HP Pavilion 15
(6, 4, 'excelente'),   -- Samsung Galaxy S23
(7, 5, 'bueno'),       -- Dell XPS 13 (se dará de baja)
(8, 6, 'excelente'),   -- MacBook Air M2
(9, 3, 'aceptable');   -- HP Pavilion 15 (nunca alquilado)

-- ---------------------------------------------------------------------
-- ALQUILERES, DEVOLUCIONES E INCIDENCIAS (orden cronológico)
-- ---------------------------------------------------------------------

-- Pablo: dos alquileres en 2025
INSERT INTO Alquileres (alquilerId, clienteId, dispositivoId, fechaInicio, fechaPrevistaFin, precioAplicado, fechaPago)
VALUES (1, 7, 8, '2025-03-01', '2025-04-01', 110.00, '2025-03-01');
INSERT INTO Devoluciones (alquilerId, fechaDevolucion, condicion, observaciones)
VALUES (1, '2025-03-30', 'bueno', 'Pequeño arañazo en la tapa.');

INSERT INTO Alquileres (alquilerId, clienteId, dispositivoId, fechaInicio, fechaPrevistaFin, precioAplicado, fechaPago)
VALUES (2, 7, 7, '2025-09-01', '2025-10-01', 95.00, '2025-09-01');
INSERT INTO Devoluciones (alquilerId, fechaDevolucion, condicion, observaciones)
VALUES (2, '2025-10-01', 'bueno', NULL);

-- Mario: tres alquileres en 2026 (E5)
INSERT INTO Alquileres (alquilerId, clienteId, dispositivoId, fechaInicio, fechaPrevistaFin, precioAplicado, fechaPago)
VALUES (3, 4, 5, '2026-02-24', '2026-03-24', 80.00, '2026-02-24');
INSERT INTO Devoluciones (alquilerId, fechaDevolucion, condicion, observaciones)
VALUES (3, '2026-03-24', 'bueno', NULL);

INSERT INTO Alquileres (alquilerId, clienteId, dispositivoId, fechaInicio, fechaPrevistaFin, precioAplicado, fechaPago)
VALUES (4, 4, 1, '2026-05-18', '2026-06-18', 120.00, '2026-05-18');
INSERT INTO Devoluciones (alquilerId, fechaDevolucion, condicion, observaciones)
VALUES (4, '2026-06-17', 'excelente', 'Devuelto un día antes.');

-- Pablo: alquiler en 2026 devuelto con retraso
INSERT INTO Alquileres (alquilerId, clienteId, dispositivoId, fechaInicio, fechaPrevistaFin, precioAplicado, fechaPago)
VALUES (5, 7, 5, '2026-07-01', '2026-08-01', 80.00, '2026-07-01');
INSERT INTO Devoluciones (alquilerId, fechaDevolucion, condicion, observaciones)
VALUES (5, '2026-08-05', 'aceptable', 'Devuelto con 4 días de retraso.');

INSERT INTO Alquileres (alquilerId, clienteId, dispositivoId, fechaInicio, fechaPrevistaFin, precioAplicado, fechaPago)
VALUES (6, 4, 8, '2026-09-03', '2026-10-03', 110.00, '2026-09-03');
INSERT INTO Devoluciones (alquilerId, fechaDevolucion, condicion, observaciones)
VALUES (6, '2026-10-03', 'bueno', 'La batería se descarga rápido.');

-- Incidencia ya cerrada sobre el MacBook, detectada al devolver el alquiler 6
INSERT INTO Incidencias (dispositivoId, alquilerId, descripcionProblema, fechaApertura, fechaCierre, estado)
VALUES (8, 6, 'Batería con poca autonomía.', '2026-10-03', NULL, 'abierta');
UPDATE Incidencias SET estado = 'cerrada', fechaCierre = '2026-10-10'
WHERE dispositivoId = 8 AND alquilerId = 6;

-- Jacobo: devuelve el iPad y se abre una incidencia (E6) -> el iPad queda en mantenimiento
INSERT INTO Alquileres (alquilerId, clienteId, dispositivoId, fechaInicio, fechaPrevistaFin, precioAplicado, fechaPago)
VALUES (7, 5, 4, '2026-10-02', '2026-11-02', 75.00, '2026-10-02');
INSERT INTO Devoluciones (alquilerId, fechaDevolucion, condicion, observaciones)
VALUES (7, '2026-11-02', 'defectuoso', 'El puerto USB-C no carga.');
INSERT INTO Incidencias (dispositivoId, alquilerId, descripcionProblema, fechaApertura, estado)
VALUES (4, 7, 'Puerto USB roto.', '2026-11-02', 'abierta');

-- Incidencia abierta que no ocurre en ningún alquiler (revisión interna)
INSERT INTO Incidencias (dispositivoId, alquilerId, descripcionProblema, fechaApertura, estado)
VALUES (2, NULL, 'Teclado con teclas que fallan detectado en revisión.', '2026-11-15', 'abierta');

-- Lucía: alquiler activo próximo a vencer (R.F.06)
INSERT INTO Alquileres (alquilerId, clienteId, dispositivoId, fechaInicio, fechaPrevistaFin, precioAplicado, fechaPago)
VALUES (8, 6, 6, '2026-11-20', '2026-12-18', 60.00, '2026-11-20');

-- Irene: alquiler activo (E4)
INSERT INTO Alquileres (alquilerId, clienteId, dispositivoId, fechaInicio, fechaPrevistaFin, precioAplicado, fechaPago)
VALUES (9, 3, 3, '2026-12-01', '2026-12-31', 70.00, NULL);

-- Baja del Dell XPS 13 (ya no se alquila, pero se conserva su historial)
UPDATE Dispositivos SET estado = 'baja' WHERE dispositivoId = 7;

-- ---------------------------------------------------------------------
-- Estado final esperado de los dispositivos:
--   1 disponible | 2 enMantenimiento | 3 alquilado | 4 enMantenimiento
--   5 disponible | 6 alquilado | 7 baja | 8 disponible | 9 disponible
-- ---------------------------------------------------------------------
