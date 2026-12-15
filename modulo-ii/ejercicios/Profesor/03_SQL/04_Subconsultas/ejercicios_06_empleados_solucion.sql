-- Modificar la tabla empleados de la BBDD 04_empleados
	-- Agregarle una columna fk_jefe y cargar id para referenciar el jefe a cada uno
use 04_empleados;
alter table empleados add fk_jefe int;

alter table empleados add constraint empleados_jefe foreign key(fk_jefe) references empleados(id_empleado);

-- hay que agregarle a mano las fk
UPDATE `04_empleados`.`empleados` SET `fk_jefe` = '6' WHERE (`id_empleado` = '1');
UPDATE `04_empleados`.`empleados` SET `fk_jefe` = '6' WHERE (`id_empleado` = '13');
UPDATE `04_empleados`.`empleados` SET `fk_jefe` = '6' WHERE (`id_empleado` = '7');
UPDATE `04_empleados`.`empleados` SET `fk_jefe` = '1' WHERE (`id_empleado` = '3');
UPDATE `04_empleados`.`empleados` SET `fk_jefe` = '1' WHERE (`id_empleado` = '12');
UPDATE `04_empleados`.`empleados` SET `fk_jefe` = '1' WHERE (`id_empleado` = '9');
UPDATE `04_empleados`.`empleados` SET `fk_jefe` = '7' WHERE (`id_empleado` = '4');
UPDATE `04_empleados`.`empleados` SET `fk_jefe` = '7' WHERE (`id_empleado` = '5');
UPDATE `04_empleados`.`empleados` SET `fk_jefe` = '7' WHERE (`id_empleado` = '10');
UPDATE `04_empleados`.`empleados` SET `fk_jefe` = '13' WHERE (`id_empleado` = '11');
UPDATE `04_empleados`.`empleados` SET `fk_jefe` = '13' WHERE (`id_empleado` = '8');
UPDATE `04_empleados`.`empleados` SET `fk_jefe` = '7' WHERE (`id_empleado` = '2');

-- Listado de empleados con su jefe
select e.id_empleado, e.apellido1, j.id_empleado id_jefe, j.apellido1 ape_jefe
from empleados e
left join empleados j on e.fk_jefe = j.id_empleado;

-- Listado de empleados con su jefe y el departamente al que pertenece
select e.id_empleado, e.apellido1, id_departamento, departamento, j.id_empleado id_jefe, j.apellido1 ape_jefe
from empleados e
left join empleados j on e.fk_jefe = j.id_empleado
left join departamentos on e.fk_departamento = id_departamento;

-- Listado de Jefes con la cantidad de gente a cargo
select j.id_empleado, j.nombre, j.apellido1, j.apellido2, count(e.id_empleado) cant_empleados
from empleados e
join empleados j on e.fk_jefe = j.id_empleado
group by j.id_empleado;

-- Listado de Jefes con la cantidad de gente a cargo y el departamento al que pertence el jefe
select j.id_empleado, j.nombre, j.apellido1, j.apellido2, count(e.id_empleado) cant_empleados, id_departamento, departamento
from empleados e
join empleados j on e.fk_jefe = j.id_empleado
left join departamentos on j.fk_departamento = id_departamento
group by j.id_empleado;

select * from empleados;


-- Listado de Jefes con su gente a cargo
select j.id_empleado id_jefe, j.nombre nombre_jefe, j.apellido1 apellido1_jefe, j.apellido2 apellido2_jefe, e.id_empleado, e.nombre, e.apellido1, e.apellido2
from empleados e
join empleados j on e.fk_jefe = j.id_empleado
order by j.id_empleado;

-- Listado de Jefes con su gente a cargo, incluyendo el departamento del jefe y el de cada uno de sus empleados
select 
	j.id_empleado id_jefe, j.nombre nombre_jefe, j.apellido1 apellido1_jefe, d_j.id_departamento, d_j.departamento,
	j.apellido2 apellido2_jefe, e.id_empleado, e.nombre, e.apellido1, e.apellido2, d_e.id_departamento, d_e.departamento
from empleados e
join empleados j on e.fk_jefe = j.id_empleado
left join departamentos d_e on e.fk_departamento = d_e.id_departamento
left join departamentos d_j on j.fk_departamento = d_j.id_departamento
order by j.id_empleado;




select 
	e.id_empleado, e.nombre, e.apellido1, 
	j.id_empleado id_jefe, j.nombre nombre_jefe, j.apellido1 ape_jefe,
	jj.id_empleado id_jefe_del_jefe, jj.nombre nombre_jefe_del_jefe, jj.apellido1 ape_jefe_del_jefe
from empleados e
left join empleados j on e.fk_jefe = j.id_empleado
left join empleados jj on j.fk_jefe = jj.id_empleado;