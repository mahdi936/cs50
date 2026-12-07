-- Lecture 6, 01:15:33. Run after the final sell procedure is installed.
USE mfa;

SELECT id, title
INTO @artwork_id, @artwork_title
FROM collections
WHERE accession_number = '56.257';

SELECT COUNT(*)
INTO @sales_before
FROM transactions
WHERE title = @artwork_title AND action = 'sold';

CALL sell(@artwork_id);
CALL sell(@artwork_id);

-- On a fresh sample database the repeated request should add exactly one row.
SELECT title, deleted,
       (
           SELECT COUNT(*) - @sales_before
           FROM transactions
           WHERE title = @artwork_title AND action = 'sold'
       ) AS new_sale_records
FROM collections
WHERE id = @artwork_id;
