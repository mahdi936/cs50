-- Lecture 4, 36:34–37:57. Run aggregating.sql on the same database first.
CREATE TEMPORARY VIEW "average_ratings_by_year" ("year", "rating") AS
SELECT "year", ROUND(AVG("rating"), 2)
FROM "average_book_ratings"
GROUP BY "year";

SELECT "year", "rating"
FROM "average_ratings_by_year"
ORDER BY "year";

-- Close and reopen SQLite, then rerun the SELECT to see that the view has expired.
