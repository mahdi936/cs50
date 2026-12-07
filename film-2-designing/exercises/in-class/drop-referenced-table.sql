-- Lecture 2, 1:16:47. Run after schema2.sql on a fresh in-memory database.
.bail off
PRAGMA foreign_keys = ON;

INSERT INTO riders (id, name) VALUES (1, 'Sam');
INSERT INTO stations (id, name, line) VALUES (4, 'Alewife', 'red');
INSERT INTO visits (rider_id, station_id) VALUES (1, 4);

-- The first drop is expected to fail while the visit references the rider.
DROP TABLE riders;
SELECT rider_id, station_id FROM visits;

-- To delete a rider while keeping the schema, delete their dependent visits first.
BEGIN;
DELETE FROM visits WHERE rider_id = 1;
DELETE FROM riders WHERE id = 1;
SELECT COUNT(*) AS remaining_riders FROM riders;
ROLLBACK;

-- When retiring both tables, remove the dependent table before the referenced table.
BEGIN;
DROP TABLE visits;
DROP TABLE riders;
COMMIT;

SELECT name
FROM sqlite_schema
WHERE type = 'table'
ORDER BY name;
