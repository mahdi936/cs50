-- Lecture 1, 34:20. The first lookup uses the singular table name by mistake.
.bail off
SELECT "id" FROM "publisher" WHERE "publisher" = 'MacLehose Press';

-- Use the plural table name to get publisher ID 12.
SELECT "id" FROM "publishers" WHERE "publisher" = 'MacLehose Press';
