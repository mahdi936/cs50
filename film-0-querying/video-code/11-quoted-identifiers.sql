-- Lecture 0, 1:15:12. Use a separate read-only SQLite CLI connection.
-- Enable the legacy behavior to reproduce the result with the misspelled column.
.dbconfig dqs_dml on
SELECT "pubsliher" FROM "longlist";

.dbconfig dqs_dml off
SELECT "publisher" FROM "longlist";
