CREATE DATABASE PRACTICA_TOTAL;

CREATE TABLE peliculas(
	id_pelicula INT(5)AUTO_INCREMENT,
	titulo VARCHAR(50)NOT NULL,
	genero VARCHAR(20)NOT NULL,
	duracion INT(3)NOT NULL,
	clasificacion VARCHAR(10)NOT NULL,
	CONSTRAINT pk_peliculas PRIMARY KEY(id_pelicula)
);

CREATE TABLE salas(
	id_sala INT(5)AUTO_INCREMENT,
	nombre VARCHAR(50)NOT NULL,
	capacidad INT(3)NOT NULL,
	CONSTRAINT pk_salas PRIMARY KEY(id_sala)
);

CREATE TABLE funciones(
	id_funcion INT(5) AUTO_INCREMENT,
	id_pelicula INT(5) NOT NULL,
	id_sala INT(5)NOT NULL,
	fecha_hora DATETIME NOT NULL,
	precio DECIMAL(4,2)NOT NULL,
	CONSTRAINT pk_funciones PRIMARY KEY(id_funcion),
	CONSTRAINT fk_fun_id_pel_pel_id_pel FOREIGN KEY(id_pelicula) REFERENCES peliculas(id_pelicula)
		ON DELETE CASCADE
		ON UPDATE CASCADE,
	CONSTRAINT fk_fun_id_sal_sal_id_sal FOREIGN KEY(id_sala) REFERENCES salas(id_sala)
		ON DELETE CASCADE
		ON UPDATE CASCADE
);

CREATE TABLE reservas(
	id_reserva INT(5) AUTO_INCREMENT,
	id_funcion INT(5) NOT NULL,
	nombre_cliente VARCHAR(50) NOT NULL,
	cantidad_butacas INT(3) NOT NULL,
	CONSTRAINT pk_reservas PRIMARY KEY(id_reserva),
	CONSTRAINT fk_res_id_res_fun_id_fun FOREIGN KEY(id_funcion) REFERENCES funciones(id_funcion)
		ON DELETE CASCADE
		ON UPDATE CASCADE
);

--EJERCICIOS--
--Muestra el nombre de la sala y el precio de todas las funciones de la película con título 'Inception'.--
SELECT s.nombre, f.precio
FROM funciones f
	INNER JOIN peliculas p ON f.id_pelicula=p.id_pelicula
	INNER JOIN salas s ON f.id_sala=s.id_sala
WHERE p.titulo='Inception';

--Selecciona todos los títulos de las películas que duren más de 120 minutos.--
SELECT titulo, duracion
FROM peliculas
WHERE duracion>120;

--Queremos saber cuánto dinero ha pagado 'Ana R.' en total por su reserva--
SELECT (f.precio*r.cantidad_butacas) AS total
FROM funciones f
	INNER JOIN reservas r ON f.id_funcion=r.id_funcion
WHERE r.nombre_cliente='Ana R.';

--Saca un listado de todas las reservas realizadas--
SELECT r.nombre_cliente, p.titulo, s.nombre, f.fecha_hora
FROM funciones f
	INNER JOIN peliculas p ON f.id_pelicula=p.id_pelicula
	INNER JOIN salas s ON f.id_sala=s.id_sala
	INNER JOIN reservas r ON f.id_funcion=r.id_funcion;
	
--Queremos saber cuántas reservas se han hecho para cada película--
SELECT p.titulo, COUNT(r.id_funcion) AS reservas
FROM funciones f
	INNER JOIN reservas r ON f.id_funcion=r.id_funcion
	INNER JOIN peliculas p ON f.id_pelicula=p.id_pelicula
GROUP BY p.titulo;

--Queremos un informe de ingresos por película. Necesito ver:--
--El título de la película.--
--La recaudación total--
--Ordenado de mayor a menor recaudación.--
SELECT p.titulo, SUM(f.precio*r.cantidad_butacas) AS recaudacion
FROM funciones f
	INNER JOIN peliculas p ON f.id_pelicula=p.id_pelicula
	INNER JOIN reservas r ON f.id_funcion=r.id_funcion
GROUP BY p.titulo
ORDER BY recaudacion DESC;

--El dueño del cine solo quiere ver las películas que han recaudado más de 50€--
SELECT p.titulo, SUM(f.precio*r.cantidad_butacas) AS recaudacion
FROM funciones f
	INNER JOIN peliculas p ON f.id_pelicula=p.id_pelicula
	INNER JOIN reservas r ON f.id_funcion=r.id_funcion
GROUP BY p.titulo
HAVING recaudacion>50;

--Saca un listado de TODOS los títulos de las películas y la cantidad de butacas reservadas.--
