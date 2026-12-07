-- Demonstrates views for partitioning data
-- Uses longlist.db

-- First filter the underlying table for the example year.
SELECT "id", "title" FROM "books"
WHERE "year" = 2023;

-- Queries for 2022 longlisted books
SELECT "id", "title" FROM "books"
WHERE "year" = 2022;

-- Creates view of 2022 longlisted books
CREATE VIEW "2022" AS
SELECT "id", "title" FROM "books"
WHERE "year" = 2022;

SELECT * FROM "2022";

-- Queries for 2021 longlisted books
SELECT "id", "title" FROM "books"
WHERE "year" = 2021;

-- Creates view of 2021 longlisted books
CREATE VIEW "2021" AS
SELECT "id", "title" FROM "books"
WHERE "year" = 2021;

SELECT * FROM "2021";

-- At 50:17, keep the year as a column and filter the view at query time.
CREATE VIEW "books_by_year" AS
SELECT "id", "title", "year" FROM "books";

SELECT "id", "title" FROM "books_by_year"
WHERE "year" = 2021;

-- Run update-year-view.sql separately to see SQLite reject the same change through the view.

-- Change the underlying row to see the view refresh, then discard the example edit.
BEGIN TRANSACTION;
UPDATE "books" SET "title" = 'The Minor Detail'
WHERE "year" = 2021 AND "title" = 'Minor Detail';

SELECT "id", "title" FROM "2021" WHERE "title" = 'The Minor Detail';
ROLLBACK;
