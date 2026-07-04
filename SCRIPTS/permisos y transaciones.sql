
CREATE ROLE revisor_academico;

GRANT SELECT ON vista_historial_academico TO revisor_academico;

REVOKE INSERT, UPDATE, DELETE ON inscripciones FROM revisor_academico;
BEGIN;

UPDATE inscripciones SET calificacion_final = 9.0 WHERE id_inscripcion = 1;
SAVEPOINT sp1;

UPDATE inscripciones SET calificacion_final = 5.0 WHERE id_inscripcion = 2;
SAVEPOINT sp2;

ROLLBACK TO SAVEPOINT sp2;

COMMIT;

SELECT id_inscripcion, calificacion_final FROM inscripciones WHERE id_inscripcion IN (1, 2);