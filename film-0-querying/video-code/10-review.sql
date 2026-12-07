-- Project titles, then cap the size of the result.
SELECT title FROM longlist LIMIT 10;

-- Parentheses keep the format test applicable to both years.
SELECT title, author FROM longlist WHERE year = 2022 OR year = 2023;
SELECT title, format
FROM longlist
WHERE (year = 2022 OR year = 2023) AND format <> 'hardcover';

-- Percent matches any length. Each underscore matches exactly one character.
SELECT title FROM longlist WHERE title LIKE 'The%love%';
SELECT title FROM longlist WHERE title LIKE 'T____';

SELECT title, author FROM longlist WHERE year >= 2019 AND year <= 2022;
SELECT title, author FROM longlist WHERE year BETWEEN 2019 AND 2022;
SELECT title, rating, votes FROM longlist WHERE rating > 4.0 AND votes > 10000;
SELECT title FROM longlist ORDER BY title;
