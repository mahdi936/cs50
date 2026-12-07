-- Demonstrates aggregation by groups with GROUP BY
-- Uses longlist.db

-- At 1:32:27, AVG returns a single value across all ratings.
SELECT AVG("rating") FROM "ratings";

-- At 1:34:15, group the ratings by book to get an average for each one.
SELECT "book_id", AVG("rating") AS "average rating"
FROM "ratings"
GROUP BY "book_id";

-- Round the averages before applying the lecture's threshold.
SELECT "book_id", ROUND(AVG("rating"), 2) AS "average rating"
FROM "ratings"
GROUP BY "book_id";

-- At 1:37:23, HAVING filters the groups produced by GROUP BY.
SELECT "book_id", ROUND(AVG("rating"), 2) AS "average rating"
FROM "ratings"
GROUP BY "book_id"
HAVING "average rating" > 4.0;

-- At 1:38:24, count the ratings instead of averaging them.
SELECT "book_id", COUNT("rating")
FROM "ratings"
GROUP BY "book_id";

-- Sort the filtered groups by their average rating.
SELECT "book_id", ROUND(AVG("rating"), 2) AS "average rating"
FROM "ratings"
GROUP BY "book_id"
HAVING "average rating" > 4.0
ORDER BY "average rating" DESC;

-- Join to books to display the title next to its average.
SELECT "title", ROUND(AVG("rating"), 2) AS "average rating"
FROM "ratings"
JOIN "books" ON "books"."id" = "ratings"."book_id"
GROUP BY "book_id";

SELECT "title", ROUND(AVG("rating"), 2) AS "average rating"
FROM "ratings"
JOIN "books" ON "books"."id" = "ratings"."book_id"
GROUP BY "book_id"
HAVING "average rating" > 4.0;
