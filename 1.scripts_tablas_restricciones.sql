-- ALQUILERES VECA - IISSI-1 - Entregable 3
-- 1. Script de creación de tablas y restricciones (MariaDB)
-- =====================================================================
-- Orden de ejecución de los scripts:
--   1.scripts_tablas_restricciones.sql
--   2.scripts_funciones_procedimientos.sql
--   3.scripts_cursores_consultas.sql
--   4.scripts_triggers.sql
--   5.script_poblado_tablas.sql
-- =====================================================================

SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS alquileresVeca
    CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci;
USE alquileresVeca;

-- Se borran en orden inverso a las claves ajenas
DROP TABLE IF EXISTS Incidencias;
DROP TABLE IF EXISTS Devoluciones;
DROP TABLE IF EXISTS Alquileres;
DROP TABLE IF EXISTS Dispositivos;
DROP TABLE IF EXISTS ModelosDispositivo;
DROP TABLE IF EXISTS Administradores;
DROP TABLE IF EXISTS Clientes;
DROP TABLE IF EXISTS Usuarios;

-- ---------------------------------------------------------------------
-- JERARQUÍA DE USUARIOS {incompleta, disjunta}
-- Estrategia: una relación para cada clase de la jerarquía
-- (Usuarios, Clientes, Administradores). Ver README 7.1
-- ---------------------------------------------------------------------

-- Usuario (R.I.01)
CREATE TABLE Usuarios (
    usuarioId   INT PRIMARY KEY AUTO_INCREMENT,
    nombre      VARCHAR(50)  NOT NULL,
    apellidos   VARCHAR(100) NOT NULL,
    email       VARCHAR(100) NOT NULL,
    contraseña  VARCHAR(255) NOT NULL,
    telefono    VARCHAR(15)  NOT NULL,
    CONSTRAINT uq_usuarios_email UNIQUE (email),                         -- AK
    CONSTRAINT chk_usuarios_email CHECK (email LIKE '%_@_%._%'),
    CONSTRAINT chk_usuarios_contraseña CHECK (CHAR_LENGTH(contraseña) >= 8),
    CONSTRAINT chk_usuarios_telefono CHECK (telefono REGEXP '^[+]?[0-9]{9,14}$')
);

-- Cliente (subclase de Usuario)
CREATE TABLE Clientes (
    usuarioId INT PRIMARY KEY,                                           -- PK y FK
    deuda     DECIMAL(8,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_clientes_usuario FOREIGN KEY (usuarioId)
        REFERENCES Usuarios(usuarioId) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_clientes_deuda CHECK (deuda >= 0)
);

-- Administrador (subclase de Usuario)
CREATE TABLE Administradores (
    usuarioId INT PRIMARY KEY,                                           -- PK y FK
    CONSTRAINT fk_administradores_usuario FOREIGN KEY (usuarioId)
        REFERENCES Usuarios(usuarioId) ON DELETE CASCADE ON UPDATE CASCADE
);

-- ---------------------------------------------------------------------
-- CATÁLOGO: modelos y dispositivos
-- ---------------------------------------------------------------------

-- ModeloDispositivo (R.I.02)
CREATE TABLE ModelosDispositivo (
    modeloDispositivoId INT PRIMARY KEY AUTO_INCREMENT,
    marca  VARCHAR(50)  NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    CONSTRAINT uq_modelos_marca_nombre UNIQUE (marca, nombre)            -- AK
);

-- Dispositivo (R.I.03)
-- El estado lo mantienen actualizado los triggers (alquiler, devolución, incidencias).
CREATE TABLE Dispositivos (
    dispositivoId       INT PRIMARY KEY AUTO_INCREMENT,
    modeloDispositivoId INT NOT NULL,
    condicion           ENUM('excelente','bueno','aceptable','defectuoso') NOT NULL,
    estado              ENUM('disponible','alquilado','enMantenimiento','baja')
                        NOT NULL DEFAULT 'disponible',                    -- EstadoDispositivo
    -- Composición ModeloDispositivo <>-- * Dispositivo:
    -- si se borra el modelo, se borran sus dispositivos
    CONSTRAINT fk_dispositivos_modelo FOREIGN KEY (modeloDispositivoId)
        REFERENCES ModelosDispositivo(modeloDispositivoId)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- ---------------------------------------------------------------------
-- ALQUILERES Y DEVOLUCIONES
-- ---------------------------------------------------------------------

-- Alquiler (R.I.05)
-- fechaFin [0..1]: fecha real de fin. Se rellena al registrar la devolución (trigger).
CREATE TABLE Alquileres (
    alquilerId       INT PRIMARY KEY AUTO_INCREMENT,
    clienteId        INT NOT NULL,                                       -- asociación "realiza"
    dispositivoId    INT NOT NULL,                                       -- asociación "es objeto de"
    fechaInicio      DATE NOT NULL,
    fechaPrevistaFin DATE NOT NULL,
    precioAplicado   DECIMAL(8,2) NOT NULL,
    fechaFin         DATE,                                               -- [0..1]
    fechaPago        DATE,                                               -- [0..1]
    estado           ENUM('activo','finalizado') NOT NULL DEFAULT 'activo', -- EstadoAlquiler
    -- Se conserva el histórico: no se puede borrar un cliente o un dispositivo con alquileres
    CONSTRAINT fk_alquileres_cliente FOREIGN KEY (clienteId)
        REFERENCES Clientes(usuarioId) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_alquileres_dispositivo FOREIGN KEY (dispositivoId)
        REFERENCES Dispositivos(dispositivoId) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_alquileres_fechas CHECK (fechaPrevistaFin > fechaInicio),
    CONSTRAINT chk_alquileres_precio CHECK (precioAplicado >= 0),
    CONSTRAINT chk_alquileres_fechaFin CHECK (fechaFin IS NULL OR fechaFin >= fechaInicio),
    -- activo <=> sin fecha de fin ; finalizado <=> con fecha de fin
    CONSTRAINT chk_alquileres_estado CHECK (
        (estado = 'activo' AND fechaFin IS NULL) OR
        (estado = 'finalizado' AND fechaFin IS NOT NULL))
);

-- Devolución (R.I.06). Composición Alquiler <>-- 0..1 Devolución
CREATE TABLE Devoluciones (
    devolucionId    INT PRIMARY KEY AUTO_INCREMENT,
    alquilerId      INT NOT NULL,
    fechaDevolucion DATE NOT NULL,
    condicion       ENUM('excelente','bueno','aceptable','defectuoso') NOT NULL,
    observaciones   TEXT,                                                -- [0..1]
    -- Composición: si se borra el alquiler, se borra su devolución
    CONSTRAINT fk_devoluciones_alquiler FOREIGN KEY (alquilerId)
        REFERENCES Alquileres(alquilerId) ON DELETE CASCADE ON UPDATE CASCADE,
    -- Multiplicidad 0..1: como máximo una devolución por alquiler
    CONSTRAINT uq_devoluciones_alquiler UNIQUE (alquilerId)              -- AK
);

-- ---------------------------------------------------------------------
-- INCIDENCIAS
-- ---------------------------------------------------------------------

-- Incidencia (R.I.08)
CREATE TABLE Incidencias (
    incidenciaId        INT PRIMARY KEY AUTO_INCREMENT,
    dispositivoId       INT NOT NULL,                                    -- asociación "tiene"
    alquilerId          INT,                                             -- asociación "ocurre en" (0..1)
    descripcionProblema TEXT NOT NULL,
    fechaApertura       DATE NOT NULL,
    fechaCierre         DATE,                                            -- nula mientras está abierta
    estado              ENUM('abierta','cerrada') NOT NULL DEFAULT 'abierta', -- EstadoIncidencia
    CONSTRAINT fk_incidencias_dispositivo FOREIGN KEY (dispositivoId)
        REFERENCES Dispositivos(dispositivoId) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_incidencias_alquiler FOREIGN KEY (alquilerId)
        REFERENCES Alquileres(alquilerId) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT chk_incidencias_fechas CHECK (fechaCierre IS NULL OR fechaCierre >= fechaApertura),
    -- abierta <=> sin fecha de cierre ; cerrada <=> con fecha de cierre
    CONSTRAINT chk_incidencias_estado CHECK (
        (estado = 'abierta' AND fechaCierre IS NULL) OR
        (estado = 'cerrada' AND fechaCierre IS NOT NULL))
);
