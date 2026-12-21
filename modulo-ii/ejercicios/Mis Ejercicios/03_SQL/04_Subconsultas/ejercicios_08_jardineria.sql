-- *** BBDD 08_jardineria ***

-- 1 Devuelve el nombre de los clientes que no hayan hecho pagos 
    -- y el nombre de sus representantes junto con la ciudad de la oficina a la que pertenece el representante.
Select id_cliente, nombre_cliente, e.nombre nom_empleado, e.apellido1 apell1_empleado, e.apellido2 apell2_empleado, o.ciudad -- , p.id_transaccion
from clientes
join empleados e on e.id_empleado = fk_empleado_rep_ventas
join oficinas o on o.id_oficina = e.fk_oficina
left join pagos p on p.fk_cliente = id_cliente
where p.id_transaccion is null;
-- 2 Devuelve un listado que muestre los clientes que no han realizado ningún pago y los que no han realizado ningún pedido.
Select distinct c.id_cliente, c.nombre_cliente -- , p.id_transaccion, pe.id_pedido
from clientes c
left join pagos p on p.fk_cliente = c.id_cliente
left join pedidos pe on pe.fk_cliente = c.id_cliente
where p.id_transaccion is null and pe.id_pedido is null;
-- 3 Devuelve un listado que muestre solamente los clientes que sí han realizado algún pago.
Select distinct c.id_cliente, c.nombre_cliente -- , p.id_transaccion
from clientes c
join pagos p on p.fk_cliente = c.id_cliente;
-- 4 Calcula el número de clientes que tiene la empresa.
select count(id_cliente) from clientes;
-- 5 Devuelve el nombre del producto que tenga el precio de venta más caro.
Select nombre from productos 
where precio_venta = (Select max(precio_venta) from productos);
-- 6 Devuelve un listado indicando todas las ciudades donde hay oficinas y el número de empleados que tiene.
Select count(id_empleado) cant_empleados, o.ciudad 
from oficinas o
join empleados on fk_oficina = o.id_oficina
group by ciudad;
-- 7 Devuelve un listado con el código de pedido, código de cliente, fecha esperada 
    -- y fecha de entrega de los pedidos que no han sido entregados a tiempo.
Select id_pedido, fk_cliente, fecha_esperada, fecha_entrega 
from pedidos
where datediff(fecha_esperada, fecha_entrega) < 0
or (fecha_entrega is null and datediff(fecha_esperada, curdate()) < 0);
-- 8 Devuelve un listado de los productos que nunca han aparecido en un pedido.
Select id_producto, codigo_internacional_producto, nombre
from productos
where id_producto not in (select fk_producto from detalles_pedido);
-- 9 Calcula el número de clientes que no tiene asignado representante de ventas.
Select count(*) from clientes where fk_empleado_rep_ventas is null;
-- 10 Devuelve un listado con el nombre, apellidos y puesto de aquellos empleados que no sean representantes de ventas.
Select nombre, apellido1, apellido2, puesto from empleados
where id_empleado not in (select distinct fk_empleado_rep_ventas from clientes);
-- 11 Devuelve un listado con todos los clientes que sean de la ciudad de Madrid 
-- y cuyo representante de ventas tenga el código de empleado 11 o 30.
Select id_cliente, nombre_cliente from clientes where ciudad ='Madrid' and fk_empleado_rep_ventas in (11,30);
-- 12 Devuelve el nombre del puesto, nombre, apellidos y email del jefe de la empresa.
    -- select distinct puesto, count(id_empleado) from empleados group by puesto;
Select nombre, apellido1, apellido2, email, puesto from empleados where fk_jefe is null;
-- 13 Devuelve un listado con los clientes que han realizado algún pedido pero no han realizado ningún pago, utilizando una subconsulta
Select distinct nombre_cliente from clientes
join pedidos pe on pe.fk_cliente = id_cliente
where id_cliente not in (select distinct fk_cliente from pagos);
-- 14 Devuelve un listado con todos los pagos que se realizaron en el año 2008 mediante Paypal. 
-- Ordene el resultado de mayor a menor.
Select id_transaccion from pagos where forma_pago = 'Paypal' order by id_transaccion desc;
-- 15 Devuelve el nombre, apellidos, puesto y teléfono de la oficina de aquellos empleados 
    -- que no sean representante de ventas de ningún cliente, utilizando una subconsulta
Select nombre, apellido1, apellido2, puesto, o.telefono
from empleados e
join oficinas o on o.id_oficina = e.fk_oficina
where e.id_empleado not in (select distinct fk_empleado_rep_ventas from clientes);
-- 16 Muestra el nombre de los clientes que hayan realizado pagos junto con el nombre de sus representantes de ventas.
Select c.nombre_cliente, e.nombre nombre_representante_ventas, e.apellido1, e.apellido2
from clientes c
join empleados e on e.id_empleado = c.fk_empleado_rep_ventas
where c.id_cliente = any ( select distinct fk_cliente from pagos);
-- 17 Devuelve el nombre del producto del que se han vendido más unidades. 
    -- (Tenga en cuenta que tendrá que calcular cuál es el número total de unidades que se han vendido de cada producto 
    -- a partir de los datos de la tabla detalle_pedido)
Select p.nombre, sum(dp.cantidad) total_vendidos
from productos p
join detalles_pedido dp on dp.fk_producto = p.id_producto
group by dp.fk_producto
having total_vendidos = (
    Select sum(cantidad)
    from detalles_pedido
    group by fk_producto
    order by sum(cantidad) DESC
    limit 1 );

Select p.nombre, 
    (select sum(cantidad) from detalles_pedido where fk_producto = p.id_producto) total_vendidos
from productos p
group by p.id_producto
having total_vendidos = (
    Select sum(cantidad)
    from detalles_pedido
    group by fk_producto
    order by sum(cantidad) DESC
    limit 1 );

-- 18 Devuelve un listado que muestre los empleados que no tienen una oficina asociada y los que no tienen un cliente asociado.
Select e.nombre, e.apellido1, e.apellido2, e.fk_oficina
from empleados e 
where fk_oficina != ALL (select id_oficina from oficinas) and
    id_empleado not in (select distinct fk_empleado_rep_ventas from clientes);

-- 20 ¿Cuántos clientes existen con domicilio en la ciudad de Madrid?
Select count(id_cliente) numero_clientes
from clientes
where ciudad ='Madrid';
-- 21 Devuelve un listado con el código de oficina y la ciudad donde hay oficinas.
Select id_oficina, ciudad from oficinas order by ciudad;
-- 22 Devuelve un listado con los datos de los empleados que no tienen clientes asociados y el nombre de su jefe asociado.
Select e.*, jefes.* 
from empleados e 
left join (select id_empleado id_jefe, nombre, apellido1, apellido2 from empleados) jefes on jefes.id_jefe = e.fk_jefe
where e.id_empleado not in (select distinct fk_empleado_rep_ventas from clientes);
-- 23 Devuelve el producto que más unidades tiene en stock.
Select id_producto, nombre, cantidad_en_stock
from productos
where cantidad_en_stock = (select max(cantidad_en_stock) from productos);
-- 24 Muestra el nombre de los clientes que no hayan realizado pagos junto con el nombre de sus representantes de ventas.
Select c.nombre_cliente, e.nombre nombre_representante_ventas, e.apellido1, e.apellido2
from clientes c
join empleados e on e.id_empleado = c.fk_empleado_rep_ventas
where c.id_cliente != ALL ( select distinct fk_cliente from pagos);
-- 25 Devuelve un listado con la ciudad y el teléfono de las oficinas de España.
Select ciudad, telefono from oficinas where pais ='España';
-- 26 La facturación que ha tenido la empresa en toda la historia, indicando la base imponible, el IVA y el total facturado. 
    -- La base imponible se calcula sumando el coste del producto por el número de unidades vendidas de la tabla detalle_pedido. 
    -- El IVA es el 21 % de la base imponible, y el total la suma de los dos campos anteriores.
Select sum(unidades_por_coste_producto) base_imponible, sum(iva) iva , sum(total) total_facturado
from (
    Select (sum(cantidad) * precio_unidad) unidades_por_coste_producto,
    (sum(cantidad) * precio_unidad)*0.21 iva,
    (sum(cantidad) * precio_unidad) + (sum(cantidad) * precio_unidad)*0.21 total 
    from detalles_pedido
    group by precio_unidad
) tabla_facturacion;
-- 27 Devuelve un listado con el nombre, apellidos y email de los empleados cuyo jefe tiene un código de jefe igual a 7.
Select nombre, apellido1, apellido2, email
from empleados where fk_jefe = 7;
-- 28 Lista la dirección de las oficinas que tengan clientes en Fuenlabrada.
Select linea_direccion1, linea_direccion2
from oficinas 
where id_oficina in (
    Select fk_oficina from empleados
    where id_empleado = ANY (
        Select distinct fk_empleado_rep_ventas from clientes
    where ciudad = 'Fuenlabrada'
    )
);

Select distinct o.linea_direccion1, o.linea_direccion2
from oficinas o
join empleados e on e.fk_oficina = o.id_oficina
join clientes c on c.fk_empleado_rep_ventas = e.id_empleado
where c.ciudad = 'Fuenlabrada';
-- 29 Devuelve un listado de todos los pedidos que fueron rechazados en 2009.
Select id_pedido -- , fecha_pedido 
from pedidos
where estado ='Rechazado'
and fecha_pedido BETWEEN '2009-01-01' AND '2009-12-31';
-- 30 Devuelve un listado con todas las formas de pago que aparecen en la tabla pago. 
    -- Tenga en cuenta que no deben aparecer formas de pago repetidas.
Select distinct forma_pago from pagos;
-- 31 Devuelve un listado que muestre solamente los clientes que no han realizado ningún pago.
Select nombre_cliente
from clientes
where id_cliente != ALL (Select distinct fk_cliente from pagos);
-- 32 Devuelve un listado con los clientes que han realizado algún pedido pero no han realizado ningún pago.
select distinct nombre_cliente
from clientes
join pedidos on fk_cliente = id_cliente
where id_cliente not in (Select distinct fk_cliente from pagos);
-- 33 Calcula la suma de la cantidad total de todos los productos que aparecen en cada uno de los pedidos.
Select fk_pedido, sum(cantidad) total_productos
from detalles_pedido
group by fk_pedido;
-- 34 Devuelve un listado de las diferentes gamas de producto que ha comprado cada cliente.
Select distinct gama, pe.fk_cliente
from gamas_productos
join productos p on p.fk_gama = id_gama
join detalles_pedido dp on dp.fk_producto = p.id_producto
join pedidos pe on pe.id_pedido = dp.fk_pedido
order by fk_cliente;
-- 35 Devuelve un listado que muestre solamente los empleados que no tienen un cliente asociado.
Select id_empleado, nombre, apellido1, apellido2 
from empleados
where id_empleado != ALL (select distinct fk_empleado_rep_ventas from clientes);
-- 36 Devuelve un listado con los distintos estados por los que puede pasar un pedido.
Select distinct estado from pedidos;
-- 37 Devuelve un listado con todos los productos que pertenecen a la gama Ornamentales y que tienen más de 100 unidades en stock. 
    -- El listado deberá estar ordenado por su precio de venta, mostrando en primer lugar los de mayor precio.
Select id_producto, codigo_internacional_producto, nombre
from productos
where fk_gama = (select id_gama from gamas_productos where gama ='Ornamentales');
-- 38 Calcula el precio de venta del producto más caro y más barato en una misma consulta.
Select max(precio_venta) max_precio, min(precio_venta) min_precio
from productos;

Select id_producto, precio_venta
from productos
where precio_venta = (Select max(precio_venta) from productos)
or precio_venta = (Select min(precio_venta) from productos);
-- 39 Devuelve el nombre de los clientes y el nombre de sus representantes junto con la ciudad de la oficina a la que pertenece el representante.
select c.nombre_cliente, e.id_empleado, e.nombre, e.apellido1, e.apellido2, o.ciudad
from clientes c 
join empleados e on e.id_empleado = c.fk_empleado_rep_ventas
join oficinas o on o.id_oficina = e.fk_oficina;
-- 40 Devuelve el nombre de los representantes de ventas y el número de clientes al que atiende cada uno.
select nombre, apellido1, apellido2, count(id_cliente) numero_clientes
from empleados
join clientes on fk_empleado_rep_ventas = id_empleado
group by id_empleado;
-- 41 Devuelve el nombre del cliente, el nombre y primer apellido de su representante de ventas 
    -- y el número de teléfono de la oficina del representante de ventas, de aquellos clientes que no hayan realizado ningún pago.
Select nombre_cliente, e.nombre, e.apellido1, e.apellido2, o.telefono
from clientes
join empleados e on e.id_empleado = fk_empleado_rep_ventas
join oficinas o on o.id_oficina = e.fk_oficina
where id_cliente != ALL (select distinct fk_cliente from pagos)
order by nombre_cliente;
-- 42 Devuelve el nombre de los clientes que hayan hecho pedidos en 2008 ordenados alfabéticamente de menor a mayor.
Select distinct nombre_cliente 
from clientes
join pedidos on fk_cliente = id_cliente
where fecha_pedido between '2008-01-01' AND '2008-12-31'
order by nombre_cliente;
-- 43 Devuelve el nombre, los apellidos y el email de los empleados que están a cargo de Alberto Soria.
Select nombre, apellido1, apellido2, email
from empleados 
where fk_jefe = (select id_empleado from empleados where nombre ='Alberto' and apellido1 = 'Soria');
-- 44 Devuelve un listado de los productos que han aparecido en un pedido alguna vez.
Select distinct id_producto, codigo_internacional_producto, nombre 
from productos
join detalles_pedido on fk_producto = id_producto;
-- 45 Devuelve el nombre de los clientes que han hecho pagos 
    -- y el nombre de sus representantes junto con la ciudad de la oficina a la que pertenece el representante.
Select distinct nombre_cliente, e.nombre nombre_representante, e.apellido1, e.apellido2, o.ciudad
from clientes
join pagos on fk_cliente = id_cliente
join empleados e on fk_empleado_rep_ventas = id_empleado
join oficinas o on o.id_oficina = e.fk_oficina;
-- 46 Devuelve un listado de los 20 productos más vendidos y el número total de unidades que se han vendido de cada uno. 
    -- El listado deberá estar ordenado por el número total de unidades vendidas.
Select id_producto, nombre, sum(cantidad) cant
from productos
join detalles_pedido on id_producto = fk_producto
group by id_producto
having cant in (
    Select * from (
        Select distinct sum(cantidad) cant
        from detalles_pedido
        group by fk_producto
        order by cant desc
        limit 20
    ) cantidades
)
order by cant desc;

Select id_producto, nombre, ranking, cant 
from (
    select fk_producto, sum(cantidad) cant, dense_rank() over (order by sum(cantidad) desc) ranking
    from detalles_pedido
    group by fk_producto
) ranking
join productos on fk_producto = id_producto
where ranking < 20;
-- 47 Devuelve el listado de clientes donde aparezca el nombre del cliente, 
    -- el nombre y primer apellido de su representante de ventas y la ciudad donde está su oficina.
Select c.nombre_cliente, e.nombre nombre_representante, e.apellido1, e.apellido2, o.ciudad
from clientes c 
join empleados e on e.id_empleado = fk_empleado_rep_ventas
join oficinas o on o.id_oficina = e.fk_oficina;
-- 48 Devuelve un listado con el código de cliente de aquellos clientes que realizaron algún pago en 2008. 
 -- Tenga en cuenta que deberá eliminar aquellos códigos de cliente que aparezcan repetidos. 
    -- Resuelva la consulta: 
    -- 1.- Utilizando la función YEAR de MySQL., 
    Select distinct fk_cliente from pagos where year(fecha_pago) = 2008;
    -- 2.- Utilizando la función DATE_FORMAT de MySQL., 
    Select distinct fk_cliente from pagos where DATE_FORMAT(fecha_pago, '%Y') = 2008;
    -- 3.- Sin utilizar ninguna de las funciones anteriores.
    Select distinct fk_cliente from pagos where fecha_pago BETWEEN '2008-01-01' AND '2008-12-31';

-- 49 Obtén un listado con el nombre de cada cliente y el nombre y apellido de su representante de ventas.
Select c.nombre_cliente, e.nombre nombre_representante, e.apellido1, e.apellido2
from clientes c 
join empleados e on e.id_empleado = fk_empleado_rep_ventas;
-- 50 Calcula la fecha del primer y último pago realizado por cada uno de los clientes. 
    -- El listado deberá mostrar el nombre y los apellidos de cada cliente.
Select nombre_cliente, min(fecha_pago) primer_pago, max(fecha_pago) ultimo_pago
from clientes
join pagos on fk_cliente = id_cliente
group by id_cliente;
-- 51 Los clientes cuyo límite de crédito sea mayor que los pagos que haya realizado. (Sin utilizar INNER JOIN).
Select nombre_cliente, limite_credito, 
    (Select sum(total) from pagos where fk_cliente = c.id_cliente group by fk_cliente) pagos
from clientes c
having limite_credito > pagos;
-- 52 Devuelve un listado con el nombre de los empleados junto con el nombre de sus jefes.
Select e.nombre, e.apellido1, e.apellido2, e.fk_jefe, jefes.nombre, jefes.apellido1, jefes.apellido2
from empleados e
join (
    select id_empleado, nombre, apellido1, apellido2
    from empleados
) jefes  on jefes.id_empleado = e.fk_jefe;
-- 53 ¿Cuántos pedidos hay en cada estado? Ordena el resultado de forma descendente por el número de pedidos.
Select count(id_pedido) cant, estado
from pedidos
group by estado;
-- 54 Devuelve las oficinas donde no trabajan ninguno de los empleados 
    -- que hayan sido los representantes de ventas de algún cliente que haya realizado la compra de algún producto de la gama Frutales.
Select id_oficina, oficina
from oficinas
where id_oficina <> ALL (
    Select distinct fk_oficina from empleados
    join clientes on fk_empleado_rep_ventas = id_empleado
    join pedidos on fk_cliente = id_cliente
    join detalles_pedido on fk_pedido = id_pedido
    join productos on id_producto = fk_producto
    join gamas_productos on id_gama = fk_gama
    where gama ='Frutales' 
    );
-- 55 Devuelve un listado con el nombre de los todos los clientes españoles.
Select nombre_cliente -- , pais 
from clientes where pais ='Spain';
-- 56 Devuelve un listado que muestre solamente los empleados que no tienen un cliente asociado 
    -- junto con los datos de la oficina donde trabajan.
Select nombre, apellido1, apellido2, o.*
from empleados e
join oficinas o on o.id_oficina = e.fk_oficina
where id_empleado not in (Select distinct fk_empleado_rep_ventas from clientes);
-- 57 Devuelve el producto que menos unidades tiene en stock.
Select id_producto, cantidad_en_stock
from productos
where cantidad_en_stock = (Select min(cantidad_en_stock) from productos);
-- 58 Calcula cuántos clientes tiene cada una de las ciudades que empiezan por M
Select count(id_cliente), ciudad
from clientes
where ciudad like 'M%'
group by ciudad;
-- 59 Devuelve un listado de todos los pedidos que han sido entregados en el mes de enero de cualquier año.
Select id_pedido, fecha_entrega
from pedidos
where MONTH(fecha_entrega) = 01;
-- 60 ¿Cuál fue el pago medio en 2009?
Select avg(total) from pagos where year(fecha_pago) = 2009;
-- 61 Devuelve el nombre del cliente con mayor límite de crédito.
Select nombre_cliente, limite_credito from clientes where limite_credito = (select max(limite_credito) from clientes);
-- 62 Devuelve el listado de clientes indicando el nombre del cliente y cuántos pedidos ha realizado. 
    -- Tenga en cuenta que pueden existir clientes que no han realizado ningún pedido.
Select c.nombre_cliente, count(pe.id_pedido) cant_pedidos
from clientes c 
left join pedidos pe on pe.fk_cliente = c.id_cliente
group by c.id_cliente;
-- 63 Devuelve un listado de los productos que nunca han aparecido en un pedido. El resultado debe mostrar el nombre y la descripción.
Select nombre, descripcion 
from productos
where id_producto != ALL (Select distinct fk_producto from detalles_pedido);
-- 64 Devuelve el nombre, apellidos, puesto y teléfono de la oficina de aquellos empleados que no sean representante de ventas de ningún cliente.
Select nombre, apellido1, apellido2, puesto, telefono
from empleados 
join oficinas on id_oficina = fk_oficina
where id_empleado not in (select distinct fk_empleado_rep_ventas from clientes);
-- 65 Devuelve un listado que muestre el nombre de cada empleados, el nombre de su jefe y el nombre del jefe de sus jefe.
Select e.nombre, e.apellido1, e.apellido2, e.fk_jefe jefe, jefe.nombre, jefe.apellido1, jefe.apellido2, 
    jefe.fk_jefe super_jefe, super_jefe.nombre, super_jefe.apellido1, super_jefe.apellido2
from empleados e
left join (select id_empleado, nombre, apellido1, apellido2, fk_jefe from empleados) jefe on jefe.id_empleado = e.fk_jefe
left join (select id_empleado, nombre, apellido1, apellido2 from empleados) super_jefe on super_jefe.id_empleado = jefe.fk_jefe;
-- 66 Muestre la suma total de todos los pagos que se realizaron para cada uno de los años que aparecen en la tabla pagos.
Select year(fecha_pago) anio_pago, sum(total) from pagos group by anio_pago order by anio_pago;
-- 67 Devuelve un listado que muestre solamente los clientes que no han realizado ningún pedido.
Select nombre_cliente 
from clientes
where id_cliente != ALL (select fk_cliente from pedidos);
-- 68 Devuelve el nombre del cliente con mayor límite de crédito utilizando una subconsulta
Select nombre_cliente, limite_credito from clientes where limite_credito = (select max(limite_credito) from clientes);
-- 69 Devuelve un listado con el código de pedido, código de cliente, fecha esperada y fecha de entrega 
    -- de los pedidos cuya fecha de entrega ha sido al menos dos días antes de la fecha esperada. 
    -- 01.- Utilizando la función ADDDATE de MySQL., 
    Select id_pedido, fk_cliente, fecha_esperada, fecha_entrega
    from pedidos
    where fecha_entrega <= ADDDATE(fecha_esperada, '-2');
    -- 02.- Utilizando la función DATEDIFF de MySQL., 
    Select id_pedido, fk_cliente, fecha_esperada, fecha_entrega
    from pedidos
    where DATEDIFF(fecha_esperada, fecha_entrega) >= 2;
    -- 03.- ¿Sería posible resolver esta consulta utilizando el operador de suma + o resta -?
    Select id_pedido, fk_cliente, fecha_esperada, fecha_entrega
    from pedidos
    where day(fecha_esperada) - day(fecha_entrega)  >= 2;
-- 70 Devuelve el nombre, apellido1 y cargo de los empleados que no representen a ningún cliente.
Select nombre, apellido1, puesto from empleados where id_empleado not in (select distinct fk_empleado_rep_ventas from clientes);
-- 71 Devuelve el nombre del producto que tenga el precio de venta más caro utilizando una subconsulta
Select nombre from productos where precio_venta = (select max(precio_venta) from productos); 
-- 72 Devuelve un listado con los nombres de los clientes y el total pagado por cada uno de ellos. 
    -- Tenga en cuenta que pueden existir clientes que no han realizado ningún pago.
Select c.nombre_cliente, sum(total)
from clientes c 
left join pagos on fk_cliente = c.id_cliente
group by id_cliente;
-- 73 ¿Cuántos clientes tiene cada país?
Select count(id_cliente), pais from clientes group by pais;

-- 75 Lista las ventas totales de los productos que hayan facturado más de 3000 euros. 
    -- Se mostrará el nombre, unidades vendidas, total facturado y total facturado con impuestos (21% IVA).
Select nombre, sum(unidades_vendidas) unidades_vendidas, sum(total_facturado) total_facturado, sum(total_facturado_con_iva) total_facturado_con_iva
from (
        Select p.nombre, sum(dp.cantidad) unidades_vendidas, dp.precio_unidad, 
            sum(dp.cantidad) * precio_unidad total_facturado, sum(dp.cantidad) * precio_unidad * 1.21 total_facturado_con_iva 
        from productos p 
        join detalles_pedido dp on dp.fk_producto = p.id_producto
        group by p.id_producto, dp.precio_unidad
    ) facturacion
where total_facturado > 3000
group by nombre
order by nombre;
-- 76 Calcula el número de productos diferentes que hay en cada uno de los pedidos.
Select fk_pedido, count(fk_producto) cant_productos 
from detalles_pedido 
group by fk_pedido;
-- 77 ¿Cuántos empleados hay en la compañía?
Select count(id_empleado) cant_empleados from empleados;
-- 78 Devuelve el nombre de los clientes a los que no se les ha entregado a tiempo un pedido.
Select nombre_cliente
from clientes
where id_cliente = ANY (
    Select fk_cliente from pedidos 
    where datediff (fecha_esperada, fecha_entrega) < 0
        or ( fecha_entrega is null and datediff (fecha_esperada, curdate()) < 0)
);
-- 79 Devuelve un listado que muestre solamente los empleados que no tienen una oficina asociada.
Select id_empleado, nombre, apellido1, apellido2, fk_oficina
from empleados 
where fk_oficina is null;

-- *** Vistas ***
-- 80 Escriba una vista que se llame listado_pagos_clientes que muestre un listado donde aparezcan todos los clientes 
    -- y los pagos que ha realizado cada uno de ellos. 
    -- La vista deberá tener las siguientes columnas: nombre y apellidos del cliente concatenados, teléfono, ciudad, 
        -- pais, fecha_pago, total del pago, id de la transacción
CREATE OR REPLACE VIEW listado_pagos_clientes AS
Select c.nombre_cliente, c.telefono, c.ciudad, c.pais, 
    pa.fecha_pago, pa.total total_pago, pa.id_transaccion 
from clientes c
LEFT join pagos pa on pa.fk_cliente = c.id_cliente;

select * from listado_pagos_clientes;

-- 81 Escriba una vista que se llame listado_pedidos_clientes que muestre un listado donde aparezcan todos los clientes 
    -- y los pedidos que ha realizado cada uno de ellos. 
    -- La vista deáber tener las siguientes columnas: nombre y apellidos del cliente concatendados, teléfono, ciudad, 
        -- pais, código del pedido, fecha del pedido, fecha esperada, fecha de entrega 
        -- y la cantidad total del pedido, que será la suma del producto de todas las cantidades por el precio de cada unidad, 
        -- que aparecen en cada línea de pedido.
CREATE OR REPLACE VIEW listado_pedidos_clientes AS
Select c.nombre_cliente, c.telefono, c.ciudad, c.pais 
    ,pe.id_pedido, pe.fecha_pedido, pe.fecha_esperada, pe.fecha_entrega
    ,dp.cant_total_pedido
from clientes c
left join pedidos pe on pe.fk_cliente = c.id_cliente
left join (
    Select fk_pedido, sum(cantidad * precio_unidad) cant_total_pedido from detalles_pedido group by fk_pedido
    )  dp on dp.fk_pedido = pe.id_pedido
;

Select * from listado_pedidos_clientes;
-- 82 Utilice las vistas que ha creado en los pasos anteriores para devolver 
    -- un listado de los clientes de la ciudad de Madrid que han realizado pagos.    
select distinct nombre_cliente from listado_pagos_clientes where ciudad = 'Madrid' and total_pago is not null;
-- 83 Utilice las vistas que ha creado en los pasos anteriores para devolver 
    -- un listado de los clientes que todavía no han recibido su pedido.
Select distinct nombre_cliente from listado_pedidos_clientes where fecha_entrega is null;    
-- 84 Utilice las vistas que ha creado en los pasos anteriores para 
    -- calcular el número de pedidos que se ha realizado cada uno de los clientes.
Select nombre_cliente, count(id_pedido) 
from listado_pedidos_clientes
group by nombre_cliente;
-- 85 Utilice las vistas que ha creado en los pasos anteriores para 
    -- calcular el valor del pedido máximo y mínimo que ha realizado cada cliente.
Select nombre_cliente, max(cant_total_pedido), min(cant_total_pedido) 
from listado_pedidos_clientes
group by nombre_cliente;