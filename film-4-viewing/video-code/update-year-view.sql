-- Lecture 4, 52:21. Run on a practice copy after partitioning.sql.
-- SQLite rejects this statement because the view has no UPDATE trigger.
UPDATE "2021"
SET "title" = 'The Minor Detail'
WHERE "title" = 'Minor Detail';
