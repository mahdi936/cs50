-- Lecture 5, 03:29. Follow people -> stars -> movies using the IDs.
SELECT id, name
FROM people
WHERE name = 'Kristen Bell';

SELECT stars.movie_id
FROM people
JOIN stars ON stars.person_id = people.id
WHERE people.name = 'Kristen Bell'
ORDER BY stars.movie_id;

SELECT DISTINCT movies.id, movies.title, movies.year
FROM people
JOIN stars ON stars.person_id = people.id
JOIN movies ON movies.id = stars.movie_id
WHERE people.name = 'Kristen Bell'
ORDER BY movies.year, movies.title, movies.id;
