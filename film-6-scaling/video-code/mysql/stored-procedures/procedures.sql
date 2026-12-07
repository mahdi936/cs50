-- Demonstrates stored procedures
-- Uses `mfa` database

-- Sets up database
USE `mfa`;
SHOW TABLES;
DESCRIBE `collections`;

-- Adds deleted column to columns
ALTER TABLE `collections`
ADD COLUMN `deleted` TINYINT DEFAULT 0;
DESCRIBE `collections`;

-- Inspect the active collection before saving the query as a procedure.
SELECT * FROM `collections` WHERE `deleted` = 0;

-- Creates a stored procedure to view all (non-deleted) items in collections
DELIMITER //
CREATE PROCEDURE `current_collections`()
BEGIN
    SELECT `title`, `accession_number`, `acquired`
    FROM `collections`
    WHERE `deleted` = 0;
END//
DELIMITER ;

-- Calls the stored procedure
CALL `current_collections`();

-- Sets an item to be deleted
UPDATE `collections` SET `deleted` = 1
WHERE `title` = 'Farmers working at dawn';

-- Calls stored procedure again
CALL `current_collections`();

-- Creates a table to log artwork transactions
CREATE TABLE `transactions` (
    `id` INT AUTO_INCREMENT,
    `title` VARCHAR(64) NOT NULL,
    `action` ENUM('bought', 'sold') NOT NULL,
    PRIMARY KEY(`id`)
);

-- Creates a stored procedure with a parameter to mark artwork sold
DELIMITER //
CREATE PROCEDURE `sell`(IN `sold_id` INT)
BEGIN
    UPDATE `collections` SET `deleted` = 1 WHERE `id` = `sold_id`;
    INSERT INTO `transactions` (`title`, `action`)
    VALUES ((SELECT `title` FROM `collections` WHERE `id` = `sold_id`), 'sold');
END//
DELIMITER ;

-- Lecture 6, 1:13:25. The fixture has Imaginative landscape at id 2.
SELECT * FROM `collections`;
CALL `sell`(2);

-- Shows results
SELECT * FROM `collections`;
SELECT * FROM `transactions`;

-- Replace the initial procedure with an atomic version.
DROP PROCEDURE `sell`;

DELIMITER //
CREATE PROCEDURE sell_if_available(IN sold_id INT, OUT recorded BOOLEAN)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
    UPDATE collections SET deleted = 1
    WHERE id = sold_id AND deleted = 0;
    SET recorded = (ROW_COUNT() = 1);

    IF recorded THEN
        INSERT INTO transactions (title, action)
        SELECT title, 'sold' FROM collections WHERE id = sold_id;
    END IF;
    COMMIT;
END//

CREATE PROCEDURE sell(IN sold_id INT)
BEGIN
    DECLARE recorded BOOLEAN;
    CALL sell_if_available(sold_id, recorded);
END//
DELIMITER ;
