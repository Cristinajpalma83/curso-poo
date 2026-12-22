-- *** BBDD 04_empleados ***
-- Utilizar subconsultas para la resolución

-- Devuelve un listado con todos los empleados que tiene el departamento de Sistemas. (Sin utilizar INNER JOIN).
Select nombre, apellido1, apellido2 from empleados
where fk_departamento in (select id_departamento from departamentos where departamento = upper('sistemas'));
-- Devuelve el/los nombre/s del departamento con mayor presupuesto y la cantidad que tiene asignada.
Select departamento, presupuesto 
from departamentos
where presupuesto in (select max(presupuesto) from departamentos);
-- Devuelve el/los nombre/s del departamento con menor presupuesto y la cantidad que tiene asignada.
Select departamento, presupuesto 
from departamentos
where presupuesto in (select min(presupuesto) from departamentos);

-- *** Subconsultas con ALL y ANY ***
-- Devuelve el/los nombre/s del departamento con mayor presupuesto y la cantidad que tiene asignada. Sin hacer uso de MAX
Select departamento, presupuesto from departamentos 
where presupuesto >= All (select presupuesto from departamentos);
-- Devuelve el/los nombre/s del departamento con menor presupuesto y la cantidad que tiene asignada. Sin hacer uso de MIN
Select departamento, presupuesto from departamentos 
where presupuesto <= All (select presupuesto from departamentos);
-- Devuelve los nombres de los departamentos que tienen empleados asociados. (Utilizando ALL o ANY).
Select departamento from departamentos
where id_departamento = any (select fk_departamento from empleados);
-- Devuelve los nombres de los departamentos que no tienen empleados asociados. (Utilizando ALL o ANY).
Select departamento from departamentos
where id_departamento <> all (select distinct fk_departamento from empleados where fk_departamento is not null);

-- *** Subconsultas con IN y NOT IN ***
-- Devuelve los nombres de los departamentos que tienen empleados asociados. (Utilizando IN o NOT IN).
Select departamento from departamentos
where id_departamento in (select distinct fk_departamento from empleados);
-- Devuelve los nombres de los departamentos que no tienen empleados asociados. (Utilizando IN o NOT IN).
Select departamento from departamentos
where id_departamento not in (select distinct fk_departamento from empleados where fk_departamento is not null);

-- *** Subconsultas con EXISTS y NOT EXISTS ***
-- Devuelve los nombres de los departamentos que tienen empleados asociados. (Utilizando EXISTS o NOT EXISTS).
Select departamento from departamentos d
where EXISTS (select * from empleados where fk_departamento = d.id_departamento);
-- Devuelve los nombres de los departamentos que no tienen empleados asociados. (Utilizando EXISTS o NOT EXISTS).
Select departamento from departamentos d 
where NOT EXISTS (Select * from empleados where fk_departamento = d.id_departamento);