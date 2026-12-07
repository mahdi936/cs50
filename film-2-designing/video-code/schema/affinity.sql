-- See how SQLite stores the same input under different affinities.
CREATE TEMP TABLE affinity_demo (
    as_integer INTEGER,
    as_text TEXT,
    as_numeric NUMERIC,
    as_real REAL,
    as_blob BLOB,
    without_type
);

INSERT INTO affinity_demo
VALUES ('25', 25, '25.50', '25', '25', '25.50'),
       ('25 books', 25.5, '25 books', '25 books', X'3235', X'3235');

-- A column without a declared type has BLOB affinity and does not coerce its input.
SELECT as_integer, TYPEOF(as_integer) AS integer_storage,
       as_text, TYPEOF(as_text) AS text_storage,
       as_numeric, TYPEOF(as_numeric) AS numeric_storage,
       as_real, TYPEOF(as_real) AS real_storage,
       as_blob, TYPEOF(as_blob) AS blob_storage,
       without_type, TYPEOF(without_type) AS untyped_storage
FROM affinity_demo;
