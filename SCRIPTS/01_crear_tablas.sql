CREATE TABLE estudiantes (
id_estudiante SERIAL PRIMARY KEY,
nombre_completo VARCHAR(100) NOT NULL,
correo_electronico VARCHAR(100) UNIQUE NOT NULL,
genero CHAR(1)o VARCHAR(10) CHECK (genero IN ('Masculino','Femenino','Otro'),
identificacion VARCHAR(20) UNIQUE NOT NULL,
carrera VARCHAR(50) NOT NULL,
fecha_nacimiento DATE -,
fecha_ingreso DATE DEFAULT CURRENT_DATE,
CONSTRAINT chk_fechas CHECK (fecha_ingreso >= fecha_nacimiento)
); 

CREATE TABLE docentes (
id_docente SERIAL PRIMARY KEY,
nombre_completo VARCHAR(100) NOT NULL,
correo_institucional VARCHAR(100) NOT NULL UNIQUE,
departamento_academico VARCHAR(80) NOT NULL,
anios_experiencia INT NOT NULL CHECK (anios_experiencia >= 0)
);

CREATE TABLE cursos (
id_curso SERIAL PRIMARY KEY,
nombre VARCHAR(100) NOT NULL,
codigo VARCHAR(20) NOT NULL UNIQUE,
creditos INT NOT NULL CHECK (creditos  > 0),
semestre INT NOT NULL CHECK (semestre >= 1),
id_docente INT REFERENCES docentes(id_docentes) ON DELETE SET NULL
);

CREATE TABLE inscripciones (
id_inscripciones SERIAL PRIMARY KEY,
id_estudiantes INT NOT NULL REFERENCES estudiantes(id_estudiantes) ON DELETE CASCADE,
id_curso INT NOT NULL REFERENCES cursos(id_cursos) ON DELETE CASCADE,
fecha_inscripcion DATE NOT NULL,
calificacion_final NUMERIC(4,2) CHECK (calificacion_final >= 0 AND calificacion_final <= 10)
);
