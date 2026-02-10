CREATE DATABASE REPASANDO1;
USE REPASANDO1;

CREATE TABLE instructores(
	id INT(3),
	nombre VARCHAR(20) NOT NULL,
	especilidad VARCHAR(50),
	CONSTRAINT pk_instructores PRIMARY KEY (id)
);

CREATE TABLE cursos(
	id INT(4),
	titulo VARCHAR(50) NOT NULL,
	precio DECIMAL(4,2),
	id_instructores INT(3) NOT NULL,
	CONSTRAINT pk_cursos PRIMARY KEY (id),
	CONSTRAINT fk_cur_id_ins_id FOREIGN KEY (id_instructores) REFERENCES instructores (ID)
		ON DELETE RESTRICT
		ON UPDATE CASCADE
	);
	
CREATE TABLE estudiantes(
	id INT(5),
	nombre VARCHAR(20),
	email VARCHAR(50) NOT NULL,
	CONSTRAINT pk_estudiantes PRIMARY KEY (id),
	CONSTRAINT un_ema UNIQUE (email)
);

CREATE TABLE inscripciones(
	id INT(3),
	id_cursos INT(4) NOT NULL,
	id_estudiantes INT(5) NOT NULL,
	fecha_inscripción DATE,
	CONSTRAINT pk_inscripciones PRIMARY KEY (id),
	CONSTRAINT fk_ins_idc_cur_id FOREIGN KEY (id_cursos) REFERENCES cursos (id)
		ON DELETE CASCADE
		ON UPDATE CASCADE,
	CONSTRAINT fk_ins_ide_est_id FOREIGN KEY (id_estudiantes) REFERENCES estudiantes (id)
		ON DELETE CASCADE
		ON UPDATE CASCADE
	);
);

INSERT INTO instructores(id,nombre,especilidad) VALUES
	(1,'Juan','Bases de Datos'),
	(2,'Emilio','Desarrollo Web');
	
INSERT INTO cursos(id,titulo,precio,id_instructores) VALUES
	(1,'SQL desde cero y PostgreSQL avanzado',50.45,1),
	(2,'React para principiantes',20.50,2);
	
INSERT INTO estudiantes(id,nombre,email) VALUES
	(1,'Pepito','pepito@gmail.com'),
	(2,'Macarena','macarena@gmail.com');
	
INSERT INTO inscripciones(id,id_cursos,id_estudiantes,fecha_inscripción) VALUES
	(1,1,1,2025-01-25),
	(2,2,2,2025-02-01);
	
ALTER TABLE instructores
	ADD COLUMN biografia TEXT(300);

UPDATE cursos
	SET precio = 55.50
	WHERE id=1;

DELETE FROM instructores
	WHERE id IN(1,2);
	
DELETE FROM cursos
	WHERE id_instructores IN(1,2);
	
DELETE FROM inscripciones
	WHERE id_estudiantes=2;