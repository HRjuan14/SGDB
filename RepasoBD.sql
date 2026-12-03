CREATE DATABASE tienda;
USE tienda;

CREATE TABLE clientes(
id INT PRIMARY KEY AUTO_INCREMENT,
nombre VARCHAR(50) NOT NULL,
email VARCHAR(100)  NOT NULL UNIQUE,
edad INT
);


CREATE TABLE productos(
id INT PRIMARY KEY AUTO_INCREMENT,
nombre VARCHAR(50) NOT NULL,
precio DECIMAL (10, 2) NOT NULL,
stock INT NOT NULL
);


CREATE TABLE ventas(
id INT PRIMARY KEY AUTO_INCREMENT,
cliente_id INT NOT NULL,
FOREIGN KEY (cliente_id) REFERENCES clientes(id),
producto_id INT NOT NULL, 
FOREIGN KEY (producto_id) REFERENCES productos(id),
cantidad INT NOT NULL,
fecha DATE NOT NULL DEFAULT CURRENT_DATE
);


INSERT INTO clientes(nombre, email, edad) 
VALUES ('juan', 'juan@gmail.com', 21),
	   ('ana', 'ana@gmail.com', 20),
	   ('pedro', 'pedro@gmail.com', 24);
	   
	   
	   
INSERT INTO productos(nombre, precio, stock)
VALUES ('keyboard', 29.99, 10),
	   ('mouse', 10.99, 25),
	   ('monitor', 299.99, 35);
	   
	   
	   
INSERT INTO ventas(cliente_id, producto_id, cantidad, fecha)
VALUES (1, 2, 3, '2026-07-18'),
	   (1, 2, 3, '2026-12-21'),
	   (1, 2, 3, '2026-06-07');
	   
	   
	   

-- Mostrar todos los clientes.	   
SELECT *
FROM clientes;


-- Mostrar únicamente el nombre y el email de todos los clientes.
SELECT nombre, email
FROM clientes;


-- Mostrar los productos cuyo precio sea mayor de 20.
SELECT nombre, precio
FROM productos
WHERE precio > 20;


-- Mostrar todos los productos ordenados por precio de mayor a menor.
SELECT *
FROM productos
ORDER BY  precio DESC;


-- Mostrar los clientes que tengan una edad mayor o igual a 21 años.
SELECT nombre, edad
FROM clientes
WHERE edad >= 21;


-- Mostrar los productos cuyo nombre empiece por la letra m.
SELECT nombre
FROM productos
WHERE nombre LIKE 'm%';


-- Mostrar el precio máximo de todos los productos.
SELECT MAX(precio)
FROM productos;

-- Mostrar el precio medio de todos los productos.
SELECT AVG(precio)
FROM productos;


-- Mostrar cuántos productos hay en la tabla productos.
SELECT COUNT(precio)
FROM productos;


-- Mostrar cuántos productos hay de cada cantidad de stock.
SELECT stock, COUNT(nombre)
FROM productos
GROUP BY stock;


-- Mostrar el nombre de cada cliente y el nombre del producto que ha comprado.
SELECT cli.nombre, p.nombre
FROM clientes cli
JOIN ventas v
    ON clientes.id = ventas.cliente_id
JOIN productos p
    ON productos.id = ventas.producto_id;

-- Mostrar el nombre de cada cliente y la fecha de sus compras.
SELECT cli.nombre, v.fecha
FROM clientes cli
JOIN ventas v
	ON v.cliente_id = cli.id
	
-- Mostrar el nombre de cada producto y la cantidad total vendida de ese producto.
SELECT pro.nombre, SUM(v.cantidad)
FROM productos pro
JOIN ventas v
	ON pro.id = v.producto_id
GROUP BY pro.nombre


-- Cambiar el precio del producto cuyo nombre sea mouse a 15,99 €.
UPDATE productos
SET precio = 15.99
WHERE nombre = 'mouse';


-- Eliminar el producto cuyo nombre sea keyboard.
DELETE FROM productos
WHERE nombre = 'keyboard';

-- Crear un usuario llamado alumno que pueda conectarse desde localhost y cuya contraseña sea 1234.
CREATE USER 'alumno'@'localhost' IDENTIFIED BY '1234';


-- Dar al usuario alumno permisos para consultar (SELECT) e insertar (INSERT) datos en todas las tablas de la base de datos tienda.
GRANT SELECT, INSERT ON tienda.* TO 'alumno'@'localhost';


-- Quitar al usuario alumno el permiso de insertar datos (INSERT) en todas las tablas de tienda, pero mantener el permiso SELECT.
REVOKE INSERT ON tienda.* FROM 'alumno'@'localhost';


-- Consultar qué permisos tiene actualmente el usuario alumno.
SHOW GRANTS FOR 'alumno'@'localhost';