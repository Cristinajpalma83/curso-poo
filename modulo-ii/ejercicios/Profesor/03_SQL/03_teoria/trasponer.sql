select month(fecha_pedido) mes, pais, sum(cantidad * precio_unidad) total
from detalles_pedido
join pedidos on fk_pedido = id_pedido
join clientes on fk_cliente = id_cliente
group by mes, pais
order by mes, pais;

select 
    month(fecha_pedido) mes,
    sum(case when pais = 'USA' then (cantidad * precio_unidad) else 0 end) USA,
    sum(case when pais = 'Spain' then (cantidad * precio_unidad) else 0 end) Spain,
    sum(case when pais = 'Australia' then (cantidad * precio_unidad) else 0 end) Australia
from detalles_pedido
join pedidos on fk_pedido = id_pedido
join clientes on fk_cliente = id_cliente
group by mes
order by mes;