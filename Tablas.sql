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

-- 2. Historial de Acceso (RF19)
CREATE TABLE historial_acceso (
    id_acceso INT IDENTITY(1,1) NOT NULL,
    id_usuario INT NOT NULL,
    fecha_hora DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    direccion_ip VARCHAR(45) NOT NULL,
    dispositivo NVARCHAR(100) NOT NULL,
    exito BIT NOT NULL,
    CONSTRAINT PK_historial_acceso PRIMARY KEY (id_acceso),
    CONSTRAINT FK_usuario_TO_historial_acceso FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
);
GO

-- 3. Perfil Profesional
CREATE TABLE perfil_profesional (
    id_perfil INT IDENTITY(1,1) NOT NULL,
    id_usuario INT NOT NULL,
    especialidad NVARCHAR(80) NOT NULL,
    nivel_experiencia VARCHAR(15) NOT NULL,
    fecha_actualizacion DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    CONSTRAINT PK_perfil_profesional PRIMARY KEY (id_perfil),
    CONSTRAINT UQ_perfil_profesional_id_usuario UNIQUE (id_usuario),
    CONSTRAINT FK_usuario_TO_perfil_profesional FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario),
    CONSTRAINT CK_perfil_nivel_experiencia CHECK (nivel_experiencia IN ('Practicante', 'Junior', 'Semi Senior', 'Senior'))
);
GO

-- 4. Formación Académica (RF17)
CREATE TABLE formacion_academica (
    id_formacion INT IDENTITY(1,1) NOT NULL,
    id_perfil INT NOT NULL,
    institucion NVARCHAR(120) NOT NULL,
    carrera NVARCHAR(100) NOT NULL,
    grado_academico VARCHAR(30) NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NULL,
    CONSTRAINT PK_formacion_academica PRIMARY KEY (id_formacion),
    CONSTRAINT FK_perfil_TO_formacion FOREIGN KEY (id_perfil) REFERENCES perfil_profesional(id_perfil),
    CONSTRAINT CK_formacion_grado CHECK (grado_academico IN ('Estudiante', 'Egresado', 'Bachiller', 'Titulado', 'Maestria'))
);
GO

-- 5. Experiencia Laboral (RF17)
CREATE TABLE experiencia_laboral (
    id_experiencia INT IDENTITY(1,1) NOT NULL,
    id_perfil INT NOT NULL,
    empresa_nombre NVARCHAR(100) NOT NULL,
    cargo NVARCHAR(100) NOT NULL,
    descripcion NVARCHAR(500) NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NULL,
    CONSTRAINT PK_experiencia_laboral PRIMARY KEY (id_experiencia),
    CONSTRAINT FK_perfil_TO_experiencia FOREIGN KEY (id_perfil) REFERENCES perfil_profesional(id_perfil)
);
GO

-- 6. Habilidad
CREATE TABLE habilidad (
    id_habilidad INT IDENTITY(1,1) NOT NULL,
    nombre_habilidad NVARCHAR(60) NOT NULL,
    categoria VARCHAR(10) NOT NULL,
    CONSTRAINT PK_habilidad PRIMARY KEY (id_habilidad),
    CONSTRAINT UQ_habilidad_nombre UNIQUE (nombre_habilidad),
    CONSTRAINT CK_habilidad_categoria CHECK (categoria IN ('Tecnica', 'Blanda'))
);
GO

-- 7. Perfil_Habilidad
CREATE TABLE perfil_habilidad (
    id_perfil INT NOT NULL,
    id_habilidad INT NOT NULL,
    nivel_dominio VARCHAR(12) NOT NULL,
    CONSTRAINT PK_perfil_habilidad PRIMARY KEY (id_perfil, id_habilidad),
    CONSTRAINT FK_perfil_TO_perfil_habilidad FOREIGN KEY (id_perfil) REFERENCES perfil_profesional(id_perfil),
    CONSTRAINT FK_habilidad_TO_perfil_habilidad FOREIGN KEY (id_habilidad) REFERENCES habilidad(id_habilidad),
    CONSTRAINT CK_perfil_habilidad_dominio CHECK (nivel_dominio IN ('Basico', 'Intermedio', 'Avanzado'))
);
GO

-- 8. Sector (RF20)
CREATE TABLE sector (
    id_sector INT IDENTITY(1,1) NOT NULL,
    nombre_sector NVARCHAR(80) NOT NULL,
    descripcion NVARCHAR(250) NULL,
    CONSTRAINT PK_sector PRIMARY KEY (id_sector),
    CONSTRAINT UQ_sector_nombre UNIQUE (nombre_sector)
);
GO

-- 9. Empresa (RF20)
CREATE TABLE empresa (
    id_empresa INT IDENTITY(1,1) NOT NULL,
    id_sector INT NOT NULL,
    razon_social NVARCHAR(120) NOT NULL,
    ruc CHAR(11) NOT NULL,
    correo_contacto VARCHAR(100) NOT NULL,
    fecha_registro DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    CONSTRAINT PK_empresa PRIMARY KEY (id_empresa),
    CONSTRAINT UQ_empresa_ruc UNIQUE (ruc),
    CONSTRAINT FK_sector_TO_empresa FOREIGN KEY (id_sector) REFERENCES sector(id_sector)
);
GO

-- 10. Puesto
CREATE TABLE puesto (
    id_puesto INT IDENTITY(1,1) NOT NULL,
    id_sector INT NOT NULL,
    id_empresa INT NULL,
    nombre_puesto NVARCHAR(100) NOT NULL,
    descripcion NVARCHAR(500) NOT NULL,
    requisitos NVARCHAR(500) NOT NULL,
    CONSTRAINT PK_puesto PRIMARY KEY (id_puesto),
    CONSTRAINT UQ_puesto_nombre UNIQUE (nombre_puesto),
    CONSTRAINT FK_sector_TO_puesto FOREIGN KEY (id_sector) REFERENCES sector(id_sector),
    CONSTRAINT FK_empresa_TO_puesto FOREIGN KEY (id_empresa) REFERENCES empresa(id_empresa)
);
GO

-- 11. Puesto_Habilidad (RF18)
CREATE TABLE puesto_habilidad (
    id_puesto INT NOT NULL,
    id_habilidad INT NOT NULL,
    nivel_requerido VARCHAR(12) NOT NULL,
    es_obligatoria BIT NOT NULL DEFAULT 1,
    CONSTRAINT PK_puesto_habilidad PRIMARY KEY (id_puesto, id_habilidad),
    CONSTRAINT FK_puesto_TO_puesto_habilidad FOREIGN KEY (id_puesto) REFERENCES puesto(id_puesto),
    CONSTRAINT FK_habilidad_TO_puesto_habilidad FOREIGN KEY (id_habilidad) REFERENCES habilidad(id_habilidad),
    CONSTRAINT CK_puesto_habilidad_nivel CHECK (nivel_requerido IN ('Basico', 'Intermedio', 'Avanzado'))
);
GO

-- 12. Tipo de Pregunta
CREATE TABLE tipo_pregunta (
    id_tipo_pregunta INT IDENTITY(1,1) NOT NULL,
    nombre_tipo NVARCHAR(30) NOT NULL,
    descripcion NVARCHAR(200) NULL,
    CONSTRAINT PK_tipo_pregunta PRIMARY KEY (id_tipo_pregunta),
    CONSTRAINT UQ_tipo_pregunta_nombre UNIQUE (nombre_tipo)
);
GO

-- 13. Pregunta
CREATE TABLE pregunta (
    id_pregunta INT IDENTITY(1,1) NOT NULL,
    id_puesto INT NOT NULL,
    id_tipo_pregunta INT NOT NULL,
    enunciado NVARCHAR(500) NOT NULL,
    nivel_dificultad VARCHAR(12) NOT NULL,
    CONSTRAINT PK_pregunta PRIMARY KEY (id_pregunta),
    CONSTRAINT FK_puesto_TO_pregunta FOREIGN KEY (id_puesto) REFERENCES puesto(id_puesto),
    CONSTRAINT FK_tipo_pregunta_TO_pregunta FOREIGN KEY (id_tipo_pregunta) REFERENCES tipo_pregunta(id_tipo_pregunta),
    CONSTRAINT CK_pregunta_dificultad CHECK (nivel_dificultad IN ('Basico', 'Intermedio', 'Avanzado'))
);
GO

-- 14. Entrevista
CREATE TABLE entrevista (
    id_entrevista INT IDENTITY(1,1) NOT NULL,
    id_usuario INT NOT NULL,
    id_puesto INT NOT NULL,
    fecha_entrevista DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    duracion_segundos INT NULL,
    estado VARCHAR(12) NOT NULL,
    CONSTRAINT PK_entrevista PRIMARY KEY (id_entrevista),
    CONSTRAINT FK_usuario_TO_entrevista FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario),
    CONSTRAINT FK_puesto_TO_entrevista FOREIGN KEY (id_puesto) REFERENCES puesto(id_puesto),
    CONSTRAINT CK_entrevista_estado CHECK (estado IN ('En curso', 'Finalizada', 'Cancelada'))
);
GO

-- 15. Entrevista_Pregunta
CREATE TABLE entrevista_pregunta (
    id_entrevista_pregunta INT IDENTITY(1,1) NOT NULL,
    id_entrevista INT NOT NULL,
    id_pregunta INT NOT NULL,
    orden TINYINT NOT NULL,
    CONSTRAINT PK_entrevista_pregunta PRIMARY KEY (id_entrevista_pregunta),
    CONSTRAINT FK_entrevista_TO_ep FOREIGN KEY (id_entrevista) REFERENCES entrevista(id_entrevista),
    CONSTRAINT FK_pregunta_TO_ep FOREIGN KEY (id_pregunta) REFERENCES pregunta(id_pregunta)
);
GO

-- 16. Respuesta
CREATE TABLE respuesta (
    id_respuesta INT IDENTITY(1,1) NOT NULL,
    id_entrevista_pregunta INT NOT NULL,
    transcripcion NVARCHAR(MAX) NOT NULL,
    ruta_audio VARCHAR(255) NOT NULL,
    duracion_segundos INT NOT NULL,
    CONSTRAINT PK_respuesta PRIMARY KEY (id_respuesta),
    CONSTRAINT UQ_respuesta_id_ep UNIQUE (id_entrevista_pregunta),
    CONSTRAINT FK_ep_TO_respuesta FOREIGN KEY (id_entrevista_pregunta) REFERENCES entrevista_pregunta(id_entrevista_pregunta)
);
GO

-- 17. Muletilla
CREATE TABLE muletilla (
    id_muletilla INT IDENTITY(1,1) NOT NULL,
    palabra NVARCHAR(30) NOT NULL,
    CONSTRAINT PK_muletilla PRIMARY KEY (id_muletilla),
    CONSTRAINT UQ_muletilla_palabra UNIQUE (palabra)
);
GO

-- 18. Respuesta_Muletilla
CREATE TABLE respuesta_muletilla (
    id_respuesta INT NOT NULL,
    id_muletilla INT NOT NULL,
    cantidad SMALLINT NOT NULL,
    CONSTRAINT PK_respuesta_muletilla PRIMARY KEY (id_respuesta, id_muletilla),
    CONSTRAINT FK_respuesta_TO_rm FOREIGN KEY (id_respuesta) REFERENCES respuesta(id_respuesta),
    CONSTRAINT FK_muletilla_TO_rm FOREIGN KEY (id_muletilla) REFERENCES muletilla(id_muletilla),
    CONSTRAINT CK_rm_cantidad CHECK (cantidad > 0)
);
GO

-- 19. Pausa
CREATE TABLE pausa (
    id_pausa INT IDENTITY(1,1) NOT NULL,
    id_respuesta INT NOT NULL,
    segundo_inicio DECIMAL(6,2) NOT NULL,
    duracion_segundos DECIMAL(5,2) NOT NULL,
    CONSTRAINT PK_pausa PRIMARY KEY (id_pausa),
    CONSTRAINT FK_respuesta_TO_pausa FOREIGN KEY (id_respuesta) REFERENCES respuesta(id_respuesta)
);
GO

-- 20. Evaluación
CREATE TABLE evaluacion (
    id_evaluacion INT IDENTITY(1,1) NOT NULL,
    id_entrevista INT NOT NULL,
    fecha_evaluacion DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    CONSTRAINT PK_evaluacion PRIMARY KEY (id_evaluacion),
    CONSTRAINT UQ_evaluacion_id_entrevista UNIQUE (id_entrevista),
    CONSTRAINT FK_entrevista_TO_evaluacion FOREIGN KEY (id_entrevista) REFERENCES entrevista(id_entrevista)
);
GO

-- 21. Criterio de Evaluación
CREATE TABLE criterio_evaluacion (
    id_criterio INT IDENTITY(1,1) NOT NULL,
    nombre_criterio NVARCHAR(50) NOT NULL,
    descripcion NVARCHAR(200) NULL,
    CONSTRAINT PK_criterio_evaluacion PRIMARY KEY (id_criterio),
    CONSTRAINT UQ_criterio_nombre UNIQUE (nombre_criterio)
);
GO

-- 22. Detalle_Evaluación
CREATE TABLE detalle_evaluacion (
    id_evaluacion INT NOT NULL,
    id_criterio INT NOT NULL,
    puntaje DECIMAL(4,2) NOT NULL,
    CONSTRAINT PK_detalle_evaluacion PRIMARY KEY (id_evaluacion, id_criterio),
    CONSTRAINT FK_evaluacion_TO_de FOREIGN KEY (id_evaluacion) REFERENCES evaluacion(id_evaluacion),
    CONSTRAINT FK_criterio_TO_de FOREIGN KEY (id_criterio) REFERENCES criterio_evaluacion(id_criterio),
    CONSTRAINT CK_de_puntaje CHECK (puntaje BETWEEN 0 AND 20)
);
GO

-- 23. Auditoría de Evaluación (RF21 - Soporte para Trigger Histórico)
CREATE TABLE auditoria_evaluacion (
    id_auditoria INT IDENTITY(1,1) NOT NULL,
    id_evaluacion INT NOT NULL,
    id_criterio INT NOT NULL,
    puntaje_anterior DECIMAL(4,2) NULL,
    puntaje_nuevo DECIMAL(4,2) NULL,
    accion VARCHAR(10) NOT NULL,
    usuario_bd NVARCHAR(100) NOT NULL DEFAULT SUSER_SNAME(),
    fecha_cambio DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    CONSTRAINT PK_auditoria_evaluacion PRIMARY KEY (id_auditoria),
    CONSTRAINT FK_evaluacion_TO_auditoria FOREIGN KEY (id_evaluacion) REFERENCES evaluacion(id_evaluacion),
    CONSTRAINT FK_criterio_TO_auditoria FOREIGN KEY (id_criterio) REFERENCES criterio_evaluacion(id_criterio),
    CONSTRAINT CK_auditoria_accion CHECK (accion IN ('INSERT', 'UPDATE', 'DELETE'))
);
GO

-- 24. Retroalimentación
CREATE TABLE retroalimentacion (
    id_retroalimentacion INT IDENTITY(1,1) NOT NULL,
    id_evaluacion INT NOT NULL,
    fortalezas NVARCHAR(1000) NOT NULL,
    aspectos_mejora NVARCHAR(1000) NOT NULL,
    CONSTRAINT PK_retroalimentacion PRIMARY KEY (id_retroalimentacion),
    CONSTRAINT UQ_retroalimentacion_id_evaluacion UNIQUE (id_evaluacion),
    CONSTRAINT FK_evaluacion_TO_retroalimentacion FOREIGN KEY (id_evaluacion) REFERENCES evaluacion(id_evaluacion)
);
GO

-- 25. Recomendación
CREATE TABLE recomendacion (
    id_recomendacion INT IDENTITY(1,1) NOT NULL,
    id_retroalimentacion INT NOT NULL,
    id_criterio INT NULL,
    descripcion NVARCHAR(500) NOT NULL,
    CONSTRAINT PK_recomendacion PRIMARY KEY (id_recomendacion),
    CONSTRAINT FK_retroalimentacion_TO_rec FOREIGN KEY (id_retroalimentacion) REFERENCES retroalimentacion(id_retroalimentacion),
    CONSTRAINT FK_criterio_TO_rec FOREIGN KEY (id_criterio) REFERENCES criterio_evaluacion(id_criterio)
);
GO