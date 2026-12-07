-- Lecture 0, 45:31. Start by listing each of the four years.
SELECT "title", "year"
FROM "longlist"
WHERE "year" = 2019 OR "year" = 2020 OR "year" = 2021 OR "year" = 2022;

-- Rewrite prior query with a range condition
SELECT "title", "year" FROM "longlist" WHERE "year" >= 2019 AND "year" <= 2022;

-- Rewrite with a BETWEEN condition
SELECT "title", "year" FROM "longlist" WHERE "year" BETWEEN 2019 AND 2022;

-- Select books with a rating above 4.0
SELECT "title", "rating" FROM "longlist" WHERE "rating" > 4.0;

-- The accompanying code uses a threshold of more than 1,000 votes.
SELECT "title", "rating" FROM "longlist" WHERE "rating" > 4.0 AND "votes" > 1000;

-- At 49:17, show the vote counts with the higher threshold used on screen.
SELECT "title", "rating", "votes"
FROM "longlist"
WHERE "rating" > 4.0 AND "votes" > 10000;

-- Select books with fewer than 300 pages
SELECT "title", "pages" FROM "longlist" WHERE "pages" < 300;
