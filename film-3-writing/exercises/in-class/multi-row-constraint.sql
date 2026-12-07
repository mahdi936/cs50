-- Lecture 3, 35:17. Start with video-code/insert/schema.sql.
INSERT INTO "collections" ("title", "accession_number", "acquired")
VALUES ('Profusion of flowers', '56.257', '1956-04-12');

-- Under the default ABORT action, the duplicate undoes this entire INSERT.
.bail off
INSERT INTO "collections" ("title", "accession_number", "acquired") VALUES
    ('Farmers working at dawn', '11.6152', '1911-08-03'),
    ('Duplicate accession number', '56.257', '1914-01-08');

SELECT "title", "accession_number"
FROM "collections"
ORDER BY "id";
