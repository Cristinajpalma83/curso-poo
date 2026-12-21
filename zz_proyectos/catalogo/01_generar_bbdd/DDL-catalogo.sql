drop database if exists mi_catalogo_biblioteca;

create database mi_catalogo_biblioteca;
use mi_catalogo_biblioteca;


-- FUENTES -- de Información, descarga, compra-venta
DROP TABLE IF EXISTS fuentes;

create table fuentes (
	id_fuente int not null auto_increment,
    fuente varchar(25) not null,
    url varchar(100) not null,
    info bit,
    descarga bit,
    compra_venta bit,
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


-- TIPOS_SOPORTE

INSERT INTO tipos_soporte (id_tipo_soporte, tipo_soporte)
    VALUES 
    (1, 'Físico'),
    (2, 'Digital'); 
    


-- TIPOS_FORMATO
DROP TABLE IF EXISTS tipos_formato;

create table tipos_formato (
	id_tipo_formato int not null auto_increment,
    tipo_formato varchar(25) not null,
    primary key(id_tipo_formato),
    unique key(tipo_formato)
);


-- TIPOS_FORMATO

INSERT INTO tipos_formato (id_tipo_formato, tipo_formato)
    VALUES 
    (1, 'Audiovisual'),
    (2, 'Lectura'),    
    (3, 'Audio');


-- FORMATOS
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

-- FORMATOS

INSERT INTO formatos (fk_tipo_formato, id_formato, formato, descripcion)
    VALUES 
    (1, 1, 'DOCUMENTAL', 'Producción audiovisual de carácter informativo o educativo que retrata la realidad, hechos históricos, biografías o fenómenos naturales sin ficción.'),
    (1, 2, 'SERIE DOCUMENTAL', 'Producción audiovisual de carácter informativo o educativo que se divide en episodios y temporadas'),
    (1, 3, 'PELICULA', 'Obra cinematográfica de ficción con una historia autoconclusiva (o parte de una saga), pensada originalmente para su estreno en cines o plataformas en formato largometraje.'),
    (1, 4, 'SERIES', 'Producción audiovisual dividida en episodios y temporadas que desarrollan una trama continua o antológica a lo largo del tiempo.'),
    (1, 5, 'LIVEACTION', 'Adaptación con actores reales de una obra que originalmente pertenecía a otro medio, como un anime, manga, cómic o videojuego.'),
    (1, 6, 'DORAMA', 'Término utilizado originalmente en Japón (y extendido a Asia) para referirse a las series de televisión de acción real de corta duración (generalmente de una sola temporada).'),
    (1, 7, 'K-DRAMA', 'Subgénero específico de dorama producido en Corea del Sur y hablado en coreano, caracterizado por su alta calidad de producción, tramas emocionales y formato de 12 a 20 episodios.'),
    (1, 8, 'ANIME (SERIE)', 'Producción animada de origen japonés emitida por televisión o streaming en formato episódico, que abarca todo tipo de géneros y públicos.'),
    (1, 9, 'OVA', 'Original Video Animation: Episodio o película de anime producido directamente para su venta o distribución en formato doméstico (Blu-ray, DVD o streaming), sin haberse emitido previamente en televisión ni estrenado en cines. Suelen ser capítulos especiales, historias paralelas (spin-offs) o extras de una serie.'),
    (1, 10, 'ANIME (PELICULA)', 'Largometraje animado de origen japonés con una historia cerrada o vinculada a una franquicia existente, con mayor presupuesto y detalle visual que una serie.'),
    (1, 11, 'AENI', 'Animación producida en Corea del Sur. Aunque comparte influencias visuales con el anime japonés, posee un estilo estético y narrativo propio.'),
    (1, 12, 'DONGHUA', 'Animación producida en China, frecuentemente inspirada en la mitología, las artes marciales (wuxia o xianxia) y novelas web chinas.'),
    (2, 13, 'COMIC', 'Historieta ilustrada que se lee de izquierda a derecha, generalmente a color y publicada en grapas, tomos recopilatorios o novelas gráficas (ej. Cómic estadounidense o franco-belga).'),
    (2, 14, 'MANGA', 'Cómic de origen japonés, tradicionalmente publicado en blanco y negro y diseñado para leerse de derecha a izquierda.'),
    (2, 15, 'MANHWA', 'Cómic de origen surcoreano. Se lee de izquierda a derecha y hoy en día destaca por su formato webtoon (a todo color y diseñado para lectura vertical en pantallas).'),
    (2, 16, 'MANHUA', 'Cómic originario de China, Taiwán o Hong Kong. Suele publicarse a todo color, se lee de izquierda a derecha (en su versión moderna) y comparte temáticas con el donghua.'),
    (2, 17, 'NOVELA LIGERA (Light Novel)', 'Novela de origen japonés dirigida principalmente a un público juvenil, caracterizada por una prosa ágil, capítulos cortos e ilustraciones de estilo anime intercaladas.'),
    (2, 18, 'LIBRO', 'Obra literaria impresa en papel, de extensión variable, que puede abarcar tanto ficción (novelas) como no ficción (ensayos, biografías).'),
    (2, 19, 'EBOOK', 'Versión digital de un libro diseñada para ser leída en dispositivos electrónicos como e-readers, tabletas, teléfonos móviles u ordenadores.'),
    (3, 20, 'AUDIOLIBRO', 'Grabación sonora del contenido de un libro narrado en voz alta por un locutor o actor de voz, ideal para escuchar en lugar de leer.'),
    (3, 21, 'OST', 'Original Soundtrack: Término en inglés (muy usado en anime, videojuegos y series asiáticas) que engloba toda la música creada originalmente para acompañar una obra audiovisual, incluyendo temas instrumentales de fondo y canciones con letra (como openings y endings).'),
    (3, 22, 'OPENING', 'OP: Canción o pieza musical (acompañada generalmente de una secuencia animada) que suena al inicio de cada episodio de una serie o anime para presentar la obra, establecer su tono y mostrar los créditos iniciales'),
    (3, 23, 'ENDING', 'ED: Canción o pieza musical que suena al final de cada episodio, acompañando a los créditos de cierre y sirviendo para despedir el capítulo con un tono más reflexivo, emotivo o relajado'),
    (3, 24, 'BSO', 'Banda Sonora Original: Equivalente en español de OST. Conjunto de composiciones musicales originales escritas específicamente para ambientar y dar emoción a una película, serie o videojuego.'),
    (3, 25, 'ALBUMES', 'Lanzamiento musical de larga duración (LP) que reúne una colección de varias canciones o pistas bajo un mismo concepto, proyecto o etapa artística de un músico o banda.'),
    (3, 26, 'SENCILLOS', 'Singles:Publicación musical corta que contiene una sola canción principal (a veces acompañada de una o dos pistas extra), lanzada de forma independiente o como adelanto promocional de un álbum '),
    (2, 27, 'VIDEOCLIP ', 'Cortometraje audiovisual protagonizado por un artista o banda (o mediante animación) que acompaña a una canción con el objetivo de interpretarla visualmente y promocionarla.'),
    (2, 28, 'AMV', 'Anime Music Video: Vídeo creado por aficionados (fan-made) que combina escenas editadas y sincronizadas de uno o varios animes con una canción de fondo (generalmente ajena a la serie) para crear una nueva narrativa o montaje visual.'),
    (2, 29, 'OPENING - Video', 'Secuencia de apertura: Pieza audiovisual breve (generalmente de 90 segundos en anime) que combina animación o metraje exclusivo con la canción principal para abrir un episodio, presentar a los personajes y mostrar los créditos iniciales.'),
    (2, 30, 'ENDING - Video', 'Secuencia de cierre: Pieza audiovisual que acompaña a los créditos finales de un episodio, caracterizada por una dirección artística y un montaje más pausados o simbólicos que sirven para cerrar el capítulo.'),
    (2, 31, 'TRAILER', 'Pieza audiovisual breve y promocional que recopila los momentos más atractivos o representativos de una película, serie, anime o videojuego próximo a estrenarse, con el objetivo de generar expectativa sin revelar el desenlace.');



-- UBICACIONES
DROP TABLE IF EXISTS ubicaciones;

create table ubicaciones (
    fk_tipo_soporte int not null,
	id_ubicacion int not null auto_increment,
    ubicacion_fisita varchar(25) not null,
    ubicacion_digital varchar(25) not null,
    referencia varchar (50) not null,
    descripcion varchar(255) not null,
    primary key(id_ubicacion),
    unique key(ubicacion_digital, referencia),
    foreign key (fk_tipo_soporte) references tipos_soporte (id_tipo_soporte)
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


-- ESTADOS
INSERT INTO estados (id_estado, estado, descripcion)
    VALUES
    (1, 'en posesión', 'en poder del propietario (yo)'),
    (2, 'prestado', 'el ejemplar físico está en posesión de otra persona como prestamo'),
    (3, 'vendido', 'el ejemplar físico fue vendido de segunda mano a Hamelyn o Reciclibros'),
    (4, 'regalado', 'el ejemplar físico fue regalado a otra persona'),
    (5, 'eliminado', 'el ejemplar digital se ha eliminado de todos los soportes digitales');


-- TIPOS_ENCUADERNACION

DROP TABLE IF EXISTS tipos_encuadernacion;

CREATE TABLE tipos_encuadernacion (
    id_tipo_encuadernacion int not null auto_increment,
    tipo_encuadernacion varchar(25) not null,
    descripcion varchar(255) not null,
    primary key (id_tipo_encuadernacion),
    unique key (tipo_encuadernacion)
);

INSERT INTO tipos_encuadernacion (id_tipo_encuadernacion, tipo_encuadernacion, descripcion)
    VALUES 
    (1, 'Tapa blanda)', 'Las cubiertas son de cartulina flexible. Es el formato más económico y común.'),
    (2, 'Bolsillo', 'libros de tapa blanda y compactos (11 x 18cm ó 12,5 x 19cm)'),
    (3, 'Tapa dura)', ' Las cubiertas son de cartón rígido forrado en papel, tela o piel. Es el formato más resistente.'),
    (4, 'Tankoubon', '11,5 × 17,5 cm'),
    (5, 'Bunkoban', 'Edición de bolsillo (A6) 10,5 x 14,8 cm'),
    (6, 'B6', '13 x 18 cm'),
    (7, 'Kanzenban', 'Edicón Integral (A5): 14,8 x 21 cm'),
    (8, 'Aizouban', 'Edición de coleccionista. 14,8 x 21 cm. Tirada limitada, materiales premium (a veces tapa dura o estuches) y extras exclusivos.'),
    (9, 'Wideban', 'Similar al Kanzenban (14,8 x 21 cm), pero con papel de calidad estándar. Se usa para recopilar obras antiguas en menos tomos.'),
    (10, 'Webtoon', 'formato digital de Manhwa y Manhua. En papel, en Tapa Blanda.');



-- EDITORIALES
DROP TABLE IF EXISTS editoriales;

CREATE TABLE editoriales (
    id_editorial int not null auto_increment,
    editorial varchar(25) not null,
    comentario varchar(100),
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

INSERT INTO idiomas (id_idioma, idioma)
    VALUES
    (1, 'Español'),
    (2, 'Ingles'),
    (3, 'Alemán'),
    (4, 'Italiano'),
    (5, 'Frances'),
    (6, 'Japonés'),
    (7, 'Coreano'),
    (8, 'Chino');



-- SUBTITULOS
DROP TABLE IF EXISTS subtitulos;

CREATE TABLE subtitulos (
    id_subtitulo int not null auto_increment,
    subtitulo varchar(25) not null,
    descripcion varchar(255) not null,
    primary key (id_subtitulo),
    unique key (subtitulo)
);

-- SUBTITULOS

INSERT INTO subtitulos (id_subtitulo, subtitulo, descripcion)
    VALUES 
    (1, 'VO', 'Versión Original'),
    (2, 'VOSE', 'Versión Original Subtitulada al Español'),
    (3, 'VOSI', 'Versión Original Subtitulada al Inglés');




-- PAISES_ISO
DROP TABLE IF EXISTS paises_iso;

CREATE TABLE paises_iso (
    id_pais_iso int not null,
    iso2 varchar(2) not null,
    iso3 varchar(3) not null,
    pais_iso varchar(50) not null,
    primary key (id_pais_iso),
    unique key (pais_iso)
);

INSERT INTO paises_iso (id_pais_iso, iso2, iso3, pais_iso)
    VALUES
    (1, 'AF', 'AFG', 'Afganistán'),
    (2, 'AL', 'ALB', 'Albania'),
    (3, 'DE', 'DEU', 'Alemania'),
    (4, 'AD', 'AND', 'Andorra'),
    (5, 'AO', 'AGO', 'Angola'),
    (6, 'AI', 'AIA', 'Anguila'),
    (7, 'AQ', 'ATA', 'Antártida'),
    (8, 'AG', 'ATG', 'Antigua y Barbuda'),
    (9, 'SA', 'SAU', 'Arabia Saudita'),
    (10, 'DZ', 'DZA', 'Argelia'),
    (11, 'AR', 'ARG', 'Argentina'),
    (12, 'AM', 'ARM', 'Armenia'),
    (13, 'AW', 'ABW', 'Aruba'),
    (14, 'AU', 'AUS', 'Australia'),
    (15, 'AT', 'AUT', 'Austria'),
    (16, 'AZ', 'AZE', 'Azerbaiyán'),
    (17, 'BS', 'BHS', 'Bahamas'),
    (18, 'BD', 'BGD', 'Bangladés'),
    (19, 'BB', 'BRB', 'Barbados'),
    (20, 'BH', 'BHR', 'Baréin'),
    (21, 'BE', 'BEL', 'Bélgica'),
    (22, 'BZ', 'BLZ', 'Belice'),
    (23, 'BJ', 'BEN', 'Benín'),
    (24, 'BM', 'BMU', 'Bermudas'),
    (25, 'BY', 'BLR', 'Bielorrusia'),
    (26, 'BO', 'BOL', 'Bolivia'),
    (27, 'BQ', 'BES', 'Bonaire, San Eustaquio y Saba'),
    (28, 'BA', 'BIH', 'Bosnia y Herzegovina'),
    (29, 'BW', 'BWA', 'Botsuana'),
    (30, 'BR', 'BRA', 'Brasil'),
    (31, 'BN', 'BRN', 'Brunéi'),
    (32, 'BG', 'BGR', 'Bulgaria'),
    (33, 'BF', 'BFA', 'Burkina Faso'),
    (34, 'BI', 'BDI', 'Burundi'),
    (35, 'BT', 'BTN', 'Bután'),
    (36, 'CV', 'CPV', 'Cabo Verde'),
    (37, 'KH', 'KHM', 'Camboya'),
    (38, 'CM', 'CMR', 'Camerún'),
    (39, 'CA', 'CAN', 'Canadá'),
    (40, 'QA', 'QAT', 'Catar'),
    (41, 'TD', 'TCD', 'Chad'),
    (42, 'CL', 'CHL', 'Chile'),
    (43, 'CN', 'CHN', 'China'),
    (44, 'CY', 'CYP', 'Chipre'),
    (45, 'VA', 'VAT', 'Ciudad del Vaticano'),
    (46, 'CO', 'COL', 'Colombia'),
    (47, 'KM', 'COM', 'Comoras'),
    (48, 'KP', 'PRK', 'Corea del Norte'),
    (49, 'KR', 'KOR', 'Corea del Sur'),
    (50, 'CI', 'CIV', 'Costa de Marfil'),
    (51, 'CR', 'CRI', 'Costa Rica'),
    (52, 'HR', 'HRV', 'Croacia'),
    (53, 'CU', 'CUB', 'Cuba'),
    (54, 'CW', 'CUW', 'Curazao'),
    (55, 'DK', 'DNK', 'Dinamarca'),
    (56, 'DM', 'DMA', 'Dominica'),
    (57, 'EC', 'ECU', 'Ecuador'),
    (58, 'EG', 'EGY', 'Egipto'),
    (59, 'SV', 'SLV', 'El Salvador'),
    (60, 'AE', 'ARE', 'Emiratos Árabes Unidos'),
    (61, 'ER', 'ERI', 'Eritrea'),
    (62, 'SK', 'SVK', 'Eslovaquia'),
    (63, 'SI', 'SVN', 'Eslovenia'),
    (64, 'ES', 'ESP', 'España'),
    (65, 'US', 'USA', 'FEstados Unidos'),
    (66, 'EE', 'EST', 'Estonia'),
    (67, 'SZ', 'SWZ', 'Esuatini'),
    (68, 'ET', 'ETH', 'Etiopía'),
    (69, 'PH', 'PHL', 'Filipinas'),
    (70, 'FI', 'FIN', 'Finlandia'),
    (71, 'FJ', 'FJI', 'Fiyi'),
    (72, 'FR', 'FRA', 'Francia'),
    (73, 'GA', 'GAB', 'Gabón'),
    (74, 'GM', 'GMB', 'Gambia'),
    (75, 'GE', 'GEO', 'Georgia'),
    (76, 'GH', 'GHA', 'Ghana'),
    (77, 'GI', 'GIB', 'Gibraltar'),
    (78, 'GD', 'GRD', 'Granada'),
    (79, 'GR', 'GRC', 'Grecia'),
    (80, 'GL', 'GRL', 'Groenlandia'),
    (81, 'GP', 'GLP', 'Guadalupe'),
    (82, 'GU', 'GUM', 'Guam'),
    (83, 'GT', 'GTM', 'Guatemala'),
    (84, 'GF', 'GUF', 'Guayana Francesa'),
    (85, 'GG', 'GGY', 'Guernsey'),
    (86, 'GN', 'GIN', 'Guinea'),
    (87, 'GQ', 'GNQ', 'Guinea Ecuatorial'),
    (88, 'GW', 'GNB', 'Guinea-Bisáu'),
    (89, 'GY', 'GUY', 'Guyana'),
    (90, 'HT', 'HTI', 'Haití'),
    (91, 'HN', 'HND', 'Honduras'),
    (92, 'HK', 'HKG', 'Hong Kong'),
    (93, 'HU', 'HUN', 'Hungría'),
    (94, 'IN', 'IND', 'India'),
    (95, 'ID', 'IDN', 'Indonesia'),
    (96, 'IQ', 'IRQ', 'Irak'),
    (97, 'IR', 'IRN', 'Irán'),
    (98, 'IE', 'IRL', 'Irlanda'),
    (99, 'BV', 'BVT', 'Isla Bouvet'),
    (100, 'IM', 'IMN', 'Isla de Man'),
    (101, 'CX', 'CXR', 'Isla de Navidad'),
    (102, 'NF', 'NFK', 'Isla Norfolk'),
    (103, 'IS', 'ISL', 'Islandia'),
    (104, 'AX', 'ALA', 'Islas Åland'),
    (105, 'KY', 'CYM', 'Islas Caimán'),
    (106, 'CC', 'CCK', 'Islas Cocos'),
    (107, 'CK', 'COK', 'Islas Cook'),
    (108, 'FO', 'FRO', 'Islas Feroe'),
    (109, 'GS', 'SGS', 'Islas Georgias del Sur y Sandwich del Sur'),
    (110, 'HM', 'HMD', 'Islas Heard y McDonald'),
    (111, 'FK', 'FLK', 'Islas Malvinas'),
    (112, 'MP', 'MNP', 'Islas Marianas del Norte'),
    (113, 'MH', 'MHL', 'Islas Marshall'),
    (114, 'PN', 'PCN', 'Islas Pitcairn'),
    (115, 'SB', 'SLB', 'Islas Salomón'),
    (116, 'TC', 'TCA', 'Islas Turcas y Caicos'),
    (117, 'UM', 'UMI', 'Islas Ultramarinas Menores de Estados Unidos'),
    (118, 'VG', 'VGB', 'Islas Vírgenes Británicas'),
    (119, 'VI', 'VIR', 'Islas Vírgenes de los Estados Unidos'),
    (120, 'IL', 'ISR', 'Israel'),
    (121, 'IT', 'ITA', 'Italia'),
    (122, 'JM', 'JAM', 'Jamaica'),
    (123, 'JP', 'JPN', 'Japón'),
    (124, 'JE', 'JEY', 'Jersey'),
    (125, 'JO', 'JOR', 'Jordania'),
    (126, 'KZ', 'KAZ', 'Kazajistán'),
    (127, 'KE', 'KEN', 'Kenia'),
    (128, 'KG', 'KGZ', 'Kirguistán'),
    (129, 'KI', 'KIR', 'Kiribati'),
    (130, 'KW', 'KWT', 'Kuwait'),
    (131, 'LA', 'LAO', 'Laos'),
    (132, 'LS', 'LSO', 'Lesoto'),
    (133, 'LV', 'LVA', 'Letonia'),
    (134, 'LB', 'LBN', 'Líbano'),
    (135, 'LR', 'LBR', 'Liberia'),
    (136, 'LY', 'LBY', 'Libia'),
    (137, 'LI', 'LIE', 'Liechtenstein'),
    (138, 'LT', 'LTU', 'Lituania'),
    (139, 'LU', 'LUX', 'Luxemburgo'),
    (140, 'MO', 'MAC', 'Macao'),
    (141, 'MK', 'MKD', 'Macedonia del Norte'),
    (142, 'MG', 'MDG', 'Madagascar'),
    (143, 'MY', 'MYS', 'Malasia'),
    (144, 'MW', 'MWI', 'Malaui'),
    (145, 'MV', 'MDV', 'Maldivas'),
    (146, 'ML', 'MLI', 'Malí'),
    (147, 'MT', 'MLT', 'Malta'),
    (148, 'MA', 'MAR', 'Marruecos'),
    (149, 'MQ', 'MTQ', 'Martinica'),
    (150, 'MU', 'MUS', 'Mauricio'),
    (151, 'MR', 'MRT', 'Mauritania'),
    (152, 'YT', 'MYT', 'Mayotte'),
    (153, 'MX', 'MEX', 'México'),
    (154, 'FM', 'FSM', 'Micronesia'),
    (155, 'MD', 'MDA', 'Moldavia'),
    (156, 'MC', 'MCO', 'Mónaco'),
    (157, 'MN', 'MNG', 'Mongolia'),
    (158, 'ME', 'MNE', 'Montenegro'),
    (159, 'MS', 'MSR', 'Montserrat'),
    (160, 'MZ', 'MOZ', 'Mozambique'),
    (161, 'MM', 'MMR', 'Myanmar'),
    (162, 'NA', 'NAM', 'Namibia'),
    (163, 'NR', 'NRU', 'Nauru'),
    (164, 'NP', 'NPL', 'Nepal'),
    (165, 'NI', 'NIC', 'Nicaragua'),
    (166, 'NE', 'NER', 'Níger'),
    (167, 'NG', 'NGA', 'Nigeria'),
    (168, 'NU', 'NIU', 'Niue'),
    (169, 'NO', 'NOR', 'Noruega'),
    (170, 'NC', 'NCL', 'Nueva Caledonia'),
    (171, 'NZ', 'NZL', 'Nueva Zelanda'),
    (172, 'OM', 'OMN', 'Omán'),
    (173, 'NL', 'NLD', 'Países Bajos'),
    (174, 'PK', 'PAK', 'Pakistán'),
    (175, 'PW', 'PLW', 'Palaos'),
    (176, 'PS', 'PSE', 'Palestina'),
    (177, 'PA', 'PAN', 'Panamá'),
    (178, 'PG', 'PNG', 'Papúa Nueva Guinea'),
    (179, 'PY', 'PRY', 'Paraguay'),
    (180, 'PE', 'PER', 'Perú'),
    (181, 'PF', 'PYF', 'Polinesia Francesa'),
    (182, 'PL', 'POL', 'Polonia'),
    (183, 'PT', 'PRT', 'Portugal'),
    (184, 'PR', 'PRI', 'Puerto Rico'),
    (185, 'GB', 'GBR', 'Reino Unido'),
    (186, 'CF', 'CAF', 'República Centroafricana'),
    (187, 'CZ', 'CZE', 'República Checa'),
    (188, 'CG', 'COG', 'República del Congo'),
    (189, 'CD', 'COD', 'República Democrática del Congo'),
    (190, 'DO', 'DOM', 'República Dominicana'),
    (191, 'RE', 'REU', 'Reunión'),
    (192, 'RW', 'RWA', 'Ruanda'),
    (193, 'RO', 'ROU', 'Rumania'),
    (194, 'RU', 'RUS', 'Rusia'),
    (195, 'EH', 'ESH', 'Sahara Occidental'),
    (196, 'WS', 'WSM', 'Samoa'),
    (197, 'AS', 'ASM', 'Samoa Americana'),
    (198, 'BL', 'BLM', 'San Bartolomé'),
    (199, 'KN', 'KNA', 'San Cristóbal y Nieves'),
    (200, 'SM', 'SMR', 'San Marino'),
    (201, 'MF', 'MAF', 'San Martín'),
    (202, 'PM', 'SPM', 'San Pedro y Miquelón'),
    (203, 'VC', 'VCT', 'San Vicente y las Granadinas'),
    (204, 'SH', 'SHN', 'Santa Elena, Ascensión y Tristán de Acuña'),
    (205, 'LC', 'LCA', 'Santa Lucía'),
    (206, 'ST', 'STP', 'Santo Tomé y Príncipe'),
    (207, 'SN', 'SEN', 'Senegal'),
    (208, 'RS', 'SRB', 'Serbia'),
    (209, 'SC', 'SYC', 'Seychelles'),
    (210, 'SL', 'SLE', 'Sierra Leona'),
    (211, 'SG', 'SGP', 'Singapur'),
    (212, 'SX', 'SXM', 'Sint Maarten'),
    (213, 'SY', 'SYR', 'Siria'),
    (214, 'SO', 'SOM', 'Somalia'),
    (215, 'LK', 'LKA', 'Sri Lanka'),
    (216, 'ZA', 'ZAF', 'Sudáfrica'),
    (217, 'SD', 'SDN', 'Sudán'),
    (218, 'SS', 'SSD', 'Sudán del Sur'),
    (219, 'SE', 'SWE', 'Suecia'),
    (220, 'CH', 'CHE', 'Suiza'),
    (221, 'SR', 'SUR', 'Surinam'),
    (222, 'SJ', 'SJM', 'Svalbard y Jan Mayen'),
    (223, 'TH', 'THA', 'Tailandia'),
    (224, 'TW', 'TWN', 'Taiwán'),
    (225, 'TZ', 'TZA', 'Tanzania'),
    (226, 'TJ', 'TJK', 'Tayikistán'),
    (227, 'IO', 'IOT', 'Territorio Británico del Océano Índico'),
    (228, 'TF', 'ATF', 'Tierras Australes y Antárticas Francesas'),
    (229, 'TL', 'TLS', 'Timor Oriental'),
    (230, 'TG', 'TGO', 'Togo'),
    (231, 'TK', 'TKL', 'Tokelau'),
    (232, 'TO', 'TON', 'Tonga'),
    (233, 'TT', 'TTO', 'Trinidad y Tobago'),
    (234, 'TN', 'TUN', 'Túnez'),
    (235, 'TM', 'TKM', 'Turkmenistán'),
    (236, 'TR', 'TUR', 'Turquía'),
    (237, 'TV', 'TUV', 'Tuvalu'),
    (238, 'UA', 'UKR', 'Ucrania'),
    (239, 'UG', 'UGA', 'Uganda'),
    (240, 'UY', 'URY', 'Uruguay'),
    (241, 'UZ', 'UZB', 'Uzbekistán'),
    (242, 'VU', 'VUT', 'Vanuatu'),
    (243, 'VE', 'VEN', 'Venezuela'),
    (244, 'VN', 'VNM', 'Vietnam'),
    (245, 'WF', 'WLF', 'Wallis y Futuna'),
    (246, 'YE', 'YEM', 'Yemen'),
    (247, 'DJ', 'DJI', 'Yibuti'),
    (248, 'ZM', 'ZMB', 'Zambia'),
    (249, 'ZW', 'ZWE', 'Zimbabue');


-- PAISES
DROP TABLE IF EXISTS paises;

CREATE TABLE paises (
    fk_pais_iso int not null,   
    id_pais int not null auto_increment,
    pais varchar(50) not null,
    primary key (id_pais),
    unique key (pais),
    foreign key(fk_pais_iso) references paises_iso (id_pais_iso)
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


-- RELACIONES

INSERT INTO relaciones (id_relacion, relacion, descripcion)
    VALUES 
    (1, 'Adaptación', 'Consiste en trasladar la historia original de un formato a otro manteniendo la trama, los personajes y el tono lo más fieles posible.'),
    (2, 'Precuela', 'Precede a'),
    (3, 'Secuela', 'Continuaión de'),
    (4, 'Spin-offs', ' Un personaje secundario de una serie o libro protagoniza su propio manga o película '),
    (5, 'Historias paralelas', 'Relatos cortos en libros o mangas que ocurren al mismo tiempo que los eventos principales de una película o serie'),
    (6, 'Reboot', 'un reboot (reinicio) descarta la continuidad anterior para empezar desde cero con una trama nueva, conservando solo los personajes o la premisa básica.'),
    (7, 'Remake', 'un remake vuelve a contar la misma historia con medios o actores actuales');



-- CLASF_EDADES
DROP TABLE IF EXISTS clasif_edades;

CREATE TABLE clasif_edades (
    id_clasif_edades int not null auto_increment,
    edad_minima TINYINT NOT NULL CHECK (edad_minima >= 0 AND edad_minima <= 18),
    genero_demografia varchar(50) not null,
    descripcion varchar(500) not null,
    primary key (id_clasif_edades),
    unique key (edad_minima, genero_demografia)
);

INSERT INTO clasif_edades (id_clasif_edades, edad_minima, genero_demografia, descripcion)
    VALUES
    (1, 0 , 'Infantil', 'Libros ilustrados, cuentos sensoriales, álbumes sin texto. Contenido preescolar, educativo básico, animación suave (Apta para todos los públicos).'),
    (2, 0, 'Kodomo','Primeros pasos, historias muy simples'),
    (3, 6, 'Infantil','Primeras lecturas, cuentos ilustrados con capítulos cortos. Animación familiar, documentales de naturaleza, aventuras sin violencia gráfica. (PG: Público General)'),
    (4, 6, 'Kodomo ','Aventuras ligeras, amistad, valores'),
    (5, 12, 'Juvenil','Fantasía juvenil ligera, misterio escolar.PG-13: Acción moderada, ciencia ficción, documentales históricos o científicos'),
    (6, 12,'Shounen','Dirigido a chicos: iniciación, deportes, romance inocente, acción leve'),
    (7, 12, 'Shoujo','Dirigido a chicas: iniciación, deportes, romance inocente, acción leve'),
    (8, 14, 'Young Adult', 'Novelas ligeras de fantasía/isekai estándar. Series juveniles, dramas adolescentes, thrillers suaves, documentales sociales'),
    (9, 14, 'Shounen', 'Dirigido a chicos: temas más complejos, drama, batallas intensas'),
    (10, 14, 'Shoujo', 'Dirigido a chicas: temas más complejos, drama, batallas intensas'),
    (11, 16, 'Juvenil Adulto', 'Novela juvenil madura, ciencia ficción/fantasía oscura, novelas ligeras con violencia o ecchi leve. Terror moderado, drama intenso, lenguaje malsonante, documentales de crímenes.'),
    (12, 16, 'Shounen oscuro', 'Violencia moderada'),
    (13, 16, 'Seinen ligero', 'Psicológico'),
    (14, 16, 'Josei', 'Romance maduro'),
    (15, 18, 'Adulto','Literatura adulta, novela negra, erótica, horror explícito, novelas ligeras sin censura. +18 / R / NC-17: Violencia explícita, sexo, drogas, documentales de temática dura.'),
    (16, 18, 'Seinen','Violencia explícita, gore, contenido sexual.'),
    (17, 18, 'Josei','Temas adultos complejos');

-- TIPOS_LOG (para asociar un cambio a un campo o a un conjunto de campos)
DROP TABLE IF EXISTS tipos_log;

CREATE TABLE tipos_log(
    id_tipo_log int not null auto_increment,
    tipo_log varchar(25) not null,
    descripcion varchar(255) not null,
    primary key (id_tipo_log),
    unique key (tipo_log)
);


INSERT INTO tipos_log (id_tipo_log, tipo_log, descripcion)
    VALUES
    (1, 'estado', 'campo estado del título'),
    (2, 'en_poder_de', 'titulos físicos que cambian de manos'),
    (3, 'ubicacion', 'campo que ayuda a encontrar físicamente un título');



-- GENEROS (genero principal)
DROP TABLE IF EXISTS generos;

create table generos (
	id_genero int not null auto_increment,
    genero varchar(50) not null,
    descripcion VARCHAR(500) not null,
    primary key(id_genero),
    unique key(genero)
);


-- SUBGENEROS 
DROP TABLE IF EXISTS subgeneros;

create table subgeneros (
	id_subgenero int not null auto_increment,
    subgenero varchar(50) not null,
    descripcion VARCHAR(500) not null,
    primary key(id_subgenero),
    unique key(subgenero)
);






-- SAGAS
-- Ej: Los juegos del Hambre, Harry Potter, ...
DROP TABLE IF EXISTS sagas;

CREATE TABLE sagas (
    id_saga int not null auto_increment,
    titulo_saga varchar(100) not null,
    titulo_saga_alternativo varchar(100),
    primary key (id_saga),
    unique key (titulo_saga)
);


-- TITULOS
DROP TABLE IF EXISTS titulos;

CREATE TABLE titulos (
    fk_saga int,
    numero_saga tinyint,
    id_titulo int not null auto_increment,
    titulo varchar(100) not null,
    titulo_alternativo varchar(100),
    numero_temporada tinyint,
    cantidad tinyint, -- Si son tomos, capítulos de una temporada de una serie
    fk_relacion int, -- Para relacionar títulos entre sí
    relacionado_con int, -- id_titulo con el que está relacionado
    fk_tipo_soporte int not null,
    fk_tipo_formato int not null,
    fk_formato int not null,
    fk_clasif_edades int not null,
    fk_genero int not null,
    estudio varchar(50), -- Aplica a películas como las del estudio Ghibli
    anio SMALLINT,
    fk_pais int not null,
    fk_idioma int not null,
    fk_subtitulo int, -- Aplica al audiovisual (películas, series, etc.)
    fk_ubicacion int not null,
    tag_path varchar(255), -- Para ubicar en un path de un HD o etiqueta física
    fk_estado int not null default 1,
    en_poder_de varchar(50) not null default '(yo)',
    fk_tipo_encuadernacion int, -- Aplica a libros, mangas, cómics
    fk_editorial int null, -- Aplica a libros, mangas, cómics
    autor varchar(50), -- Aplica a libros, mangas, cómics
    sinopsis text not null,
    notas VARCHAR(500),
    primary key (id_titulo),
    unique key (titulo, numero_temporada, fk_tipo_soporte, fk_formato, fk_relacion),
    constraint chk_numero_temporada check (
        numero_temporada is null
        or (fk_tipo_formato = 1 and fk_formato in (2,4,6,7,8,9,10,11,12))
    ),
    constraint chk_cantidad check (
        cantidad is null
        or fk_formato in (2,4,6,7,8,9,19,11,12,14,15,16,17)
    ),
    constraint chk_estudio check (
        estudio is null
        or (fk_tipo_formato = 1 and fk_formato = 10)
    ),
    constraint chk_subtitulo check (
        fk_subtitulo is null
        or fk_tipo_formato = 1
    ),
    constraint chk_tipo_encuadernacion check (
        fk_tipo_encuadernacion is null
        or (fk_tipo_soporte = 1 and fk_tipo_formato = 2 and fk_formato in (13, 14, 15, 16, 17, 18))
    ),
    constraint chk_editorial check (
        fk_editorial is null
        or (fk_tipo_soporte = 1 and fk_tipo_formato = 2 and fk_formato in (13, 14, 15, 16, 17, 18))
    ),
    constraint chk_autor check (
        autor is null
        or (fk_tipo_formato = 2 and fk_formato in (13, 14, 15, 16, 17, 18))
    ),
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
    foreign key (fk_clasif_edades) references clasif_edades (id_clasif_edades),
    foreign key (fk_genero) references generos (id_genero)
);



-- GENEROS_POR_TITULOS
DROP TABLE IF EXISTS subgeneros_por_titulos;

CREATE TABLE subgeneros_por_titulos(
	id_subgenero_por_titulo int not null auto_increment,
    fk_titulo int,
    fk_subgenero int not null,
    primary key (id_subgenero_por_titulo),
    foreign key (fk_titulo) references titulos (id_titulo), 
    foreign key (fk_subgenero) references subgeneros (id_subgenero)
);





-- HISTORICO
DROP TABLE IF EXISTS historico;

CREATE TABLE historico (
    id_historico int not null auto_increment,
    fk_tipo_log int not null,
    fk_titulo int not null,
    fecha_ult_modificacion date,
    valor_antes varchar(50),
    valor_despues varchar(50),
    primary key (id_historico),
    foreign key (fk_tipo_log) references tipos_log (id_tipo_log),
    foreign key (fk_titulo) references titulos (id_titulo)
);






-- PERFILES_USUARIO
DROP TABLE IF EXISTS perfiles_usuario;

CREATE TABLE perfiles_usuario (
    id_perfil_usuario int not null auto_increment,
    perfil_usuario varchar(25) not null,
    descripcion varchar(255) not null,
    primary key (id_perfil_usuario),
    unique key (perfil_usuario)
);


INSERT INTO perfiles_usuario (id_perfil_usuario, perfil_usuario, descripcion)
    VALUES
    (1,'Administrador','Acceso total a todo la aplicación, incluida la configuración para crear y editar datos maestros'),
    (2,'Usuario','Acceso al catálogo (obras y titulos) en modo lectura, guardar favoritos y solicitar el prestamo de un título'),
    (3,'Invitado','El resto de usuarios que acceden. No necesitan logarse para acceder al catalogo únicamente en modo sólo lectura');
    



-- USUARIOS
DROP TABLE IF EXISTS usuarios;

CREATE TABLE usuarios (
    fk_perfil_usuario int not null,
    id_usuario int not null auto_increment,
    nombre varchar(50) not null,
    apellidos varchar(50) not null,
    email varchar(100) not null,
    password_usuario varchar(50) not null,
    fecha_creacion datetime not null default current_timestamp,
    primary key (id_usuario),
    unique key (email),
    foreign key (fk_perfil_usuario) references perfiles_usuario (id_perfil_usuario)
); 




INSERT INTO usuarios (fk_perfil_usuario, id_usuario, nombre, apellidos, email, password_usuario, fecha_creacion) 
    VALUES 
    (1, 1, 'admin', 'admin', 'cristina.jimenezpalma@gmail.com', 'admin', current_timestamp),
    (2, 2, 'usuario', 'usuario',  'usuario@usuario.usuario', 'usuario', current_timestamp),
    (3, 3, 'invitado', 'invitado', 'invitado@invitado.invitado', 'invitado', current_timestamp);
    
    

-- FAVORITOS_USUARIOS
DROP TABLE IF EXISTS favoritos_usuarios;

CREATE TABLE favoritos_usuario (
    id_favorito_usuario int not null auto_increment,
    fk_usuario int not null,
    fk_titulo int not null,
    primary key (id_favorito_usuario),
    unique key (fk_usuario, fk_titulo),
    foreign key (fk_usuario) references usuarios (id_usuario),
    foreign key (fk_titulo) references titulos (id_titulo) 
);


-- PETICIONES_USUARIOS
DROP TABLE IF EXISTS peticiones_usuarios;

CREATE TABLE peticiones_usuarios (
    id_peticion_usuario int not null auto_increment,
    fk_usuario int not null,
    fk_titulo int not null,
    primary key (id_peticion_usuario),
    unique key (fk_usuario, fk_titulo),
    foreign key (fk_usuario) references usuarios (id_usuario),
    foreign key (fk_titulo) references titulos (id_titulo) 
);


-- LEIDO_VISTO_USUARIOS
DROP TABLE IF EXISTS leido_visto_usuarios;

CREATE TABLE leido_visto_usuarios (
    id_leido_visto_usuario int not null auto_increment,
    fk_usuario int not null,
    fk_titulo int not null,
    comentario varchar(500),
    primary key (id_leido_visto_usuario),
    unique key (fk_usuario, fk_titulo),
    foreign key (fk_usuario) references usuarios (id_usuario),
    foreign key (fk_titulo) references titulos (id_titulo) 
);

