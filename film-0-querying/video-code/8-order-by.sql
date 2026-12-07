-- Top 10 books by rating (incorrectly)
SELECT "title", "rating" FROM "longlist" ORDER BY "rating" LIMIT 10;

-- Top 10 books by rating (correctly)
SELECT "title", "rating" FROM "longlist" ORDER BY "rating" DESC LIMIT 10;

-- Ordering by more than one column
SELECT "title", "rating", "votes" FROM "longlist"
ORDER BY "rating" DESC, "votes" DESC
LIMIT 10;

-- Ordering with a condition
SELECT "title", "rating" FROM "longlist"
WHERE "votes" > 10000 ORDER BY "rating" DESC
LIMIT 10;

-- At 59:49, the exact rating in the question returns no matches.
SELECT "title", "rating" FROM "longlist"
WHERE "rating" = 4.932;

-- Ordering a text column works in both directions.
SELECT "title" FROM "longlist" ORDER BY "title";

SELECT "title" FROM "longlist" ORDER BY "title" DESC;
