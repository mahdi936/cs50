-- Run from the directory containing red.csv with a MySQL client using --local-infile=1.
-- This example expects the original CS50 file with LF line endings.
LOAD DATA LOCAL INFILE 'red.csv'
INTO TABLE mbta.stations
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS (name, line);
