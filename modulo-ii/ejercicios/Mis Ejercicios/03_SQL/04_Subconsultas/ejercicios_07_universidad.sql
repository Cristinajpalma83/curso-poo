-- *** BBDD 07_universidad ***
Select * from alumnos;
Select * from asignaturas;
Select * from notas;
Select * from profesores;
-- Obtener el nombre completo de los alumnos que estén cursando "Matematica Discreta"
Select al.id_alumno, al.nombre, al.apellido1, al.apellido2 -- , asig.asignatura
from alumnos al
join notas n on al.id_alumno = n.fk_alumno
join asignaturas asig on asig.id_asignatura = n.fk_asignatura
where asig.asignatura = 'Matematica Discreta';
-- Obtener el nombre completo y la nota obtenida de los alumnos que hayan cursado "Matematica Discreta"
Select al.id_alumno, al.nombre, al.apellido1, al.apellido2, n.nota -- , asig.asignatura
from alumnos al
join notas n on al.id_alumno = n.fk_alumno
join asignaturas asig on asig.id_asignatura = n.fk_asignatura
where asig.asignatura = 'Matematica Discreta';
-- Obtener el listado de profesores de la Factultad de "Informatica"
Select DISTINCT p.nombre, p.apellido1, p.apellido2 -- , asig.facultad
from profesores p
join asignaturas asig on asig.fk_profesor = p.id_profesor
where asig.facultad ='Informatica';
-- Obtener la cantidad de alumnos por ciudad
Select count(id_alumno) cant_alumnos, ciudad 
from alumnos
group by ciudad;
-- Obtener el nombre completo y edad de todos los alumnos
Select nombre, apellido1, apellido2, fecha_nacimiento, curdate() fecha_actual,
TIMESTAMPDIFF(YEAR,fecha_nacimiento, curdate()) edad 
from alumnos;
-- Obtener las edades de los alumnos que cursan asignaturas
Select al.nombre, al.apellido1, al.apellido2 , TIMESTAMPDIFF(YEAR,al.fecha_nacimiento, curdate()) edad
from alumnos al
join notas n on n.fk_alumno = al.id_alumno;
-- Obtener las notas medias de los alumnos por edad
Select count(al.id_alumno) numero_alumnos, TIMESTAMPDIFF(YEAR,al.fecha_nacimiento, curdate()) edad, 
   avg(n.nota) nota_media
from alumnos al
join notas n on n.fk_alumno = al.id_alumno
where n.nota is not null
group by edad;
-- Cantidad de alumnos matriculados en más de dos asignaturas
select count(*) cant_alumnos 
from (
   Select count(fk_asignatura) cant_asig
   from notas  
   group by fk_alumno
   having cant_asig > 2) matriculados;
-- Obtener los datos de los alumnos que no cursan ninguna asignatura ni tienen ninguna nota
Select * from alumnos
where id_alumno not in (
   Select fk_alumno from notas 
);

Select alumnos.* from alumnos
left join notas on fk_alumno = id_alumno
where fk_alumno is null;

Select * from alumnos a
where not exists (select * from notas where fk_alumno = a.id_alumno); -- subconsulta correlacionada

-- Cantidad de notas y media de notas de cada alumno
Select fk_alumno,nombre, apellido1, apellido2, count(nota) cant_notas, avg(nota) nota_media
from notas
join alumnos on id_alumno = fk_alumno
where nota is not null
group by fk_alumno;
-- Listado de profesores con la cantidad de asignaturas que imparte cada uno de ellos, aunque ahora no estén impartiendo ninguna.
Select id_profesor, nombre, apellido1, apellido2, count(id_asignatura) cant_asig 
from profesores
left join asignaturas on fk_profesor = id_profesor
group by id_profesor;
-- Notas medias por asignaturas que imparte cada profesor
Select p.id_profesor, p.nombre, p.apellido1, p.apellido2, asig.asignatura, avg(n.nota) 
from notas n
join asignaturas asig on n.fk_asignatura = asig.id_asignatura
join profesores p on asig.fk_profesor = p.id_profesor
group by p.id_profesor, asig.asignatura;
-- Mostrar, de la Asignatura “Programacion I”, la nota máxima, mínima y la diferencia entre ambas. 
   -- Devolver también el número de alumnos que la han cursado.
Select id_asignatura, asignatura,
   max(nota) nota_max, min(nota) nota_min, max(nota)-min(nota) diferencia, count(fk_alumno) cant_alumnos
from notas n 
join asignaturas asig on asig.id_asignatura = n.fk_asignatura
where asig.asignatura ='Programacion I'
group by id_asignatura;
-- Obtener de Cada profesor las asignaturas que imparte, con los alumnos en cada una de ellas y su nota
Select p.id_profesor, p.nombre, p.apellido1, p.apellido2, asig.asignatura, 
al.id_alumno, al.nombre, al.apellido1, al.apellido2, n.nota
from profesores p
join asignaturas asig on asig.fk_profesor = p.id_profesor
join notas n on n.fk_asignatura = asig.id_asignatura
join alumnos al on al.id_alumno = n.fk_alumno
-- where n.nota is not null
order by p.id_profesor, asig.asignatura, al.id_alumno;
-- *** Subconsultas ***
-- Cantidad de alumnos aprobados por ciudad, usando una subconsulta
Select count(id_alumno), ciudad 
from alumnos
where id_alumno = ANY (
   Select distinct fk_alumno from notas where nota >=5
)
group by ciudad;
-- Notas de las asignaturas de cada uno de los alumnos comparada con la nota media de la asignatura
Select n.fk_alumno, al.nombre, al.apellido1, al.apellido2, asig.asignatura, n.nota, media_asig.nota_media
from notas n
join asignaturas asig on asig.id_asignatura = n.fk_asignatura
join alumnos al on al.id_alumno = n.fk_alumno
join (
   Select asig.asignatura, avg(nota) nota_media
   from notas n
   join asignaturas asig on asig.id_asignatura = n.fk_asignatura
   group by asig.asignatura) media_asig 
on media_asig.asignatura = asig.asignatura
where nota is not null;

Select n.fk_alumno, al.nombre, al.apellido1, al.apellido2, asig.asignatura, n.nota, -- Subconsulta correlacionada
(Select avg(nota) nota_media
   from notas n
   where n.fk_asignatura = asig.id_asignatura) as media_asignatura
from notas n
join asignaturas asig on asig.id_asignatura = n.fk_asignatura
join alumnos al on al.id_alumno = n.fk_alumno
where nota is not null;

-- Alumnos que están cursando asignaturas con los profesores de Málaga (subconsulta en JOIN)
Select distinct al.id_alumno, al.nombre, al.apellido1, al.apellido2 -- , asig.asignatura, p.nombre, p.apellido1, p.apellido2, p.ciudad
from alumnos al
join notas n on n.fk_alumno = id_alumno
join asignaturas asig on asig.id_asignatura = n.fk_asignatura
join (
   Select id_profesor, nombre, apellido1, apellido2, ciudad from profesores where ciudad ='Málaga'
   ) p on p.id_profesor = asig.fk_profesor;
-- Nota media por asignatura, sólo aquéllas que la nota media sea mayor a la nota media del alumnos con dni 55630078R
Select avg(n.nota) nota_media, asig.asignatura
from notas n 
   join asignaturas asig on asig.id_asignatura = n.fk_asignatura
group by n.fk_asignatura
having nota_media > (
   Select avg(n.nota) nota_media_alumno_8R
   from alumnos al
      join notas n on n.fk_alumno = al.id_alumno
   where al.dni='55630078R');
