PRAGMA foreign_keys = ON;
BEGIN;
INSERT INTO passengers (id, first_name, last_name, age)
VALUES (1, 'Amelia', 'Earhart', 39);

INSERT INTO airlines (id, name)
VALUES (1, 'Delta');

INSERT INTO airline_concourses (airline_id, concourse)
VALUES (1, 'A'), (1, 'B'), (1, 'C'), (1, 'D'), (1, 'T');

INSERT INTO flights
    (id, flight_number, airline_id, departure_airport, arrival_airport, expected_departure_at, expected_arrival_at)
VALUES
    (1, '300', 1, 'ATL', 'BOS', '2023-08-03 22:46:00', '2023-08-04 01:09:00');

INSERT INTO check_ins (passenger_id, flight_id, checked_in_at)
VALUES (1, 1, '2023-08-03 19:03:00');
COMMIT;
