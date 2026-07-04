# 📚 Sistema Académico — Gestión Universitaria
**Historia de Usuario M4S2 · Diseño y consulta de un Sistema Académico en SQL**

---

## Descripción

Base de datos relacional implementada en **PostgreSQL** para gestionar estudiantes, docentes, cursos e inscripciones de una institución académica. Aplica DDL, DML, DQL, DCL y TCL con consultas de análisis, vistas y control de acceso.

---

## Estructura del proyecto

```
gestion_academica_universidad/
├── task1_tablas.sql          # Creación de tablas (DDL)
├── task2_insercion.sql       # Inserción de datos (DML)
├── task3_consultas.sql       # Consultas y manipulación (DQL)
├── task4_subconsultas.sql    # Subconsultas y funciones
├── task5_vista.sql           # Creación de vista
├── task6_dcl_tcl.sql         # Permisos y transacciones
└── README.md
```

---

## Base de datos

**Nombre:** `gestion_academica_universidad`  
**Motor:** PostgreSQL 15+

---

## Tablas

| Tabla | Descripción |
|---|---|
| `estudiantes` | Datos personales y académicos del estudiante |
| `docentes` | Información del docente y departamento |
| `cursos` | Cursos ofrecidos, créditos y semestre |
| `inscripciones` | Relación estudiante-curso y calificación final |

### Relaciones
- `cursos.id_docente` → `docentes.id_docente` (ON DELETE SET NULL)
- `inscripciones.id_estudiante` → `estudiantes.id_estudiante` (ON DELETE CASCADE)
- `inscripciones.id_curso` → `cursos.id_curso` (ON DELETE CASCADE)

---

## Datos de ejemplo

- 5 estudiantes
- 3 docentes
- 4 cursos
- 8 inscripciones

---

## Tasks implementadas

### Task 1 — DDL
Creación de las 4 tablas con restricciones `NOT NULL`, `UNIQUE`, `CHECK`, `PRIMARY KEY` y `FOREIGN KEY`.

### Task 2 — DML
Inserción de datos de ejemplo con `INSERT INTO`.

### Task 3 — Consultas y manipulación
- JOIN entre estudiantes, inscripciones y cursos
- Filtro de cursos por experiencia del docente (`WHERE`)
- Promedio por curso (`GROUP BY + AVG`)
- Estudiantes en más de un curso (`HAVING COUNT > 1`)
- Agregar columna `estado_academico` (`ALTER TABLE`)
- Eliminación de docente y efecto `ON DELETE SET NULL` en cursos
- Cursos con más de 2 estudiantes (`GROUP BY + HAVING`)

### Task 4 — Subconsultas y funciones
- Estudiantes con promedio superior al promedio general (subconsulta con `AVG`)
- Carreras con estudiantes en semestre ≥ 2 (`EXISTS`)
- Indicadores: `ROUND`, `SUM`, `MAX`, `MIN`, `COUNT`

### Task 5 — Vista
```sql
CREATE VIEW vista_historial_academico AS ...
```
Muestra: estudiante, curso, docente, semestre y calificación final.

### Task 6 — DCL y TCL
- `CREATE ROLE revisor_academico`
- `GRANT SELECT` sobre la vista
- `REVOKE INSERT, UPDATE, DELETE` en inscripciones
- Transacción con `BEGIN`, `SAVEPOINT`, `ROLLBACK TO SAVEPOINT`, `COMMIT`

---

## Cómo ejecutar

### Desde pgAdmin
1. Crear la BD `gestion_academica_universidad`
2. Abrir Query Tool
3. Ejecutar los scripts en orden del Task 1 al Task 6

### Desde psql (Windows)
```bash
psql -U postgres -d gestion_academica_universidad -f task1_tablas.sql
psql -U postgres -d gestion_academica_universidad -f task2_insercion.sql
psql -U postgres -d gestion_academica_universidad -f task3_consultas.sql
psql -U postgres -d gestion_academica_universidad -f task4_subconsultas.sql
psql -U postgres -d gestion_academica_universidad -f task5_vista.sql
psql -U postgres -d gestion_academica_universidad -f task6_dcl_tcl.sql
```

> Ejecutar siempre en el orden indicado por dependencias de claves foráneas.

---

## Restricciones aplicadas

| Restricción | Dónde |
|---|---|
| `NOT NULL` | Campos obligatorios en todas las tablas |
| `UNIQUE` | `correo_electronico`, `identificacion`, `correo_institucional`, `codigo` |
| `CHECK` | `genero`, `anios_experiencia`, `creditos`, `semestre`, `calificacion_final` |
| `FOREIGN KEY` | `cursos → docentes`, `inscripciones → estudiantes`, `inscripciones → cursos` |
| `ON DELETE CASCADE` | inscripciones al borrar estudiante o curso |
| `ON DELETE SET NULL` | cursos al borrar docente |

---

## Autor
Jose — Módulo 4, Semana 2  
Curso: Bases de Datos relacionales con SQL
