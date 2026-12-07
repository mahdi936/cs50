-- Run after soft_delete.sql.
SELECT * FROM "collections" WHERE "deleted" = 1;
