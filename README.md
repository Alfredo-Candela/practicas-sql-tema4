# Practicas SQL - Tema 4

Cada practica contiene sus consultas en `src/`, sus bases de datos locales en `data/` y la documentacion de uso de IA en `docs/`.

## Estructura

```text
practica1/
  src/practica1.sql
  docs/IA.docx
practica2/
  src/practica2.sql
  docs/IA.docx
practica3/
  src/practica3.sql
  docs/IA.docx
practica4/
  src/practica4.sql
  docs/IA.docx
practica5/
  src/practica5.sql
  docs/IA.docx
practica6/
  src/practica6.sql
  docs/IA.docx
```

Las carpetas `data/` y las bases de datos se mantienen localmente y estan excluidas por `.gitignore`; no se suben al repositorio. Coloca en ellas las bases indicadas en los enunciados.

## Practicas

- **Practica 1:** creacion de `ParaiZooHuesped` e insercion de los cinco animales.
- **Practica 2:** diez consultas SQL sobre `movies`.
- **Practica 3:** consultas sobre `movies`; el ejercicio 3 queda documentado como no resoluble con la base disponible, que no contiene la hora de estreno.
- **Practica 4:** presupuesto maximo, clasificacion por valoracion y CTE por idioma.
- **Practica 5:** correccion de errores SQL habituales y consultas con `GROUP BY` y `HAVING`.
- **Practica 6:** veinte consultas de dificultad progresiva sobre `world`, `crash` y `movies`.

La sintaxis esta adaptada a SQLite. En `moviebig.db` la columna de estado se llama `status` (no `movie_status`, como aparece en algunos materiales). La configuracion local de SQLTools se conserva en `.vscode/settings.json` y no se sube al repositorio.
