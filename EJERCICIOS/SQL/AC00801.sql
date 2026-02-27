
DROP DATABASE IF EXISTS proyecto;
CREATE DATABASE IF NOT EXISTS proyecto; 
USE proyecto;

CREATE TABLE empleado (
	id INT AUTO_INCREMENT,
	nombre VARCHAR (100) NOT NULL,
	dni CHAR (9) NOT NULL,
	jefe INT,
   CONSTRAINT pk_empleado PRIMARY KEY (ID),
   CONSTRAINT fk_emp_jef_emp_id FOREIGN KEY (jefe) REFERENCES empleado (id)
		ON DELETE SET NULL
		ON UPDATE CASCADE,
   CONSTRAINT un_emp_dni UNIQUE (dni)   
);

CREATE TABLE proyecto (
	codigo VARCHAR (20),
   nombre VARCHAR (100),
	CONSTRAINT pk_proyecto PRIMARY KEY (codigo)
);

CREATE TABLE vehiculo (
	matricula VARCHAR (8),
	marca VARCHAR (50),
	modelo VARCHAR (50),
	color ENUM ('Blanco','Negro','Otro') NOT NULL,
	precio DECIMAL (8,2),
	persona INT,
   CONSTRAINT pk_vehiculo PRIMARY KEY (matricula),
   CONSTRAINT fk_veh_per_emp_id FOREIGN KEY (persona) REFERENCES empleado (id)
		ON DELETE SET NULL
		ON UPDATE CASCADE,
	CONSTRAINT chk_color CHECK (color <> ''),
	CONSTRAINT chk_precio CHECK (precio > 1000)
);

CREATE TABLE asignacion (
    id INT NOT NULL,
    codigo VARCHAR(20) NOT NULL,
	CONSTRAINT pk_asignacion PRIMARY KEY (id, codigo),
	CONSTRAINT fk_asi_id_emp_id FOREIGN KEY (id) REFERENCES empleado(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
   CONSTRAINT fk_asi_cod_pro_cod FOREIGN KEY (codigo) REFERENCES proyecto(codigo)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);




INSERT INTO vehiculo (matricula,marca,modelo,color,precio,persona) VALUES
	('2345AAA','Seat','Altea','Blanco','10000,00', NULL),
	('1234BBB','Opel','Astra','Negro','20000,00', 15),
	('5555CCC','Seat','Ibiza','Blanco','30000,30', NULL),
	('9876DDD','Lexus','LC','Negro','40000,00', 10),
	('1111FFF','Seat','Ibiza','Otro','12345,00', NULL),
	('2222GGG','Opel','Astra','Otro','12340,00', 20);
	
INSERT INTO empleado (id, nombre, dni, jefe) VALUES
	('10','ERNESTO GOMEZ','1111A',NULL),
	('15','JUAN LOPEZ','2222B','10'),
	('20','CARMEN DIAZ','3333C','10'),
	('25','ERNESTO GOMEZ','4444D','20'),
	('30','SILVIA GONZALEZ','5555E','15'),
	('35','FERNANDO SIERRA','7777F','15');
	
INSERT INTO proyecto (codigo,nombre) VALUES
	('101','GRIS'),
	('102','BLANCO'),
	('103','NEGRO'),
	('104','VERDE');

INSERT INTO asignacion (id, codigo) VALUES
	(10,101),
	(15,101),
	(20,101),
	(10,102),
	(15,102),
	(30,102),
	(35,102),
	(20,103);
	
UPDATE vehiculo
SET persona = NULL
WHERE matricula='1234BBB';

UPDATE vehiculo
SET precio= (precio)+1000;

DELETE FROM empleado
WHERE nombre='ANA MARTIN'

UPDATE empleado
SET nombre='ANA MARTIN'
WHERE id=10;

UPDATE empleado
SET JEFE=NULL
WHERE id=15;

UPDATE empleado
SET JEFE=15
WHERE id=20;

UPDATE asignacion
SET codigo=104
WHERE id=20 AND codigo=101;

DELETE FROM vehiculo
WHERE persona IS NULL;