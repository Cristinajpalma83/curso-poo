-- *** BBDD 03_tienda ***
-- *** Subconsultas (En la cláusula WHERE) ***

-- *** Con operadores básicos de comparación ***
-- Devuelve todos los productos del fabricante Lenovo. (Utilizando al menos una subconsulta).
Select producto from productos
where fk_fabricante in (select id_fabricante from fabricantes where fabricante = Upper('lenovo'));
-- Devuelve todos los datos de los productos que tienen el mismo precio que el producto más caro del fabricante Lenovo. 
	-- (Utilizando al menos una subconsulta).
Select * from productos
where precio in (
	select max(precio) from productos 
	join fabricantes on id_fabricante = fk_fabricante
	where fabricante = Upper('lenovo')
);
-- Lista el nombre del producto más caro del fabricante Lenovo.
Select producto from productos
where precio in (
	select max(precio) from productos 
	join fabricantes on id_fabricante = fk_fabricante
	where fabricante = fabricante = Upper('lenovo')		
);
-- Lista el nombre del producto más barato del fabricante Hewlett-Packard.
Select producto from productos
where precio in (
	select min(precio) from productos 
	join fabricantes on id_fabricante = fk_fabricante
	where fabricante = Upper('hewlett-packard')
);
-- Devuelve todos los productos de la base de datos que tienen un precio mayor o igual al producto más caro del fabricante Lenovo.
Select producto from productos 
where precio >= (
	select max(precio) from productos
	join fabricantes on id_fabricante = fk_fabricante
	where fabricante = upper('lenovo')
	);
-- Lista todos los productos del fabricante Asus que tienen un precio superior al precio medio de todos sus productos.
Select producto
from productos
join fabricantes on id_fabricante = fk_fabricante
where fabricante = upper('asus')
and precio > (select avg(precio) from productos);

-- *** Subconsultas con ALL y ANY ***
-- Devuelve el producto más caro que existe en la tabla producto sin hacer uso de MAX, ORDER BY ni LIMIT.
Select producto from productos
where precio >= all (select precio from productos);
-- Devuelve el producto más barato que existe en la tabla producto sin hacer uso de MIN, ORDER BY ni LIMIT.
	-- Por favor, no copiar y pegar del anterior. Volver a pensarlo y escribirlo completo!!!
Select producto from productos
where precio <= all (select precio from productos);
-- Devuelve los nombres de los fabricantes que tienen productos asociados. (Utilizando ALL o ANY).
Select fabricante from fabricantes
where id_fabricante = any (select distinct fk_fabricante from productos);
-- Devuelve los nombres de los fabricantes que no tienen productos asociados. (Utilizando ALL o ANY).
select fabricante from fabricantes 
where id_fabricante <> all (select fk_fabricante from productos);

-- *** Subconsultas con IN y NOT IN ***
-- Devuelve los nombres de los fabricantes que tienen productos asociados. (Utilizando IN o NOT IN).
select fabricante from fabricantes 
where id_fabricante in (select fk_fabricante from productos);
-- Devuelve los nombres de los fabricantes que no tienen productos asociados. (Utilizando IN o NOT IN).
select fabricante from fabricantes 
where id_fabricante not in (select fk_fabricante from productos);


-- *** Subconsultas con EXISTS y NOT EXISTS ***
-- Devuelve los nombres de los fabricantes que tienen productos asociados. (Utilizando EXISTS o NOT EXISTS).
Select fabricante from fabricantes f
where EXISTS (select * from productos where fk_fabricante = f.id_fabricante);
-- Devuelve los nombres de los fabricantes que no tienen productos asociados. (Utilizando EXISTS o NOT EXISTS).
Select fabricante from fabricantes f
where NOT EXISTS (select * from productos where fk_fabricante = f.id_fabricante);

-- *** Subconsultas correlacionadas ***
-- Lista el nombre de cada fabricante con el nombre y el precio de su producto más caro.
Select (
		Select fabricante from fabricantes f where f.id_fabricante = fk_fabricante
	) fabricante,
	producto, precio 
from productos;
-- Devuelve un listado de todos los productos que tienen un precio mayor o igual a la media de todos los productos de su mismo fabricante.
Select producto, precio
from productos p
where precio >= (
	Select avg(precio) precio_medio from productos 
	where p.fk_fabricante = fk_fabricante
	group by fk_fabricante
);
