CREATE DATABASE if not exists 02_alquiler_coches;

USE 02_alquiler_coches;

CREATE TABLE marcas (
	id_marca INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
	nombre VARCHAR(45)
);

CREATE TABLE modelos (
	id_modelo INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
	nombre VARCHAR(45),
	fk_marca INT,
	CONSTRAINT marcas FOREIGN KEY (fk_marca)
		REFERENCES marcas (id_marca)
);

CREATE TABLE coches (
	id_coche INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
	fk_modelo INT,
	matricula VARCHAR(15) UNIQUE,
	color VARCHAR(15),
	CONSTRAINT coches FOREIGN KEY (fk_modelo)
		REFERENCES modelos (id_modelo)
);

CREATE TABLE clientes (
	id_cliente INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
	dni VARCHAR(15) UNIQUE,
	nombre VARCHAR(45),
	apellido1 VARCHAR(45),
	apellido2 VARCHAR(45),
	direccion VARCHAR(150),
	telefono VARCHAR(15)
);

CREATE TABLE reservas (
	id_reserva INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
	fk_id_cliente INT,
	CONSTRAINT reservas FOREIGN KEY (fk_id_cliente)
		REFERENCES clientes (id_cliente)
);


CREATE TABLE avalistas (
	fk_id_reserva INT,
	fk_id_cliente INT,
	porcentaje DECIMAL (5,2),
	PRIMARY KEY (fk_id_reserva, fk_id_cliente),
	CONSTRAINT avalistas_reserva FOREIGN KEY (fk_id_reserva)
		REFERENCES reservas (id_reserva),
	CONSTRAINT avalistas_clientes FOREIGN KEY (fk_id_cliente)
		REFERENCES clientes (id_cliente)
);

CREATE TABLE coche_reserva (
	fk_coche INT,
	fk_reserva INT,
	fecha_hora_inicio DATETIME,
	fecha_hora_fin DATETIME,
	precio DECIMAL(10,2),
	kms_inicio INT,
	kms_fin INT,
	combustible_inicio INT,
	combustible_fin INT,
	PRIMARY KEY (fk_coche, fk_reserva),
	CONSTRAINT coche_reserva1 FOREIGN KEY (fk_coche)
		REFERENCES coches (id_coche),
	CONSTRAINT coche_reserva2 FOREIGN KEY (fk_reserva)
		REFERENCES reservas (id_reserva)
);