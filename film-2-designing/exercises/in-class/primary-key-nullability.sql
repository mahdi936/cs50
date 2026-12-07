-- Lecture 2, 58:55. Compare primary key declarations in ordinary SQLite tables.
.bail off

CREATE TABLE integer_keys (id INTEGER PRIMARY KEY);
INSERT INTO integer_keys (id) VALUES (NULL);
SELECT id, rowid FROM integer_keys;

CREATE TABLE text_keys (id TEXT PRIMARY KEY);
INSERT INTO text_keys (id) VALUES (NULL);
SELECT id IS NULL AS stored_null FROM text_keys;

CREATE TABLE required_text_keys (id TEXT NOT NULL PRIMARY KEY);
-- The NOT NULL constraint rejects this row.
INSERT INTO required_text_keys (id) VALUES (NULL);
SELECT COUNT(*) AS stored_rows FROM required_text_keys;
