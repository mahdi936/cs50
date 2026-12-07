-- Run as the administrator after completing the optional CREATE VIEW example.
REVOKE CREATE VIEW ON rideshare.* FROM 'cs50_analyst'@'localhost';
SHOW GRANTS FOR 'cs50_analyst'@'localhost';
