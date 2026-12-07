-- The audience question at 1:11:23 asks for the longest and shortest titles.
-- Compare lengths and keep all titles tied at either extreme.
SELECT "title", LENGTH("title") AS "characters"
FROM "longlist"
WHERE LENGTH("title") = (SELECT MIN(LENGTH("title")) FROM "longlist")
ORDER BY "title";

SELECT "title", LENGTH("title") AS "characters"
FROM "longlist"
WHERE LENGTH("title") = (SELECT MAX(LENGTH("title")) FROM "longlist")
ORDER BY "title";
