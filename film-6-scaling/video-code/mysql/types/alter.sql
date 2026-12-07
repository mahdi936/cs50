-- Demonstrates expanded ALTER TABLE support in MySQL compared to SQLite
-- https://www.sqlite.org/omitted.html
-- Uses `mbta` database

-- Compare the column definition before and after extending the enum.
DESCRIBE `mbta`.`stations`;

ALTER TABLE `mbta`.`stations`
MODIFY `line` ENUM('blue', 'green', 'orange', 'red', 'silver') NOT NULL;

DESCRIBE `mbta`.`stations`;
