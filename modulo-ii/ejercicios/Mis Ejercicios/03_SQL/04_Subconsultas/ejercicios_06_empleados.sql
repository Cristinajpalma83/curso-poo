-- Listado de empleados con su jefe
Select e.id_empleado, e.nombre, e.apellido1, e.apellido2, 
	j.id_empleado id_jefe, j.nombre nombre_jefe, j.apellido1 apellido1_jefe, j.apellido2 apellido2_jefe
from empleados e
left join empleados j on e.fk_jefe = j.id_empleado;

-- Listado de empleados con su jefe y el departamente al que pertenece
Select e.id_empleado, e.nombre, e.apellido1, e.apellido2, 
	j.id_empleado id_jefe, j.nombre nombre_jefe, j.apellido1 apellido1_jefe, j.apellido2 apellido2_jefe,
	d.departamento departamento_jefe 
from empleados e
left join empleados j on e.fk_jefe = j.id_empleado
join departamentos d on j.fk_departamento = d.id_departamento;

-- Listado de Jefes con la cantidad de gente a cargo
Select j.id_empleado id_jefe, j.nombre nombre_jefe, j.apellido1 apellido1_jefe, j.apellido2 apellido2_jefe, 
	count(e.fk_jefe) gente_a_cargo
from empleados e
join empleados j on e.fk_jefe = j.id_empleado
group by e.fk_jefe;

-- Listado de Jefes con la cantidad de gente a cargo y el departamento al que pertence el jefe
Select j.id_empleado id_jefe, j.nombre nombre_jefe, j.apellido1 apellido1_jefe, j.apellido2 apellido2_jefe,
	count(e.fk_jefe) gente_a_cargo, d.departamento
from empleados e
join empleados j on e.fk_jefe = j.id_empleado
left join departamentos d on d.id_departamento = j.fk_departamento
group by e.fk_jefe;

-- Listado de Jefes con su gente a cargo
Select (j.id_empleado) id_jefe, concat(j.nombre,' ', j.apellido1, ' ', COALESCE(j.apellido2, '')) jefe , 
e.id_empleado, concat(e.nombre,' ', e.apellido1, ' ', COALESCE(e.apellido2, '')) empleado
from empleados e
join empleados j on e.fk_jefe = j.id_empleado
 order by j.id_empleado, e.id_empleado;

-- Listado de Jefes con su gente a cargo, incluyendo el departamento del jefe y el de cada uno de sus empleados
Select (j.id_empleado) id_jefe, concat(j.nombre,' ', j.apellido1, ' ', COALESCE(j.apellido2, '')) jefe, d.departamento , 
e.id_empleado, concat(e.nombre,' ', e.apellido1, ' ', COALESCE(e.apellido2, '')) empleado, de.departamento
from empleados e
join empleados j on e.fk_jefe = j.id_empleado
left join departamentos d on d.id_departamento = j.fk_departamento
left join departamentos de on de.id_departamento = e.fk_departamento
 order by j.id_empleado, e.id_empleado;