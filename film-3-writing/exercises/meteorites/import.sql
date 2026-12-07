.bail on

BEGIN;
CREATE TEMP TABLE meteorite_import (
    name TEXT,
    source_id TEXT,
    name_type TEXT,
    class TEXT,
    mass TEXT,
    discovery TEXT,
    year TEXT,
    lat TEXT,
    long TEXT
);

.import --csv --skip 1 meteorites.csv meteorite_import

CREATE TABLE meteorites (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    class TEXT NOT NULL,
    mass REAL,
    discovery TEXT NOT NULL CHECK (discovery IN ('Fell', 'Found')),
    year INTEGER,
    lat REAL,
    long REAL
);

WITH eligible AS (
    SELECT rowid AS import_row, source_id, name, class, discovery,
           CAST(NULLIF(TRIM(year), '') AS INTEGER) AS year, mass, lat, long
    FROM meteorite_import
    WHERE name_type <> 'Relict'
),
measurement_types(kind) AS (
    VALUES ('mass'), ('lat'), ('long')
),
measurements AS (
    SELECT import_row, kind,
           NULLIF(TRIM(CASE kind WHEN 'mass' THEN mass WHEN 'lat' THEN lat ELSE long END), '') AS value
    FROM eligible CROSS JOIN measurement_types
),
decimal_parts AS (
    SELECT import_row, kind, value, INSTR(value, '.') AS point
    FROM measurements
    WHERE value IS NOT NULL
),
rounded AS (
    SELECT import_row, kind,
           CASE WHEN point = 0 THEN CAST(value AS REAL)
                ELSE (
                    CAST(REPLACE(SUBSTR(value || '00', 1, point + 2), '.', '') AS INTEGER)
                    + CASE WHEN SUBSTR(value || '000', point + 3, 1) >= '5'
                           THEN CASE WHEN SUBSTR(value, 1, 1) = '-' THEN -1 ELSE 1 END
                           ELSE 0
                      END
                ) / 100.0
           END AS value
    FROM decimal_parts
),
rounded_by_meteorite AS (
    SELECT import_row,
           MAX(CASE WHEN kind = 'mass' THEN value END) AS mass,
           MAX(CASE WHEN kind = 'lat' THEN value END) AS lat,
           MAX(CASE WHEN kind = 'long' THEN value END) AS long
    FROM rounded
    GROUP BY import_row
)
-- Round signed decimal text to integer hundredths before converting to REAL.
INSERT INTO meteorites (name, class, mass, discovery, year, lat, long)
SELECT eligible.name, eligible.class, rounded_by_meteorite.mass,
       eligible.discovery, eligible.year, rounded_by_meteorite.lat, rounded_by_meteorite.long
FROM eligible
LEFT JOIN rounded_by_meteorite USING (import_row)
ORDER BY year NULLS LAST, name, CAST(source_id AS INTEGER);

DROP TABLE meteorite_import;
COMMIT;
