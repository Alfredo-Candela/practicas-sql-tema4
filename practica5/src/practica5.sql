-- Ejercicios 1-3: corregir errores de GROUP BY y HAVING
-- 1. title no está agrupado ni agregado; se elimina del SELECT.
SELECT original_language,
       COUNT(*) AS cantidad
FROM movies
GROUP BY original_language;

-- 2. AVG se calcula después de WHERE; se filtra con HAVING.
SELECT original_language,
       AVG(vote_average) AS media
FROM movies
GROUP BY original_language
HAVING AVG(vote_average) > 7;

-- 3. GROUP BY y HAVING deben aparecer antes de ORDER BY.
SELECT status,
       COUNT(*) AS cantidad
FROM movies
GROUP BY status
HAVING COUNT(*) > 3
ORDER BY cantidad DESC;

-- Ejercicios 4-6: corregir NULL, filtros y datos sin valor
-- 4. NULL se comprueba con IS NULL.
SELECT COUNT(*) AS sin_duracion
FROM movies
WHERE runtime IS NULL;

-- 5. IN comprueba ambos idiomas sin confundir OR con texto.
SELECT original_language,
       COUNT(*) AS cantidad
FROM movies
WHERE original_language IN ('es', 'fr')
GROUP BY original_language;

-- 6. En esta base, revenue = 0 significa que no hay dato de ingresos.
SELECT AVG(revenue) AS media_ingresos
FROM movies
WHERE revenue > 0;

-- Ejercicios 7-10: consultas desde cero
-- 7. Idiomas con más de 20 películas.
SELECT original_language,
       COUNT(*) AS cantidad
FROM movies
GROUP BY original_language
HAVING COUNT(*) > 20
ORDER BY cantidad DESC;

-- 8. Idiomas con al menos 5 películas y media superior a 6.5.
SELECT original_language,
       COUNT(*) AS cantidad,
       AVG(vote_average) AS media
FROM movies
WHERE vote_count >= 50
GROUP BY original_language
HAVING COUNT(*) >= 5
   AND AVG(vote_average) > 6.5
ORDER BY media DESC;

-- 9. Duración media por idioma, sin duraciones desconocidas.
SELECT original_language,
       AVG(runtime) AS duracion_media
FROM movies
WHERE runtime > 0
GROUP BY original_language
HAVING COUNT(*) >= 20
ORDER BY duracion_media DESC;

-- 10. Películas sin tagline.
SELECT COUNT(*) AS sin_tagline
FROM movies
WHERE tagline IS NULL;
