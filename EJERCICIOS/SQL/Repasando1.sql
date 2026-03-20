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
	
	
	
--Muestra el nombre de los ingredientes y cuántas veces aparecen en total en todas las hamburguesas de la carta.
--Ordena el resultado de mayor a menor frecuencia.
SELECT i.nombre AS ingredientes, COUNT(*)AS frecuencia
FROM hamburguesa_ingrediente hi
	INNER JOIN ingrediente i ON hi.id_ingrediente=i.id
GROUP BY i.nombre
ORDER BY frecuencia DESC;

--Muestra el nombre de las hamburgueserías que tienen al menos una hamburguesa con una nota media superior a 9.
SELECT AVG(vh.valoracion),hm.nombre, h.nombre
FROM valoracion_hamburguesa vh
	INNER JOIN hamburguesa h ON vh.id_hamburguesa=h.id
	INNER JOIN hamburgueseria hm ON h.id_hamburgueseria=hm.id
GROUP BY hm.nombre, h.nombre
HAVING AVG(vh.valoracion)>9;

--Muestra el nombre del cliente y el precio medio de las hamburguesas que ha valorado.
--Solo queremos ver a los clientes que han gastado, de media, más de 15€ por hamburguesa.
SELECT vh.nombre_cliente, AVG(h.precio) AS 'precio_medio'
FROM valoracion_hamburguesa vh
	INNER JOIN hamburguesa h ON vh.id_hamburguesa=h.id
GROUP BY vh.nombre_cliente
HAVING AVG(h.precio)>15
ORDER BY AVG(h.precio) DESC;

--Muestra el nombre de la hamburguesa y el nombre del ingrediente únicamente para aquellas hamburguesas
--que contengan el ingrediente 'Trufa' (o 'Bacon') 
SELECT h.nombre, i.nombre
FROM hamburguesa_ingrediente hi
	INNER JOIN ingrediente i ON hi.id_ingrediente=i.id
	INNER JOIN hamburguesa h ON hi.id_hamburguesa=h.id
WHERE i.nombre= 'Bacon'
ORDER BY h.nombre ASC;

--Muestra el nombre de la hamburguesería que ha recibido más valoraciones en total.
--El resultado debe mostrar una sola fila con dos columnas: el nombre del local y el número total de críticas que tiene.
SELECT hm.nombre, COUNT(vh.valoracion) AS total
FROM valoracion_hamburguesa vh
	INNER JOIN hamburguesa h ON vh.id_hamburguesa=h.id
	INNER JOIN hamburgueseria hm ON h.id_hamburgueseria= hm.id
GROUP BY hm.nombre
ORDER BY total DESC
LIMIT 1;

--Muestra el nombre de la hamburguesería y el número de ingredientes distintos que utiliza en total entre todas sus hamburguesas.
--Ordena los resultados de la que usa más variedad de ingredientes a la que menos
SELECT hm.nombre, COUNT(DISTINCT i.id)
FROM hamburguesa_ingrediente hi
	INNER JOIN hamburguesa h ON hi.id_hamburguesa=h.id
	INNER JOIN ingrediente i ON hi.id_ingrediente= i.id
	INNER JOIN hamburgueseria hm ON h.id_hamburgueseria=hm.id
GROUP BY hm.nombre
ORDER BY COUNT(DISTINCT i.id) DESC;

