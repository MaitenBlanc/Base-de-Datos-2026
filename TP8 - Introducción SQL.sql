
/* Ejercicio 1 */
CREATE TABLE empleado (
	DNI INT PRIMARY KEY,
	APELLIDO VARCHAR(40),
	NOMBRE VARCHAR(40),
	GENERO CHAR,
	SUELDO NUMERIC(12, 2)
)

/* Ejercicio 2 */
INSERT INTO empleado (dni, apellido, nombre, genero, sueldo) VALUES
	(25100000,'PEREZ','PABLO','M',18000),
	(29332501,'SLOTOWIAZDA','MARIA','F',35000),
	(19302500,'TENEMBAUN','ENRNESTO','M',22500),
	(33001321,'RINEIRI','EVANGELINA','F',17000),
	(22958543,'DIAZ','XIMENA','F',48000),
	(35254310,'PEREZ LINDO','MATIAS','M',29000),
	(33387695,'RICCA','JAVIER', 'M',29700),
	(25321542,'SIGNORINI','ESTELA' ,'F',45000),
	(27123456,'REZONICO','CONSTANZA' ,'F',31000),
	(13334401,'RETAMAR','JOAQUIN' ,'M',35000),
	(18521456,'GONZALEZ','EXEQUIEL' ,'M',57200),
	(34201201,'RUIZ','ROQUE' ,'M',75000),
	(20369100,'TRAMONTIN','LUDMILA' ,'F',98000);

/* Ejercicio 3 */
CREATE TABLE departamento (
	codigo INT PRIMARY KEY,
	NOMBRE VARCHAR(20)
)

/* Ejercicio 4 */
INSERT INTO departamento VALUES
	(1,'PRODUCCION'),
	(2,'IT'),
	(3,'VENTAS'),
	(4,'DEPOSITO');

/* Ejercicio 5 */
DELETE FROM departamento 
WHERE nombre = 'VENTAS';

/* Ejercicio 6 */
CREATE TABLE trabajapara (
	dni INT PRIMARY KEY,
	codigo INT PRIMARY KEY,
	horas INT,
	PRIMARY/* Ejercicio 1 */
CREATE TABLE empleado (
	DNI INT PRIMARY KEY,
	APELLIDO VARCHAR(40),
	NOMBRE VARCHAR(40),
	GENERO CHAR,
	SUELDO NUMERIC(12, 2)
)

/* Ejercicio 2 */
INSERT INTO empleado (dni, apellido, nombre, genero, sueldo) VALUES
	(25100000,'PEREZ','PABLO','M',18000),
	(29332501,'SLOTOWIAZDA','MARIA','F',35000),
	(19302500,'TENEMBAUN','ENRNESTO','M',22500),
	(33001321,'RINEIRI','EVANGELINA','F',17000),
	(22958543,'DIAZ','XIMENA','F',48000),
	(35254310,'PEREZ LINDO','MATIAS','M',29000),
	(33387695,'RICCA','JAVIER', 'M',29700),
	(25321542,'SIGNORINI','ESTELA' ,'F',45000),
	(27123456,'REZONICO','CONSTANZA' ,'F',31000),
	(13334401,'RETAMAR','JOAQUIN' ,'M',35000),
	(18521456,'GONZALEZ','EXEQUIEL' ,'M',57200),
	(34201201,'RUIZ','ROQUE' ,'M',75000),
	(20369100,'TRAMONTIN','LUDMILA' ,'F',98000);

/* Ejercicio 3 */
CREATE TABLE departamento (
	codigo INT PRIMARY KEY,
	NOMBRE VARCHAR(20)
)

/* Ejercicio 4 */
INSERT INTO departamento VALUES
	(1,'PRODUCCION'),
	(2,'IT'),
	(3,'VENTAS'),
	(4,'DEPOSITO');

/* Ejercicio 5 */
DELETE FROM departamento 
WHERE nombre = 'VENTAS';

/* Ejercicio 6 */
CREATE TABLE trabajapara (
	dni INT,
	codigo INT,
	horas INT,
	PRIMARY KEY (dni, codigo),
	FOREIGN KEY (dni) REFERENCES empleado,
	FOREIGN KEY (codigo) REFERENCES departamento
)

/* Ejercicio 7 */
INSERT INTO trabajapara VALUES
	(25100000,1,15),
	(29332501,2,30),
	(19302500,4,45),
	(33001321,4,20),
	(22958543,1,25),
	(35254310,2,30),
	(33387695,1,50),
	(25321542,1,15),
	(25321542,4,25),
	(27123456,1,12),
	(13334401,4,28),
	(18521456,2,20),
	(34201201,4,18),
	(20369100,1,22);

/* Ejercicio 8 */
UPDATE empleado 
SET sueldo = 45000 
WHERE dni = 13334401;

/* Ejercicio 9 */
/* a) */
SELECT * FROM empleado;

/* b) */
SELECT * FROM empleado WHERE genero = 'M';

/* c) */
SELECT 
  MAX(sueldo) AS mayor_sueldo,
  MIN(sueldo) AS menor_sueldo,
  ROUND(AVG(sueldo), 2) AS promedio_sueldo
FROM empleado;

/* d) */
SELECT * 
FROM empleado
WHERE sueldo > 20000;

/* e) */
SELECT 
ROUND(AVG(e.sueldo), 2) AS promedio_it 
FROM empleado e
JOIN trabajapara t ON e.dni = t.dni
JOIN departamento d ON t.codigo = d.codigo
WHERE d.nombre = 'IT'

/* Otra forma */
SELECT 
ROUND(AVG(e.sueldo), 2) AS promedio_it 
FROM empleado e, trabajapara t, departamento d 
WHERE d.nombre = 'IT' 
AND e.dni = t.dni 
AND t.codigo = d.codigo

/* f) */
SELECT 
SUM(horas)
FROM trabajapara t
JOIN departamento d ON t.codigo = d.codigo
WHERE d.nombre = 'PRODUCCION'

/* Otra forma */
SELECT 
SUM(horas)
FROM trabajapara t, departamento d 
WHERE d.nombre = 'PRODUCCION' AND t.codigo = d.codigo

/* g) */
SELECT e.nombre FROM empleado e
JOIN trabajapara t ON e.dni = t.dni
JOIN departamento d ON t.codigo = d.codigo
WHERE d.nombre = 'DEPOSITO' AND t.horas >= 20

/* Otra forma */
SELECT e.nombre FROM empleado e, trabajapara t, departamento d 
WHERE d.nombre = 'DEPOSITO' 
AND t.horas >= 20
AND t.codigo = d.codigo
AND e.dni = t.dni