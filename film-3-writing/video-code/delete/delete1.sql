-- Demonstrates deleting rows with constraints
-- Uses mfa.db

-- Raises a foreign key constraint error
DELETE FROM "artists" WHERE "name" = 'Unidentified artist';

-- The first draft uses the ID visible in the fixture.
BEGIN;
DELETE FROM "created" WHERE "artist_id" = 3;
SELECT changes() AS links_removed;
ROLLBACK;

-- At 52:54 the target is typed as artists. In the lecture's SQLite session,
-- the quoted unknown column is read as a string and the command affects zero rows.
.dbconfig dqs_dml on
DELETE FROM "artists" WHERE "artist_id" = (
    SELECT "id" FROM "artists" WHERE "name" = 'Unidentified artist'
);
SELECT changes() AS artists_removed;
.dbconfig dqs_dml off

-- Deletes the artist's affiliation with their work, using subquery
DELETE FROM "created" WHERE "artist_id" = (
    SELECT "id" FROM "artists" WHERE "name" = 'Unidentified artist'
);

-- Deletes the artist themselves
DELETE FROM "artists" WHERE "name" = 'Unidentified artist';
SELECT * FROM "artists";
SELECT * FROM "created";
