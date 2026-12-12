-- ALQUILERES VECA - IISSI-1 - Entregable 3
-- 3. Script de cursores y listados de consultas (MariaDB)
-- =====================================================================
SET NAMES utf8mb4;
USE alquileresVeca;

-- =====================================================================
-- VISTA AUXILIAR
-- Catálogo de dispositivos con su modelo, su estado y su ciclo de
-- reutilización (nº de alquileres). La usan varios listados.
-- =====================================================================
CREATE OR REPLACE VIEW vCatalogoDispositivos AS
SELECT D.dispositivoId,
       M.modeloDispositivoId,
       M.marca,
       M.nombre AS modelo,
       D.condicion,
       D.estado,
       fNumAlquileresDispositivo(D.dispositivoId) AS numAlquileres
FROM Dispositivos D
JOIN ModelosDispositivo M ON M.modeloDispositivoId = D.modeloDispositivoId;

DELIMITER //

-- =====================================================================
-- LISTADOS Y CONSULTAS (requisitos funcionales R.F.01 - R.F.07)
-- En los filtros opcionales, pasar NULL equivale a "limpiar" el filtro.
-- =====================================================================

-- R.F.01 Dispositivos disponibles, con filtros opcionales de marca y modelo
-- (los alquilados, en mantenimiento o de baja no aparecen)
CREATE OR REPLACE PROCEDURE pListarDispositivosDisponibles(pMarca VARCHAR(50), pModelo VARCHAR(100))
BEGIN
    SELECT dispositivoId, marca, modelo, condicion
    FROM vCatalogoDispositivos
    WHERE estado = 'disponible'
      AND (pMarca IS NULL OR marca = pMarca)
      AND (pModelo IS NULL OR modelo = pModelo)
    ORDER BY marca, modelo, dispositivoId;
END //

-- R.F.02 Historial de alquileres de un dispositivo (orden cronológico)
CREATE OR REPLACE PROCEDURE pHistorialAlquileresDispositivo(pDispositivoId INT)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Dispositivos WHERE dispositivoId = pDispositivoId) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El dispositivo no está registrado.';
    END IF;

    SELECT A.alquilerId,
           CONCAT(U.nombre, ' ', U.apellidos) AS cliente,
           A.fechaInicio,
           A.fechaPrevistaFin,
           A.fechaFin,
           A.estado,
           D.condicion     AS condicionDevolucion,
           D.observaciones AS observacionesDevolucion
    FROM Alquileres A
    JOIN Usuarios U ON U.usuarioId = A.clienteId
    LEFT JOIN Devoluciones D ON D.alquilerId = A.alquilerId
    WHERE A.dispositivoId = pDispositivoId
    ORDER BY A.fechaInicio;
END //

-- R.F.03 Información de un dispositivo: modelo, condición, estado,
-- disponibilidad y precio aplicado en su último alquiler.
-- Si un dato no tiene información, se muestra 'No especificado'.
CREATE OR REPLACE PROCEDURE pInformacionDispositivo(pDispositivoId INT)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Dispositivos WHERE dispositivoId = pDispositivoId) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El dispositivo no está registrado.';
    END IF;

    SELECT C.dispositivoId, C.marca, C.modelo, C.condicion, C.estado,
           IF(C.estado = 'disponible', 'Sí', 'No') AS disponibleParaAlquiler,
           C.numAlquileres,
           COALESCE((SELECT CAST(A.precioAplicado AS CHAR) FROM Alquileres A
                     WHERE A.dispositivoId = C.dispositivoId
                     ORDER BY A.fechaInicio DESC LIMIT 1),
                    'No especificado') AS ultimoPrecioAplicado
    FROM vCatalogoDispositivos C
    WHERE C.dispositivoId = pDispositivoId;
END //

-- R.F.04 Alquiler activo de un cliente
CREATE OR REPLACE PROCEDURE pAlquilerActivoCliente(pClienteId INT)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Clientes WHERE usuarioId = pClienteId) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El cliente no existe.';
    END IF;

    SELECT A.alquilerId,
           CONCAT(U.nombre, ' ', U.apellidos) AS cliente,
           U.email, U.telefono,
           A.dispositivoId, C.marca, C.modelo,
           A.fechaInicio, A.fechaPrevistaFin,
           A.precioAplicado, A.fechaPago
    FROM Alquileres A
    JOIN Usuarios U ON U.usuarioId = A.clienteId
    JOIN vCatalogoDispositivos C ON C.dispositivoId = A.dispositivoId
    WHERE A.clienteId = pClienteId AND A.estado = 'activo';
END //

-- R.F.05 Incidencias abiertas, con filtro opcional por dispositivo
CREATE OR REPLACE PROCEDURE pIncidenciasAbiertas(pDispositivoId INT)
BEGIN
    IF pDispositivoId IS NOT NULL
       AND NOT EXISTS (SELECT 1 FROM Dispositivos WHERE dispositivoId = pDispositivoId) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El dispositivo no está registrado.';
    END IF;

    SELECT I.incidenciaId, I.dispositivoId, C.marca, C.modelo,
           I.descripcionProblema,
           I.fechaApertura, I.alquilerId
    FROM Incidencias I
    JOIN vCatalogoDispositivos C ON C.dispositivoId = I.dispositivoId
    WHERE I.estado = 'abierta'
      AND (pDispositivoId IS NULL OR I.dispositivoId = pDispositivoId)
    ORDER BY I.fechaApertura;
END //

-- R.F.06 Alquileres activos próximos a vencer en un intervalo de fechas.
-- Si no se indica intervalo, se usan los próximos 7 días.
CREATE OR REPLACE PROCEDURE pAlquileresProximosVencer(pDesde DATE, pHasta DATE)
BEGIN
    IF pDesde IS NULL THEN SET pDesde = CURDATE(); END IF;
    IF pHasta IS NULL THEN SET pHasta = CURDATE() + INTERVAL 7 DAY; END IF;

    IF pHasta < pDesde THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Rango de fechas no válido: la fecha final es anterior a la inicial.';
    END IF;

    SELECT A.alquilerId, A.fechaPrevistaFin,
           CONCAT(U.nombre, ' ', U.apellidos) AS cliente,
           U.email, U.telefono,
           A.dispositivoId, C.marca, C.modelo
    FROM Alquileres A
    JOIN Usuarios U ON U.usuarioId = A.clienteId
    JOIN vCatalogoDispositivos C ON C.dispositivoId = A.dispositivoId
    WHERE A.estado = 'activo'
      AND A.fechaPrevistaFin BETWEEN pDesde AND pHasta
    ORDER BY A.fechaPrevistaFin;
END //

-- R.F.07 Dispositivos con mayor ciclo de reutilización (de más a menos alquileres),
-- con filtro opcional de marca
CREATE OR REPLACE PROCEDURE pDispositivosMasReutilizados(pMarca VARCHAR(50))
BEGIN
    SELECT dispositivoId, marca, modelo, condicion, estado, numAlquileres
    FROM vCatalogoDispositivos
    WHERE (pMarca IS NULL OR marca = pMarca)
    ORDER BY numAlquileres DESC, dispositivoId;
END //

-- =====================================================================
-- CURSORES
-- =====================================================================

-- Cursor 1 (apoya R.F.06): genera un aviso por cada alquiler activo que
-- vence en los próximos pDias días, para contactar con el cliente.
CREATE OR REPLACE PROCEDURE pAvisosVencimiento(pDias INT)
BEGIN
    DECLARE fin BOOLEAN DEFAULT FALSE;
    DECLARE vAlquilerId INT;
    DECLARE vCliente VARCHAR(160);
    DECLARE vEmail VARCHAR(100);
    DECLARE vFechaFin DATE;

    DECLARE cAlquileres CURSOR FOR
        SELECT A.alquilerId, CONCAT(U.nombre, ' ', U.apellidos), U.email, A.fechaPrevistaFin
        FROM Alquileres A
        JOIN Usuarios U ON U.usuarioId = A.clienteId
        WHERE A.estado = 'activo'
          AND A.fechaPrevistaFin BETWEEN CURDATE() AND CURDATE() + INTERVAL pDias DAY
        ORDER BY A.fechaPrevistaFin;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET fin = TRUE;

    CREATE OR REPLACE TEMPORARY TABLE tmpAvisos (
        alquilerId INT,
        aviso VARCHAR(300)
    );

    OPEN cAlquileres;
    bucle: LOOP
        FETCH cAlquileres INTO vAlquilerId, vCliente, vEmail, vFechaFin;
        IF fin THEN
            LEAVE bucle;
        END IF;
        INSERT INTO tmpAvisos VALUES (vAlquilerId,
            CONCAT('Contactar con ', vCliente, ' (', vEmail, '): el alquiler ',
                   vAlquilerId, ' vence el ', DATE_FORMAT(vFechaFin, '%d/%m/%Y'),
                   ' (', DATEDIFF(vFechaFin, CURDATE()), ' días).'));
    END LOOP;
    CLOSE cAlquileres;

    SELECT * FROM tmpAvisos;
    DROP TEMPORARY TABLE tmpAvisos;
END //

-- Cursor 2 (apoya R.F.07): recorre los dispositivos que no están
-- de baja y recomienda una acción según su condición y su ciclo de reutilización.
CREATE OR REPLACE PROCEDURE pInformeRenovacionDispositivos(pUmbralAlquileres INT)
BEGIN
    DECLARE fin BOOLEAN DEFAULT FALSE;
    DECLARE vDispositivo ROW TYPE OF vCatalogoDispositivos;
    DECLARE vRecomendacion VARCHAR(100);

    DECLARE cDispositivos CURSOR FOR
        SELECT * FROM vCatalogoDispositivos
        WHERE estado <> 'baja'
        ORDER BY numAlquileres DESC;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET fin = TRUE;

    CREATE OR REPLACE TEMPORARY TABLE tmpInforme (
        dispositivoId INT,
        dispositivo VARCHAR(160),
        condicion VARCHAR(20),
        numAlquileres INT,
        recomendacion VARCHAR(100)
    );

    OPEN cDispositivos;
    bucle: LOOP
        FETCH cDispositivos INTO vDispositivo;
        IF fin THEN
            LEAVE bucle;
        END IF;

        IF vDispositivo.condicion = 'defectuoso' THEN
            SET vRecomendacion = 'Revisar o reparar antes de volver a alquilar';
        ELSEIF vDispositivo.numAlquileres >= pUmbralAlquileres THEN
            SET vRecomendacion = 'Planificar revisión por desgaste';
        ELSE
            SET vRecomendacion = 'Sin acciones';
        END IF;

        INSERT INTO tmpInforme VALUES (vDispositivo.dispositivoId,
            CONCAT(vDispositivo.marca, ' ', vDispositivo.modelo),
            vDispositivo.condicion, vDispositivo.numAlquileres, vRecomendacion);
    END LOOP;
    CLOSE cDispositivos;

    SELECT * FROM tmpInforme;
    DROP TEMPORARY TABLE tmpInforme;
END //

DELIMITER ;

-- =====================================================================
-- EJEMPLOS DE USO (descomentar para probar)
-- =====================================================================
-- CALL pListarDispositivosDisponibles(NULL, NULL);          -- R.F.01 sin filtros
-- CALL pListarDispositivosDisponibles('Lenovo', NULL);    -- R.F.01 filtrando por marca
-- CALL pHistorialAlquileresDispositivo(1);                  -- R.F.02
-- CALL pInformacionDispositivo(1);                          -- R.F.03
-- CALL pAlquilerActivoCliente(1);                           -- R.F.04
-- CALL pIncidenciasAbiertas(NULL);                          -- R.F.05
-- CALL pAlquileresProximosVencer('2026-12-01', '2026-12-31'); -- R.F.06
-- CALL pDispositivosMasReutilizados(NULL);                  -- R.F.07
-- CALL pAvisosVencimiento(30);                              -- Cursor 1
-- CALL pInformeRenovacionDispositivos(3);                   -- Cursor 2
