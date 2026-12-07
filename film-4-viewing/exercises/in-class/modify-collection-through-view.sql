-- Start with a copy of mfa.db after video-code/soft_delete.sql.
-- Lecture 4, 01:22:05. Let the view accept new items and an acquired-date edit.
BEGIN;

CREATE TRIGGER update_acquired
INSTEAD OF UPDATE OF acquired ON current_collections
FOR EACH ROW
BEGIN
    UPDATE collections
    SET acquired = NEW.acquired
    WHERE id = OLD.id;
END;
INSERT INTO current_collections (title, accession_number, acquired)
VALUES ('Example study', 'DEMO.001', NULL);

SELECT title, accession_number, acquired, deleted
FROM collections
WHERE accession_number = 'DEMO.001';

-- Use an invented date on the existing work with an unknown acquisition date.
UPDATE current_collections
SET acquired = '2023-08-03'
WHERE accession_number = '56.496';

SELECT title, accession_number, acquired, deleted
FROM collections
WHERE accession_number = '56.496';

ROLLBACK;
