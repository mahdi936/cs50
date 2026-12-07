-- Lecture 2, 48:20. Use a composite key when each rider-station pair is unique.
CREATE TABLE visits (
    rider_id INTEGER NOT NULL,
    station_id INTEGER NOT NULL,
    PRIMARY KEY (rider_id, station_id)
);

INSERT INTO visits (rider_id, station_id)
VALUES (1, 4), (1, 7), (2, 4);

-- Run separately to see the duplicate pair rejected:
-- INSERT INTO visits (rider_id, station_id) VALUES (1, 4);

SELECT rider_id, station_id FROM visits ORDER BY rider_id, station_id;
