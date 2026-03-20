--¿Cuántas ventas totales se han registrado en la tabla?--
SELECT COUNT(fecha_venta)
FROM productos_ventas;
--¿Cuántos productos ha vendido cada vendedor? (Muestra el nombre del vendedor y el conteo).--
SELECT vendedor,COUNT(*)
FROM productos_ventas
GROUP BY vendedor;
--¿Cuántas ventas de la categoría 'Audio' ha hecho cada vendedor?--
SELECT vendedor, COUNT(*)
FROM productos_ventas
WHERE categoria = 'Audio'
GROUP BY vendedor;
--¿Cuántos productos de cada categoría ha vendido cada vendedor?--
SELECT categoria,vendedor,COUNT(producto)
FROM productos_ventas
GROUP BY categoria, vendedor;
--Muestra solo a los vendedores que hayan realizado más de 2 ventas en total--



--MIS PRÁCTICAS--
--Muestra todos los datos de las valoraciones donde la nota sea un 0 o un 1 y el comentario no sea nulo--
SELECT*
FROM valoracion_hamburguesa
WHERE (valoracion BETWEEN 0 AND 1) AND opinion IS NOT NULL;
--Lista los nombres de los clientes que se llamen 'Ainhoa' o 'Lorenzo' y que hayan opinado en el año 2024.--SELECT nombre_cliente
FROM valoracion_hamburguesa
WHERE (nombre_cliente LIKE '%Ainhoa%' OR nombre_cliente LIKE '%Lorenzo%') AND LEFT(fecha,4)='2024';
--Saca un listado de todos los ingredientes que contengan la palabra 'salsa' en su nombre, ordenados alfabéticamente.--
SELECT nombre
FROM ingrediente
WHERE nombre LIKE '%salsa%'
ORDER BY nombre;
--Muestra el id_hamburguesa y cuántas valoraciones ha recibido cada una. Solo muestra aquellas que tengan más de 20 valoraciones.--
SELECT id_hamburguesa, COUNT(*) AS valoraciones
FROM valoracion_hamburguesa
GROUP BY id_hamburguesa
HAVING valoraciones>20;
--Suponiendo que el id_hamburguesa nos dice el tipo, calcula el mínimo,--
-- el máximo y la media de calorías de las hamburguesas que sí tengan ese dato relleno.--
SELECT MIN(valor_calorico),
MAX(valor_calorico),
AVG(valor_calorico)
FROM hamburguesa
WHERE valor_calorico IS NOT NULL;
--Muestra el nombre de todas las hamburguesas que contienen el ingrediente 'Cebolla Caramelizada'--
SELECT h.nombre
FROM hamburguesa h
	INNER JOIN hamburguesa_ingrediente hi ON h.id = hi.id_hamburguesa
	INNER JOIN ingrediente i ON hi.id_ingrediente = i.id
WHERE i.nombre LIKE '%Cebolla caramelizada%';

--Saca un listado de los nombres de clientes que han puesto una nota de 0 o 1,--
--junto con el comentario que dejaron y el nombre de la hamburguesa que valoraron.--
SELECT v.nombre_cliente, v.valoracion, h.nombre, v.opinion
FROM valoracion_hamburguesa v
	INNER JOIN hamburguesa h ON v.id_hamburguesa = h.id
WHERE v.valoracion BETWEEN 0 AND 1
ORDER BY v.valoracion ASC;

--Calcula la nota media de las valoraciones para cada hamburguesería. El listado debe mostrar el nombre de la hamburguesería y su nota media,
--pero solo para aquellas cuya media sea superior a 5.--
SELECT hb.nombre, AVG(vh.valoracion)
FROM valoracion_hamburguesa vh
	INNER JOIN hamburguesa h ON vh.id_hamburguesa = h.id
	INNER JOIN hamburgueseria hb ON h.id_hamburgueseria = hb.id
GROUP BY hb.nombre HAVING AVG(vh.valoracion)>5;

--Muestra el nombre de las hamburguesas que no han recibido ninguna valoración todavía--
SELECT h.nombre
FROM valoracion_hamburguesa vh
	RIGHT JOIN hamburguesa h ON vh.id_hamburguesa = h.id
WHERE vh.id_hamburguesa IS NULL;

--Extrae el nombre de los clientes y el año de la fecha en que realizaron su valoración,
--pero solo para las valoraciones hechas en el mes de 'Abril' (04).--
SELECT vh.nombre_cliente, vh.fecha
FROM valoracion_hamburguesa vh
WHERE SUBSTR(vh.fecha,6,2) = '04';

--Muestra el nombre y el valor calórico de la hamburguesa más calórica de la tabla utilizando una subconsulta (sin usar LIMIT).--
SELECT nombre, valor_calorico
FROM hamburguesa
WHERE valor_calorico=
(SELECT MAX(valor_calorico)
FROM hamburguesa);

--Muestra el nombre de la hamburguesa 'Whopper' y, para cada uno de sus ingredientes, muestra la cantidad necesaria y el nombre del ingrediente.--
SELECT i.nombre, hi.cantidad
FROM hamburguesa_ingrediente hi
	INNER JOIN ingrediente i ON hi.id_ingrediente = i.id
	INNER JOIN hamburguesa h ON hi.id_hamburguesa = h.id
WHERE h.nombre LIKE 'Whopper';

--Indica cuántas valoraciones ha recibido cada hamburguesa--
SELECT h.nombre,COUNT(vh.valoracion) AS valoracion
FROM valoracion_hamburguesa vh
INNER JOIN hamburguesa h ON vh.id_hamburguesa= h.id
GROUP BY h.nombre;

--Lo mismo pero diciendo cuántas de cada nota para cada hamburguesa--
SELECT h.nombre,vh.valoracion AS nota, COUNT(vh.valoracion) AS cantidad
FROM valoracion_hamburguesa vh
	INNER JOIN hamburguesa h ON vh.id_hamburguesa= h.id
GROUP BY h.nombre, vh.valoracion
ORDER BY h.nombre ASC, vh.valoracion DESC;