-- Demonstrates deleting rows from a single table
-- Uses mfa.db
SELECT * FROM "collections";

-- Deletes item with particular title
DELETE FROM "collections" WHERE "title" = 'Spring outing';
SELECT * FROM "collections";

-- Deletes item where value is NULL
DELETE FROM "collections" WHERE "acquired" IS NULL;
SELECT * FROM "collections";

-- Deletes items acquired before the museum moved to a new location in 1909
DELETE FROM "collections" WHERE "acquired" < '1909-01-01';
SELECT * FROM "collections";

-- A DELETE without a WHERE clause removes every row. Restore the demonstration data.
BEGIN;
DELETE FROM "collections";
SELECT COUNT(*) AS remaining FROM "collections";
ROLLBACK;
