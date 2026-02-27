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
--