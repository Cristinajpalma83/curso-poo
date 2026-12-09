-- Devuelve una lista con el nombre del producto, precio y nombre de fabricante de todos los productos de la base de datos.
Select producto, precio, fabricante
from productos join fabricantes on fk_fabricante = id_fabricante;
-- Devuelve una lista con el nombre del producto, precio y nombre de fabricante de todos los productos de la base de datos. 
-- Ordene el resultado por el nombre del fabricante, por orden alfabético.
select producto, precio, fabricante 
from productos JOIN fabricantes on fk_fabricante = id_fabricante
order by fabricante;
-- Devuelve una lista con el código del producto, nombre del producto, código del fabricante y nombre del fabricante, 
-- de todos los productos de la base de datos.
select id_producto, producto, id_fabricante, fabricante
from productos p JOIN fabricantes f ON p.fk_fabricante = f.id_fabricante;
-- Devuelve el nombre del producto, su precio y el nombre de su fabricante, del producto más barato.
select producto, precio, fabricante
from productos join fabricantes on fk_fabricante = id_fabricante
order by precio
limit 1;
-- Devuelve el nombre del producto, su precio y el nombre de su fabricante, del producto más caro.
select producto, precio, fabricante
from productos join fabricantes on fk_fabricante = id_fabricante
order by precio desc
limit 1;
-- Devuelve una lista de todos los productos del fabricante Lenovo.
select producto
from productos join fabricantes on fk_fabricante = id_fabricante
where fabricante = 'Lenovo';
-- Devuelve una lista de todos los productos del fabricante Crucial que tengan un precio mayor que 200€.
Select producto 
from productos join fabricantes on fk_fabricante = id_fabricante
where fabricante = 'Crucial' and precio > 200;
-- Devuelve un listado con todos los productos de los fabricantes Asus, Hewlett-Packard y Seagate. Sin utilizar el operador IN.
Select producto, fabricante 
from productos join fabricantes on fk_fabricante = id_fabricante
where fabricante = 'Asus' or fabricante = 'Hewlett-Packard' or fabricante = 'Seagate';
-- Devuelve un listado con todos los productos de los fabricantes Asus, Hewlett-Packard y Seagate. Utilizando el operador IN.
Select producto 
from productos join fabricantes on fk_fabricante = id_fabricante
where fabricante in ('Asus', 'Hewlett-Packard', 'Seagate');
-- Devuelve un listado con el nombre y el precio de todos los productos de los fabricantes cuyo nombre termine por la vocal e.
Select producto, fabricante 
from productos join fabricantes on fk_fabricante = id_fabricante
where fabricante like '%e';
-- Devuelve un listado con el nombre y el precio de todos los productos cuyo nombre de fabricante contenga el carácter w en su nombre.
Select producto, precio, fabricante
from productos join fabricantes on fk_fabricante = id_fabricante
where fabricante like '%w%';
-- Devuelve un listado con el nombre de producto, precio y nombre de fabricante, de todos los productos que tengan un precio mayor o igual a 180€. 
-- Ordene el resultado en primer lugar por el precio (en orden descendente) y en segundo lugar por el nombre (en orden ascendente)
Select producto, precio, fabricante
from productos join fabricantes on fk_fabricante = id_fabricante
where precio >= 180 
order by precio desc, producto asc;
-- Devuelve un listado con el código y el nombre de fabricante, solamente de aquellos fabricantes que tienen productos asociados en la base de datos.
Select distinct id_fabricante, fabricante
from fabricantes join productos on id_fabricante = fk_fabricante;
-- Devuelve un listado de todos los fabricantes que existen en la base de datos, junto con los productos que tiene cada uno de ellos. 
-- El listado deberá mostrar también aquellos fabricantes que no tienen productos asociados.
Select fabricante, producto 
from fabricantes left join productos on id_fabricante = fk_fabricante;
-- Devuelve un listado donde sólo aparezcan aquellos fabricantes que no tienen ningún producto asociado.
Select fabricante 
from fabricantes left join productos on id_fabricante = fk_fabricante
where fk_fabricante is null;
-- Calcula el número total de productos que hay en la tabla productos.
Select count(*) from productos;
-- Calcula el número total de fabricantes que hay en la tabla fabricante.
Select count(*) from fabricantes;
-- Calcula el número de valores distintos de código de fabricante que aparecen en la tabla productos.
Select count(distinct fk_fabricante) cant from productos;
-- Calcula la media del precio de todos los productos.
select round((max(precio) - min(precio))/count(*),2) from productos;
-- Calcula el precio más barato de todos los productos.
select min(precio) from productos;
-- Calcula el precio más caro de todos los productos.
select max(precio) from productos;
-- Lista el nombre y el precio del producto más barato.
select producto, precio from productos
where precio 
order by precio 
limit 1;
-- Lista el nombre y el precio del producto más caro.
select producto, precio from productos
where precio 
order by precio desc
limit 1;
-- Calcula la suma de los precios de todos los productos.
select sum(precio) from productos;
-- Calcula el número de productos que tiene el fabricante Asus.
select count(producto) productos_Asus
from productos join fabricantes on fk_fabricante = id_fabricante
where fabricante = 'Asus';
-- Calcula la media del precio de todos los productos del fabricante Asus.
select (max(precio) - min(precio))/count(producto) media_precio
from productos join fabricantes on fk_fabricante = id_fabricante
where fabricante = 'Asus';
-- Calcula el precio más barato de todos los productos del fabricante Asus.
select min(precio)
from productos join fabricantes on fk_fabricante = id_fabricante
where fabricante = 'Asus';
-- Calcula el precio más caro de todos los productos del fabricante Asus.
select MAX(precio)
from productos join fabricantes on fk_fabricante = id_fabricante
where fabricante = 'Asus';
-- Calcula la suma de todos los productos del fabricante Asus.
select sum(precio)
from productos join fabricantes on fk_fabricante = id_fabricante
where fabricante = 'Asus';
-- Muestra el precio máximo, precio mínimo, precio medio y el número total de productos que tiene el fabricante Crucial.
select fabricante, max(precio) precio_maximo, min(precio) precio_minimo, avg(precio) precio_medio, count(producto)
from productos join fabricantes on fk_fabricante = id_fabricante
where fabricante='Crucial';
-- Muestra el número total de productos que tiene cada uno de los fabricantes. 
select count(id_producto), fabricante
from productos p
join fabricantes f on p.fk_fabricante = f.id_fabricante
group by fabricante;
-- El listado también debe incluir los fabricantes que no tienen ningún producto. 
select count(id_producto), fabricante
from productos p
right join fabricantes f on p.fk_fabricante = f.id_fabricante
group by fabricante;
-- El resultado mostrará dos columnas, una con el nombre del fabricante y otra con el número de productos que tiene. 
select fabricante, count(producto) numero_productos
from productos p
join fabricantes f on f.id_fabricante = p.fk_fabricante
group by fabricante; 
-- Ordene el resultado descendentemente por el número de productos.
select fabricante, count(producto) numero_productos
from productos p
join fabricantes f on f.id_fabricante = p.fk_fabricante
group by fabricante
order by numero_productos DESC; 
-- Muestra el precio máximo, precio mínimo y precio medio de los productos de cada uno de los fabricantes. 
-- El resultado mostrará el nombre del fabricante junto con los datos que se solicitan.
Select max(precio) precio_maximo, min(precio) precio_minimo, avg(precio) precio_medio, fabricante
from productos p
join fabricantes f on p.fk_fabricante = f.id_fabricante
group by fabricante;
-- Muestra el precio máximo, precio mínimo, precio medio y el número total de productos de los fabricantes que tienen un precio medio superior a 200€. 
-- No es necesario mostrar el nombre del fabricante, con el código del fabricante es suficiente.
Select id_fabricante, max(precio) precio_maximo, min(precio) precio_minimo, avg(precio) precio_medio, count(id_producto) numero_total
from productos p
join fabricantes f on p.fk_fabricante = f.id_fabricante
group by id_fabricante
having precio_medio > 200;
-- Muestra el nombre de cada fabricante, junto con el precio máximo, precio mínimo, precio medio 
-- y el número total de productos de los fabricantes que tienen un precio medio superior a 200€. 
-- Es necesario mostrar el nombre del fabricante.
Select fabricante, max(precio) precio_maximo, min(precio) precio_minimo, avg(precio) precio_medio, count(id_producto) numero_total
from productos p
join fabricantes f on p.fk_fabricante = f.id_fabricante
group by fabricante
having precio_medio > 200;
-- Calcula el número de productos que tienen un precio mayor o igual a 180€.
Select count(id_producto) numero_productos from productos where precio >= 180;
-- Calcula el número de productos que tiene cada fabricante con un precio mayor o igual a 180€.
Select fabricante, count(id_producto) numero_productos
from productos p
join fabricantes f on f.id_fabricante = p.fk_fabricante
where precio >= 180
group by fabricante; 
-- Lista el precio medio los productos de cada fabricante, mostrando solamente el código del fabricante.
Select fk_fabricante, avg(precio) precio_medio from productos
group by fk_fabricante;
-- Lista el precio medio los productos de cada fabricante, mostrando solamente el nombre del fabricante.
Select fabricante, avg(precio) precio_medio from productos
join fabricantes on id_fabricante = fk_fabricante
group by fabricante;
-- Lista los nombres de los fabricantes cuyos productos tienen un precio medio mayor o igual a 150€.
Select fabricante, avg(precio) precio_medio
from productos join fabricantes on id_fabricante = fk_fabricante
group by fabricante
having precio_medio >= 150;
-- Devuelve un listado con los nombres de los fabricantes que tienen 2 o más productos.
Select fabricante, count(id_producto) total_productos
from productos join fabricantes on id_fabricante = fk_fabricante
group by fabricante
having total_productos > 1;
-- Devuelve un listado con los nombres de los fabricantes y el número de productos que tiene cada uno con un precio superior o igual a 220 €. 
-- No es necesario mostrar el nombre de los fabricantes que no tienen productos que cumplan la condición.
Select fabricante, count(id_producto)
from productos join fabricantes on id_fabricante = fk_fabricante
where precio >= 220
group by fabricante;
