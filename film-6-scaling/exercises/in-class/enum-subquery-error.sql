-- Lecture 6, 32:04. MySQL should report syntax error 1064.
USE mbta;

CREATE TEMPORARY TABLE stations_from_enum_query (
    line ENUM((SELECT DISTINCT line FROM stations)) NOT NULL
);
