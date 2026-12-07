-- Lecture 4, 32:09. Run after aggregating.sql on a practice copy of longlist.db.
-- Add one practice rating to I Live in the Slums and query the view again.
SELECT 'before' AS stage, title, rating
FROM average_book_ratings
WHERE book_id = 32;

BEGIN;
INSERT INTO ratings (book_id, rating) VALUES (32, 5);

SELECT 'after insert' AS stage, title, rating
FROM average_book_ratings
WHERE book_id = 32;

ROLLBACK;
SELECT 'after rollback' AS stage, title, rating
FROM average_book_ratings
WHERE book_id = 32;
