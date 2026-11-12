-- Juan Herrador Rello


-- Tarea 1: Creación de usuarios y políticas de conexión y caducidad

-- Una contraseña para ser segura debe contener mayusculas, numeros, simbolos. No usar contraseñas faciles ni repetir contraseña
-- Creacion de usuarios
CREATE USER 'gestor_tienda'@'localhost' IDENTIFIED BY 'gTienda1234+';
CREATE USER 'auditor_externo'@'%' IDENTIFIED BY 'AuditorExter2026*';

-- Hacemos que la contraseña del usuario expire a los 30 dias
ALTER USER 'auditor_externo'@'%' PASSWORD EXPIRE INTERVAL 30 DAY;

-- El usuario no puede usar mas de 1h las conexciones activas
SET BLOBAL wait_timeout = 3600; 



-- Tarea 2: Creación y asignación de roles

CREATE ROLE 'rol_consultor';

-- Permisos de solo lectura al rol_consultor
GRAND SELECT ON tienda_informatica.* TO 'rol_consultor';

-- Darle el Rol al usuario auditor_externo
GRAND 'rol_consultor' TO 'auditor_externo'@'%';



-- Tarea 3: Seguridad mediante Vistas y Privilegios Granulares

-- Creacion de una vista
CREATE VIEW v_tecnicos_activos AS
SELECT id, nombre, especialidad
FROM tecnicos;

-- Concecemos exclusivamente los permisos SELECT de la vista
GRAND SELECT ON v_tecnicos_activos TO gestor_tienda;



-- Tarea 4: Consistencia y control con WITH CHECK OPTION

CREATE VIEW v_articulos_gama_baja AS 
SELECT precio FROM articulos
WHERE precio <= 50.00
WITH CHECK OPTION;



-- Tarea 5: Auditoría, Resolución de Incidencias y Reflexión Crítica (Apartado de Análisis y Razonamiento)

-- 1 Auditoría de privilegios efectivos
SHOW GRANTS FOR 'auditor_externo'@'%';
SELECT CURRENT_ROLE();

-- 2 Reflexión sobre el Principio de Mínimo Privilegio
Conceder TODOS LOS PRIVILEGIOS de una base de datos a todos los usuarios de la aplicación no es recomendable ya que todos ellos podrían hacer cualquier cosa dentro de la base de datos.
Si la aplicación es vulnerable al ataque de inyección SQL sería fácil para el atacante utilizar todos estos permisos para manipular,borrar y consultar datos sensibles.

-- 3 Análisis de comportamiento del CHECK OPTION
El uso del "WITH CHECK OPTION" es para evitar que cualquier dato que no cumpla con los criterios ingrese a la vista.
Si se omite de la "v_articulos_gama_baja" se pueden insertar en la tabla "articulos", artículos que no pertenecen. Estos datos se guardan en la tabla pero no son visibles.

