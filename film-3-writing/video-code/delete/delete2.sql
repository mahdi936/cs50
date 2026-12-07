-- Demonstrates deleting rows with ON DELETE actions
-- Uses mfa.db

-- Deletes an artist when foreign key ON DELETE action is set to CASCADE
SELECT * FROM "created";
DELETE FROM "artists" WHERE "name" = 'Unidentified artist';
SELECT * FROM "artists";
SELECT * FROM "created";
