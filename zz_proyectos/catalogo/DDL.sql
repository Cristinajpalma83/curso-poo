drop database if exists mi_catalogo_biblioteca;

create database mi_catalogo_biblioteca;
use mi_catalogo_biblioteca;


-- FUENTES_INFO
DROP TABLE IF EXISTS fuentes_info;

create table fuentes_info (
	id_fuentes_info int not null auto_increment,
    fuente_info varchar(25) not null,
    url varchar(100) not null,
    descripcion varchar(100) not null,
    primary key(id_fuentes_info),
    unique key(fuente_info),
    unique key (url)
);


-- TIPOS_SOPORTE
DROP TABLE IF EXISTS tipos_soporte;

create table tipos_soporte (
	id_tipo_soporte int not null auto_increment,
    tipo_soporte varchar(25) not null,
    primary key(id_tipo_soporte),
    unique key(tipo_soporte)
);


-- TIPOS_FORMATO
DROP TABLE IF EXISTS tipos_formato;

create table tipos_formato (
	id_tipo_formato int not null auto_increment,
    tipo_formato varchar(25) not null,
    descripcion varchar(255) not null,
    primary key(id_tipo_formato),
    unique key(tipo_formato)
);


-- SUBTIPOS_FORMATO
DROP TABLE IF EXISTS subtipos_formato;

create table subtipos_formato (
    fk_tipo_formato int not null,
	id_subtipo_formato int not null auto_increment,
    subtipo_formato varchar(25) not null,
    descripcion varchar(255) not null,    
    primary key (id_subtipo_formato),
    unique key (subtipo_formato),
    foreign key (fk_tipo_formato) references tipos_formato (id_tipo_formato)
);


-- UBICACIONES
DROP TABLE IF EXISTS ubicaciones;

create table ubicaciones (
	id_ubicacion int not null auto_increment,
    ubicacion varchar(25) not null,
    descripcion varchar(255) not null,
    primary key(id_ubicacion),
    unique key(ubicacion)
);


-- CATEGORIAS_GENEROS
DROP TABLE IF EXISTS categorias_genero;

create table categorias_genero (
	id_categoria_genero int not null auto_increment,
    categoria_genero varchar(25) not null,
    descripcion varchar(255) not null,
    primary key(id_categoria_genero),
    unique key(categoria_genero)
);


-- GENEROS
DROP TABLE IF EXISTS generos;

create table generos (
	fk_categoria_genero int not null,
	id_genero int not null auto_increment,
    genero varchar(25) not null,
    descripcion varchar(255) not null,
    primary key(id_genero),
    unique key(genero),
    foreign key(fk_categoria_genero) references categorias_genero (id_categoria_genero)
);


-- SUBGENEROS
DROP TABLE IF EXISTS subgeneros;

create table subgeneros (
	fk_categoria_genero int not null,
	fk_genero int not null,
	id_subgenero int not null auto_increment,
    subgenero varchar(25) not null,
    descripcion varchar(255) not null,
    primary key(id_subgenero),
    unique key(subgenero),
    foreign key(fk_categoria_genero) references categorias_genero (id_categoria_genero),
    foreign key(fk_genero) references generos (id_genero)
);


-- ESTADOS
DROP TABLE IF EXISTS estados;

CREATE TABLE estados (
    id_estado int not null auto_increment,
    estado varchar(25) not null,
    descripcion varchar(255) not null,
    primary key (id_estado),
    unique key (estado)
);


-- TIPOS_ENCUADERNACION
DROP TABLE IF EXISTS tipos_encuadernacion;

CREATE TABLE tipos_encuadernacion (
    id_tipo_encuadernacion int not null auto_increment,
    tipo_encuadernacion varchar(25) not null,
    descripcion varchar(255) not null,
    primary key (id_tipo_encuadernacion),
    unique key (tipo_encuadernacion)
);


-- EDITORIALES
DROP TABLE IF EXISTS editoriales;

CREATE TABLE editoriales (
    id_editorial int not null auto_increment,
    editorial varchar(25) not null,
    grupo varchar(100),
    primary key (id_editorial),
    unique key (editorial)
);


-- IDIOMAS
DROP TABLE IF EXISTS idiomas;

CREATE TABLE idiomas (
    id_idioma int not null auto_increment,
    idioma varchar(25) not null,
    primary key (id_idioma),
    unique key (idioma)
);


-- SUBTITULOS
DROP TABLE IF EXISTS subtitulos;

CREATE TABLE subtitulos (
    id_subtitulo int not null auto_increment,
    subtitulo varchar(25) not null,
    descripcion varchar(255) not null,
    primary key (id_subtitulo),
    unique key (subtitulo)
);


-- PAISES
DROP TABLE IF EXISTS paises;

CREATE TABLE paises (
    id_pais int not null auto_increment,
    iso2 varchar(3) not null,
    iso3 varchar(3) not null,
    pais varchar(25) not null,
    primary key (id_pais),
    unique key (iso2),
    unique key (iso3),
    unique key (pais)
);


-- RELACIONES
DROP TABLE IF EXISTS relaciones;

CREATE TABLE relaciones (
    id_relacion int not null auto_increment,
    relacion varchar(25) not null,
    descripcion varchar(255) not null,
    primary key (id_relacion),
    unique key (relacion)
);


-- CATEGORIAS_DEMOGRAFIA
DROP TABLE IF EXISTS categorias_demografia;

CREATE TABLE categorias_demografia (
    id_categoria_demografia int not null auto_increment,
    categoria_demografia varchar(25) not null,
    descriptcion varchar(255) not null,
    primary key (id_categoria_demografia),
    unique key (categoria_demografia)
);


-- DEMOGRAFIAS
DROP TABLE IF EXISTS demografias;

CREATE TABLE demografias (
    fk_categoria_demografia int not null,
    id_demografia int not null auto_increment,    
    rango_edad varchar(10) not null,
    descriptcion varchar(255) not null,
    primary key (id_demografia),
    foreign key(fk_categoria_demografia) references categorias_demografia (id_categoria_demografia)
);


-- TITULOS
DROP TABLE IF EXISTS titulos;

CREATE TABLE titulos (
    id_titulo int not null auto_increment,
    titulo varchar(100) not null,
    titulo_alternativo varchar(100),
    fk_tipo_soporte int not null,
    fk_tipo_formato int not null,
    fk_subtipo_formato int not null,
    estudio varchar(50),        -- aplica a peliculas como las del estudio Ghibli
    anio year,
    fk_pais int not null,
    fk_idioma int not null,
    fk_subtitulo int,           -- aplica al audiovisual (peliculas, series,...), que puede estar en VOSE en muchos casos como en el anime        
    fk_categoria_genero int not null,
    fk_genero int not null,
    fk_subgenero int not null,
    fk_categoria_demografica int not null,
    fk_demografia int not null,
    fk_ubicacion int not null,
    tag varchar(50),            -- para ubicar en un path de un HD o por "etiqueta física" en una estantería
    fk_estado int not null default 1,
    fk_tipo_encuadernacion int, -- aplica a libros, mangas, comics en formato físico
    fk_editorial int,           -- aplica a libros, mangas, comics en formato físico
    fk_relacion int,            -- para relacionar títulos entre sí. Por ejemplo, las precuelas, secuelas,.. y las distintas adaptaciones de un título (Ej: Solo Leveling tengo el Manhwa en físico y digital, 2 temporadas de anime y parece que la continuación (secuela) será una pelicula
    relacionado_con int,        -- id_titulo con el que está relacionado (del que queremos que "cuelgue")
    cantidad int not null,      -- Si son tomos, capitulos de una temporada de una serie
    saga varchar(50),           -- Ej: Los juegos del Hambre, Harry Potter, ...
    sinopsis text not null,
    descripcion varchar(255),
    fk_fuente_info int not null,
    nota varchar(100),
);



-- TIPOS_LOG (para asociar un cambio a un campo o a un conjunto de campos)
DROP TABLE IF EXISTS tipos_log;

CREATE TABLE tipos_log(
    id_tipo_log int not null auto_increment,
    tipo_log varchar(25) not null,
    descripcion varchar(100) not null,
    primary key (id_tipo_log),
    unique key tipo_log
);

-- HISTORICO
DROP TABLE IF EXISTS historico;

CREATE TABLE historico (
    id_historico int not null auto_increment,
    fk_tipo_log int not null,
    fecha date,
    valor_antes varchar(25),
    valor_despues varchar(25),
    primary key id_historico,
    foreign key (fk_tipo_log) references tipos_log (id_tipo_log)
);
