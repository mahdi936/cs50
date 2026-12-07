-- Open a new practice database initialized with ../schema/schema1.sql.
DROP TABLE riders;

ALTER TABLE visits RENAME TO swipes;
ALTER TABLE swipes ADD COLUMN ttpe TEXT;
.schema swipes

ALTER TABLE swipes RENAME COLUMN ttpe TO type;
.schema swipes

ALTER TABLE swipes DROP COLUMN type;
.schema
