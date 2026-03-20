--USO DE COALESCE: sirve para que a la hora de hacer CONCAT, si hay algún campo nulo, no salga nula toda la fila--
SELECT CONCAT(nombre_cliente,', ',nombre_contacto,', ', COALESCE(apellido_contacto,'')) AS cliente
FROM cliente;

SELECT CONCAT(COALESCE(linea_direccion1,''),', ',COALESCE(linea_direccion2,''),', ', COALESCE(region,'')) AS cliente
FROM cliente;	