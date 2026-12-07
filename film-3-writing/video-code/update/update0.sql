-- Demonstrates updating authorship
-- Uses mfa.db

-- Show how an UPDATE without WHERE affects every attribution.
BEGIN TRANSACTION;

UPDATE "created" SET "artist_id" = (
    SELECT "id" FROM "artists"
    WHERE "name" = 'Li Yin'
);

SELECT "artist_id", "collection_id" FROM "created" ORDER BY "collection_id";
ROLLBACK;

-- Restart from the original sample data and update only the intended artwork.
UPDATE "created" SET "artist_id" = (
    SELECT "id" FROM "artists"
    WHERE "name" = 'Li Yin'
)
WHERE "collection_id" = (
    SELECT "id" FROM "collections"
    WHERE "title" = 'Farmers working at dawn'
);

SELECT "artist_id", "collection_id" FROM "created" ORDER BY "collection_id";
