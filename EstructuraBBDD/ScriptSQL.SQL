-- =====================================================
-- CREACIÓN DE BASE DE DATOS
-- =====================================================

-- Nota:
-- Supabase utiliza una base de datos gestionada.
-- La instrucción CREATE DATABASE puede no estar permitida
-- en entornos alojados.
--
-- Si ejecutas este script en el editor SQL de Supabase,
-- mantén la línea CREATE DATABASE comentada o elimínala.
--
-- Se utilizan columnas IDENTITY (estándar SQL) en lugar de SERIAL.
-- IDENTITY es la opción recomendada para nuevos esquemas, ya que evita secuencias separadas y facilita migraciones y dumps.

-- CREATE DATABASE gestion_academica;


-- =====================================================
-- ENTIDADES PRINCIPALES
-- =====================================================

-- Tabla: alumno
create table if not exists alumno (
  id_alumno INT generated always as identity primary key,
  nombre VARCHAR(100) not null,
  apellidos VARCHAR(150) not null
);

-- Tabla: curso
create table if not exists curso (
  id_curso INT generated always as identity primary key,
  nombre VARCHAR(100) not null
);

-- Tabla: grupo
create table if not exists grupo (
  id_grupo INT generated always as identity primary key,
  nombre VARCHAR(100) not null
);

-- Tabla: ciclo
create table if not exists ciclo (
  id_ciclo INT generated always as identity primary key,
  nombre VARCHAR(100) not null
);

-- Tabla: plan
create table if not exists plan (
  id_plan INT generated always as identity primary key,
  descripcion VARCHAR(200) not null
);

-- Tabla: modulo
create table if not exists modulo (
  id_modulo INT generated always as identity primary key,
  codigo VARCHAR(50) not null,
  nombre VARCHAR(150) not null
);

-- Tabla: ras (resultado de aprendizaje)
create table if not exists ras (
  id_ra INT generated always as identity primary key,
  codigo_ra VARCHAR(50),
  horas INT,
  fecha_inicio DATE,
  fecha_fin DATE,
  porcentaje INT,
  id_modulo INT not null,
  foreign key (id_modulo) references modulo (id_modulo)
);

-- Tabla: docente (clave primaria natural: dni)
create table if not exists docente (
  dni VARCHAR(20) primary key,
  nombre VARCHAR(100) not null,
  apellidos VARCHAR(150) not null,
  telefono VARCHAR(20),
  email VARCHAR(150)
);

-- Tabla: horario
create table if not exists horario (
  id_horario INT generated always as identity primary key,
  dia_semana VARCHAR(20),
  hora_inicio TIME,
  hora_fin TIME
);


-- =====================================================
-- ENTIDADES INTERMEDIAS (RELACIONES COMPLEJAS)
-- =====================================================

-- Relación ternaria Alumno–Grupo–Curso
create table if not exists ternaria_matricula (
  id INT generated always as identity primary key,
  fecha DATE,
  estado VARCHAR(50),
  id_alumno INT not null,
  id_grupo INT not null,
  id_curso INT not null,
  foreign key (id_alumno) references alumno (id_alumno),
  foreign key (id_grupo) references grupo (id_grupo),
  foreign key (id_curso) references curso (id_curso)
);

-- Relación N–N Alumno–Modulo
create table if not exists alumno_modulo (
  id_alumno INT,
  id_modulo INT,
  primary key (id_alumno, id_modulo),
  foreign key (id_alumno) references alumno (id_alumno),
  foreign key (id_modulo) references modulo (id_modulo)
);

-- Relación N–N Alumno–RAS convertida en entidad (Asistencia)
create table if not exists asistencia (
  id INT generated always as identity primary key,
  id_alumno INT not null,
  id_ra INT not null,
  foreign key (id_alumno) references alumno (id_alumno),
  foreign key (id_ra) references ras (id_ra)
);

-- Tabla: falta (depende de asistencia)
create table if not exists falta (
  id INT generated always as identity primary key,
  fecha DATE,
  justificacion TEXT,
  id_asistencia INT not null,
  foreign key (id_asistencia) references asistencia (id)
);


-- =====================================================
-- RELACIONES ESTRUCTURALES
-- =====================================================

-- Relación N–N Grupo–Ciclo
create table if not exists grupo_ciclo (
  id_grupo INT,
  id_ciclo INT,
  primary key (id_grupo, id_ciclo),
  foreign key (id_grupo) references grupo (id_grupo),
  foreign key (id_ciclo) references ciclo (id_ciclo)
);

-- Relación N–N Plan–Ciclo
create table if not exists plan_ciclo (
  id_plan INT,
  id_ciclo INT,
  primary key (id_plan, id_ciclo),
  foreign key (id_plan) references plan (id_plan),
  foreign key (id_ciclo) references ciclo (id_ciclo)
);

-- Relación N–N Docente–RAS
create table if not exists docente_ras (
  dni_docente VARCHAR(20),
  id_ra INT,
  primary key (dni_docente, id_ra),
  foreign key (dni_docente) references docente (dni),
  foreign key (id_ra) references ras (id_ra)
);


-- =====================================================
-- ASIGNACIÓN DE HORARIOS
-- =====================================================

-- Relación Horario–Alumno
create table if not exists horario_alumno (
  id_horario INT,
  id_alumno INT,
  primary key (id_horario, id_alumno),
  foreign key (id_horario) references horario (id_horario),
  foreign key (id_alumno) references alumno (id_alumno)
);

-- Relación Horario–Docente
create table if not exists horario_docente (
  id_horario INT,
  dni_docente VARCHAR(20),
  primary key (id_horario, dni_docente),
  foreign key (id_horario) references horario (id_horario),
  foreign key (dni_docente) references docente (dni)
);


-- =====================================================
-- ÍNDICES PARA MEJORAR RENDIMIENTO (JOIN Y FILTROS)
-- =====================================================

create index if not exists idx_ras_id_modulo on ras (id_modulo);

create index if not exists idx_ternaria_id_alumno on ternaria_matricula (id_alumno);
create index if not exists idx_ternaria_id_grupo on ternaria_matricula (id_grupo);
create index if not exists idx_ternaria_id_curso on ternaria_matricula (id_curso);

create index if not exists idx_alumno_modulo_id_alumno on alumno_modulo (id_alumno);
create index if not exists idx_alumno_modulo_id_modulo on alumno_modulo (id_modulo);

create index if not exists idx_asistencia_id_alumno on asistencia (id_alumno);
create index if not exists idx_asistencia_id_ra on asistencia (id_ra);

create index if not exists idx_falta_id_asistencia on falta (id_asistencia);

create index if not exists idx_grupo_ciclo_id_grupo on grupo_ciclo (id_grupo);
create index if not exists idx_grupo_ciclo_id_ciclo on grupo_ciclo (id_ciclo);

create index if not exists idx_plan_ciclo_id_plan on plan_ciclo (id_plan);
create index if not exists idx_plan_ciclo_id_ciclo on plan_ciclo (id_ciclo);

create index if not exists idx_docente_ras_id_ra on docente_ras (id_ra);

create index if not exists idx_horario_alumno_id_horario on horario_alumno (id_horario);
create index if not exists idx_horario_alumno_id_alumno on horario_alumno (id_alumno);

create index if not exists idx_horario_docente_id_horario on horario_docente (id_horario);

-- =====================================================
-- FIN DEL SCRIPT
-- =====================================================