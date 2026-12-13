-- Ejercicio 1: película con mayor presupuesto
SELECT title,
       budget,
       revenue,
       release_date,
       vote_average
FROM movies
ORDER BY budget DESC
LIMIT 1;

-- Ejercicio 2: clasificación por nota y recuento
WITH peliculas_clasificadas AS (
    SELECT CASE
               WHEN vote_average < 5 THEN 'mala'
               WHEN vote_average < 7 THEN 'regular'
               ELSE 'buena'
           END AS calificacion
    FROM movies
)
SELECT calificacion,
       COUNT(*) AS cantidad_peliculas
FROM peliculas_clasificadas
GROUP BY calificacion
ORDER BY cantidad_peliculas DESC;

-- Ejercicio 3: películas por encima de la media de su idioma
WITH media_por_idioma AS (
    SELECT original_language,
           AVG(vote_average) AS promedio_idioma
    FROM movies
    GROUP BY original_language
)
SELECT movies.title,
       movies.original_language,
       movies.vote_average,
       media_por_idioma.promedio_idioma
FROM movies
JOIN media_por_idioma
  ON movies.original_language = media_por_idioma.original_language
WHERE movies.vote_average > media_por_idioma.promedio_idioma
ORDER BY movies.vote_average DESC;
