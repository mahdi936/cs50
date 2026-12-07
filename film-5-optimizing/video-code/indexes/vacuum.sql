-- Demonstrates vacuum to reclaim unused space
-- Uses movies.db

-- Measure the file size and unused pages before dropping the indexes.
SELECT 'before drop' AS stage, page_size * page_count AS database_bytes,
       freelist_count AS reusable_pages
FROM pragma_page_size(), pragma_page_count(), pragma_freelist_count();

-- Drops existing indexes
DROP INDEX IF EXISTS "title_index";
DROP INDEX IF EXISTS "person_index";
DROP INDEX IF EXISTS "people_index";
DROP INDEX IF EXISTS "recents";
DROP INDEX IF EXISTS "name_index";

-- The dropped definitions are now absent from the schema.
.schema

-- Dropping an index usually frees pages within the existing file.
SELECT 'after drop' AS stage, page_size * page_count AS database_bytes,
       freelist_count AS reusable_pages
FROM pragma_page_size(), pragma_page_count(), pragma_freelist_count();

-- Rebuild the database to release unused space back to the filesystem.
VACUUM;

SELECT 'after vacuum' AS stage, page_size * page_count AS database_bytes,
       freelist_count AS reusable_pages
FROM pragma_page_size(), pragma_page_count(), pragma_freelist_count();
