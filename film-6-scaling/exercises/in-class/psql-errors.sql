-- Lecture 6, 1:22:54. Run after creating the PostgreSQL MBTA schema.
-- Leave ON_ERROR_STOP off for this example to see both statuses.
SELECT COUNT(*), FROM cards;
\echo SQLSTATE after the syntax error :SQLSTATE

SELECT COUNT(*) AS cards FROM cards;
\echo SQLSTATE after the corrected query :SQLSTATE
