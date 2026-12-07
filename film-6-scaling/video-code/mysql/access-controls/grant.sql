-- Run as the local MySQL administrator after schema.sql.
CREATE USER IF NOT EXISTS 'cs50_analyst'@'localhost' IDENTIFIED BY RANDOM PASSWORD;
GRANT SELECT ON rideshare.analysis TO 'cs50_analyst'@'localhost';
SHOW GRANTS FOR 'cs50_analyst'@'localhost';
