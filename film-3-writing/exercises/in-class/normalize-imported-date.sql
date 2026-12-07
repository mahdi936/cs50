-- Lecture 3, 35:40. Run after either mfa.csv import demo.
SELECT "accession_number", quote("acquired") AS stored_value, typeof("acquired") AS storage_class
FROM "collections"
WHERE "accession_number" = '56.496';

UPDATE "collections"
SET "acquired" = NULL
WHERE "acquired" = '';

SELECT "accession_number", quote("acquired") AS stored_value, typeof("acquired") AS storage_class
FROM "collections"
WHERE "accession_number" = '56.496';
