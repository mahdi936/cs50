-- Lecture 2, 52:25. Run after schema2.sql on a fresh practice database.
-- Recreate the empty visits table with the independent primary key shown on screen.
DROP TABLE "visits";

CREATE TABLE "visits" (
    "id" INTEGER,
    "rider_id" INTEGER,
    "station_id" INTEGER,
    PRIMARY KEY("id"),
    FOREIGN KEY("rider_id") REFERENCES "riders"("id"),
    FOREIGN KEY("station_id") REFERENCES "stations"("id")
);
