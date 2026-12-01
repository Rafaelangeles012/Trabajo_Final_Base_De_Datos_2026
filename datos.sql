USE InterviewAI;
GO

BEGIN TRANSACTION;

-- 2.1 Niveles de experiencia
INSERT INTO nivel_experiencia (nombre_nivel, descripcion)
VALUES
(N'Practicante', N'Estudiantes universitarios o técnicos en búsqueda de prácticas preprofesionales.'),
(N'Junior', N'Recién egresados o profesionales con hasta 2 años de experiencia.'),
(N'Semi Senior', N'Profesionales con 2 a 4 años de experiencia y autonomía en proyectos.'),
(N'Senior', N'Profesionales con más de 4 años de experiencia liderando soluciones.');

-- 2.2 Usuarios
INSERT INTO usuario (nombres, apellidos, correo, contrasena_hash, fecha_registro)
VALUES
(N'Ana Lucía', N'Torres Paredes', 'ana.torres@upc.edu.pe', HASHBYTES('SHA2_256', 'AnaPass2026!'), '2026-10-05 09:00:00'),
(N'Carlos Eduardo', N'Rojas Mendoza', 'carlos.rojas@gmail.com', HASHBYTES('SHA2_256', 'CarlosPass2026!'), '2026-10-08 14:20:00'),
(N'Valeria Sofía', N'Quispe Huamán', 'valeria.quispe@upc.edu.pe', HASHBYTES('SHA2_256', 'ValeriaPass2026!'), '2026-10-12 11:30:00'),
(N'Diego Alejandro', N'Morales Chávez', 'diego.morales@outlook.com', HASHBYTES('SHA2_256', 'DiegoPass2026!'), '2026-10-15 16:45:00'),
(N'Lucía Fernanda', N'Pisfil Chávez', 'lucia.pisfil@gmail.com', HASHBYTES('SHA2_256', 'LuciaPass2026!'), '2026-10-20 08:15:00');

-- 2.3 Perfiles profesionales
INSERT INTO perfil_profesional (id_usuario, especialidad, id_nivel)
VALUES
(1, N'Ingeniería de Software', 1),
(2, N'Ingeniería de Sistemas de Información', 2),
(3, N'Ciencias de la Computación', 1),
(4, N'Ingeniería de Software', 2),
(5, N'Administración y Negocios Digitales', 3);

-- 2.4 Formación académica
INSERT INTO formacion_academica (id_perfil, institucion, carrera, estado, fecha_inicio, fecha_fin)
VALUES
(1, N'Universidad Peruana de Ciencias Aplicadas (UPC)', N'Ingeniería de Software', 'En curso', '2024-03-01', NULL),
(2, N'Universidad Peruana de Ciencias Aplicadas (UPC)', N'Ingeniería de Sistemas de Información', 'Egresado', '2021-03-01', '2025-12-15'),
(3, N'Universidad Nacional de Ingeniería (UNI)', N'Ciencias de la Computación', 'En curso', '2023-04-01', NULL),
(4, N'TECSUP', N'Diseño y Desarrollo de Software', 'Titulado', '2022-03-01', '2025-07-30'),
(5, N'Universidad de Lima', N'Administración', 'Titulado', '2019-03-01', '2023-12-20');

-- 2.5 Experiencia laboral
INSERT INTO experiencia_laboral (id_perfil, empresa_nombre, cargo, descripcion, fecha_inicio, fecha_fin)
VALUES
(1, N'TechSolutions Perú', N'Practicante de Soporte TI', N'Atención de incidencias de hardware, software y consultas SQL básicas.', '2025-06-01', '2025-12-31'),
(2, N'Consultora DataCorp', N'Asistente de Datos', N'Limpieza de datos en Python y creación de tableros en Power BI.', '2025-01-15', '2026-08-30'),
(4, N'SoftDev Lima', N'Desarrollador Web Junior', N'Mantenimiento de APIs REST y bases de datos relacionales.', '2025-08-01', NULL),
(5, N'Retail Andino S.A.', N'Analista de Operaciones', N'Gestión de indicadores comerciales y coordinación de equipos.', '2024-02-01', NULL);

-- 2.6 Catálogo de habilidades
INSERT INTO habilidad (nombre_habilidad, categoria)
VALUES
(N'SQL Server', 'Tecnica'),
(N'Python', 'Tecnica'),
(N'C++', 'Tecnica'),
(N'Excel Avanzado', 'Tecnica'),
(N'Comunicación Efectiva', 'Blanda'),
(N'Trabajo en Equipo', 'Blanda'),
(N'Resolución de Problemas', 'Blanda');

-- 2.7 Perfil_Habilidad
INSERT INTO perfil_habilidad (id_perfil, id_habilidad, nivel_dominio)
VALUES
(1, 1, 'Intermedio'),
(1, 2, 'Avanzado'),
(1, 5, 'Basico'),
(2, 1, 'Avanzado'),
(2, 4, 'Avanzado'),
(2, 6, 'Intermedio'),
(3, 2, 'Intermedio'),
(3, 3, 'Avanzado'),
(4, 1, 'Intermedio'),
(4, 7, 'Intermedio');

-- 2.8 Sectores laborales
INSERT INTO sector (nombre_sector, descripcion)
VALUES
(N'Tecnología', N'Empresas de desarrollo de software, consultoría TI y servicios digitales.'),
(N'Banca y Finanzas', N'Entidades financieras, bancos, aseguradoras y fintech.'),
(N'Retail y Consumo Masivo', N'Empresas de comercialización, supermercados y distribución.'),
(N'Telecomunicaciones', N'Operadores de redes, internet y servicios móviles.');

-- 2.9 Empresas de referencia
INSERT INTO empresa (id_sector, nombre_empresa, descripcion)
VALUES
(1, N'NTT DATA Perú', N'Consultora tecnológica internacional especializada en transformación digital.'),
(2, N'Banco de Crédito del Perú (BCP)', N'Entidad financiera líder en transformación digital y analítica de datos.'),
(2, N'Interbank', N'Banco peruano enfocado en innovación y experiencia de usuario.'),
(3, N'Alicorp', N'Empresa líder de consumo masivo con procesos de analítica comercial.'),
(4, N'Entel Perú', N'Empresa de telecomunicaciones con fuerte enfoque en servicios digitales.');

-- 2.10 Puestos laborales
INSERT INTO puesto (id_sector, id_nivel, nombre_puesto, descripcion)
VALUES
(1, 1, N'Practicante de Sistemas', N'Apoyo en consultas SQL, mantenimiento de aplicaciones y documentación técnica.'),
(2, 2, N'Analista de Datos Junior', N'Extracción, modelado y visualización de datos para la toma de decisiones.'),
(1, 2, N'Desarrollador Backend Junior', N'Implementación de servicios web, lógica de negocio y optimización de consultas.'),
(3, 1, N'Practicante de Gestión de Proyectos', N'Seguimiento de cronogramas, documentación ágil y soporte a equipos.');

-- 2.11 Puesto_Habilidad
INSERT INTO puesto_habilidad (id_puesto, id_habilidad, nivel_requerido)
VALUES
(1, 1, 'Basico'),
(1, 5, 'Intermedio'),
(1, 6, 'Intermedio'),
(2, 1, 'Avanzado'),
(2, 2, 'Intermedio'),
(2, 4, 'Intermedio'),
(3, 1, 'Intermedio'),
(3, 2, 'Intermedio'),
(3, 7, 'Avanzado'),
(4, 5, 'Avanzado'),
(4, 6, 'Avanzado');

-- 2.12 Tipos de pregunta
INSERT INTO tipo_pregunta (nombre_tipo, descripcion)
VALUES
(N'Conductual', N'Evalúa comportamientos pasados, trabajo en equipo y manejo de conflictos.'),
(N'Tecnica', N'Evalúa conocimientos específicos de la especialidad y dominio de herramientas.'),
(N'Situacional', N'Evalúa cómo respondería el candidato ante un escenario laboral hipotético.');

-- 2.13 Preguntas
INSERT INTO pregunta (id_puesto, id_tipo_pregunta, enunciado, nivel_dificultad)
VALUES
(1, 1, N'Háblame de ti y del proyecto académico más retador que hayas desarrollado.', 'Basico'),
(1, 2, N'¿Cuál es la diferencia entre una clave primaria y una clave foránea en SQL?', 'Basico'),
(1, 3, N'Si detectas un error en producción antes de una entrega, ¿cómo actuarías?', 'Intermedio'),
(2, 2, N'¿Cómo optimizarías una consulta SQL lenta sobre una tabla con millones de filas?', 'Intermedio'),
(2, 3, N'¿Cómo explicarías un hallazgo técnico complejo a un gerente sin perfil TI?', 'Intermedio'),
(3, 2, N'¿Qué ventajas ofrece el uso de transacciones con TRY-CATCH en procedimientos almacenados?', 'Intermedio'),
(3, 1, N'Cuéntame de una ocasión en la que recibiste una crítica constructiva sobre tu código.', 'Basico'),
(4, 3, N'¿Qué harías si un integrante clave del equipo se retrasa con un entregable crítico?', 'Basico');

-- 2.14 Entrevistas (simulaciones)
INSERT INTO entrevista (id_usuario, id_puesto, id_empresa, fecha_entrevista, duracion_segundos, estado)
VALUES
(1, 1, 1, '2026-11-10 10:00:00', 420, 'Finalizada'),
(1, 2, 3, '2026-11-18 15:30:00', 510, 'Finalizada'),
(2, 2, 2, '2026-11-20 09:15:00', 480, 'Finalizada'),
(3, 1, NULL, '2026-11-22 18:00:00', 390, 'Finalizada'),
(4, 3, 1, '2026-11-25 11:00:00', 120, 'Cancelada');

-- 2.15 Entrevista_Pregunta
INSERT INTO entrevista_pregunta (id_entrevista, id_pregunta, orden)
VALUES
(1, 1, 1),
(1, 2, 2),
(1, 3, 3),
(2, 4, 1),
(2, 5, 2),
(3, 4, 1),
(3, 5, 2),
(4, 1, 1),
(4, 2, 2),
(5, 6, 1);

-- 2.16 Respuestas
INSERT INTO respuesta (id_entrevista_pregunta, transcripcion, ruta_audio, duracion_segundos)
VALUES
(1, N'Eh, bueno, estudio Ingeniería de Software en la UPC y este... desarrollé un sistema web de inventarios.', 'https://storage.interviewai.pe/audios/e1_p1.wav', 95),
(2, N'La clave primaria identifica de manera única cada fila y, o sea, la clave foránea enlaza dos tablas.', 'https://storage.interviewai.pe/audios/e1_p2.wav', 60),
(3, N'Primero replicaría el error en pruebas, avisaría al líder técnico y documentaría la solución.', 'https://storage.interviewai.pe/audios/e1_p3.wav', 80),
(4, N'Revisaría el plan de ejecución, agregaría índices nonclustered y evitaría funciones en el WHERE.', 'https://storage.interviewai.pe/audios/e2_p1.wav', 85),
(5, N'Usaría gráficos simples enfocados en el impacto en costos y tiempo, evitando tecnicismos innecesarios.', 'https://storage.interviewai.pe/audios/e2_p2.wav', 90),
(6, N'Básicamente reviso los índices, el uso de JOIN y particiono las tablas históricas si es necesario.', 'https://storage.interviewai.pe/audios/e3_p1.wav', 75),
(7, N'Traduzco los indicadores técnicos a metas de negocio con ejemplos concretos del trimestre.', 'https://storage.interviewai.pe/audios/e3_p2.wav', 88),
(8, N'Eh, soy estudiante de Computación y, este, me gusta mucho programar algoritmos y resolver retos.', 'https://storage.interviewai.pe/audios/e4_p1.wav', 70),
(9, N'Una PK no acepta nulos ni duplicados, mientras que la FK garantiza la integridad referencial.', 'https://storage.interviewai.pe/audios/e4_p2.wav', 55);

-- 2.17 Catálogo de muletillas
INSERT INTO muletilla (palabra)
VALUES
(N'eh'),
(N'este'),
(N'o sea'),
(N'bueno'),
(N'básicamente');

-- 2.18 Respuesta_Muletilla
INSERT INTO respuesta_muletilla (id_respuesta, id_muletilla, cantidad)
VALUES
(1, 1, 3),
(1, 2, 2),
(1, 4, 1),
(2, 3, 2),
(4, 1, 1),
(6, 5, 2),
(8, 1, 4),
(8, 2, 3);

-- 2.19 Pausas prolongadas
INSERT INTO pausa (id_respuesta, segundo_inicio, duracion_segundos)
VALUES
(1, 12.50, 3.20),
(1, 48.00, 2.80),
(2, 25.10, 2.50),
(6, 30.00, 3.10),
(8, 15.40, 4.00);

-- 2.20 Evaluaciones (solo entrevistas finalizadas)
INSERT INTO evaluacion (id_entrevista, fecha_evaluacion)
VALUES
(1, '2026-11-10 10:10:00'),
(2, '2026-11-18 15:40:00'),
(3, '2026-11-20 09:25:00'),
(4, '2026-11-22 18:10:00');

-- 2.21 Criterios de evaluación
INSERT INTO criterio_evaluacion (nombre_criterio, descripcion)
VALUES
(N'Claridad', N'Precisión y facilidad de comprensión en las ideas expresadas.'),
(N'Estructura', N'Orden lógico de la respuesta, por ejemplo aplicando el método STAR.'),
(N'Fluidez', N'Ritmo continuo al hablar con bajo uso de muletillas y pausas prolongadas.'),
(N'Dominio Técnico', N'Exactitud conceptual y técnica respecto al puesto seleccionado.');

-- 2.22 Detalle_Evaluación (puntajes 0 a 20)
INSERT INTO detalle_evaluacion (id_evaluacion, id_criterio, puntaje)
VALUES
(1, 1, 14.00), (1, 2, 12.00), (1, 3, 11.50), (1, 4, 16.00),
(2, 1, 17.00), (2, 2, 16.50), (2, 3, 16.00), (2, 4, 18.00),
(3, 1, 16.00), (3, 2, 15.50), (3, 3, 14.00), (3, 4, 17.50),
(4, 1, 12.50), (4, 2, 11.00), (4, 3, 10.50), (4, 4, 15.00);

-- 2.23 Auditoría de evaluación (ejemplo de historial previo)
INSERT INTO auditoria_evaluacion (id_evaluacion, id_criterio, puntaje_anterior, puntaje_nuevo, accion)
VALUES
(1, 2, 11.00, 12.00, 'UPDATE'),
(3, 3, 13.50, 14.00, 'UPDATE');

-- 2.24 Retroalimentación
INSERT INTO retroalimentacion (id_evaluacion, fortalezas, aspectos_mejora)
VALUES
(1, N'Sólida base conceptual en claves relacionales y buena actitud resolutiva.', N'Reducir muletillas como "eh" y "este", y estructurar mejor la presentación personal.'),
(2, N'Excelente evolución en claridad, fluidez y dominio técnico de optimización SQL.', N'Incluir métricas concretas de impacto en ejemplos de comunicación con negocio.'),
(3, N'Buen enfoque orientado a negocio y conocimiento práctico de rendimiento en BD.', N'Evitar pausas prolongadas al iniciar respuestas técnicas complejas.'),
(4, N'Respuestas técnicas precisas sobre integridad referencial.', N'Controlar el nerviosismo inicial y ordenar las respuestas conductuales.');

-- 2.25 Recomendaciones
INSERT INTO recomendacion (id_retroalimentacion, id_criterio, descripcion)
VALUES
(1, 2, N'Practicar el método STAR (Situación, Tarea, Acción, Resultado) para preguntas conductuales.'),
(1, 3, N'Hacer pausas breves de respiración en lugar de rellenar silencios con "eh" o "este".'),
(2, NULL, N'Mantener una frecuencia de dos simulaciones semanales con preguntas avanzadas.'),
(3, 3, N'Ensayar la introducción de respuestas técnicas durante los primeros 10 segundos.'),
(4, 1, N'Resumir los logros académicos en tres puntos clave antes de iniciar la entrevista.');

COMMIT TRANSACTION;
GO
