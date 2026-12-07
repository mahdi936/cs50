-- Lecture 3, 1:00:09. Compare automatically chosen IDs after deleting the highest one.
CREATE TEMP TABLE ordinary_artists (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TEMP TABLE sequential_artists (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL
);

INSERT INTO ordinary_artists (name) VALUES ('First artist'), ('Second artist');
INSERT INTO sequential_artists (name) VALUES ('First artist'), ('Second artist');

DELETE FROM ordinary_artists WHERE id = 2;
DELETE FROM sequential_artists WHERE id = 2;

INSERT INTO ordinary_artists (name) VALUES ('New artist');
INSERT INTO sequential_artists (name) VALUES ('New artist');

-- The ordinary table can reuse ID 2. AUTOINCREMENT assigns ID 3 here.
SELECT 'INTEGER PRIMARY KEY' AS strategy, id
FROM ordinary_artists
WHERE name = 'New artist'
UNION ALL
SELECT 'AUTOINCREMENT', id
FROM sequential_artists
WHERE name = 'New artist';

-- The question at 12:55 concerns a gap below the current maximum.
INSERT INTO ordinary_artists (name) VALUES ('Third artist');
DELETE FROM ordinary_artists WHERE id = 1;
INSERT INTO ordinary_artists (name) VALUES ('Later artist');

SELECT 'INTEGER PRIMARY KEY after lower gap' AS strategy, id
FROM ordinary_artists
WHERE name = 'Later artist';

-- AUTOINCREMENT does not prohibit explicitly choosing an unused ID.
INSERT INTO sequential_artists (id, name) VALUES (2, 'Explicitly assigned artist');
INSERT INTO sequential_artists (name) VALUES ('Next automatic artist');

SELECT name, id
FROM sequential_artists
WHERE name IN ('Explicitly assigned artist', 'Next automatic artist')
ORDER BY id;
