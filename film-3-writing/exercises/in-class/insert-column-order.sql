-- Lecture 3, 34:04. Start with video-code/insert/schema.sql.
PRAGMA table_info("collections");

-- Values follow the column list written in INSERT.
INSERT INTO "collections" ("acquired", "accession_number", "title")
VALUES ('1956-04-12', '56.257', 'Profusion of flowers');

SELECT "id", "title", "accession_number", "acquired"
FROM "collections";
