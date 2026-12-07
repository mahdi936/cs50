-- Install after procedures.sql. The strict form reports a rejected sale.
USE mfa;

DELIMITER //
CREATE PROCEDURE sell_strict(IN sold_id INT)
BEGIN
    DECLARE recorded BOOLEAN;
    CALL sell_if_available(sold_id, recorded);

    IF NOT recorded THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Artwork is unavailable for sale';
    END IF;
END//
DELIMITER ;
