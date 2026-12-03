-- BBDD 03_tienda
-- Lista el nombre de todos los productos que hay en la tabla producto.
Select producto from productos;
-- Lista los nombres y los precios de todos los productos de la tabla producto.
Select producto, precio from productos;
-- Lista todas las columnas de la tabla producto.
Select id_producto, producto, precio, fk_fabricante from productos;
-- Lista el nombre de los productos, el precio en euros y el precio en dólares estadounidenses (USD).
Select producto, precio as precio_euros, round(precio * 1.0838, 2) AS precio_USD from productos;
-- Lista el nombre de los productos, el precio en euros y el precio en dólares estadounidenses (USD). Utiliza los siguientes alias para las columnas: nombre de producto, euros, dólares.
Select producto 'nombre de producto', precio euros, round(precio * 1.0838, 2) dólares from productos;
-- Lista los nombres y los precios de todos los productos de la tabla producto, convirtiendo los nombres a mayúscula.
Select UPPER(producto) PRODUCTO, precio from productos;
-- Lista los nombres y los precios de todos los productos de la tabla producto, convirtiendo los nombres a minúscula.
Select lower(producto) producto, precio from productos;
-- Lista el nombre de todos los fabricantes en una columna, y en otra columna obtenga en mayúsculas los dos primeros caracteres del nombre del fabricante.
Select fabricante, UPPER(LEFT(fabricante, 2)) from fabricantes;
-- Lista los nombres y los precios de todos los productos de la tabla producto, redondeando el valor del precio.
Select producto, round(precio) from productos;
-- Lista los nombres y los precios de todos los productos de la tabla producto, truncando el valor del precio para mostrarlo sin ninguna cifra decimal.
Select producto, truncate(precio, 0) from productos;
-- Lista el código de los fabricantes que tienen productos en la tabla producto.
Select fk_fabricante from productos;
-- Lista el código de los fabricantes que tienen productos en la tabla producto, eliminando los códigos que aparecen repetidos.
Select distinct fk_fabricante from productos;
-- Lista los nombres de los fabricantes ordenados de forma ascendente.
Select producto from productos order by producto;
-- Lista los nombres de los fabricantes ordenados de forma descendente.
Select producto from productos order by producto desc;
-- Lista los nombres de los productos ordenados en primer lugar por el nombre de forma ascendente y en segundo lugar por el precio de forma descendente.
Select producto, precio from productos order by producto asc, precio desc;
-- Devuelve una lista con las 5 primeras filas de la tabla fabricante.
Select id_fabricante, fabricante from fabricantes limit 5;
-- Devuelve una lista con 2 filas a partir de la cuarta fila de la tabla fabricante. La cuarta fila también se debe incluir en la respuesta.
Select id_fabricante, fabricante from fabricantes limit 2 offset 3;
-- Lista el nombre y el precio del producto más barato. (Utilice solamente las cláusulas ORDER BY y LIMIT)
Select producto, precio from productos order by precio limit 5;
-- Lista el nombre y el precio del producto más caro. (Utilice solamente las cláusulas ORDER BY y LIMIT)
Select producto, precio from productos order by precio desc limit 1;
-- Lista el nombre de todos los productos del fabricante cuyo código de fabricante es igual a 2.
Select producto, fk_fabricante from productos where fk_fabricante = 2;
-- Lista el nombre de los productos que tienen un precio menor o igual a 120€.
Select producto, precio from productos where precio <= 120;
-- Lista el nombre de los productos que tienen un precio mayor o igual a 400€.
Select producto, precio from productos where precio >= 400;
-- Lista el nombre de los productos que no tienen un precio mayor o igual a 400€.
Select producto, precio from productos where precio < 400;
-- Lista todos los productos que tengan un precio entre 80€ y 300€. Sin utilizar el operador BETWEEN.
Select producto, precio from productos where precio >= 80 and precio <= 300;
-- Lista todos los productos que tengan un precio entre 60€ y 200€. Utilizando el operador BETWEEN.
Select producto, precio from productos where precio between 60 and 200;
-- Lista todos los productos que tengan un precio mayor que 200€ y que el código de fabricante sea igual a 6.
Select producto, precio, fk_fabricante from productos where precio > 200 and fk_fabricante = 6;
-- Lista todos los productos donde el código de fabricante sea 1, 3 o 5. Sin utilizar el operador IN.
Select producto, fk_fabricante from productos where fk_fabricante = 1 or fk_fabricante = 3 or fk_fabricante= 5;
-- Lista todos los productos donde el código de fabricante sea 1, 3 o 5. Utilizando el operador IN.
Select producto, fk_fabricante from productos where fk_fabricante in (1,3,5);
-- Lista el nombre y el precio de los productos en céntimos (Habrá que multiplicar por 100 el valor del precio). Cree un alias para la columna que contiene el precio que se llame céntimos.
Select producto, precio*100 centimos from productos; 
-- Lista los nombres de los fabricantes cuyo nombre empiece por la letra S.
Select fabricante from fabricantes where fabricante like 'S%';
-- Lista los nombres de los fabricantes cuyo nombre termine por la vocal e.
Select fabricante from fabricantes where fabricante like '%e';
-- Lista los nombres de los fabricantes cuyo nombre contenga el carácter w.
Select fabricante from fabricantes where fabricante like '%w%';
-- Lista los nombres de los fabricantes cuyo nombre sea de 4 caracteres.
Select fabricante from fabricantes where  CHAR_LENGTH(fabricante) = 4;
-- Devuelve una lista con el nombre de todos los productos que contienen la cadena Portátil en el nombre.
Select producto from productos where producto like '%Portátil%';
-- Devuelve una lista con el nombre de todos los productos que contienen la cadena Monitor en el nombre y tienen un precio inferior a 215 €.
Select producto, precio from productos where producto like '%Monitor%' and precio < 215;
-- Lista el nombre y el precio de todos los productos que tengan un precio mayor o igual a 180€. Ordene el resultado en primer lugar por el precio (en orden descendente) y en segundo lugar por el nombre (en orden ascendente).
Select producto, precio from productos where precio >= 180 order by precio desc, producto;