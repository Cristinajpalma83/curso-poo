
select fk_producto, sum(cantidad), 
    row_number() over(order by sum(cantidad) desc) row_number_,
    rank() over(order by sum(cantidad) desc) rank_, 
    dense_rank() over(order by sum(cantidad) desc) dense_rank_,
    percent_rank() over(order by sum(cantidad) desc) percent_rank_
from detalles_pedido
group by fk_producto;

-- Ej-17 Jardineria

select id_producto, nombre, cant
from productos
join (select fk_producto, sum(cantidad) cant, rank() over(order by sum(cantidad) desc) ranking
        from detalles_pedido
        group by fk_producto) rank_    on id_producto = fk_producto
where ranking = 1;

select id_producto, nombre
from productos
where (id_producto, 1) in (select fk_producto, rank() over(order by sum(cantidad) desc) ranking
                           from detalles_pedido
                           group by fk_producto);

                           