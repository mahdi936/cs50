-- Run as the administrator after types/schema.sql. Copy red.csv into MySQL's
-- secure import directory first.
LOAD DATA INFILE '/var/lib/mysql-files/red.csv'
INTO TABLE mbta.stations
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS (name, line);

SELECT name, line
FROM mbta.stations
WHERE line = 'red'
ORDER BY id;
