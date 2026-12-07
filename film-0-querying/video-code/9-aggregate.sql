-- Find the average rating of all longlisted books
SELECT AVG("rating") FROM "longlist";

-- Round the result
SELECT ROUND(AVG("rating"), 2) FROM "longlist";

-- Rename column with AS
SELECT ROUND(AVG("rating"), 2) AS "Average Rating" FROM "longlist";

-- Find maximum rating
SELECT MAX("rating") FROM "longlist";

-- Find minimum rating
SELECT MIN("rating") FROM "longlist";

-- Inspect the vote counts before summing them.
SELECT "title", "votes" FROM "longlist";

-- Find total number of votes
SELECT SUM("votes") FROM "longlist";

-- Find total number of books
SELECT COUNT(*) FROM "longlist";

-- Count books with a translator recorded.
SELECT COUNT("translator") FROM "longlist";

-- At 1:12:06, MAX and MIN compare titles using the column's collation.
SELECT MAX("title"), MIN("title") FROM "longlist";

-- Count non-null publisher entries, including repeated names.
SELECT COUNT("publisher") FROM "longlist";

SELECT "publisher" FROM "longlist";

SELECT DISTINCT "publisher" FROM "longlist";

-- Count unique publisher names.
SELECT COUNT(DISTINCT "publisher") FROM "longlist";
