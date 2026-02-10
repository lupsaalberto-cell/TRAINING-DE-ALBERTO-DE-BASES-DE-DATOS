--1 EJERCICIO 1
SELECT c.nombre, c.fecha_inicio, c.fecha_fin, n.nombre_pais FROM competicion c
JOIN nacionalidad n ON c.codpais = n.codpais
WHERE n.nombre_pais like 'Estados Unidos';

--2 EJERCICO 2

SELECT e.fecha, d.nombre AS disciplina, c.nombre AS competicion FROM eventos e  
JOIN disciplinas d ON e.id_disciplina = d.id
JOIN competicion c ON e.id_competicion = c.id
WHERE YEAR(c.fecha_inicio) = 2023
ORDER BY d.distancia;

--3 EJERCICIO 3
SELECT n.nombre_pais, COUNT(a.id) AS cantidad_atletas
FROM atletas a
JOIN nacionalidad n ON a.pais = n.codpais
GROUP BY n.nombre_pais
HAVING cantidad_atletas >= 2
ORDER BY cantidad_atletas DESC;

--6 EJERCICO 6

SELECT nombre FROM disciplinas
WHERE es_masculina = FALSE AND distancia < 600;
--4 EJERCICIO 4
select d.nombre AS disciplina, MIN(r.resultado) AS mejor_tiempo, MAX(r.resultado) AS peor_tiempo
from resultados r 
JOIN eventos e ON r.id_evento = e.id
JOIN disciplinas d ON e.id_disciplina = d.id
JOIN competicion c ON e.id_competicion = c.id
WHERE YEAR(c.fecha_inicio) = 2023
GROUP BY d.nombre;