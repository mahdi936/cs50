-- The audience question at 24:40 asks for books from either 2021 or 2022.
SELECT "title", "author", "year"
FROM "longlist"
WHERE "year" = 2021 OR "year" = 2022
ORDER BY "year", "title";
