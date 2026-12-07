.tables

SELECT title
FROM books
WHERE publisher_id IN (SELECT id FROM publishers WHERE publisher = 'Fitzcarraldo Editions');

SELECT name
FROM authors
WHERE id IN (
    SELECT author_id
    FROM authored
    WHERE book_id IN (SELECT id FROM books WHERE title = 'Flights')
);

SELECT name FROM translators
INTERSECT
SELECT name FROM authors;

SELECT name FROM translators
UNION
SELECT name FROM authors;

SELECT name FROM authors
EXCEPT
SELECT name FROM translators;

SELECT book_id, AVG(rating) AS average_rating
FROM ratings
GROUP BY book_id;

SELECT book_id, COUNT(rating) AS votes
FROM ratings
GROUP BY book_id;

SELECT book_id, ROUND(AVG(rating), 2) AS average_rating
FROM ratings
GROUP BY book_id
HAVING average_rating > 4.0
ORDER BY average_rating DESC;
