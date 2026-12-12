-- ALQUILERES VECA - IISSI-1 - Entregable 3
-- 4. Script de creación de triggers (MariaDB)
-- =====================================================================
-- Los triggers implementan:
--   a) las reglas de negocio R.N.01 - R.N.05
--   b) restricciones del modelo conceptual que no se pueden expresar con
--      restricciones declarativas (CHECK, UNIQUE, FK...)
--   c) el mantenimiento automático de Dispositivos.estado y de
--      Alquileres.estado / fechaFin
-- Si una regla no se cumple, se aborta la operación con SIGNAL SQLSTATE '45000'.
-- =====================================================================
SET NAMES utf8mb4;
USE alquileresVeca;

DELIMITER //

-- =====================================================================
-- a) REGLAS DE NEGOCIO
-- =====================================================================

-- ---------------------------------------------------------------------
-- R.N.01 No puede haber dos alquileres del mismo dispositivo al mismo tiempo.
-- Periodo de un alquiler: desde fechaInicio hasta fechaFin (si ya se ha
-- devuelto) o hasta fechaPrevistaFin (si sigue activo).
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER tRN01_SolapamientoInsert
BEFORE INSERT ON Alquileres
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT 1 FROM Alquileres A
        WHERE A.dispositivoId = NEW.dispositivoId
          AND A.fechaInicio < NEW.fechaPrevistaFin
          AND NEW.fechaInicio < COALESCE(A.fechaFin, A.fechaPrevistaFin)
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'R.N.01: el dispositivo ya se encuentra alquilado en el periodo seleccionado.';
    END IF;
END //

CREATE OR REPLACE TRIGGER tRN01_SolapamientoUpdate
BEFORE UPDATE ON Alquileres
FOR EACH ROW
BEGIN
    IF NEW.dispositivoId <> OLD.dispositivoId
       OR NEW.fechaInicio <> OLD.fechaInicio
       OR NEW.fechaPrevistaFin <> OLD.fechaPrevistaFin THEN
        IF EXISTS (
            SELECT 1 FROM Alquileres A
            WHERE A.dispositivoId = NEW.dispositivoId
              AND A.alquilerId <> NEW.alquilerId
              AND A.fechaInicio < NEW.fechaPrevistaFin
              AND NEW.fechaInicio < COALESCE(A.fechaFin, A.fechaPrevistaFin)
        ) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'R.N.01: el dispositivo ya se encuentra alquilado en el periodo seleccionado.';
        END IF;
    END IF;
END //

-- ---------------------------------------------------------------------
-- R.N.02 Un cliente no debe alquilar si debe más de 100 euros.
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER tRN02_LimiteDeuda
BEFORE INSERT ON Alquileres
FOR EACH ROW
BEGIN
    IF (SELECT deuda FROM Clientes WHERE usuarioId = NEW.clienteId) > 100 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'R.N.02: el cliente acumula una deuda mayor al límite de 100 euros.';
    END IF;
END //

-- ---------------------------------------------------------------------
-- R.N.03 Un cliente solo puede tener un alquiler activo al mismo tiempo.
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER tRN03_UnAlquilerActivoInsert
BEFORE INSERT ON Alquileres
FOR EACH ROW
BEGIN
    IF NEW.estado = 'activo' AND EXISTS (
        SELECT 1 FROM Alquileres
        WHERE clienteId = NEW.clienteId AND estado = 'activo'
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'R.N.03: el cliente ya dispone de un alquiler activo en curso.';
    END IF;
END //

CREATE OR REPLACE TRIGGER tRN03_UnAlquilerActivoUpdate
BEFORE UPDATE ON Alquileres
FOR EACH ROW
BEGIN
    IF NEW.estado = 'activo' AND EXISTS (
        SELECT 1 FROM Alquileres
        WHERE clienteId = NEW.clienteId AND estado = 'activo'
          AND alquilerId <> NEW.alquilerId
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'R.N.03: el cliente ya dispone de un alquiler activo en curso.';
    END IF;
END //

-- ---------------------------------------------------------------------
-- R.N.04 No se puede alquilar un dispositivo que tiene una incidencia
-- que no está cerrada. Tampoco uno dado de baja.
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER tRN04_DispositivoConIncidencia
BEFORE INSERT ON Alquileres
FOR EACH ROW
BEGIN
    IF fTieneIncidenciaAbierta(NEW.dispositivoId) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'R.N.04: el dispositivo tiene una incidencia abierta y no se puede alquilar.';
    END IF;
    IF (SELECT estado FROM Dispositivos WHERE dispositivoId = NEW.dispositivoId) = 'baja' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El dispositivo está dado de baja y no se puede alquilar.';
    END IF;
END //

-- ---------------------------------------------------------------------
-- R.N.05 No se pueden hacer más de tres alquileres durante un año natural
-- (se cuentan por el año de la fecha de inicio).
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER tRN05_MaxTresAlquileresAnioInsert
BEFORE INSERT ON Alquileres
FOR EACH ROW
BEGIN
    IF fNumAlquileresClienteAnio(NEW.clienteId, YEAR(NEW.fechaInicio)) >= 3 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'R.N.05: se ha alcanzado el límite de 3 alquileres en el año natural.';
    END IF;
END //

CREATE OR REPLACE TRIGGER tRN05_MaxTresAlquileresAnioUpdate
BEFORE UPDATE ON Alquileres
FOR EACH ROW
BEGIN
    IF (NEW.clienteId <> OLD.clienteId OR YEAR(NEW.fechaInicio) <> YEAR(OLD.fechaInicio))
       AND fNumAlquileresClienteAnio(NEW.clienteId, YEAR(NEW.fechaInicio)) >= 3 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'R.N.05: se ha alcanzado el límite de 3 alquileres en el año natural.';
    END IF;
END //

-- =====================================================================
-- b) y c) RESTRICCIONES DEL MODELO Y ESTADOS AUTOMÁTICOS
-- =====================================================================

-- ---------------------------------------------------------------------
-- Alquileres: al crear un alquiler activo, el dispositivo pasa a 'alquilado'.
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER tAlquilerActualizaDispositivo
AFTER INSERT ON Alquileres
FOR EACH ROW
BEGIN
    UPDATE Dispositivos
    SET estado = fCalcularEstadoDispositivo(NEW.dispositivoId)
    WHERE dispositivoId = NEW.dispositivoId;
END //

-- ---------------------------------------------------------------------
-- Devoluciones: solo se puede devolver un alquiler activo y la fecha de
-- devolución no puede ser anterior al inicio del alquiler.
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER tDevolucionValida
BEFORE INSERT ON Devoluciones
FOR EACH ROW
BEGIN
    DECLARE vAlquiler ROW TYPE OF Alquileres;

    SELECT * INTO vAlquiler FROM Alquileres WHERE alquilerId = NEW.alquilerId;

    IF vAlquiler.estado = 'finalizado' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El alquiler ya está finalizado.';
    END IF;
    IF NEW.fechaDevolucion < vAlquiler.fechaInicio THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'La fecha de devolución no puede ser anterior al inicio del alquiler.';
    END IF;
END //

-- Al registrar la devolución:
--   - el alquiler pasa a 'finalizado' y su fechaFin es la fecha de devolución
--   - el dispositivo toma la condición con la que se devuelve y se recalcula su estado
CREATE OR REPLACE TRIGGER tDevolucionFinalizaAlquiler
AFTER INSERT ON Devoluciones
FOR EACH ROW
BEGIN
    DECLARE vDispositivoId INT;

    SELECT dispositivoId INTO vDispositivoId
    FROM Alquileres WHERE alquilerId = NEW.alquilerId;

    UPDATE Alquileres
    SET estado = 'finalizado', fechaFin = NEW.fechaDevolucion
    WHERE alquilerId = NEW.alquilerId;

    UPDATE Dispositivos
    SET condicion = NEW.condicion
    WHERE dispositivoId = vDispositivoId;

    UPDATE Dispositivos
    SET estado = fCalcularEstadoDispositivo(vDispositivoId)
    WHERE dispositivoId = vDispositivoId;
END //

-- ---------------------------------------------------------------------
-- Incidencias: si ocurre en un alquiler, tiene que ser un alquiler del
-- mismo dispositivo y no puede ser anterior a su inicio.
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER tIncidenciaInsert
BEFORE INSERT ON Incidencias
FOR EACH ROW
BEGIN
    IF NEW.alquilerId IS NOT NULL THEN
        IF (SELECT dispositivoId FROM Alquileres WHERE alquilerId = NEW.alquilerId) <> NEW.dispositivoId THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El alquiler indicado no corresponde al dispositivo de la incidencia.';
        END IF;
        IF NEW.fechaApertura < (SELECT fechaInicio FROM Alquileres WHERE alquilerId = NEW.alquilerId) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La incidencia no puede ser anterior al inicio del alquiler.';
        END IF;
    END IF;
END //

-- Una incidencia cerrada no se puede modificar (prueba de aceptación de R.F.11)
CREATE OR REPLACE TRIGGER tIncidenciaUpdate
BEFORE UPDATE ON Incidencias
FOR EACH ROW
BEGIN
    IF OLD.estado = 'cerrada' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Una incidencia cerrada no se puede modificar.';
    END IF;
    IF NEW.alquilerId IS NOT NULL
       AND (SELECT dispositivoId FROM Alquileres WHERE alquilerId = NEW.alquilerId) <> NEW.dispositivoId THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El alquiler indicado no corresponde al dispositivo de la incidencia.';
    END IF;
END //

-- Al abrir una incidencia, el dispositivo pasa a 'enMantenimiento'
CREATE OR REPLACE TRIGGER tIncidenciaAbreMantenimiento
AFTER INSERT ON Incidencias
FOR EACH ROW
BEGIN
    UPDATE Dispositivos
    SET estado = fCalcularEstadoDispositivo(NEW.dispositivoId)
    WHERE dispositivoId = NEW.dispositivoId;
END //

-- Al cerrar una incidencia, se recalcula el estado del dispositivo
-- (vuelve a 'disponible' o 'alquilado' si no le quedan incidencias abiertas)
CREATE OR REPLACE TRIGGER tIncidenciaCierraMantenimiento
AFTER UPDATE ON Incidencias
FOR EACH ROW
BEGIN
    UPDATE Dispositivos
    SET estado = fCalcularEstadoDispositivo(NEW.dispositivoId)
    WHERE dispositivoId = NEW.dispositivoId;
END //

-- ---------------------------------------------------------------------
-- Jerarquía de usuarios {incompleta, disjunta}: un usuario no puede ser
-- cliente y administrador a la vez (sí puede no ser ninguno: incompleta).
-- ---------------------------------------------------------------------
CREATE OR REPLACE TRIGGER tDisjuntaClientes
BEFORE INSERT ON Clientes
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM Administradores WHERE usuarioId = NEW.usuarioId) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El usuario ya es administrador (jerarquía disjunta).';
    END IF;
END //

CREATE OR REPLACE TRIGGER tDisjuntaAdministradores
BEFORE INSERT ON Administradores
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM Clientes WHERE usuarioId = NEW.usuarioId) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El usuario ya es cliente (jerarquía disjunta).';
    END IF;
END //

DELIMITER ;
