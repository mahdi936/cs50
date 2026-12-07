-- Sign in as cs50_analyst after the administrator grants CREATE VIEW.
CREATE SQL SECURITY INVOKER VIEW rideshare.destinations AS
SELECT destination
FROM rideshare.analysis;

SHOW FULL TABLES FROM rideshare LIKE 'destinations';
