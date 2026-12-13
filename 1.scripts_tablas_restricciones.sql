SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS alquileresVeca
    CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci;
USE alquileresVeca;


DROP TABLE IF EXISTS Incidencias;
DROP TABLE IF EXISTS Devoluciones;
DROP TABLE IF EXISTS Alquileres;
DROP TABLE IF EXISTS Dispositivos;
DROP TABLE IF EXISTS ModelosDispositivo;
DROP TABLE IF EXISTS Administradores;
DROP TABLE IF EXISTS Clientes;
DROP TABLE IF EXISTS Usuarios;

CREATE TABLE Usuarios (
    usuarioId   INT PRIMARY KEY AUTO_INCREMENT,
    nombre      VARCHAR(50)  NOT NULL,
    apellidos   VARCHAR(100) NOT NULL,
    email       VARCHAR(100) NOT NULL,
    contraseña  VARCHAR(255) NOT NULL,
    telefono    VARCHAR(15)  NOT NULL,
    CONSTRAINT uq_usuarios_email UNIQUE (email),                         
    CONSTRAINT chk_usuarios_email CHECK (email LIKE '%_@_%._%'),
    CONSTRAINT chk_usuarios_contraseña CHECK (CHAR_LENGTH(contraseña) >= 8),
    CONSTRAINT chk_usuarios_telefono CHECK (telefono REGEXP '^[+]?[0-9]{9,14}$')
);


CREATE TABLE Clientes (
    usuarioId INT PRIMARY KEY,                                           
    deuda     DECIMAL(8,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_clientes_usuario FOREIGN KEY (usuarioId)
        REFERENCES Usuarios(usuarioId) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_clientes_deuda CHECK (deuda >= 0)
);


CREATE TABLE Administradores (
    usuarioId INT PRIMARY KEY,                                           
    CONSTRAINT fk_administradores_usuario FOREIGN KEY (usuarioId)
        REFERENCES Usuarios(usuarioId) ON DELETE CASCADE ON UPDATE CASCADE
);


CREATE TABLE ModelosDispositivo (
    modeloDispositivoId INT PRIMARY KEY AUTO_INCREMENT,
    marca  VARCHAR(50)  NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    CONSTRAINT uq_modelos_marca_nombre UNIQUE (marca, nombre)            
);


CREATE TABLE Dispositivos (
    dispositivoId       INT PRIMARY KEY AUTO_INCREMENT,
    modeloDispositivoId INT NOT NULL,
    condicion           ENUM('excelente','bueno','aceptable','defectuoso') NOT NULL,
    estado              ENUM('disponible','alquilado','enMantenimiento','baja')
                        NOT NULL DEFAULT 'disponible',                   
    CONSTRAINT fk_dispositivos_modelo FOREIGN KEY (modeloDispositivoId)
        REFERENCES ModelosDispositivo(modeloDispositivoId)
        ON DELETE CASCADE ON UPDATE CASCADE
);


CREATE TABLE Alquileres (
    alquilerId       INT PRIMARY KEY AUTO_INCREMENT,
    clienteId        INT NOT NULL,                                       
    dispositivoId    INT NOT NULL,                                      
    fechaInicio      DATE NOT NULL,
    fechaPrevistaFin DATE NOT NULL,
    precioAplicado   DECIMAL(8,2) NOT NULL,
    fechaFin         DATE,                                               
    fechaPago        DATE,                                              
    estado           ENUM('activo','finalizado') NOT NULL DEFAULT 'activo', 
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


CREATE TABLE Devoluciones (
    devolucionId    INT PRIMARY KEY AUTO_INCREMENT,
    alquilerId      INT NOT NULL,
    fechaDevolucion DATE NOT NULL,
    condicion       ENUM('excelente','bueno','aceptable','defectuoso') NOT NULL,
    observaciones   TEXT,                                                
    CONSTRAINT fk_devoluciones_alquiler FOREIGN KEY (alquilerId)
        REFERENCES Alquileres(alquilerId) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT uq_devoluciones_alquiler UNIQUE (alquilerId)              
);


CREATE TABLE Incidencias (
    incidenciaId        INT PRIMARY KEY AUTO_INCREMENT,
    dispositivoId       INT NOT NULL,                                    
    alquilerId          INT,                                             
    descripcionProblema TEXT NOT NULL,
    fechaApertura       DATE NOT NULL,
    fechaCierre         DATE,                                            
    estado              ENUM('abierta','cerrada') NOT NULL DEFAULT 'abierta', 
    CONSTRAINT fk_incidencias_dispositivo FOREIGN KEY (dispositivoId)
        REFERENCES Dispositivos(dispositivoId) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_incidencias_alquiler FOREIGN KEY (alquilerId)
        REFERENCES Alquileres(alquilerId) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT chk_incidencias_fechas CHECK (fechaCierre IS NULL OR fechaCierre >= fechaApertura),
    CONSTRAINT chk_incidencias_estado CHECK (
        (estado = 'abierta' AND fechaCierre IS NULL) OR
        (estado = 'cerrada' AND fechaCierre IS NOT NULL))
);
