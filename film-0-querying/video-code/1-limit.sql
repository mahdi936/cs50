-- At 20:40, display only the first ten titles, then only five.
SELECT "title" FROM "longlist" LIMIT 10;

SELECT "title" FROM "longlist" LIMIT 5;

-- Limit results to first 3
SELECT "title", "author" FROM "longlist" LIMIT 3;

-- Limit results to first 10
SELECT "title", "author" FROM "longlist" LIMIT 10;
