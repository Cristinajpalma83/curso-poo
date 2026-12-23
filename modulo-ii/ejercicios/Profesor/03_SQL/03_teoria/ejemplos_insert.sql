use 00_teoria;

create table prueba(
    id varchar(25) primary key,
    a varchar(25),
    b varchar(25) not null,
    c varchar(25)
);

select * from prueba;

insert into prueba (id, a, b, c) values ('uno', 'algo', 'algo b', 'algo c');

insert into prueba values ('dos', 'segundo', 'segundo b', 'segundo c');

insert into prueba values ('tres', 'segundo', 'segundo b', NULL);

insert into prueba values ('cuatro', NULL, 'OBLIGATORIO', NULL);