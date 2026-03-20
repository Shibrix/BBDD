USE NIPPON_BITES;

CREATE TABLE MIEMBRO(
	id_cliente CHAR(1),
	fecha_alta DATE DEFAULT NULL,
	CONSTRAINT pk_miembro PRIMARY KEY(id_cliente)
	);
	
CREATE TABLE MENU(
	id_producto INT(2),
	nombre_producto VARCHAR(25) NOT NULL,
	precio DECIMAL (4,2) NOT NULL,
	CONSTRAINT pk_menu PRIMARY KEY (id_producto)
	);
	
CREATE TABLE VENTAS(
	id_producto INT(2) NOT NULL,
	id_cliente CHAR(1) NOT NULL,
	fecha_pedido DATE NOT NULL,
	CONSTRAINT fk_ven_id_p_men_id_p FOREIGN KEY(id_producto) REFERENCES MENU(id_producto)
		ON DELETE CASCADE
		ON UPDATE CASCADE,
	CONSTRAINT fk_ven_id_c_mie_id_c FOREIGN KEY (id_cliente) REFERENCES MIEMBRO(id_cliente)
		ON DELETE CASCADE
		ON UPDATE CASCADE
	);
	


INSERT INTO MENU VALUES
	(1,'sushi',10.00);
INSERT INTO MENU VALUES
	(2,'curry',15.00);
INSERT INTO MENU VALUES
	(3,'ramen',12.00);
INSERT INTO MENU VALUES
	(4,'noodles',12.00);
	
	
INSERT INTO MIEMBRO VALUES
	('A','2026-01-07'),
	('B','2026-01-09'),
	('C',NULL),
	('D','2020-01-03');


DELETE FROM MENU
	WHERE id_producto=4;
	


UPDATE MIEMBRO
 SET fecha_alta='2024-01-03'
	WHERE id_cliente='D';
	
UPDATE MIEMBRO
 SET fecha_alta='2025-01-03'
	WHERE id_cliente='D';
	

SELECT*FROM VENTAS;

--Generar los distintos posibles menús a partir de los productos disponibles, con primero, segundo y postre (mochis variados de 3,5 €)--
--indicando el valor final del menú--
SELECT CONCAT('1º. ',m1.nombre_producto) AS primeros, CONCAT('2º. ', m2.nombre_producto) AS segundos,
'Mochis variados' AS postre, CONCAT(m1.precio+m2.precio+3.5,' €') AS total
FROM menu m1
	CROSS JOIN menu m2
WHERE m1.id_producto<>m2.id_producto;

