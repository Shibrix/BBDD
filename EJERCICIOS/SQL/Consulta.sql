SELECT u.pais, COUNT(r.id_cancion) AS reproducciones
FROM reproduccion r
	INNER JOIN usuario u ON r.id_usuario=u.id
GROUP BY u.pais
ORDER BY reproducciones DESC
LIMIT 1;

SELECT c.titulo, a.titulo AS álbum, COUNT(r.id_cancion) AS reproducciones
FROM cancion c
	INNER JOIN album a ON c.id_album=a.id
	INNER JOIN reproduccion r ON c.id= r.id_cancion
WHERE r.fecha_reproduccion='2023'
GROUP BY c.titulo
ORDER BY reproducciones DESC
LIMIT 1;

SELECT LOWER(a.titulo)AS nombre_album, ar.nombre_completo AS 'nombre_artista'
FROM album a
	LEFT JOIN artista ar ON a.id_artista=ar.id
	LEFT JOIN cancion c ON a.id=c.id_album
	LEFT JOIN reproduccion r ON c.id=r.id_cancion	
WHERE c.id NOT IN(
	SELECT id_cancion
	FROM reproduccion);
	
SELECT u.pais, ROUND(SUM(TIME_TO_SEC(c.duracion))/3600) AS 'horas de reproduccion'
FROM reproduccion r
	INNER JOIN usuario u ON r.id_usuario=u.id
	INNER JOIN cancion c ON r.id_cancion=c.id
GROUP BY u.pais;

SELECT a1.apodo, a1.fecha_nacimiento, SUM(TIME_TO_SEC(c.duracion)/60) AS duracion
FROM artista a1
	LEFT JOIN album a ON a1.id=a.id_artista
	LEFT JOIN cancion c ON a.id=c.id_album
	LEFT JOIN reproduccion r ON c.id= r.id_cancion
GROUP BY a1.apodo
ORDER BY duracion DESC;







