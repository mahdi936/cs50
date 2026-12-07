-- Lecture 5, 19:26. Run on the unchanged movies.db before adding indexes.
EXPLAIN QUERY PLAN
SELECT id, title FROM movies WHERE id = 317219;

EXPLAIN QUERY PLAN
SELECT id, title FROM movies WHERE title = 'Cars';

SELECT id, title FROM movies WHERE id = 317219;
SELECT id, title FROM movies WHERE title = 'Cars';
