-- Run as the local MySQL administrator to remove access.
REVOKE SELECT ON rideshare.analysis FROM 'cs50_analyst'@'localhost';
SHOW GRANTS FOR 'cs50_analyst'@'localhost';
