-- Lecture 3, 56:04. Run in an empty SQLite session.
PRAGMA foreign_keys = ON;

CREATE TEMP TABLE artists (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TEMP TABLE artwork_nullable (
    id INTEGER PRIMARY KEY,
    artist_id INTEGER REFERENCES artists(id) ON DELETE SET NULL
);

CREATE TEMP TABLE artwork_default (
    id INTEGER PRIMARY KEY,
    artist_id INTEGER NOT NULL DEFAULT 1 REFERENCES artists(id) ON DELETE SET DEFAULT
);

CREATE TEMP TABLE artwork_restrict (
    id INTEGER PRIMARY KEY,
    artist_id INTEGER NOT NULL REFERENCES artists(id)
        ON DELETE RESTRICT DEFERRABLE INITIALLY DEFERRED
);

CREATE TEMP TABLE artwork_deferred (
    id INTEGER PRIMARY KEY,
    artist_id INTEGER NOT NULL REFERENCES artists(id)
        ON DELETE NO ACTION DEFERRABLE INITIALLY DEFERRED
);

INSERT INTO artists (id, name)
VALUES (1, 'Unknown'), (2, 'First artist'), (3, 'Second artist'), (4, 'Third artist');

INSERT INTO artwork_nullable (artist_id) VALUES (2);
INSERT INTO artwork_default (artist_id) VALUES (2);
INSERT INTO artwork_restrict (artist_id) VALUES (3);
INSERT INTO artwork_deferred (artist_id) VALUES (4);

-- Use NULL or the existing fallback artist.
DELETE FROM artists WHERE id = 2;

SELECT 'SET NULL' AS action, artist_id FROM artwork_nullable
UNION ALL
SELECT 'SET DEFAULT', artist_id FROM artwork_default;

-- A RESTRICT action raises an immediate error even on a deferred constraint.
-- DELETE FROM artists WHERE id = 3;

-- A deferred NO ACTION constraint allows the reference to be repaired before COMMIT.
BEGIN;
DELETE FROM artists WHERE id = 4;
UPDATE artwork_deferred SET artist_id = 1 WHERE artist_id = 4;
COMMIT;

SELECT 'NO ACTION, repaired before COMMIT' AS action, artist_id
FROM artwork_deferred;
