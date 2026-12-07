-- Lecture 2, 17:59 and 19:10. Start with video-code/schema/schema2.sql.
PRAGMA foreign_keys = ON;

INSERT INTO riders (id, name)
VALUES (1, 'Charlie'), (2, 'Alice'), (3, 'Bob');

INSERT INTO stations (id, name, line)
VALUES (1, 'Harvard', 'Red'), (2, 'Kendall/MIT', 'Red'), (3, 'Park Street', 'Green');

-- In this practice dataset, each rider visits a station and Park Street has no visits.
INSERT INTO visits (rider_id, station_id)
VALUES (1, 1), (1, 2), (2, 2), (3, 1);

SELECT visit.rider_id, rider.name AS rider, visit.station_id, station.name AS station
FROM visits AS visit
JOIN riders AS rider ON rider.id = visit.rider_id
JOIN stations AS station ON station.id = visit.station_id
ORDER BY visit.rider_id, visit.station_id;

-- Keep stations that have no matching rows in visits.
SELECT station.name, COUNT(DISTINCT visit.rider_id) AS riders
FROM stations AS station
LEFT JOIN visits AS visit ON visit.station_id = station.id
GROUP BY station.id, station.name
ORDER BY station.id;
