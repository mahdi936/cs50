-- Lecture 6, 27:19 and 32:04. Use a lookup table when line choices are data.
CREATE DATABASE cs50_mbta_lookup;
USE cs50_mbta_lookup;

CREATE TABLE transit_lines (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(16) NOT NULL UNIQUE
);

CREATE TABLE stations (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(32) NOT NULL UNIQUE,
    line_id INT UNSIGNED NOT NULL,
    FOREIGN KEY (line_id) REFERENCES transit_lines(id)
);

INSERT INTO transit_lines (name) VALUES ('blue'), ('green'), ('orange'), ('red');
INSERT INTO stations (name, line_id)
SELECT 'Harvard', id FROM transit_lines WHERE name = 'red';

-- Add another available choice using data changes alone.
INSERT INTO transit_lines (name) VALUES ('silver');
INSERT INTO stations (name, line_id)
SELECT 'Silver Line Way', id FROM transit_lines WHERE name = 'silver';

SELECT station.name AS station, transit_line.name AS line
FROM stations AS station
JOIN transit_lines AS transit_line ON transit_line.id = station.line_id
ORDER BY station.id;
