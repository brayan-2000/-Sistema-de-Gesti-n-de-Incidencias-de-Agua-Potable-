CREATE DATABASE SistemaIncidenciasAgua;
GO
USE SistemaIncidenciasAgua;
GO

CREATE TABLE Usuario(
 id_usuario INT IDENTITY(1,1) PRIMARY KEY,
 nombres NVARCHAR(100) NOT NULL,
 correo NVARCHAR(100) UNIQUE NOT NULL,
 telefono NVARCHAR(15),
 direccion NVARCHAR(150),
 contrasena NVARCHAR(100) NOT NULL,
 fecha_registro DATETIME DEFAULT GETDATE(),
 estado BIT DEFAULT 1
);

CREATE TABLE Administrador(
 id_admin INT IDENTITY(1,1) PRIMARY KEY,
 nombres NVARCHAR(100) NOT NULL,
 correo NVARCHAR(100) UNIQUE NOT NULL,
 telefono NVARCHAR(15),
 cargo NVARCHAR(50),
 contrasena NVARCHAR(100) NOT NULL,
 estado BIT DEFAULT 1
);

CREATE TABLE Tecnico(
 id_tecnico INT IDENTITY(1,1) PRIMARY KEY,
 nombres NVARCHAR(100) NOT NULL,
 telefono NVARCHAR(15),
 especialidad NVARCHAR(100),
 disponibilidad BIT DEFAULT 1,
 estado BIT DEFAULT 1
);

CREATE TABLE Categoria(
 id_categoria INT IDENTITY(1,1) PRIMARY KEY,
 nombre NVARCHAR(50) NOT NULL,
 descripcion NVARCHAR(150)
);

CREATE TABLE Incidencia(
 id_incidencia INT IDENTITY(1,1) PRIMARY KEY,
 id_usuario INT NOT NULL,
 id_tecnico INT NULL,
 id_admin INT NULL,
 id_categoria INT NULL,
 descripcion NVARCHAR(MAX) NOT NULL,
 tipo NVARCHAR(50) NOT NULL,
 ubicacion NVARCHAR(150) NOT NULL,
 estado NVARCHAR(30) DEFAULT 'REGISTRADA',
 prioridad NVARCHAR(30) DEFAULT 'MEDIA',
 fecha_registro DATETIME DEFAULT GETDATE(),
 fecha_actualizacion DATETIME NULL,
 CONSTRAINT FK_Inc_Usuario FOREIGN KEY(id_usuario) REFERENCES Usuario(id_usuario),
 CONSTRAINT FK_Inc_Tecnico FOREIGN KEY(id_tecnico) REFERENCES Tecnico(id_tecnico),
 CONSTRAINT FK_Inc_Admin FOREIGN KEY(id_admin) REFERENCES Administrador(id_admin),
 CONSTRAINT FK_Inc_Categoria FOREIGN KEY(id_categoria) REFERENCES Categoria(id_categoria)
);

CREATE TABLE Notificacion(
 id_notificacion INT IDENTITY(1,1) PRIMARY KEY,
 id_usuario INT NOT NULL,
 id_incidencia INT NOT NULL,
 mensaje NVARCHAR(200) NOT NULL,
 fecha_envio DATETIME DEFAULT GETDATE(),
 leido BIT DEFAULT 0,
 FOREIGN KEY(id_usuario) REFERENCES Usuario(id_usuario),
 FOREIGN KEY(id_incidencia) REFERENCES Incidencia(id_incidencia)
);

CREATE TABLE Reporte(
 id_reporte INT IDENTITY(1,1) PRIMARY KEY,
 id_incidencia INT NOT NULL,
 id_admin INT NOT NULL,
 titulo NVARCHAR(100) NOT NULL,
 descripcion NVARCHAR(MAX),
 fecha_generacion DATETIME DEFAULT GETDATE(),
 formato NVARCHAR(20),
 FOREIGN KEY(id_incidencia) REFERENCES Incidencia(id_incidencia),
 FOREIGN KEY(id_admin) REFERENCES Administrador(id_admin)
);
GO
