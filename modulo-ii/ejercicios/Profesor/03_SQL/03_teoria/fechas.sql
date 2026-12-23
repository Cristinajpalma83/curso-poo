-- current_date() y curdate() devuelven la fecha actual
-- now() devuelve la fecha y hora actual
select current_date(), curdate(), now();

-- diferencia en días
select datediff(curdate(), '2002/07/09');

select timestampdiff(year, '2002/07/09', curdate());

set @fecha = '2002/07/09';

select 
    timestampdiff(year, @fecha, curdate()) anyos,
    timestampdiff(month, @fecha, curdate()) meses,
    timestampdiff(day, @fecha, curdate()) dias,
    timestampdiff(hour, @fecha, curdate()) horas,
    timestampdiff(minute, @fecha, curdate()) minutos,
    timestampdiff(second, @fecha, curdate()) segundos;