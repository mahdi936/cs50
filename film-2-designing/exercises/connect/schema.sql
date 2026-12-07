PRAGMA foreign_keys = ON;

CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    username TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL
);

CREATE TABLE schools (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    type TEXT NOT NULL,
    location TEXT NOT NULL,
    founded_year INTEGER NOT NULL CHECK (founded_year > 0),
    UNIQUE (name, location)
);

CREATE TABLE companies (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    industry TEXT NOT NULL,
    location TEXT NOT NULL,
    UNIQUE (name, location)
);

-- Store the smaller ID first so each mutual relationship appears only once.
CREATE TABLE connections (
    user_id INTEGER NOT NULL,
    peer_id INTEGER NOT NULL,
    CHECK (user_id < peer_id),
    PRIMARY KEY (user_id, peer_id),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (peer_id) REFERENCES users(id)
);

CREATE TABLE education (
    id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL,
    school_id INTEGER NOT NULL,
    start_date TEXT NOT NULL,
    end_date TEXT,
    degree TEXT NOT NULL,
    CHECK (end_date IS NULL OR end_date >= start_date),
    UNIQUE (user_id, school_id, start_date, degree),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (school_id) REFERENCES schools(id)
);

CREATE TABLE employment (
    id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL,
    company_id INTEGER NOT NULL,
    start_date TEXT NOT NULL,
    end_date TEXT,
    title TEXT NOT NULL,
    CHECK (end_date IS NULL OR end_date >= start_date),
    UNIQUE (user_id, company_id, start_date, title),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (company_id) REFERENCES companies(id)
);
