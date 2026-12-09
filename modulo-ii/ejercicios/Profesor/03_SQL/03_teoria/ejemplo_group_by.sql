-- CANTIDAD DE PRODUCTOS POR FABRICANTE

select id_fabricante, fabricante, 
        count(id_producto) cant, avg(precio) media_precio, min(precio) minimo, max(precio) maximo
from productos
RIGHT join fabricantes on fk_fabricante = id_fabricante
where fabricante != 'Samsung'
group by id_fabricante
-- having cant > 1
order by id_fabricante;