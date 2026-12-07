-- Who are the tallest hitters who bat on both sides?
SELECT first_name, last_name, height AS "Height (inches)"
FROM players
WHERE bats = 'B' AND height IS NOT NULL
ORDER BY height DESC, first_name, last_name;
