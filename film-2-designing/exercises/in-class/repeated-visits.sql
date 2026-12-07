-- Run after schema2.sql and visit-id-key.sql in the same practice connection.
PRAGMA foreign_keys = ON;

INSERT INTO riders (id, name) VALUES (1, 'Sam');
INSERT INTO stations (id, name, line) VALUES (4, 'Alewife', 'red');

-- Each visit has its own id, even when the rider and station are the same.
INSERT INTO visits (rider_id, station_id)
VALUES (1, 4), (1, 4);

SELECT id, rider_id, station_id
FROM visits
ORDER BY id;
