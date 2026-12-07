-- Lecture 1, 01:20:03. Find people with exactly one of the two roles.
WITH authors_only AS (
    SELECT name FROM authors
    EXCEPT
    SELECT name FROM translators
), translators_only AS (
    SELECT name FROM translators
    EXCEPT
    SELECT name FROM authors
)
SELECT name, 'author' AS profession
FROM authors_only
UNION ALL
SELECT name, 'translator' AS profession
FROM translators_only
ORDER BY name, profession;
