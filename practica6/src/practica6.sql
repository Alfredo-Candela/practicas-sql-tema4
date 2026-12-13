-- Ejercicio 1: países de Europa ordenados por población
SELECT name,
       population
FROM country
WHERE continent = 'Europe'
ORDER BY population DESC;

-- Ejercicio 2: regiones de África sin repetir
SELECT DISTINCT region
FROM country
WHERE continent = 'Africa'
ORDER BY region;

-- Ejercicio 3: películas de 90 a 100 minutos con nota superior a 8
SELECT title,
       runtime,
       vote_average
FROM movies
WHERE runtime BETWEEN 90 AND 100
  AND vote_average > 8
ORDER BY runtime DESC,
         title ASC;

-- Ejercicio 4: películas de alto presupuesto en otros idiomas
SELECT title,
       original_language,
       budget
FROM movies
WHERE original_language NOT IN ('en', 'fr', 'es')
  AND budget > 50000000
ORDER BY budget DESC;

-- Ejercicio 5: accidentes de operadores Air con al menos 100 fallecidos
SELECT operator,
       fatalities,
       location
FROM crash
WHERE operator LIKE 'Air%'
  AND fatalities >= 100
ORDER BY fatalities DESC;

-- Ejercicio 6: países de Oceanía sin año de independencia
SELECT name,
       continent
FROM country
WHERE continent = 'Oceania'
  AND indepyear IS NULL
ORDER BY name;

-- Ejercicio 7: ficha de las películas de El Hobbit y El Señor de los Anillos
SELECT UPPER(title) || ' (' || substr(release_date, 1, 4) || ')' AS ficha,
       vote_average
FROM movies
WHERE title LIKE 'The Lord of the Rings%'
   OR title LIKE 'The Hobbit%'
ORDER BY release_date;

-- Ejercicio 8: accidentes y fallecidos por año
SELECT CAST(substr(datecrash, 7, 4) AS INTEGER) AS anio,
       COUNT(*) AS accidentes,
       SUM(fatalities) AS muertos
FROM crash
GROUP BY anio
HAVING COUNT(*) >= 80
ORDER BY accidentes DESC;

-- Ejercicio 9: países con más de 100 ciudades
SELECT countrycode,
       COUNT(*) AS ciudades,
       SUM(population) AS poblacion_total
FROM city
GROUP BY countrycode
HAVING COUNT(*) > 100
ORDER BY ciudades DESC;

-- Ejercicio 10: ciudades de más de ocho millones de habitantes
SELECT city.name AS ciudad,
       country.name AS pais,
       city.population
FROM city
JOIN country
  ON city.countrycode = country.code
WHERE city.population > 8000000
ORDER BY city.population DESC;

-- Ejercicio 11: películas por duración
WITH peliculas_clasificadas AS (
    SELECT CASE
               WHEN runtime < 90 THEN 'Corta'
               WHEN runtime <= 120 THEN 'Normal'
               ELSE 'Larga'
           END AS tipo_duracion
    FROM movies
    WHERE runtime IS NOT NULL
      AND runtime > 0
)
SELECT tipo_duracion,
       COUNT(*) AS cantidad
FROM peliculas_clasificadas
GROUP BY tipo_duracion
ORDER BY cantidad DESC;

-- Ejercicio 12: accidentes con y sin número de vuelo
SELECT COUNT(*) AS accidentes,
       COUNT(flight_number) AS con_vuelo,
       COUNT(*) - COUNT(flight_number) AS sin_vuelo
FROM crash;

-- Ejercicio 13: idiomas oficiales en al menos cinco países
SELECT language,
       COUNT(*) AS paises
FROM countrylanguage
WHERE isofficial = 'T'
GROUP BY language
HAVING COUNT(*) >= 5
ORDER BY paises DESC,
         language;

-- Ejercicio 14: países con población superior a la media
SELECT name,
       population
FROM country
WHERE population > (
    SELECT AVG(population)
    FROM country
)
ORDER BY population DESC;

-- Ejercicio 15: países africanos sobre la media de esperanza de vida
WITH media_africa AS (
    SELECT ROUND(AVG(lifeexpectancy), 1) AS esperanza_media
    FROM country
    WHERE continent = 'Africa'
)
SELECT country.name,
       country.continent,
       country.lifeexpectancy,
       media_africa.esperanza_media
FROM country
CROSS JOIN media_africa
WHERE country.continent = 'Africa'
  AND country.lifeexpectancy > media_africa.esperanza_media
ORDER BY country.lifeexpectancy DESC;

-- Ejercicio 16: países sudamericanos con ciudades e idiomas
WITH recuento_ciudades AS (
    SELECT countrycode,
           COUNT(*) AS ciudades
    FROM city
    GROUP BY countrycode
),
recuento_idiomas AS (
    SELECT countrycode,
           COUNT(*) AS idiomas
    FROM countrylanguage
    GROUP BY countrycode
)
SELECT country.name,
       recuento_ciudades.ciudades,
       recuento_idiomas.idiomas
FROM country
JOIN recuento_ciudades
  ON country.code = recuento_ciudades.countrycode
JOIN recuento_idiomas
  ON country.code = recuento_idiomas.countrycode
WHERE country.continent = 'South America'
ORDER BY recuento_ciudades.ciudades DESC;

-- Ejercicio 17: accidentes clasificados por supervivientes
SELECT categoria,
       COUNT(*) AS accidentes
FROM (
    SELECT CASE
               WHEN aboard IS NULL OR aboard = 0 THEN 'Sin datos'
               WHEN fatalities = aboard THEN 'Sin supervivientes'
               ELSE 'Con supervivientes'
           END AS categoria
    FROM crash
) AS accidentes_clasificados
GROUP BY categoria
ORDER BY accidentes DESC;

-- Ejercicio 18: operadores con al menos 30 accidentes
SELECT operator,
       COUNT(*) AS accidentes,
       ROUND(AVG(fatalities), 1) AS media_muertos
FROM crash
WHERE operator IS NOT NULL
  AND trim(operator) <> ''
GROUP BY operator
HAVING COUNT(*) >= 30
ORDER BY media_muertos DESC;

-- Ejercicio 19: idiomas con nota media superior a la media global
SELECT original_language,
       COUNT(*) AS peliculas,
       ROUND(AVG(vote_average), 2) AS nota
FROM movies
GROUP BY original_language
HAVING COUNT(*) >= 20
   AND AVG(vote_average) > (
       SELECT AVG(vote_average)
       FROM movies
   )
ORDER BY nota DESC;

-- Ejercicio 20: media por idioma con duración conocida
SELECT original_language,
       AVG(vote_average) AS media
FROM movies
WHERE runtime IS NOT NULL
  AND runtime > 0
GROUP BY original_language
HAVING AVG(vote_average) > 6
   AND COUNT(*) >= 20
ORDER BY media DESC;
