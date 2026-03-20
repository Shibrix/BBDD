--EXAMEN MODELO 1--

--¿Cuántos tipos de quesos existen entre los ingredientes disponibles de las hamburguesas?--
--Indicar su nombre y sus calorias, ordenándolos de más a menos calórico--
SELECT nombre, CONCAT(valor_calorico*1000) AS calorias
FROM ingrediente
WHERE nombre LIKE '%queso%'
ORDER BY calorias DESC;

--Realizar un listado de hamburguesas que pertenecen a la cadena de restaurantes MCDonald's junto a su precio--
--redondeado en euros. No se puede emplear JOIN--
SELECT nombre, CONCAT(ROUND(precio),' €') AS precio
FROM hamburguesa
WHERE id_hamburgueseria =
	(SELECT id
	FROM hamburgueseria
	WHERE nombre = 'McDonald\'s');
--Indicar el nombre y apellidos del mejor cliente, esto es, aquel que más veces ha consumido hamburguesas junto al número de consumiciones realizadas--
SELECT nombre_cliente, COUNT(*) AS consumiciones
FROM valoracion_hamburguesa
GROUP BY nombre_cliente
HAVING COUNT(*) =
	(SELECT MAX(total)
	FROM( 
		SELECT COUNT(*) AS total
		FROM valoracion_hamburguesa
		GROUP BY nombre_cliente) AS sub
	);
--Muestre el título de la receta de la hamburguesa smash como "RECETA SMASH" en un listado de sus ingredientes en mayúsculas, junto a la cantidad--
--de cada uno de ellos de la siguiente forma: INGREDIENTExCANTIDAD--
SELECT UPPER(CONCAT(i.nombre,' x', hi.cantidad)) AS 'RECETA SMASH'
FROM hamburguesa_ingrediente hi 
	INNER JOIN ingrediente i ON hi.id_ingrediente = i.id
	INNER JOIN hamburguesa h ON hi.id_hamburguesa = h.id
WHERE h.nombre LIKE 'smash'
ORDER BY hi.cantidad DESC;


