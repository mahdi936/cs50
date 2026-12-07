-- Lecture 6, 1:06:44. Compare a SQL source comment with stored table metadata.
USE mfa;

CREATE TEMPORARY TABLE collection_notes (
    -- This SQL source comment explains the next column to someone reading the file.
    accession_number VARCHAR(9) NOT NULL COMMENT 'Museum catalog identifier'
) COMMENT = 'Practice table for collection metadata';

SHOW CREATE TABLE collection_notes;
DROP TEMPORARY TABLE collection_notes;
