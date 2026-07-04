
SELECT e.nombre_completo, ROUND(AVG(i.calificacion_final), 2) AS promedio
FROM estudiantes e
JOIN inscripciones i ON e.id_estudiante = i.id_estudiante
GROUP BY e.nombre_completo
HAVING AVG(i.calificacion_final) > (SELECT AVG(calificacion_final) FROM inscripciones);

SELECT DISTINCT e.carrera
FROM estudiantes e
WHERE EXISTS (
    SELECT 1 FROM inscripciones i
    JOIN cursos c ON i.id_curso = c.id_curso
    WHERE i.id_estudiante = e.id_estudiante
    AND c.semestre >= 2
);

SELECT
    COUNT(*)                                    AS total_inscripciones,
    ROUND(AVG(calificacion_final), 2)           AS promedio_general,
    MAX(calificacion_final)                     AS nota_maxima,
    MIN(calificacion_final)                     AS nota_minima,
    SUM(calificacion_final)                     AS suma_calificaciones
FROM inscripciones;