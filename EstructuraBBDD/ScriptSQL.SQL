-- ============================================
-- CREACIÓN DE BASE DE DATOS
-- ============================================

CREATE DATABASE gestion_academica;
\c gestion_academica;


-- ============================================
-- ENTIDADES PRINCIPALES
-- ============================================

CREATE TABLE alumno (
    id_alumno SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellidos VARCHAR(150) NOT NULL
);

CREATE TABLE curso (
    id_curso SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE grupo (
    id_grupo SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE ciclo (
    id_ciclo SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE plan (
    id_plan SERIAL PRIMARY KEY,
    descripcion VARCHAR(200) NOT NULL
);

CREATE TABLE modulo (
    id_modulo SERIAL PRIMARY KEY,
    codigo VARCHAR(50) NOT NULL,
    nombre VARCHAR(150) NOT NULL
);

CREATE TABLE ras (
    id_ra SERIAL PRIMARY KEY,
    codigo_ra VARCHAR(50),
    horas INT,
    fecha_inicio DATE,
    fecha_fin DATE,
    porcentaje INT,
    id_modulo INT NOT NULL,
    FOREIGN KEY (id_modulo) REFERENCES modulo(id_modulo)
);

CREATE TABLE docente (
    dni VARCHAR(20) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellidos VARCHAR(150) NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(150)
);

CREATE TABLE horario (
    id_horario SERIAL PRIMARY KEY,
    dia_semana VARCHAR(20),
    hora_inicio TIME,
    hora_fin TIME
);


-- ============================================
-- ENTIDADES INTERMEDIAS
-- ============================================

-- RELACIÓN TERNARIA Alumno–Grupo–Curso
CREATE TABLE ternaria_matricula (
    id SERIAL PRIMARY KEY,
    fecha DATE,
    estado VARCHAR(50),
    id_alumno INT NOT NULL,
    id_grupo INT NOT NULL,
    id_curso INT NOT NULL,
    FOREIGN KEY (id_alumno) REFERENCES alumno(id_alumno),
    FOREIGN KEY (id_grupo) REFERENCES grupo(id_grupo),
    FOREIGN KEY (id_curso) REFERENCES curso(id_curso)
);

-- N–N Alumno–Modulo
CREATE TABLE alumno_modulo (
    id_alumno INT,
    id_modulo INT,
    PRIMARY KEY (id_alumno, id_modulo),
    FOREIGN KEY (id_alumno) REFERENCES alumno(id_alumno),
    FOREIGN KEY (id_modulo) REFERENCES modulo(id_modulo)
);

-- N–N Alumno–RAS convertida en entidad
CREATE TABLE asistencia (
    id SERIAL PRIMARY KEY,
    id_alumno INT NOT NULL,
    id_ra INT NOT NULL,
    FOREIGN KEY (id_alumno) REFERENCES alumno(id_alumno),
    FOREIGN KEY (id_ra) REFERENCES ras(id_ra)
);

CREATE TABLE falta (
    id_falta SERIAL PRIMARY KEY,
    fecha DATE,
    justificacion TEXT,
    id_asistencia INT NOT NULL,
    FOREIGN KEY (id_asistencia) REFERENCES asistencia(id)
);


-- ============================================
-- RELACIONES ESTRUCTURALES
-- ============================================

-- Grupo N–N Ciclo
CREATE TABLE grupo_ciclo (
    id_grupo INT,
    id_ciclo INT,
    PRIMARY KEY (id_grupo, id_ciclo),
    FOREIGN KEY (id_grupo) REFERENCES grupo(id_grupo),
    FOREIGN KEY (id_ciclo) REFERENCES ciclo(id_ciclo)
);

-- Plan N–N Ciclo
CREATE TABLE plan_ciclo (
    id_plan INT,
    id_ciclo INT,
    PRIMARY KEY (id_plan, id_ciclo),
    FOREIGN KEY (id_plan) REFERENCES plan(id_plan),
    FOREIGN KEY (id_ciclo) REFERENCES ciclo(id_ciclo)
);

-- Docente N–N RAS
CREATE TABLE docente_ras (
    dni_docente VARCHAR(20),
    id_ra INT,
    PRIMARY KEY (dni_docente, id_ra),
    FOREIGN KEY (dni_docente) REFERENCES docente(dni),
    FOREIGN KEY (id_ra) REFERENCES ras(id_ra)
);


-- ============================================
-- HORARIO
-- ============================================

CREATE TABLE horario_alumno (
    id_horario INT,
    id_alumno INT,
    PRIMARY KEY (id_horario, id_alumno),
    FOREIGN KEY (id_horario) REFERENCES horario(id_horario),
    FOREIGN KEY (id_alumno) REFERENCES alumno(id_alumno)
);

CREATE TABLE horario_docente (
    id_horario INT,
    dni_docente VARCHAR(20),
    PRIMARY KEY (id_horario, dni_docente),
    FOREIGN KEY (id_horario) REFERENCES horario(id_horario),
    FOREIGN KEY (dni_docente) REFERENCES docente(dni)
);