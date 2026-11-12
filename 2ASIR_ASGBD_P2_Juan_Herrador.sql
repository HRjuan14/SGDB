-- Consulta 1
-- Muestra el nombre y el precio de aquellos artículos que sean, exactamente, el
-- artículo más caro de su respectivo fabricante.

SELECT nombre, precio
FROM articulos a 
WHERE precio = (
    SELECT MAX(precio)
    FROM articulos a2
    WHERE a2.fabricante_id = a.fabricante_id
)

-- Consulta 2
-- Muestra el nombre de los fabricantes que no tienen ningún artículo con un precio inferior o igual a la media general de precios de toda la tienda.
SELECT nombre 
FROM fabricante 
WHERE fabricante_id NOT IN (
    SELECT fabricante_id 
    FROM articulos 
    WHERE precio <= (SELECT AVG(precio) FROM articulos)
);

-- Consulta 3
-- Muestra la descripción y el coste de aquellas reparaciones cuyo coste sea estrictamente superior a la media de las reparaciones realizadas por su propio técnico.
SELECT descripcion_averia, coste_reparacion
FROM reparaciones r
WHERE coste_reparacion > (
    SELECT AVG(coste_reparacion)
    FROM reparaciones
    WHERE tecnico_id = r.tecnico_id
);

-- Consulta 4
-- Muestra el identificador y la especialidad de los técnicos cuya suma total del coste de las reparaciones que han realizado supere el doble de su propio salario.
SELECT id, especialidad
FROM tecnicos t
WHERE COALESCE((
    SELECT SUM(coste_reparacion)
    FROM reparaciones
    WHERE tecnico_id = t.id
), 0) > 2 * salario;

-- Consulta 5
-- Muestra el nombre del fabricante (o fabricantes) que posee el mayor número de artículos registrados en la base de datos.


-- Consulta 7
-- Muestra el nombre y el salario de los técnicos cuyo salario sea inferior a la media salarial de su propia especialidad.
-- salarial de su especialidad
SELECT nombre, salario
FROM tecnicos t
WHERE salario < (
    SELECT AVG(salario)
    FROM tecnicos
    WHERE especialidad = t.especialidad
);

-- Consulta 8
-- Muestra el nombre de los fabricantes cuyo país coincide con el país del fabricante que produce el artículo más caro de toda la tienda.
SELECT nombre
FROM fabricantes
WHERE pais IN (
    SELECT pais
    FROM fabricantes
    WHERE id IN (SELECT fabricante_id
                 FROM articulos
                  WHERE precio = (SELECT MAX(precio)
									FROM articuloS)
    )
);

-- Consulta 9
-- Muestra el nombre y el precio del artículo más barato de entre todos los fabricantes que son originarios de 'Estados Unidos'.
SELECT nombre, precio
FROM articulos
WHERE precio = (
    SELECT MIN(precio)
    FROM articulos
    WHERE fabricante_id IN (
        SELECT id
        FROM fabricantes
        WHERE pais = 'Estados Unidos'
    )
)
AND fabricante_id IN (
    SELECT id
    FROM fabricantes
    WHERE pais = 'Estados Unidos'
);

-- Consulta 10
-- Muestra el identificador del técnico (tecnico_id) que ha acumulado el mayor coste total en reparaciones.
SELECT tecnico_id
FROM reparaciones
GROUP BY tecnico_id
HAVING SUM(coste_reparacion) >= ALL (
    SELECT SUM(coste_reparacion)
    FROM reparaciones
    GROUP BY tecnico_id
);

# Parte 2
-- Consulta 1
SELECT articulos.nombre, fabricantes.nombre
FROM articulos
JOIN fabricantes ON articulos.fabricante_id = fabricantes.id
WHERE articulos.precio > 100;

-- Consulta 2: 
SELECT fabricantes_nombre, articulos_nombre
FROM fabricantes
LEFT JOIN articulos ON fabricantes.id = articulos.fabricante_id;

-- Consulta 4
SELECT reparaciones.descripcion_averia, reparaciones.coste_reparacion, tecnicos.nombre
FROM reparaciones
JOIN tecnicos ON reparaciones.tecnico_id = tecnicos.id
ORDER BY reparaciones.coste_reparacion DESC;

-- Consulta 5
SELECT tecnicos.nombre
FROM tecnicos
LEFT JOIN reparaciones ON tecnicos.id = reparaciones.tecnico_id
WHERE reparaciones.id IS NULL;

-- Consulta 7
SELECT articulos.nombre, fabricantes.nombre
FROM articulos
JOIN fabricantes ON articulos.fabricante_id = fabricantes.id
WHERE fabricantes.pais = 'Estados Unidos'
   OR fabricantes.pais = 'Taiwán';

-- Consulta 9
SELECT fabricantes.nombre, COUNT(articulos.id)
FROM fabricantes
JOIN articulos ON fabricantes.id = articulos.fabricante_id
GROUP BY fabricantes.id
HAVING COUNT(articulos.id) >= 2;


