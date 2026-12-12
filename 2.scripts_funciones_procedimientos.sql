-- ALQUILERES VECA - IISSI-1 - Entregable 3
-- 2. Script de creación de funciones y procedimientos (MariaDB)
-- =====================================================================
SET NAMES utf8mb4;
USE alquileresVeca;

DELIMITER //

-- =====================================================================
-- FUNCIONES
-- Devuelven un valor y NO modifican datos. Se usan en consultas,
-- procedimientos y triggers.
-- =====================================================================

-- Indica si un dispositivo tiene alguna incidencia abierta (R.N.04)
CREATE OR REPLACE FUNCTION fTieneIncidenciaAbierta(pDispositivoId INT)
RETURNS BOOLEAN
BEGIN
    RETURN EXISTS (
        SELECT 1 FROM Incidencias
        WHERE dispositivoId = pDispositivoId AND estado = 'abierta'
    );
END //

-- Calcula el estado que le corresponde a un dispositivo según sus datos:
--   baja            -> si ya estaba dado de baja (la baja es definitiva)
--   enMantenimiento -> si tiene alguna incidencia abierta
--   alquilado       -> si tiene un alquiler activo
--   disponible      -> en cualquier otro caso
-- La usan los triggers para mantener actualizado Dispositivos.estado.
CREATE OR REPLACE FUNCTION fCalcularEstadoDispositivo(pDispositivoId INT)
RETURNS VARCHAR(20)
BEGIN
    IF (SELECT estado FROM Dispositivos WHERE dispositivoId = pDispositivoId) = 'baja' THEN
        RETURN 'baja';
    ELSEIF fTieneIncidenciaAbierta(pDispositivoId) THEN
        RETURN 'enMantenimiento';
    ELSEIF EXISTS (SELECT 1 FROM Alquileres
                   WHERE dispositivoId = pDispositivoId AND estado = 'activo') THEN
        RETURN 'alquilado';
    ELSE
        RETURN 'disponible';
    END IF;
END //

-- Ciclo de reutilización: número de veces que se ha alquilado un dispositivo (R.F.07)
CREATE OR REPLACE FUNCTION fNumAlquileresDispositivo(pDispositivoId INT)
RETURNS INT
BEGIN
    RETURN (SELECT COUNT(*) FROM Alquileres WHERE dispositivoId = pDispositivoId);
END //

-- Número de alquileres de un cliente en un año natural (R.N.05)
CREATE OR REPLACE FUNCTION fNumAlquileresClienteAnio(pClienteId INT, pAnio INT)
RETURNS INT
BEGIN
    RETURN (SELECT COUNT(*) FROM Alquileres
            WHERE clienteId = pClienteId AND YEAR(fechaInicio) = pAnio);
END //

-- =====================================================================
-- PROCEDIMIENTOS
-- Se ejecutan con CALL y pueden modificar datos.
-- Todos siguen el mismo patrón: transacción + manejador de errores
-- (si algo falla, ROLLBACK y se relanza el error con RESIGNAL).
-- Las reglas de negocio las comprueban los triggers (script 4), por lo
-- que se cumplen tanto si se usan estos procedimientos como si se hace
-- un INSERT/UPDATE directo.
-- =====================================================================

-- R.I.01 Alta de un usuario (cliente o administrador).
-- Inserta en Usuarios y en su subclase: o se hacen las dos inserciones o ninguna.
CREATE OR REPLACE PROCEDURE pInsertarUsuario(
    pNombre VARCHAR(50), pApellidos VARCHAR(100), pEmail VARCHAR(100),
    pContraseña VARCHAR(255), pTelefono VARCHAR(15), pTipo VARCHAR(20))
BEGIN
    DECLARE vUsuarioId INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
        IF pTipo NOT IN ('cliente', 'administrador') THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Tipo de usuario no válido (cliente o administrador).';
        END IF;

        INSERT INTO Usuarios (nombre, apellidos, email, contraseña, telefono)
        VALUES (pNombre, pApellidos, pEmail, pContraseña, pTelefono);
        SET vUsuarioId = LAST_INSERT_ID();

        IF pTipo = 'cliente' THEN
            INSERT INTO Clientes (usuarioId) VALUES (vUsuarioId);
        ELSE
            INSERT INTO Administradores (usuarioId) VALUES (vUsuarioId);
        END IF;
    COMMIT;
END //

-- R.F.08 Alta de un dispositivo (se crea disponible)
CREATE OR REPLACE PROCEDURE pAltaDispositivo(pModeloId INT, pCondicion VARCHAR(20))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
        IF NOT EXISTS (SELECT 1 FROM ModelosDispositivo WHERE modeloDispositivoId = pModeloId) THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El modelo de dispositivo no existe.';
        END IF;
        INSERT INTO Dispositivos (modeloDispositivoId, condicion, estado)
        VALUES (pModeloId, pCondicion, 'disponible');
    COMMIT;
END //

-- R.F.08 Modificación de la condición de un dispositivo
CREATE OR REPLACE PROCEDURE pModificarCondicionDispositivo(pDispositivoId INT, pCondicion VARCHAR(20))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
        IF NOT EXISTS (SELECT 1 FROM Dispositivos WHERE dispositivoId = pDispositivoId) THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El dispositivo no existe.';
        END IF;
        UPDATE Dispositivos SET condicion = pCondicion
        WHERE dispositivoId = pDispositivoId;
    COMMIT;
END //

-- R.F.08 Baja de un dispositivo: no se borra (se conserva su historial),
-- pasa a estado 'baja' y deja de aparecer como disponible.
CREATE OR REPLACE PROCEDURE pBajaDispositivo(pDispositivoId INT)
BEGIN
    DECLARE vEstado VARCHAR(20);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
        -- FOR UPDATE bloquea la fila para que nadie la alquile mientras se da de baja
        SELECT estado INTO vEstado FROM Dispositivos
        WHERE dispositivoId = pDispositivoId FOR UPDATE;

        IF vEstado IS NULL THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El dispositivo no existe.';
        ELSEIF vEstado = 'alquilado' THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se puede dar de baja un dispositivo que está alquilado.';
        ELSEIF vEstado = 'baja' THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El dispositivo ya está dado de baja.';
        END IF;

        UPDATE Dispositivos SET estado = 'baja' WHERE dispositivoId = pDispositivoId;
    COMMIT;
END //

-- R.F.09 Registro de un alquiler. Si no se indica fecha de inicio, se usa la de hoy.
CREATE OR REPLACE PROCEDURE pRegistrarAlquiler(
    pClienteId INT, pDispositivoId INT, pFechaInicio DATE,
    pFechaPrevistaFin DATE, pPrecio DECIMAL(8,2))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
        IF pFechaInicio IS NULL THEN
            SET pFechaInicio = CURDATE();
        END IF;
        INSERT INTO Alquileres (clienteId, dispositivoId, fechaInicio,
                                fechaPrevistaFin, precioAplicado)
        VALUES (pClienteId, pDispositivoId, pFechaInicio, pFechaPrevistaFin, pPrecio);
    COMMIT;
END //

-- R.F.09 Registro del pago de un alquiler
CREATE OR REPLACE PROCEDURE pRegistrarPago(pAlquilerId INT, pFechaPago DATE)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
        IF NOT EXISTS (SELECT 1 FROM Alquileres WHERE alquilerId = pAlquilerId) THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El alquiler no existe.';
        END IF;
        IF pFechaPago IS NULL THEN
            SET pFechaPago = CURDATE();
        END IF;
        UPDATE Alquileres SET fechaPago = pFechaPago WHERE alquilerId = pAlquilerId;
    COMMIT;
END //

-- R.F.10 Registro de una devolución.
-- El trigger tDevolucionFinalizaAlquiler finaliza el alquiler (estado y fechaFin)
-- y actualiza la condición y el estado del dispositivo.
CREATE OR REPLACE PROCEDURE pRegistrarDevolucion(
    pAlquilerId INT, pFechaDevolucion DATE, pCondicion VARCHAR(20), pObservaciones TEXT)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
        IF pFechaDevolucion IS NULL THEN
            SET pFechaDevolucion = CURDATE();
        END IF;
        INSERT INTO Devoluciones (alquilerId, fechaDevolucion, condicion, observaciones)
        VALUES (pAlquilerId, pFechaDevolucion, pCondicion, pObservaciones);
    COMMIT;
END //

-- R.F.11 Apertura de una incidencia.
-- pAlquilerId es opcional: NULL si la incidencia no ocurre durante un alquiler.
CREATE OR REPLACE PROCEDURE pAbrirIncidencia(
    pDispositivoId INT, pAlquilerId INT, pDescripcion TEXT)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
        INSERT INTO Incidencias (dispositivoId, alquilerId, descripcionProblema,
                                 fechaApertura, estado)
        VALUES (pDispositivoId, pAlquilerId, pDescripcion, CURDATE(), 'abierta');
    COMMIT;
END //

-- R.F.11 Modificación de la descripción de una incidencia (solo si está abierta;
-- lo controla el trigger tIncidenciaUpdate)
CREATE OR REPLACE PROCEDURE pModificarIncidencia(pIncidenciaId INT, pDescripcion TEXT)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
        IF NOT EXISTS (SELECT 1 FROM Incidencias WHERE incidenciaId = pIncidenciaId) THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La incidencia no existe.';
        END IF;
        UPDATE Incidencias SET descripcionProblema = pDescripcion
        WHERE incidenciaId = pIncidenciaId;
    COMMIT;
END //

-- R.F.11 Cierre de una incidencia
CREATE OR REPLACE PROCEDURE pCerrarIncidencia(pIncidenciaId INT)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
        IF NOT EXISTS (SELECT 1 FROM Incidencias WHERE incidenciaId = pIncidenciaId) THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La incidencia no existe.';
        END IF;
        UPDATE Incidencias SET estado = 'cerrada', fechaCierre = CURDATE()
        WHERE incidenciaId = pIncidenciaId;
    COMMIT;
END //

DELIMITER ;
