CREATE DATABASE InterviewAI;
GO
USE InterviewAI;
GO

-- 1. Usuario
CREATE TABLE usuario (
    id_usuario INT IDENTITY(1,1) NOT NULL,
    nombres NVARCHAR(60) NOT NULL,
    apellidos NVARCHAR(60) NOT NULL,
    correo VARCHAR(100) NOT NULL,
    contrasena_hash VARBINARY(64) NOT NULL,
    fecha_registro DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    CONSTRAINT PK_usuario PRIMARY KEY (id_usuario),
    CONSTRAINT UQ_usuario_correo UNIQUE (correo)
);
GO