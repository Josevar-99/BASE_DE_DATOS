-- ============================================
-- Task 2 — Inserción de datos
-- ============================================

-- 3 Docentes
INSERT INTO docentes (nombre_completo, correo_institucional, departamento_academico, anios_experiencia) VALUES
('Carlos Pérez Gómez',    'cperez@universidad.edu',  'Ingeniería de Sistemas', 8),
('Laura Martínez Ruiz',   'lmartinez@universidad.edu','Ciencias Básicas',       3),
('Andrés Suárez León',    'asuarez@universidad.edu',  'Matemáticas',            12);

-- 4 Cursos
INSERT INTO cursos (nombre, codigo, creditos, semestre, id_docente) VALUES
('Bases de Datos',        'BD101',  4, 2, 1),
('Cálculo Diferencial',   'CAL101', 3, 1, 2),
('Álgebra Lineal',        'ALG201', 3, 2, 3),
('Programación Web',      'WEB301', 4, 3, 1);

-- 5 Estudiantes
INSERT INTO estudiantes (nombre_completo, correo_electronico, genero, identificacion, carrera, fecha_nacimiento, fecha_ingreso) VALUES
('Ana Torres Díaz',       'ana.torres@est.edu',    'F', '1001234567', 'Ingeniería de Sistemas', '2002-03-15', '2021-01-20'),
('Luis Herrera Campos',   'luis.herrera@est.edu',  'M', '1002345678', 'Ingeniería de Sistemas', '2001-07-22', '2020-08-10'),
('María Ospina Vera',     'maria.ospina@est.edu',  'F', '1003456789', 'Administración',         '2003-01-10', '2022-01-18'),
('Jorge Ramos Peña',      'jorge.ramos@est.edu',   'M', '1004567890', 'Matemáticas',            '2000-11-05', '2019-08-05'),
('Sofía Mendoza Gil',     'sofia.mendoza@est.edu', 'F', '1005678901', 'Ingeniería de Sistemas', '2002-06-30', '2021-08-15');

-- 8 Inscripciones
INSERT INTO inscripciones (id_estudiante, id_curso, fecha_inscripcion, calificacion_final) VALUES
(1, 1, '2024-01-15', 8.5),
(1, 4, '2024-01-15', 7.0),
(2, 1, '2024-01-16', 9.0),
(2, 2, '2024-01-16', 6.5),
(3, 2, '2024-01-17', 7.8),
(3, 3, '2024-01-17', 8.0),
(4, 3, '2024-01-18', 9.5),
(5, 4, '2024-01-18', 6.0);
