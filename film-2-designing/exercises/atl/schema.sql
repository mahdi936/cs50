PRAGMA foreign_keys = ON;

CREATE TABLE passengers (
    id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    age INTEGER NOT NULL CHECK (age >= 0)
);

CREATE TABLE airlines (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE airline_concourses (
    airline_id INTEGER NOT NULL,
    concourse TEXT NOT NULL CHECK (concourse IN ('A', 'B', 'C', 'D', 'E', 'F', 'T')),
    PRIMARY KEY (airline_id, concourse),
    FOREIGN KEY (airline_id) REFERENCES airlines(id)
);

CREATE TABLE flights (
    id INTEGER PRIMARY KEY,
    flight_number TEXT NOT NULL,
    airline_id INTEGER NOT NULL,
    departure_airport TEXT NOT NULL CHECK (departure_airport GLOB '[A-Z][A-Z][A-Z]'),
    arrival_airport TEXT NOT NULL CHECK (arrival_airport GLOB '[A-Z][A-Z][A-Z]'),
    -- Store both timestamps in one timezone, preferably UTC.
    expected_departure_at TEXT NOT NULL,
    expected_arrival_at TEXT NOT NULL,
    CHECK (departure_airport <> arrival_airport),
    UNIQUE (airline_id, flight_number, expected_departure_at),
    FOREIGN KEY (airline_id) REFERENCES airlines(id)
);

CREATE TABLE check_ins (
    id INTEGER PRIMARY KEY,
    passenger_id INTEGER NOT NULL,
    flight_id INTEGER NOT NULL,
    checked_in_at TEXT NOT NULL,
    UNIQUE (passenger_id, flight_id),
    FOREIGN KEY (passenger_id) REFERENCES passengers(id),
    FOREIGN KEY (flight_id) REFERENCES flights(id)
);
