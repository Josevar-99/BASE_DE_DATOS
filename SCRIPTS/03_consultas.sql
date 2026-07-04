--1.Estudiantes con inscripciones y cursos (JOIN)
SELECT e.nombre_completo, c.nombre AS curso, i.calificacion_final
FROM estudiantes e
JOIN inscripciones i ON e.id_estudiante = i.id_estudiante
JOIN cursos c ON i.id_curso = c.id_curso;

-- 2. Cursos dictados por docentes con > 5 años experiencia
SELECT c.nombre, d.nombre_completo, d.anios_experiencia
FROM cursos c
JOIN docentes d ON c.id_docente = d.id_docente
WHERE d.anios_experiencia > 5;

-- 3. Promedio de calificaciones por curso
SELECT c.nombre, ROUND(AVG(i.calificacion_final), 2) AS promedio
FROM cursos c
JOIN inscripciones i ON c.id_curso = i.id_curso
GROUP BY c.nombre;

-- 4. Estudiantes inscritos en más de un curso
SELECT e.nombre_completo, COUNT(*) AS cursos_inscritos
FROM estudiantes e
JOIN inscripciones i ON e.id_estudiante = i.id_estudiante
GROUP BY e.nombre_completo
HAVING COUNT(*) > 1;

-- 5. Agregar columna estado_academico
ALTER TABLE estudiantes
ADD COLUMN estado_academico VARCHAR(20) DEFAULT 'Activo';

-- 6. Eliminar un docente y observar efecto en cursos
DELETE FROM docentes WHERE id_docente = 2;
SELECT id_curso, nombre, id_docente FROM cursos;

-- 7. Cursos con más de 2 estudiantes inscritos
SELECT c.nombre, COUNT(*) AS total_estudiantes
FROM cursos c
JOIN inscripciones i ON c.id_curso = i.id_curso
GROUP BY c.nombre
HAVING COUNT(*) > 2;
