BEGIN;
-- Use the IDs returned by these inserts rather than assuming a starting ID.
WITH issued_card AS (
    INSERT INTO cards DEFAULT VALUES
    RETURNING id
), added_station AS (
    INSERT INTO stations (name, line)
    VALUES ('Alewife', 'red')
    RETURNING id
)
INSERT INTO swipes (card_id, station_id, type, amount)
SELECT issued_card.id, added_station.id, 'deposit'::swipe_type, 10.00
FROM issued_card CROSS JOIN added_station;
COMMIT;

SELECT cards.id AS card_id, stations.name, swipes.type, swipes.amount
FROM swipes
JOIN cards ON cards.id = swipes.card_id
JOIN stations ON stations.id = swipes.station_id;
