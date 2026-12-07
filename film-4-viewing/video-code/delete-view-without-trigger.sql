-- Lecture 4, 1:07:58. Run after soft_delete.sql on a practice copy.
-- Temporarily remove the trigger to replay the original error, then restore it.
.bail off
BEGIN;
DROP TRIGGER "delete";

DELETE FROM "current_collections"
WHERE "title" = 'Imaginative landscape';

ROLLBACK;
