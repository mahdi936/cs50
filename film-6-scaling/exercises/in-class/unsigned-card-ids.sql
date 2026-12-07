-- Lecture 6, 17:19. Run after mysql/types/schema.sql.
USE mbta;

CREATE TEMPORARY TABLE practice_cards (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY
);

INSERT INTO practice_cards (id) VALUES (NULL), (NULL);
DESCRIBE practice_cards;
SELECT id FROM practice_cards ORDER BY id;
