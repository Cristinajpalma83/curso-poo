drop database IF EXISTS 00_teoria;
create database 00_teoria;
use 00_teoria;

create table profesores(
    id_profesor int PRIMARY KEY AUTO_INCREMENT,
    nombre varchar(45) not NULL
);

create table asignaturas(
    id_asignatura int PRIMARY KEY AUTO_INCREMENT,
    asignatura varchar(45) not NULL unique
);

create table cursos(
    id_curso int PRIMARY KEY AUTO_INCREMENT,
    curso varchar(45) not NULL unique
);

create table imparticiones_nmp(
    fk_profesor int,
    fk_asignatura int,
    fk_curso int,
    PRIMARY KEY(fk_profesor, fk_asignatura, fk_curso),
    FOREIGN KEY (fk_profesor) references profesores (id_profesor),
    FOREIGN KEY (fk_asignatura) references asignaturas (id_asignatura),
    FOREIGN KEY (fk_curso) references cursos (id_curso)
);

-- n:m:1, 1 del lado de profesores
create table imparticiones_nm1(
    fk_profesor int not NULL,
    fk_asignatura int,
    fk_curso int,
    PRIMARY KEY(fk_asignatura, fk_curso),
    FOREIGN KEY (fk_profesor) references profesores (id_profesor),
    FOREIGN KEY (fk_asignatura) references asignaturas (id_asignatura),
    FOREIGN KEY (fk_curso) references cursos (id_curso)
);

-- n:1:1, n del lado de cursos
create table imparticiones_n11(
    fk_profesor int not NULL,
    fk_asignatura int,
    fk_curso int,
    PRIMARY KEY(fk_asignatura, fk_curso),
    UNIQUE KEY(fk_profesor, fk_curso),
    FOREIGN KEY (fk_profesor) references profesores (id_profesor),
    FOREIGN KEY (fk_asignatura) references asignaturas (id_asignatura),
    FOREIGN KEY (fk_curso) references cursos (id_curso)
);

-- Aunque no tenga sentido el ejemplo
-- 1:1:1
create table imparticiones_111(
    fk_profesor int not NULL,
    fk_asignatura int,
    fk_curso int,
    PRIMARY KEY(fk_asignatura, fk_curso),
    UNIQUE KEY(fk_profesor, fk_curso),
    UNIQUE KEY(fk_asignatura, fk_profesor),
    FOREIGN KEY (fk_profesor) references profesores (id_profesor),
    FOREIGN KEY (fk_asignatura) references asignaturas (id_asignatura),
    FOREIGN KEY (fk_curso) references cursos (id_curso)
);

insert into profesores (nombre) values ('Pedrito'), ('Maria');
insert into asignaturas (asignatura) values ('Matematica'), ('Fisica'), ('Programacion');
insert into cursos (curso) values ('primero'), ('segundo'), ('tercero');
