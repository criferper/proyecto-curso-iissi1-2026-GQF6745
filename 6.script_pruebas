-- ALQUILERES VECA - IISSI-1 - Entregable 3
-- 6. Script de pruebas (OPCIONAL, para la defensa)
-- =====================================================================
-- Ejecutar DESPUÉS de los scripts 1-5.
-- Cada prueba indica el resultado esperado. Las pruebas NEGATIVAS deben
-- devolver el error indicado (ERROR 1644 con el mensaje de la regla).
-- Para lanzar el fichero completo sin que se pare en el primer error:
--     mariadb --force < 6.script_pruebas.sql
-- Al terminar, volver a ejecutar 5.script_poblado_tablas.sql para dejar
-- los datos como al principio.
-- =====================================================================
SET NAMES utf8mb4;
USE alquileresVeca;

-- =====================================================================
-- LISTADOS Y CONSULTAS (R.F.01 - R.F.07)
-- =====================================================================
SELECT '--- R.F.01 Dispositivos disponibles (sin filtros): esperado 1, 5, 8, 9' AS prueba;
CALL pListarDispositivosDisponibles(NULL, NULL);
SELECT '--- R.F.01 Filtro por marca HP: esperado 5 y 9' AS prueba;
CALL pListarDispositivosDisponibles('HP', NULL);
SELECT '--- R.F.01 Filtro sin resultados (Samsung está alquilado): listado vacío' AS prueba;
CALL pListarDispositivosDisponibles('Samsung', NULL);

SELECT '--- R.F.02 Historial del dispositivo 5 (2 alquileres, orden cronológico)' AS prueba;
CALL pHistorialAlquileresDispositivo(5);
SELECT '--- R.F.02 Dispositivo nunca alquilado (9): listado vacío' AS prueba;
CALL pHistorialAlquileresDispositivo(9);
SELECT '--- R.F.02 NEGATIVA dispositivo inexistente: error' AS prueba;
CALL pHistorialAlquileresDispositivo(999);

SELECT '--- R.F.03 Información del dispositivo 1' AS prueba;
CALL pInformacionDispositivo(1);
SELECT '--- R.F.03 Dispositivo sin alquileres (9): precio No especificado' AS prueba;
CALL pInformacionDispositivo(9);

SELECT '--- R.F.04 Alquiler activo de Irene (3)' AS prueba;
CALL pAlquilerActivoCliente(3);
SELECT '--- R.F.04 NEGATIVA cliente inexistente: error' AS prueba;
CALL pAlquilerActivoCliente(999);

SELECT '--- R.F.05 Incidencias abiertas: esperado 2 (dispositivos 4 y 2)' AS prueba;
CALL pIncidenciasAbiertas(NULL);
SELECT '--- R.F.05 Filtro por dispositivo 4' AS prueba;
CALL pIncidenciasAbiertas(4);
SELECT '--- R.F.05 NEGATIVA dispositivo inexistente: error' AS prueba;
CALL pIncidenciasAbiertas(999);

SELECT '--- R.F.06 Próximos a vencer en diciembre de 2026: alquileres 8 y 9' AS prueba;
CALL pAlquileresProximosVencer('2026-12-01', '2026-12-31');
SELECT '--- R.F.06 Periodo sin vencimientos: listado vacío' AS prueba;
CALL pAlquileresProximosVencer('2026-01-01', '2026-01-31');
SELECT '--- R.F.06 NEGATIVA rango de fechas no válido: error' AS prueba;
CALL pAlquileresProximosVencer('2026-12-31', '2026-12-01');

SELECT '--- R.F.07 Dispositivos más reutilizados (de más a menos)' AS prueba;
CALL pDispositivosMasReutilizados(NULL);
SELECT '--- R.F.07 Filtro por marca Apple' AS prueba;
CALL pDispositivosMasReutilizados('Apple');

SELECT '--- Cursor 1: avisos de vencimiento en los próximos 30 días' AS prueba;
CALL pAvisosVencimiento(30);
SELECT '--- Cursor 2: informe de renovación (umbral 2 alquileres)' AS prueba;
CALL pInformeRenovacionDispositivos(2);

-- =====================================================================
-- REGLAS DE NEGOCIO
-- =====================================================================

-- E3 / R.N.02 NEGATIVA: Julia debe 140 euros
SELECT '--- R.N.02 NEGATIVA: Julia (deuda 140) intenta alquilar' AS prueba;
CALL pRegistrarAlquiler(2, 9, '2026-12-14', '2027-01-14', 70.00);

-- E4 / R.N.03 NEGATIVA: Irene ya tiene un alquiler activo
SELECT '--- R.N.03 NEGATIVA: Irene intenta un segundo alquiler activo' AS prueba;
CALL pRegistrarAlquiler(3, 9, '2026-12-14', '2027-01-14', 70.00);

-- E5 / R.N.05 NEGATIVA: Mario ya tiene 3 alquileres en 2026
SELECT '--- R.N.05 NEGATIVA: Mario intenta un cuarto alquiler en 2026' AS prueba;
CALL pRegistrarAlquiler(4, 9, '2026-12-14', '2026-12-28', 40.00);

-- R.N.05 POSITIVA: Mario sí puede alquilar en 2027 (otro año natural)
SELECT '--- R.N.05 POSITIVA: Mario alquila en enero de 2027' AS prueba;
CALL pRegistrarAlquiler(4, 5, '2027-01-04', '2027-02-04', 80.00);

-- E6 / R.N.04 NEGATIVA: el iPad 4 tiene una incidencia abierta
SELECT '--- R.N.04 NEGATIVA: alquilar el iPad con incidencia abierta' AS prueba;
CALL pRegistrarAlquiler(1, 4, '2026-12-14', '2027-01-14', 75.00);

-- Dispositivo de baja NEGATIVA
SELECT '--- NEGATIVA: alquilar el Dell dado de baja' AS prueba;
CALL pRegistrarAlquiler(1, 7, '2026-12-14', '2027-01-14', 95.00);

-- E1 POSITIVA: Oscar (sin deuda, sin alquiler activo) alquila el Lenovo 1
SELECT '--- E1 POSITIVA: Oscar alquila el Lenovo 1 -> el dispositivo pasa a alquilado' AS prueba;
CALL pRegistrarAlquiler(1, 1, '2026-12-14', '2027-01-14', 120.00);
SELECT dispositivoId, estado FROM Dispositivos WHERE dispositivoId = 1;

-- E2 / R.N.01 NEGATIVA: el Lenovo 1 ya está alquilado por Oscar del 14/12/2026 al 14/01/2027.
-- Se prueba con Pablo, que no tiene alquiler activo ni deuda.
SELECT '--- R.N.01 NEGATIVA: Pablo intenta alquilar el Lenovo 1 en fechas que se solapan' AS prueba;
CALL pRegistrarAlquiler(7, 1, '2026-12-20', '2027-01-20', 120.00);

-- R.N.01 POSITIVA: periodos que no se solapan (empieza el día en que termina el anterior)
SELECT '--- R.N.01 POSITIVA: Pablo reserva el Lenovo 1 justo después' AS prueba;
CALL pRegistrarAlquiler(7, 1, '2027-01-14', '2027-02-14', 120.00);
-- Se deshace para dejar a Pablo sin alquiler activo
DELETE FROM Alquileres WHERE clienteId = 7 AND fechaInicio = '2027-01-14';

-- =====================================================================
-- DEVOLUCIONES, INCIDENCIAS Y BAJAS
-- =====================================================================
SELECT '--- R.F.10 POSITIVA: Irene devuelve el iPad 3 -> alquiler finalizado y dispositivo disponible' AS prueba;
CALL pRegistrarDevolucion(9, '2026-12-20', 'bueno', NULL);
SELECT alquilerId, estado, fechaFin FROM Alquileres WHERE alquilerId = 9;
SELECT dispositivoId, condicion, estado FROM Dispositivos WHERE dispositivoId = 3;

SELECT '--- R.F.10 NEGATIVA: segunda devolución del mismo alquiler' AS prueba;
CALL pRegistrarDevolucion(9, '2026-12-21', 'bueno', NULL);

SELECT '--- NEGATIVA: devolución anterior al inicio del alquiler' AS prueba;
CALL pRegistrarDevolucion(8, '2026-11-01', 'bueno', NULL);

SELECT '--- R.F.11 POSITIVA: cerrar la incidencia del iPad 4 -> vuelve a disponible' AS prueba;
CALL pCerrarIncidencia(2);
SELECT dispositivoId, estado FROM Dispositivos WHERE dispositivoId = 4;

SELECT '--- R.F.11 NEGATIVA: modificar una incidencia cerrada' AS prueba;
CALL pModificarIncidencia(2, 'Nueva descripción');

SELECT '--- NEGATIVA: incidencia con un alquiler de otro dispositivo' AS prueba;
CALL pAbrirIncidencia(5, 8, 'Pantalla rayada');

SELECT '--- R.F.08 NEGATIVA: dar de baja un dispositivo alquilado (Samsung 6)' AS prueba;
CALL pBajaDispositivo(6);

SELECT '--- R.F.08 POSITIVA: dar de baja el HP 9' AS prueba;
CALL pBajaDispositivo(9);
SELECT dispositivoId, estado FROM Dispositivos WHERE dispositivoId = 9;

-- =====================================================================
-- RESTRICCIONES DECLARATIVAS Y JERARQUÍA
-- =====================================================================
SELECT '--- NEGATIVA (CHECK): fecha prevista de fin anterior al inicio' AS prueba;
INSERT INTO Alquileres (clienteId, dispositivoId, fechaInicio, fechaPrevistaFin, precioAplicado)
VALUES (7, 5, '2027-03-10', '2027-03-01', 50.00);

SELECT '--- NEGATIVA (UNIQUE): email repetido' AS prueba;
CALL pInsertarUsuario('Otra', 'Persona', 'oscar.casas@gmail.com', 'password123', '600000000', 'cliente');

SELECT '--- NEGATIVA (CHECK): contraseña de menos de 8 caracteres' AS prueba;
CALL pInsertarUsuario('Ana', 'López', 'ana@mail.com', '1234', '600000000', 'cliente');

SELECT '--- POSITIVA: alta de una nueva clienta con procedimiento (transacción)' AS prueba;
CALL pInsertarUsuario('Ana', 'López', 'ana@mail.com', 'anaPass2026', '600000000', 'cliente');

SELECT '--- NEGATIVA (disjunta): convertir a la clienta Oscar en administrador' AS prueba;
INSERT INTO Administradores (usuarioId) VALUES (1);
