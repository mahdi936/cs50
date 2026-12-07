-- Lecture 2, 44:25. SQLite stores TRUE and FALSE as integer values.
CREATE TEMP TABLE station_status (
    declared_boolean BOOLEAN,
    checked_flag INTEGER NOT NULL CHECK (checked_flag IN (0, 1))
);

INSERT INTO station_status (declared_boolean, checked_flag)
VALUES (FALSE, FALSE), (TRUE, TRUE), (2, TRUE);

-- A BOOLEAN declaration accepts 2. A CHECK constraint can limit the values.
.bail off
INSERT INTO station_status (declared_boolean, checked_flag)
VALUES (FALSE, 2);

SELECT declared_boolean, TYPEOF(declared_boolean) AS storage_class, checked_flag
FROM station_status
ORDER BY rowid;
