
CREATE DATABASE IF NOT EXISTS;
USE `ac0702`;


CREATE TABLE IF NOT EXISTS `asignacion` (
  `id` int(2) NOT NULL,
  `codigo` int(3) NOT NULL,
  PRIMARY KEY (`id`,`codigo`),
  KEY `fk_asi_cod_proy_cod` (`codigo`),
  CONSTRAINT `fk_asi_cod_proy_cod` FOREIGN KEY (`codigo`) REFERENCES `proyecto` (`codigo`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_asi_id_emp_id` FOREIGN KEY (`id`) REFERENCES `empleado` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- La exportación de datos fue deseleccionada.

-- Volcando estructura para tabla ac0702.empleado
CREATE TABLE IF NOT EXISTS `empleado` (
  `id` int(2) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `dni` char(5) NOT NULL,
  `jefe` int(2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `un_emp_dni` (`dni`),
  KEY `fk_emp_jef_emp_id` (`jefe`),
  CONSTRAINT `fk_emp_jef_emp_id` FOREIGN KEY (`jefe`) REFERENCES `empleado` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- La exportación de datos fue deseleccionada.

-- Volcando estructura para tabla ac0702.proyecto
CREATE TABLE IF NOT EXISTS `proyecto` (
  `codigo` int(3) NOT NULL,
  `nombre` varchar(10) NOT NULL,
  PRIMARY KEY (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;


CREATE TABLE VEHICULO(
	MATRICULA CHAR(7),
	MARCA CHAR(15) NOT NULL,
	MODELO CHAR(25) NOT NULL,
	PERSONA INT(2),
	CONSTRAINT PK_VEHICULO PRIMARY KEY (MATRICULA),
	CONSTRAINT FK_VEH_PER_EMP_ID FOREIGN KEY(PERSONA) REFERENCES EMPLEADO(ID)
		ON DELETE SET NULL
		ON UPDATE CASCADE
);

--METEMOS DATOS--
INSERT INTO VEHICULO (MATRICULA,MARCA,MODELO,PERSONA) VALUES
	('2345AAA','Seat','Altea',NULL),
	('1234BBB','Opel','Astra',NULL),
	('5555CCC','Seat','Ibiza',NULL),
	('9876DDD','Lexus','LC',NULL),
	('1111FFF','Seat','Ibiza',NULL),
	('2222GGG','Opel','Astra',NULL);
	
INSERT INTO EMPLEADO(ID,NOMBRE,DNI,JEFE) VALUES
	(10,'Ana Martín','1111A', NULL),
	(15,'JUAN LOPEZ','2222B', 10),
	(20,'CARMEN DIAZ','3333C', 10),
	(25,'ERNESTO GOMEZ','4444D', 20),
	(30,'SILVIA GONZALEZ','5555E', 15),
	(35,'FERNANDO SIERRA','7777F', 15);
	
INSERT INTO VEHICULO (MATRICULA,MARCA,MODELO,PERSONA) VALUES
	('1234ABC','RENAULT','CLIO',NULL);
	
--Ahora vamos a actualizar datos--	
UPDATE VEHICULO SET MATRICULA= '2217CPZ'
	WHERE MATRICULA='1234ABC';
	
UPDATE VEHICULO
SET MATRICULA='2217CPZ', MARCA= 'Hyundai', MODELO='Getz'
	WHERE MARCA='RENAULT';
	
 UPDATE VEHICULO
    SET MODELO='LEON'
    WHERE MODELO='IBIZA';
	
----Una versión rápida para meter muchos valores--
INSERT INTO VEHICULO VALUES
	('1111AAA','Kia','Stonic',NULL),
	('1111BBB','Dacia','Duster',NULL),
	('1111CCC','Kia','Ceed',NULL);
---------------------------------------------------

UPDATE VEHICULO
	SET MARCA='Porsche', MODELO='Cayenne'
	WHERE MARCA='Lexus';
	
DELETE FROM VEHICULO
	WHERE MARCA='KIA';
	
DELETE FROM VEHICULO
	WHERE MATRICULA='1111AAA' OR MATRICULA='1111BBB';