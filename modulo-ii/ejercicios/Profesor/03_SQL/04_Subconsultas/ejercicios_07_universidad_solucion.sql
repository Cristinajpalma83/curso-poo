-- *** BBDD 07_universidad ***

-- Obtener el nombre completo de los alumnos que estén cursando "Matematica Discreta"
select alu.id_alumno, alu.nombre, alu.apellido1, alu.apellido2
from alumnos alu
join notas on alu.id_alumno = fk_alumno
join asignaturas asi on fk_asignatura = asi.id_asignatura
where asi.asignatura = 'Matematica Discreta';

-- Obtener el nombre completo y la nota obtenida de los alumnos que hayan cursado "Matematica Discreta"
select alu.id_alumno, alu.nombre, alu.apellido1, alu.apellido2, nota
from alumnos alu
join notas on alu.id_alumno = fk_alumno
join asignaturas asi on fk_asignatura = asi.id_asignatura
where asi.asignatura = 'Matematica Discreta';

-- Obtener el listado de profesores de la Factultad de "Informatica"
select distinct p.id_profesor, p.nombre, p.apellido1, p.apellido2
from profesores p
join asignaturas a on p.id_profesor = a.fk_profesor
where a.facultad = 'Informatica';

-- Obtener la cantidad de alumnos por ciudad
select ciudad, count(id_alumno) cant
from alumnos
group by ciudad;

-- Obtener el nombre completo y edad de todos los alumnos
select alu.id_alumno, alu.nombre, alu.apellido1, alu.apellido2, TIMESTAMPDIFF(year, alu.fecha_nacimiento, curdate()) edad
from alumnos alu;

-- Obtener las edades de los alumnos que cursan asignaturas
select alu.id_alumno, alu.nombre, alu.apellido1, alu.apellido2, TIMESTAMPDIFF(year, alu.fecha_nacimiento, curdate()) edad
from alumnos alu where alu.id_alumno in (select distinct fk_alumno from notas);

-- Obtener las notas medias de los alumnos por edad
select TIMESTAMPDIFF(year, alu.fecha_nacimiento, curdate()) edad, avg(nota) nota_media
from alumnos alu
join notas on alu.id_alumno = fk_alumno
where nota is not null
group by edad;

-- Cantidad de alumnos matriculados en más de dos asignaturas
select count(*)
from (
   select count(fk_asignatura) cant
   from notas
   group by fk_alumno
   having cant > 2
) cantidades;

-- Obtener los datos de los alumnos que no cursan ninguna asignatura ni tienen ninguna nota
select alumnos.*
from alumnos
left join notas on id_alumno = fk_alumno
where fk_alumno is null;

select *
from alumnos
where id_alumno not in(select distinct fk_alumno from notas);

select *
from alumnos
where not exists (select * from notas where fk_alumno = id_alumno);

-- Cantidad de notas y media de notas de cada alumno
select alu.id_alumno, alu.nombre, alu.apellido1, alu.apellido2, count(nota) cant, avg(nota) media
from alumnos alu
join notas on alu.id_alumno = fk_alumno
where nota is not null
group by alu.id_alumno;

-- Listado de profesores con la cantidad de asignaturas que imparte cada uno de ellos, aunque ahora no estén impartiendo ninguna.
select id_profesor, nombre, apellido1, apellido2, count(id_asignatura) cant_asignaturas
from profesores
left join asignaturas on id_profesor = fk_profesor
group by id_profesor
order by cant_asignaturas desc;

-- Notas medias por asignaturas que imparte cada profesor
select id_profesor, nombre, apellido1, apellido2, id_asignatura, asignatura, avg(nota) nota_media
from profesores
join asignaturas on id_profesor = fk_profesor
join notas on id_asignatura = fk_asignatura
group by id_profesor, id_asignatura
order by id_profesor;

-- Mostrar, de la Asignatura “Programacion I”, la nota máxima, mínima y la diferencia entre ambas. 
   -- Devolver también el número de alumnos que la han cursado.
select id_asignatura, asignatura, max(nota) nota_maxima, min(nota) nota_minima, max(nota) - min(nota) delta_nota, count(fk_alumno) cant_alumnos
from asignaturas
join notas on id_asignatura = fk_asignatura
where lower(asignatura) = 'programacion i'
group by id_asignatura;

-- Obtener de Cada profesor las asignaturas que imparte, con los alumnos en cada una de ellas y su nota
select p.id_profesor, p.apellido1, p.nombre, id_asignatura, asignatura, a.id_alumno, a.apellido1, a.nombre, nota
from profesores p
join asignaturas on p.id_profesor = fk_profesor
join notas on id_asignatura = fk_asignatura
join alumnos a on fk_alumno = a.id_alumno
order by id_profesor, id_asignatura, id_alumno;

-- *** Subconsultas ***
-- Cantidad de alumnos aprobados por ciudad, usando una subconsulta
select ciudad, count(id_alumno) cant_alumnos
from alumnos
where id_alumno in (select distinct fk_alumno
                    from notas
                    where nota >= 5)
group by ciudad
order by ciudad;

-- Notas de las asignaturas de cada uno de los alumnos comparada con la nota media de la asignatura
   -- con subconsulta en el join
select id_alumno, nombre, apellido1, id_asignatura, asignatura, nota, medias.nota_media
from alumnos
join notas on id_alumno = fk_alumno
join asignaturas on fk_asignatura = id_asignatura
join (select fk_asignatura, avg(nota) nota_media
      from notas
      group by fk_asignatura) medias on id_asignatura = medias.fk_asignatura
where nota is not null
order by id_alumno, id_asignatura;

   -- con subconsulta correlacionada en el select
select id_alumno, nombre, apellido1, id_asignatura, asignatura, nota, (select avg(nota) from notas where fk_asignatura = id_asignatura) nota_media
from alumnos
join notas on id_alumno = fk_alumno
join asignaturas on fk_asignatura = id_asignatura
where nota is not null
order by id_alumno, id_asignatura;

-- Alumnos que están cursando asignaturas con los profesores de Málaga (subconsulta en JOIN)
select *
from alumnos
join (
      select distinct fk_alumno
      from notas
      join asignaturas on fk_asignatura = id_asignatura
      join profesores on fK_profesor = id_profesor
      where lower(ciudad) = 'malaga') alumnos_por_profe on id_alumno = fk_alumno;


-- Nota media por asignatura, sólo aquéllas que la nota media sea mayor a la nota media del alumnos con dni 55630078R
select id_asignatura, asignatura, avg(nota) media
from asignaturas
join notas on id_asignatura = fk_asignatura
where nota is not null
group by id_asignatura
having media > (select avg(nota)
                from notas
                join alumnos on fk_alumno = id_alumno
                where upper(dni) = '55630078R');

