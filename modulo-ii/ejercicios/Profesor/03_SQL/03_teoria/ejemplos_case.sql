-- condicionales case

use 07_universidad;

select id_alumno, nombre, apellido1, id_asignatura, asignatura, nota,
    case
        when nota < 5 then 'SUSPENSO'
        when nota >= 5 and nota < 6 then 'SUFICIENTE'
        when nota >= 6 and nota < 7 then 'BIEN'
        when nota >= 7 and nota < 9 then 'NOTABLE'
        when nota >= 9 then 'SOBRESALIENTE'
        else 'CURSANDO'
    end as resultado
from alumnos
join notas on id_alumno = fk_alumno
join asignaturas on fk_asignatura = id_asignatura;

-- --------------------------------------
use 08_jardineria;
select distinct estado from pedidos;

select estado, count(*) cant
from pedidos
group by estado;

select
    sum(case estado when 'Entregado' then 1 else 0 end) entregados,
    sum(case estado when 'Rechazado' then 1 else 0 end) rechazados,
    sum(case estado when 'Pendiente' then 1 else 0 end) pendientes
from pedidos;


-- --------------------------------------
-- Notas de los alumnos por grupo de edades. Peques, Medianos, Mayores
use 07_universidad;
select distinct timestampdiff(year, fecha_nacimiento, curdate()) edad
from alumnos;

select
    case
        when timestampdiff(year, fecha_nacimiento, curdate()) < 30 then 'Peques'
        when timestampdiff(year, fecha_nacimiento, curdate()) >= 40 then 'Mayores'
        else 'Medianos'
    end as edad,
    count(*) cant_alumnos,
    count(nota) cant_notas,
    avg(nota) nota_medio
from alumnos
join notas on id_alumno = fk_alumno
group by edad;