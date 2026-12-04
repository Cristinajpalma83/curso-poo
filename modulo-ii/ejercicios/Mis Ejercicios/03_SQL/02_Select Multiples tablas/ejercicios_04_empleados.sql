-- base de datos 04_empleados
-- 1 Devuelve un listado con los empleados y los datos de los departamentos donde trabaja cada uno.
Select id_empleado, nif, nombre, apellido1, apellido2, id_departamento, departamento, presupuesto, gastos 
from empleados join departamentos on fk_departamento = id_departamento;
-- 2 Devuelve un listado con los empleados y los datos de los departamentos donde trabaja cada uno. Ordena el resultado, en primer lugar por el nombre del departamento (en orden alfabético) y en segundo lugar por los apellidos y el nombre de los empleados.
Select id_empleado, nombre, apellido1, apellido2, departamento
from empleados join departamentos on fk_departamento = id_departamento
order by departamento, apellido1, apellido2, nombre;
-- 3 Devuelve un listado con el código y el nombre del departamento, solamente de aquellos departamentos que tienen empleados.
Select distinct id_departamento, departamento
from departamentos join empleados on id_departamento = fk_departamento
where fk_departamento is not null;
-- 4 Devuelve un listado con el código, el nombre del departamento y el valor del presupuesto actual del que dispone, solamente de aquellos departamentos que tienen empleados.
    -- El valor del presupuesto actual lo puede calcular restando al valor del presupuesto inicial (columna presupuesto) menos el valor de los gastos que ha generado (columna gastos).
    -- Verificar el resultado en el departamento I+D si es correcto.
Select distinct id_departamento, departamento, presupuesto - gastos presupuesto_actual
from departamentos join empleados on id_departamento = fk_departamento
where fk_departamento is not null;
-- 5 Devuelve el nombre del departamento donde trabaja el empleado que tiene el nif 38382980M.
Select id_departamento, departamento
from departamentos join empleados on id_departamento = fk_departamento
where nif = '38382980M';
-- 6 Devuelve el nombre del departamento donde trabaja el empleado Pepe Ruiz Santana.
Select id_departamento, departamento
from departamentos join empleados on id_departamento = fk_departamento
where nombre = 'Pepe' and apellido1 ='Ruiz' and apellido2 = 'Santana';

Select id_departamento, departamento
from departamentos join empleados on id_departamento = fk_departamento
where (nombre, apellido1, apellido2) = ('Pepe','Ruiz','Santana');
-- 7 Devuelve un listado con los datos de los empleados que trabajan en el departamento de I+D. Ordena el resultado alfabéticamente.
Select id_empleado, nif, nombre, apellido1, apellido2
from empleados join departamentos on fk_departamento = id_departamento
where departamento ='I+D'
order by apellido1, apellido2, nombre;
-- 8 Devuelve un listado con los datos de los empleados que trabajan en el departamento de Sistemas, Contabilidad o I+D. 
-- Ordena el resultado alfabéticamente.
Select id_empleado, nif, nombre, apellido1, apellido2, departamento
from empleados join departamentos on fk_departamento = id_departamento
where departamento  in ('Sistemas', 'Contabilidad', 'I+D')
order by apellido1, apellido2, nombre;
-- 9 Devuelve una lista con el nombre de los empleados que tienen los departamentos que no tienen un presupuesto entre 100000 y 200000 euros.
select nombre, apellido1, apellido2 
from empleados join departamentos on fk_departamento = id_departamento
where presupuesto not between 100000 and 200000;
-- 10 Devuelve un listado con el nombre de los departamentos donde existe algún empleado cuyo segundo apellido sea NULL. 
-- Tenga en cuenta que no debe mostrar nombres de departamentos que estén repetidos.
Select departamento
from departamentos join empleados on id_departamento = fk_departamento
where apellido2 is null;

-- ****Resuelva las siguientes consultas utilizando las cláusulas LEFT JOIN y RIGHT JOIN.***
-- ------------------------------------------------------------------------------------------------
-- 11 Devuelve un listado con todos los empleados junto con los datos de los departamentos donde trabajan. 
-- Este listado también debe incluir los empleados que no tienen ningún departamento asociado.
Select * from empleados
RIGHT join departamentos on fk_departamento = id_departamento;

-- 12 Devuelve un listado donde sólo aparezcan aquellos empleados que no tienen ningún departamento asociado.
Select * from empleados
where fk_departamento is null;

-- 13 Devuelve un listado donde sólo aparezcan aquellos departamentos que no tienen ningún empleado asociado.
Select departamento from departamentos 
LEFT join empleados on id_departamento = fk_departamento
where fk_departamento is null;

-- 14 Devuelve un listado con todos los empleados junto con los datos de los departamentos donde trabajan. 
-- El listado debe incluir los empleados que no tienen ningún departamento asociado y los departamentos que no tienen ningún empleado asociado. 
-- Ordene el listado alfabéticamente por el nombre del departamento.
Select * from empleados
left join departamentos on fk_departamento = id_departamento
union 
Select * from empleados
right join departamentos on fk_departamento = id_departamento
order by departamento;

-- 15 Devuelve un listado con los empleados que no tienen ningún departamento asociado y los departamentos que no tienen ningún empleado asociado. Ordene el listado alfabéticamente por el nombre del departamento.
Select id_empleado, nombre, apellido1, apellido2, departamento from empleados 
left join departamentos on fk_departamento = id_departamento
where fk_departamento is null
union
Select id_empleado, nombre, apellido1, apellido2, departamento from empleados 
right join departamentos on fk_departamento = id_departamento
where nombre is null;


Select id_empleado, nombre, apellido1, apellido2, null
from empleados
where fk_departamento is null
union
Select id_empleado, nombre, apellido1, apellido2, departamento 
from empleados right join departamentos on fk_departamento = id_departamento
where nombre is null;