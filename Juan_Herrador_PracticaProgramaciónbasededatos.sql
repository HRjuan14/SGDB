
USE videojuegos;

ALTER TABLE juego ADD COLUMN edad_recomendada INT;

-- Ejercicio 1
DELIMITER $
DROP PROCEDURE IF EXISTS obtenerJuegosMOBA$
CREATE PROCEDURE obtenerJuegosMOBA()
BEGIN
    SELECT j.*
    FROM juego j
    JOIN genero g ON j.id_genero = g.id_genero
    WHERE g.nombre_genero = 'MOBA';
END$
DELIMITER ;

-- Ejercicio 2
DELIMITER $
DROP PROCEDURE IF EXISTS obtenerJuegosSupercell$
CREATE PROCEDURE obtenerJuegosSupercell()
BEGIN
    SELECT j.*
    FROM juego j
    JOIN desarrollador_juego dj ON j.id_juego = dj.id_juego
    JOIN desarrollador d ON dj.id_desarrollador = d.id_desarrollador
    WHERE d.nombre_desarrollador = 'Supercell';
END$
DELIMITER ;

-- Ejercicio 3
DELIMITER $
DROP PROCEDURE IF EXISTS obtenerJuegosPlayStation$
CREATE PROCEDURE obtenerJuegosPlayStation()
BEGIN
    SELECT DISTINCT j.nombre_juego, g.nombre_genero
    FROM juego j
    JOIN genero g ON j.id_genero = g.id_genero
    JOIN desarrollador_juego dj ON j.id_juego = dj.id_juego
    JOIN plataforma_juego pj ON dj.id_des_juego = pj.id_desarrollador_juego
    JOIN plataforma p ON pj.id_plataforma = p.id_plataforma
    WHERE p.nombre_plataforma = 'PlayStation';
END$
DELIMITER ;

-- Ejercicio 4
DELIMITER $
DROP PROCEDURE IF EXISTS contarJuegos2022$
CREATE PROCEDURE contarJuegos2022(OUT totalJuegos INT)
BEGIN
    SELECT COUNT(DISTINCT dj.id_juego) INTO totalJuegos
    FROM plataforma_juego pj
    JOIN desarrollador_juego dj ON pj.id_desarrollador_juego = dj.id_des_juego
    WHERE pj.anio_lanzamiento = 2022;
END$
DELIMITER ;

-- Ejercicio 5
DELIMITER $
DROP PROCEDURE IF EXISTS porcentajeJuegos2022$
CREATE PROCEDURE porcentajeJuegos2022(OUT porcentaje DECIMAL(5,2))
BEGIN
    DECLARE juegos2022 INT;
    DECLARE totalJuegos INT;

    CALL contarJuegos2022(juegos2022);
    SELECT COUNT(*) INTO totalJuegos FROM juego;

    SET porcentaje = (juegos2022 * 100.0) / totalJuegos;
END$
DELIMITER ;

-- Ejercicio 6
DELIMITER $
DROP PROCEDURE IF EXISTS concatenarCadenas$
CREATE PROCEDURE concatenarCadenas(IN cad1 VARCHAR(200), IN cad2 VARCHAR(200), OUT resultado VARCHAR(400))
BEGIN
    SET resultado = CONCAT(cad1, cad2);
END$
DELIMITER ;

-- Ejercicio 7
DELIMITER $
DROP PROCEDURE IF EXISTS contarJuegosGenero$
CREATE PROCEDURE contarJuegosGenero(IN pGenero VARCHAR(50), OUT totalJuegos INT)
BEGIN
    SELECT COUNT(*) INTO totalJuegos
    FROM juego j
    JOIN genero g ON j.id_genero = g.id_genero
    WHERE g.nombre_genero = pGenero;
END$
DELIMITER ;

-- Ejercicio 8
DELIMITER $
DROP PROCEDURE IF EXISTS juegoConGenero$
CREATE PROCEDURE juegoConGenero(INOUT juegoTexto VARCHAR(255))
BEGIN
    DECLARE vGenero VARCHAR(50);

    SELECT g.nombre_genero INTO vGenero
    FROM juego j
    JOIN genero g ON j.id_genero = g.id_genero
    WHERE j.nombre_juego = juegoTexto
    LIMIT 1;

    SET juegoTexto = CONCAT(juegoTexto, ' - ', IFNULL(vGenero, ''));
END$
DELIMITER ;

-- Ejercicio 9
DELIMITER $
DROP PROCEDURE IF EXISTS contarJuegosPlataformaRango$
CREATE PROCEDURE contarJuegosPlataformaRango(IN pPlataforma VARCHAR(50), IN anioInicio INT, IN anioFin INT, OUT totalJuegos INT)
BEGIN
    SELECT COUNT(DISTINCT dj.id_juego) INTO totalJuegos
    FROM plataforma_juego pj
    JOIN plataforma p ON pj.id_plataforma = p.id_plataforma
    JOIN desarrollador_juego dj ON pj.id_desarrollador_juego = dj.id_des_juego
    WHERE p.nombre_plataforma = pPlataforma
      AND pj.anio_lanzamiento BETWEEN anioInicio AND anioFin;
END$
DELIMITER ;

-- Ejercicio 10
DELIMITER $
DROP PROCEDURE IF EXISTS contarJuegosDesarrollador$
CREATE PROCEDURE contarJuegosDesarrollador(IN pDesarrollador VARCHAR(100), OUT totalJuegos INT)
BEGIN
    SELECT COUNT(*) INTO totalJuegos
    FROM desarrollador_juego dj
    JOIN desarrollador d ON dj.id_desarrollador = d.id_desarrollador
    WHERE d.nombre_desarrollador = pDesarrollador;
END$
DELIMITER ;

-- Ejercicio 11
DELIMITER $
DROP PROCEDURE IF EXISTS actualizarNombreDesarrollador$
CREATE PROCEDURE actualizarNombreDesarrollador(IN pIdDesarrollador INT, IN nuevoNombre VARCHAR(100))
BEGIN
    UPDATE desarrollador
    SET nombre_desarrollador = nuevoNombre
    WHERE id_desarrollador = pIdDesarrollador;
END$
DELIMITER ;

-- Ejercicio 12
DELIMITER $



-- Ejercicio 13
DELIMITER $
DROP PROCEDURE IF EXISTS juegosDesarrolladorPlataforma$
CREATE PROCEDURE juegosDesarrolladorPlataforma(IN pDesarrollador VARCHAR(100), IN pPlataforma VARCHAR(50), OUT mensaje VARCHAR(200))
BEGIN
    DECLARE cantidad INT;

    SELECT COUNT(DISTINCT dj.id_juego) INTO cantidad
    FROM desarrollador_juego dj
    JOIN desarrollador d ON dj.id_desarrollador = d.id_desarrollador
    JOIN plataforma_juego pj ON dj.id_des_juego = pj.id_desarrollador_juego
    JOIN plataforma p ON pj.id_plataforma = p.id_plataforma
    WHERE d.nombre_desarrollador = pDesarrollador
      AND p.nombre_plataforma = pPlataforma;

    IF cantidad = 0 THEN
        SET mensaje = 'No ha desarrollado ninguno';
    ELSE
        SET mensaje = CONCAT('Número de juegos: ', cantidad);
    END IF;
END$
DELIMITER ;

-- Ejercicio 14 (con IF)
DELIMITER $
DROP PROCEDURE IF EXISTS edadRecomendadaIF$
CREATE PROCEDURE edadRecomendadaIF(IN pJuego VARCHAR(200), OUT edad INT)
BEGIN
    DECLARE vGenero VARCHAR(50);

    SELECT g.nombre_genero INTO vGenero
    FROM juego j
    JOIN genero g ON j.id_genero = g.id_genero
    WHERE j.nombre_juego = pJuego
    LIMIT 1;

    IF vGenero = 'Estrategia' THEN
        SET edad = 7;
    ELSEIF vGenero = 'MOBA' THEN
        SET edad = 13;
    ELSEIF vGenero = 'ARPG' THEN
        SET edad = 16;
    ELSEIF vGenero = 'Mundo abierto' THEN
        SET edad = 18;
    ELSE
        SET edad = NULL;
    END IF;
END$
DELIMITER ;

-- Ejercicio 14 (con SWITCH / CASE)
DELIMITER $
DROP PROCEDURE IF EXISTS edadRecomendadaSwitch$
CREATE PROCEDURE edadRecomendadaSwitch(IN pJuego VARCHAR(200), OUT edad INT)
BEGIN
    DECLARE vGenero VARCHAR(50);

    SELECT g.nombre_genero INTO vGenero
    FROM juego j
    JOIN genero g ON j.id_genero = g.id_genero
    WHERE j.nombre_juego = pJuego
    LIMIT 1;

    CASE vGenero
        WHEN 'Estrategia' THEN SET edad = 7;
        WHEN 'MOBA' THEN SET edad = 13;
        WHEN 'ARPG' THEN SET edad = 16;
        WHEN 'Mundo abierto' THEN SET edad = 18;
        ELSE SET edad = NULL;
    END CASE;
END$
DELIMITER ;

-- Ejercicio 15
DELIMITER $
DROP PROCEDURE IF EXISTS juegosPlataformaHastaAnio$
CREATE PROCEDURE juegosPlataformaHastaAnio(IN pPlataforma VARCHAR(50), IN pAnio INT, OUT resultado VARCHAR(200))
BEGIN
    DECLARE total INT;

    SELECT COUNT(DISTINCT dj.id_juego) INTO total
    FROM plataforma_juego pj
    JOIN plataforma p ON pj.id_plataforma = p.id_plataforma
    JOIN desarrollador_juego dj ON pj.id_desarrollador_juego = dj.id_des_juego
    WHERE p.nombre_plataforma = pPlataforma
      AND pj.anio_lanzamiento <= pAnio;

    IF total = 0 THEN
        SET resultado = CONCAT('No hay juegos para la plataforma ', pPlataforma, ' antes del año ', pAnio);
    ELSE
        SET resultado = CAST(total AS CHAR);
    END IF;
END$
DELIMITER ;

-- Ejercicio 16 (con IF)
DELIMITER $
DROP PROCEDURE IF EXISTS cantidadPlataformasIF$
CREATE PROCEDURE cantidadPlataformasIF(IN pJuego VARCHAR(200), OUT mensaje VARCHAR(20))
BEGIN
    DECLARE numPlat INT;

    SELECT COUNT(DISTINCT pj.id_plataforma) INTO numPlat
    FROM plataforma_juego pj
    JOIN desarrollador_juego dj ON pj.id_desarrollador_juego = dj.id_des_juego
    JOIN juego j ON dj.id_juego = j.id_juego
    WHERE j.nombre_juego = pJuego;

    IF numPlat <= 1 THEN
        SET mensaje = 'Pocas';
    ELSEIF numPlat = 2 THEN
        SET mensaje = 'Algunas';
    ELSE
        SET mensaje = 'Muchas';
    END IF;
END$
DELIMITER ;

-- Ejercicio 16 (con SWITCH / CASE)
DELIMITER $
DROP PROCEDURE IF EXISTS cantidadPlataformasSwitch$
CREATE PROCEDURE cantidadPlataformasSwitch(IN pJuego VARCHAR(200), OUT mensaje VARCHAR(20))
BEGIN
    DECLARE numPlat INT;

    SELECT COUNT(DISTINCT pj.id_plataforma) INTO numPlat
    FROM plataforma_juego pj
    JOIN desarrollador_juego dj ON pj.id_desarrollador_juego = dj.id_des_juego
    JOIN juego j ON dj.id_juego = j.id_juego
    WHERE j.nombre_juego = pJuego;

    CASE numPlat
        WHEN 0 THEN SET mensaje = 'Pocas';
        WHEN 1 THEN SET mensaje = 'Pocas';
        WHEN 2 THEN SET mensaje = 'Algunas';
        ELSE SET mensaje = 'Muchas';
    END CASE;
END$
DELIMITER ;

-- Ejercicio 17
DELIMITER $
DROP PROCEDURE IF EXISTS actualizarEdadJuego$
CREATE PROCEDURE actualizarEdadJuego(IN pJuego VARCHAR(200))
BEGIN
    DECLARE vGenero VARCHAR(50);
    DECLARE vEdad INT;

    SELECT g.nombre_genero INTO vGenero
    FROM juego j
    JOIN genero g ON j.id_genero = g.id_genero
    WHERE j.nombre_juego = pJuego
    LIMIT 1;

    IF vGenero = 'Estrategia' THEN
        SET vEdad = 7;
    ELSEIF vGenero = 'MOBA' THEN
        SET vEdad = 13;
    ELSEIF vGenero = 'ARPG' THEN
        SET vEdad = 16;
    ELSEIF vGenero = 'Mundo abierto' THEN
        SET vEdad = 18;
    ELSE
        SET vEdad = NULL;
    END IF;

    UPDATE juego
    SET edad_recomendada = vEdad
    WHERE nombre_juego = pJuego;
END$
DELIMITER ;

-- Ejercicio 18
DELIMITER $
DROP PROCEDURE IF EXISTS mostrarJuegosEdad$
CREATE PROCEDURE mostrarJuegosEdad()
BEGIN
    SELECT
        nombre_juego,
        edad_recomendada,
        IF(edad_recomendada > 18, 'Adultos', 'Otros') AS rango_edad
    FROM juego;
END$
DELIMITER ;

-- Ejercicio 19
DELIMITER $
DROP PROCEDURE IF EXISTS mostrarJuegosAntiguedad$
CREATE PROCEDURE mostrarJuegosAntiguedad()
BEGIN
    SELECT
        j.nombre_juego,
        d.nombre_desarrollador,
        p.nombre_plataforma,
        pj.anio_lanzamiento,
        CASE
            WHEN pj.anio_lanzamiento <= 2015 THEN 'Antiguo'
            WHEN pj.anio_lanzamiento BETWEEN 2016 AND 2020 THEN 'Moderno'
            ELSE 'Nuevo'
        END AS rango_antiguedad
    FROM juego j
    JOIN desarrollador_juego dj ON j.id_juego = dj.id_juego
    JOIN desarrollador d ON dj.id_desarrollador = d.id_desarrollador
    JOIN plataforma_juego pj ON dj.id_des_juego = pj.id_desarrollador_juego
    JOIN plataforma p ON pj.id_plataforma = p.id_plataforma;
END$
DELIMITER ;

-- Ejercicio 20
DELIMITER $






-- Ejercicio 21
DELIMITER $
DROP PROCEDURE IF EXISTS mostrarJuegosEdad99$
CREATE PROCEDURE mostrarJuegosEdad99()
BEGIN
    SELECT
        nombre_juego,
        IFNULL(edad_recomendada, 99) AS edad_recomendada
    FROM juego;
END$
DELIMITER ;

-- Ejercicio 22
DELIMITER $
DROP PROCEDURE IF EXISTS actualizarEdadCase$
CREATE PROCEDURE actualizarEdadCase(IN pJuego VARCHAR(200))
BEGIN
    UPDATE juego j
    JOIN genero g ON j.id_genero = g.id_genero
    SET j.edad_recomendada = CASE g.nombre_genero
        WHEN 'Estrategia' THEN 7
        WHEN 'MOBA' THEN 13
        WHEN 'ARPG' THEN 16
        WHEN 'Mundo abierto' THEN 18
        ELSE j.edad_recomendada
    END
    WHERE j.nombre_juego = pJuego;
END$
DELIMITER ;

-- Ejercicio 23
DELIMITER $
DROP PROCEDURE IF EXISTS asignarEdadSiNula$
CREATE PROCEDURE asignarEdadSiNula(IN pJuego VARCHAR(200), IN pEdad INT)
BEGIN
    UPDATE juego
    SET edad_recomendada = pEdad
    WHERE nombre_juego = pJuego
      AND edad_recomendada IS NULL;
END$
DELIMITER ;

-- Ejercicio 24
DELIMITER $
DROP PROCEDURE IF EXISTS mostrarJuegosOcultarGenero$
CREATE PROCEDURE mostrarJuegosOcultarGenero(IN pGenero VARCHAR(50))
BEGIN
    SELECT
        j.nombre_juego,
        IF(g.nombre_genero = pGenero, NULL, g.nombre_genero) AS nombre_genero
    FROM juego j
    JOIN genero g ON j.id_genero = g.id_genero;
END$
DELIMITER ;
```[cite: 6, 8, 9, 13, 15, 20, 24, 28, 31, 33]