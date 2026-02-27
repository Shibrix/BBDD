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