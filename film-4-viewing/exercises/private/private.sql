CREATE VIEW message AS
WITH cipher (position, sentence_id, start_at, character_count) AS (
    VALUES (1, 14, 98, 4),
           (2, 114, 3, 5),
           (3, 618, 72, 9),
           (4, 630, 7, 3),
           (5, 932, 12, 5),
           (6, 2230, 50, 7),
           (7, 2346, 44, 10),
           (8, 3041, 14, 5)
)
SELECT SUBSTR(sentences.sentence, cipher.start_at, cipher.character_count) AS phrase
FROM cipher
JOIN sentences ON sentences.id = cipher.sentence_id
ORDER BY cipher.position;
