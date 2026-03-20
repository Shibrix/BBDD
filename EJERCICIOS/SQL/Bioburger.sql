--Mostrar todas las valoraciones de hamburguesas de las personas cuyo nombre sean algo josé o algo maría y les parezcan algo ricas--
SELECT*
FROM valoracion_hamburguesa
WHERE (opinion LIKE'%rica%') AND ((nombre_cliente LIKE'%jose%')OR(nombre_cliente LIKE'%maria%'));

SELECT*
FROM valoracion_hamburguesa
WHERE (nombre_cliente LIKE'%jose%'OR nombre_cliente LIKE'%maria%')
AND (opinion LIKE '%rica%');

--Mostrar todas las valoraciones donde la nota sea notable--
SELECT*
FROM valoracion_hamburguesa
WHERE valoracion BETWEEN 7 AND 8;

--listar todos las hamburguesas cuyo valor calórico desconocemos--
SELECT*
FROM hamburguesa
WHERE valor_calorico IS NULL;

--Realizar un listado de todos los quesos disponibles en el sistema--
SELECT*
FROM ingrediente
WHERE nombre LIKE '%queso%';

--¿Cuánto pagaríamos por una hamburguesa de cada tipo?--
SELECT SUM(precio)
FROM hamburguesa;

--¿Cuál es la hamburguesa más cara de la carta?
SELECT*
FROM hamburguesa
WHERE precio=(
	SELECT MAX(precio)
	FROM hamburguesa
);
--¿Valor calórico medio de las hamburguesas?--
SELECT AVG(valor_calorico)
FROM hamburguesa;

--Hamburguesa que tiene las máximas calorías?--
SELECT AVG(valor_calorico)
FROM hamburguesa;

--Mínimo, máximo y media de calorías--
SELECT MIN(valor_calorico) AS minimo,
MAX(valor_calorico) AS maximo,
AVG(valor_calorico) AS media
FROM hamburguesa;

--cUÁNTAS HAMBURGUESAS HAY A PARTIR DE SU VALOR CALÓRICO--
SELECT COUNT(valor_calorico)
FROM hamburguesa;

--cUÁNTAS HAMBURGUESAS HAY A PARTIR DE SU clave primaria--
SELECT COUNT(*)
FROM hamburguesa;

--Conteo de valoraciones para cada hamburguesa--
SELECT valoracion, COUNT(*)
FROM valoracion_hamburguesa
GROUP BY valoracion;

--para cada hamburguesería, cuántas hamburhuesas tiene--
SELECT id_hamburgueseria,COUNT(id)
FROM hamburguesa
GROUP BY id_hamburgueseria;

--cuantas valoraciones positivas se han dado cada mes--
SELECT SUBSTR(fecha,6,2) AS mes, COUNT(id)
FROM valoracion_hamburguesa
WHERE valoracion >= 5
GROUP BY mes;

--Sabiendo que la whopper es la hamburguesa número 1, indicar cuántos ingredientes tiene--
SELECT SUM(cantidad)
FROM hamburguesa_ingrediente
WHERE id_hamburguesa=1;

--Lo mismo pero cuántos ingredientes distintos--
SELECT id_ingrediente, COUNT(*)
FROM hamburguesa_ingrediente
WHERE id_hamburguesa=1;

--contar cuántos ingredientes hay por rango de calorías--
SELECT ROUND(valor_calorico/100) AS rango, COUNT(*)
FROM ingrediente
GROUP BY rango;

--Todas las hamburguesas cuyas calorías medias superan la media total--
--Que notas de las valoraciones de las hamburguesas ha sido votada más de 100 veces--
SELECT valoracion, COUNT(valoracion) AS cuenta
FROM valoracion_hamburguesa
GROUP BY valoracion HAVING cuenta> 100;

--Todas las hamburguesas cuya receta incluye más de 7 ingredientes--
SELECT id_hamburguesa, SUM(cantidad) AS cantidad
FROM hamburguesa_ingrediente
GROUP BY id_hamburguesa HAVING cantidad>7;

--Meses con sus notas y cantidad de cada nota--
SELECT SUBSTR(fecha,6,2) AS mes, valoracion AS nota, COUNT(valoracion) AS cantidad
FROM valoracion_hamburguesa
GROUP BY mes, nota HAVING cantidad>12;

--Mostrar un listado de las valoraciones con las notas ascendente y los nombres de usuario descendentes--
SELECT valoracion, nombre_cliente
FROM valoracion_hamburguesa
ORDER BY valoracion, nombre_cliente DESC;

--Las 3 hamburguesas más calóricas y nombre ascendente--
SELECT*
FROM hamburguesa
ORDER BY valor_calorico DESC, nombre ASC
LIMIT 3;

--Las 3 hamburguesas menos calóricas y nombre ascendente--
SELECT*
FROM hamburguesa
WHERE valor_calorico IS NOT NULL
ORDER BY valor_calorico ASC, nombre ASC
LIMIT 3;

--LA mayor valoracion que hay de una hamburguesa--
SELECT*
FROM valoracion_hamburguesa
ORDER BY valoracion DESC
LIMIT 1;

--Todas las valoraciones que superan a la media de valoraciones--
--Todas las hamburguesas que son aptas para intolerantes a la lactosa--
/*Primero hay que coger el id de los ingredientes que sean queso, después comparar este id con el id de hamburguesa que contengan
queso, después de esa lista hay que decirle que me liste las que no, ya con el nombre de la hamburguesa*/
SELECT*
FROM hamburguesa
WHERE id NOT IN(
	SELECT id_hamburguesa
	FROM hamburguesa_ingrediente
	WHERE id_ingrediente IN(
		SELECT id
		FROM ingrediente
		WHERE nombre LIKE '%queso%'));
		
--Calcular la nota media de la cadena burger king a partir de la nota media que han recibido las hamburguesas--
SELECT AVG(valoracion)
FROM valoracion_hamburguesa
WHERE id_hamburguesa IN(
	SELECT id
	FROM hamburguesa
	WHERE id_hamburgueseria = (	
		SELECT id
		FROM hamburgueseria
		WHERE nombre = 'Burguer King'));
		
--Mostrar todas las valoraciones cuya nota coincide con la maxima valoracion--
SELECT *
FROM valoracion_hamburguesa
WHERE valoracion = (		
	SELECT MAX(valoracion)
	FROM valoracion_hamburguesa);
	
--Ver si hay alguien que haya tomado más de una vez una hamburguesa--SELECT nombre_cliente, COUNT(*)
FROM valoracion_hamburguesa
GROUP BY nombre_cliente
HAVING COUNT(*)>1;

--Y ahora decir qué dos hamburguesas comió esta persona--
SELECT id_hamburguesa, nombre_cliente
FROM valoracion_hamburguesa
WHERE nombre_cliente IN(
	SELECT nombre_cliente
	FROM valoracion_hamburguesa
	GROUP BY nombre_cliente
	HAVING COUNT(valoracion)>1);
	
--CLÁUSULAS ANY Y ALL--
Se usan con subconsultas. El ANY sólo actúa si su subconsulta devuelve algún dato, para que el programa no tenga que dar pasadas de más a la BBDD

--EJERCICIOS CON JOIN--
--Sacar la receta de la Whopper, ingredientes y cantidades--
SELECT h.nombre, i.nombre, hi.cantidad
FROM hamburguesa h
	INNER JOIN hamburguesa_ingrediente hi ON h.id = hi.id_hamburguesa
	INNER JOIN ingrediente i ON i.id = hi.id_ingrediente
WHERE h.nombre LIKE 'Whopper';

--usando join, decir los ingrediente que no se utilizan en ninguna hmaburguesa--
SELECT *
FROM ingrediente i
	LEFT JOIN hamburguesa_ingrediente hi ON hi.id_ingrediente= i.id
WHERE hi.id_ingrediente IS NULL;--HACEMOS EL OUTER JOIN PARA VER PRECISAMENTE LOS QUE NO ESTÁN EN LAS HAMBURGUESAS

--indicar qué cantidad de dinero se gastó cada cliente durante la celebración del año nuevo lunar(7/1/2025)--
SELECT mi.id_cliente,SUM(m.precio)
FROM ventas v
	INNER JOIN miembro mi ON v.id_cliente = mi.id_cliente
	INNER JOIN menu m ON v.id_producto = m.id_producto	
WHERE v.fecha_pedido = '2025/01/07'
GROUP BY mi.id_cliente;

--Realizar un listado d qué hamburguesas obtuvieron una nota de 10. Sólo se pueden usar joins--
SELECT DISTINCT h.nombre
FROM hamburguesa h
	INNER JOIN valoracion_hamburguesa v ON h.id = v.id_hamburguesa
WHERE v.valoracion = 10;

--Lista el nombre y la receta de la hamburguesa mejor valorada--
SELECT DISTINCT h.nombre, i.nombre, hi.cantidad
FROM hamburguesa h
	INNER JOIN valoracion_hamburguesa v ON h.id = v.id_hamburguesa
	INNER JOIN hamburguesa_ingrediente hi ON h.id = hi.id_hamburguesa
	INNER JOIN ingrediente i ON hi.id_ingrediente = i.id
WHERE v.valoracion = 10
GROUP BY h.nombre,i.nombre;
--Esto era lo que pedía exactamente, con la mejor valorada. Yo directamente he averiguado las que son igual a 10--
SELECT h.nombre, top.val_media, hi.cantidad, hi.id_ingrediente
FROM hamburguesa h
	INNER JOIN 
(SELECT id_hamburguesa, AVG(valoracion) AS val_media
FROM valoracion_hamburguesa
GROUP BY id_hamburguesa
ORDER BY val_media DESC
LIMIT 1) top ON top.id_hamburguesa = h.id
INNER JOIN hamburguesa_ingrediente hi ON hi.id_hamburguesa = h.id
INNER JOIN ingrediente i ON i.id = hi.id_ingrediente;

--Crear vista llamada cocinero que muestre sólo las hamburguesas de Goiko grill--
CREATE VIEW v_cocinero AS
	SELECT nombre
	FROM hamburguesa
	WHERE id_hamburgueseria = (
		SELECT id
		FROM hamburgueseria
		WHERE nombre='Goiko Grill'
	);


--Crear otra vista de contable, con el nombre de la hamburguesa, el precio con € y el número de ingredientes--
CREATE VIEW v_contable AS
SELECT h.nombre AS nombre_hamburguesa, CONCAT(h.precio,' €') AS 'precio(€)', COUNT(hi.cantidad) AS 'n_ingredientes'
FROM hamburguesa_ingrediente hi
	INNER JOIN ingrediente i ON hi.id_ingrediente = i.id
	INNER JOIN hamburguesa h ON hi.id_hamburguesa = h.id
GROUP BY h.nombre
ORDER BY h.nombre ASC;

--PARA METER DATOS CON UNA SUBSELECT, PRIMERO CREAMOS LA TABLA CONCRETA EN VACÍO Y DESPUÉS HACEMOS ESTO:--
INSERT INTO hamburguesa2
	SELECT*FROM hamburguesa;
	
--ACTUALIZAR LA NOTA DE CADA UNA DE LAS HAMBURGUESERÍAS A PARTIR DE LA NOTA MEDIA DE SUS HAMBURGUESAS--
valoracion hamburguesa, hamburguesa y hamburguesería
ejemplo: cosmin le pone un 10 a la hamburguesa 1, María un 7 y Pablo un 7,7

UPDATE valoracion_hamburgueseria
SET valoracion=(
	SELECT AVG(vh.valoracion)
FROM valoracion_hamburguesa vh
	INNER JOIN hamburguesa h ON vh.id_hamburguesa=h.id
	INNER JOIN hamburgueseria ha ON h.id_hamburgueseria= ha.id
WHERE ha.nombre = 'McDonald\'s')
WHERE id_hamburgueseria =(SELECT id FROM hamburgueseria WHERE nombre= 'McDonald\'s');

--calcular valor REAL de calorias de una hamburguesa a partir de las calorias de sus ingredientes--
SELECT SUM(i.valor_calorico*hi.cantidad) AS total
FROM hamburguesa_ingrediente hi
	INNER JOIN ingrediente i ON hi.id_ingrediente=i.id
	INNER JOIN hamburguesa h ON hi.id_hamburguesa=h.id
WHERE h.nombre = 'BBQ Burguer';

--CROSS JOIN--
SELECT*
FROM valoracion_hamburguesa	vh
	CROSS JOIN valoracion_hamburguesa vh1 ON vh.;

--OBTENER UN LISTADO DE POSIBLES PAREJAS QUE ACUDIERON EL MISMO DÍA (14-02-2024) A TOMAR UNA HAMBURGUESA-- 
SELECT *
FROM valoracion_hamburguesa vh1 	
CROSS JOIN valoracion_hamburguesa vh2
WHERE vh1.fecha = '2024-02-14' AND vh2.fecha = '2024-02-14' 
	AND vh1.id <> vh2.id;
	
--LO MISMO QUE LO DE ANTES PERO QUE HAYAN COINCIDIDO EN LA MISMA HAMBURGUESERÍA--
SELECT hm1.nombre, vh1.nombre_cliente, h1.nombre, hm2.nombre, vh2.nombre_cliente
FROM valoracion_hamburguesa vh1
 	CROSS JOIN valoracion_hamburguesa vh2
	INNER JOIN hamburguesa h1 ON vh1.id_hamburguesa = h1.id
	INNER JOIN hamburguesa h2 ON vh2.id_hamburguesa = h2.id
	INNER JOIN hamburgueseria hm1 ON h1.id_hamburgueseria = hm1.id
	INNER JOIN hamburgueseria hm2 ON h2.id_hamburgueseria = hm2.id
WHERE vh1.fecha = '2024-02-14' AND vh2.fecha = '2024-02-14' 
	AND vh1.id <> vh2.id AND hm1.id = hm2.id;
	
--Lo hacemos así porque hay que obtener los datos 2 veces porque es sobre sí misma la consulta--

--CROSS JOIN--
--generar combinaciones de hamburguesas (generar una nueva hamburguesa) a partir de los ingredientes, que tenga 3 ingredientes y uno de ellos
--al menos sea pan
SELECT i1.nombre AS 'ingrediente_1', i2.nombre AS 'ingrediente_2', i3.nombre AS 'ingrediente_3'
FROM ingrediente i1
	CROSS JOIN ingrediente i2
	CROSS JOIN ingrediente i3
WHERE (i1.nombre LIKE 'Pan%' OR i2.nombre LIKE 'Pan%' OR i3.nombre LIKE 'Pan%') 
AND i1.nombre<>i2.nombre OR i1.nombre<>i3.nombre OR i2.nombre<>i3.nombre);

--Otro ejercicio: crear usuario para bioburger(permiso leer SELECT), nippon(leer SELECT y actualizar UPDATE) y jardineria(meter INSERT y leer SELECT)
 CREATE USER 'usr_bioburguer'@'localhost' IDENTIFIED BY 'bioburger';
  GRANT SELECT ON bioburguer.* TO 'usr_bioburguer'@'localhost';
CREATE USER 'usr_nippon'@'localhost' IDENTIFIED BY 'nippon';
GRANT SELECT,UPDATE ON nippon_bites.* TO 'usr_nippon'@'localhost';
 CREATE USER 'usr_jardineria'@'localhost' IDENTIFIED BY 'jardineria';
GRANT INSERT,SELECT ON jardineria.* TO 'usr_jardineria'@'localhost';