drop database if exists mi_catalogo_biblioteca;

create database mi_catalogo_biblioteca;
use mi_catalogo_biblioteca;


-- FUENTES -- de Información y descarga
DROP TABLE IF EXISTS fuentes;

create table fuentes (
	id_fuente int not null auto_increment,
    fuente varchar(25) not null,
    url varchar(100) not null,
    info bit,
    descarga bit,
    intercambio bit,
    descripcion varchar(255) not null,
    primary key(id_fuente),
    unique key(fuente),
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
DROP TABLE IF EXISTS formatos;

create table formatos (
    fk_tipo_formato int not null,
	id_formato int not null auto_increment,
    formato varchar(50) not null,
    descripcion VARCHAR(500) not null,    
    primary key (id_formato),
    unique key (formato),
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
    categoria_genero varchar(50) not null,
    descripcion varchar(255) not null,
    primary key(id_categoria_genero),
    unique key(categoria_genero)
);


-- GENEROS
DROP TABLE IF EXISTS generos;

create table generos (
	fk_categoria_genero int not null,
	id_genero int not null auto_increment,
    genero varchar(50) not null,
    descripcion VARCHAR(500) not null,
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
    subgenero varchar(50) not null,
    descripcion VARCHAR(500) not null,
    primary key(id_subgenero),
    unique key(fk_categoria_genero, subgenero),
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
    idioma varchar(50) not null,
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
    pais varchar(50) not null,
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
    categoria_demografia varchar(100) not null,
    descripcion varchar(500) not null,
    primary key (id_categoria_demografia),
    unique key (categoria_demografia)
);


-- DEMOGRAFIAS
DROP TABLE IF EXISTS demografias;

CREATE TABLE demografias (
    fk_categoria_demografia int not null,
    id_demografia int not null auto_increment,  
    demografia varchar (100) not null,
    rango_edad varchar(255) not null,
    descripcion varchar(500) not null,
    primary key (id_demografia),
    foreign key(fk_categoria_demografia) references categorias_demografia (id_categoria_demografia)
);


-- OBRAS 
-- Ej: Los juegos del Hambre, Harry Potter, ...
DROP TABLE IF EXISTS sagas;

CREATE TABLE sagas (
    id_saga int not null auto_increment,
    titulo_saga varchar(100) not null,
    titulo_alternativo varchar(100),    
    fk_categoria_genero int,
    fk_genero int,
    fk_subgenero_principal int,
    fk_categoria_demografia int,
    fk_demografia int,
    primary key (id_saga),
    unique key (titulo_saga),
    foreign key (fk_categoria_genero) references categorias_genero (id_categoria_genero),
    foreign key (fk_genero) references generos (id_genero),
    foreign key (fk_subgenero_principal) references subgeneros (id_subgenero),
    foreign key (fk_categoria_demografia) references categorias_demografia (id_categoria_demografia),
    foreign key (fk_demografia) references demografias (id_demografia)
);


-- TITULOS
DROP TABLE IF EXISTS titulos;

CREATE TABLE titulos (
    fk_saga int not null default 0,
    numero_saga tinyint,
    id_titulo int not null auto_increment,
    titulo varchar(100) not null,
    leido_visto bit not null default 0,
    img_path VARCHAR(255),
    fk_relacion int,            -- para relacionar títulos entre sí. Por ejemplo, las precuelas, secuelas,.. y las distintas adaptaciones de un título (Ej: Solo Leveling tengo el Manhwa en físico y digital, 2 temporadas de anime y parece que la continuación (secuela) será una pelicula
    relacionado_con int,        -- id_titulo con el que está relacionado (del que queremos que "cuelgue")
    fk_ubicacion int not null,
    tag_path varchar(50),            -- para ubicar en un path de un HD o por "etiqueta física" en una estantería
    fk_estado int not null default 1,
    en_poder_de varchar(50) not null default '(yo)', -- aplica a los formatos físicos
    fk_tipo_formato int not null,
    fk_formato int not null,
    fk_tipo_soporte int not null,
    fk_categoria_demografia int,
    fk_demografia int,
    sinopsis text not null,
    notas VARCHAR(500),
    fk_fuente_principal int not null,
    -- series, tomos manga
    numero_temporada tinyint, 
    cantidad tinyint not null,     
    cantidad_total tinyint,     
    -- aplica al audiovisual (peliculas, series,...), que puede estar en VOSE en muchos casos como en el anime
    estudio varchar(50),        -- aplica a peliculas como las del estudio Ghibli
    anio year,
    fk_pais int not null,
    fk_idioma int not null,
    fk_subtitulo int,                   
    -- aplica a libros manga, manhwas, comic físicos
    autor varchar(50) not null,
    fk_tipo_encuadernacion int, -- aplica a libros, mangas, comics en formato físico
    fk_editorial int,           -- aplica a libros, mangas, comics en formato físico 
    primary key (id_titulo),
    unique key (titulo, fk_tipo_soporte, fk_formato, fk_relacion, fk_ubicacion),
    foreign key (fk_saga) references sagas (id_saga),
    foreign key (fk_relacion) references relaciones (id_relacion),
    foreign key (fk_tipo_soporte) references tipos_soporte (id_tipo_soporte),
    foreign key (fk_tipo_formato) references tipos_formato (id_tipo_formato),
    foreign key (fk_formato) references formatos (id_formato),
    foreign key (fk_pais) references paises (id_pais),
    foreign key (fk_idioma) references idiomas (id_idioma),
    foreign key (fk_subtitulo) references subtitulos (id_subtitulo),
    foreign key (fk_ubicacion) references ubicaciones (id_ubicacion),
    foreign key (fk_estado) references estados (id_estado),
    foreign key (fk_tipo_encuadernacion) references tipos_encuadernacion (id_tipo_encuadernacion),
    foreign key (fk_editorial) references editoriales (id_editorial),
    foreign key (fk_fuente_principal) references fuentes (id_fuente),
    FOREIGN KEY (fk_categoria_demografia) REFERENCES categorias_demografia(id_categoria_demografia),
    FOREIGN KEY (fk_demografia) REFERENCES demografias(id_demografia)
);


-- GENEROS_POR_TITULOS
DROP TABLE IF EXISTS generos_por_titulos;

CREATE TABLE generos_por_titulos(
	id_genero_por_titulo int not null auto_increment,
    fk_titulo int,
    fk_categoria_genero int not null,
    fk_genero int not null,
    fk_subgenero int not null,
    primary key (id_genero_por_titulo),
    foreign key (fk_titulo) references titulos (id_titulo), 
    foreign key (fk_categoria_genero) references categorias_genero (id_categoria_genero),
    foreign key (fk_genero) references generos (id_genero),
    foreign key (fk_subgenero) references subgeneros (id_subgenero)
);


-- CAMPOS_ADICIONALES_TITULO
DROP TABLE IF EXISTS config_campos_adicionales_titulo;

CREATE TABLE config_campos_adicionales_titulo (
    id_config_campos_adicionales_titulo int not null auto_increment,
    fk_tipo_formato int not null,
    fk_formato int not null,
    fk_tipo_soporte int not null,
    campo varchar(25),
    primary key (id_config_campos_adicionales_titulo),
    unique (fk_tipo_formato, fk_formato, fk_tipo_soporte, campo),
    foreign key (fk_tipo_formato) references tipos_formato (id_tipo_formato),
    foreign key (fk_formato) references formatos (id_formato),
    foreign key (fk_tipo_soporte) references tipos_soporte (id_tipo_soporte)
);
    

-- TIPOS_LOG (para asociar un cambio a un campo o a un conjunto de campos)
DROP TABLE IF EXISTS tipos_log;

CREATE TABLE tipos_log(
    id_tipo_log int not null auto_increment,
    tipo_log varchar(25) not null,
    descripcion varchar(255) not null,
    primary key (id_tipo_log),
    unique key (tipo_log)
);

-- HISTORICO
DROP TABLE IF EXISTS historico;

CREATE TABLE historico (
    id_historico int not null auto_increment,
    fk_tipo_log int not null,
    fk_titulo int not null,
    fecha_modificacion date,
    valor_antes varchar(50),
    valor_despues varchar(50),
    primary key (id_historico),
    foreign key (fk_tipo_log) references tipos_log (id_tipo_log),
    foreign key (fk_titulo) references titulos (id_titulo)
);


-- PERFILES_USUARIO
DROP TABLE IF EXISTS perfiles_de_usuario;

CREATE TABLE perfiles_de_usuario (
    id_perfil int not null auto_increment,
    perfil varchar(50) not null,
    descripcion varchar(255) not null,
    primary key (id_perfil),
    unique key (perfil)
);

-- USUARIOS
DROP TABLE IF EXISTS usuarios;

CREATE TABLE usuarios (
    id_usuario int not null auto_increment,
    fk_perfil int not null,
    usuario varchar(50) not null,
    password varchar(25) not null,
    email varchar(50) not null,
    primary key (id_usuario),
    unique key (email),
    foreign key (fk_perfil) references perfiles_de_usuario (id_perfil)
);

-- FAVORITOS
DROP TABLE IF EXISTS favoritos_usuario;

CREATE TABLE favoritos_usuario (
    fk_usuario int not null,
    fk_titulo int not null,
    primary key (fk_usuario, fk_titulo),
    foreign key (fk_usuario) references usuarios (id_usuario),
    foreign key (fk_titulo) references titulos (id_titulo)
);


-- CAMBIOS AÑADIDOS

ALTER TABLE titulos 
MODIFY COLUMN anio SMALLINT NULL;

ALTER TABLE titulos 
MODIFY COLUMN fk_pais INT NULL;

ALTER TABLE titulos 
MODIFY COLUMN numero_saga SMALLINT NULL;

ALTER TABLE titulos MODIFY COLUMN tag_path VARCHAR(255) NULL;