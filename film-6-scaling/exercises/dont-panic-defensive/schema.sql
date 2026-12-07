PRAGMA foreign_keys = ON;

CREATE TABLE users (
    username TEXT PRIMARY KEY NOT NULL,
    password_hash TEXT NOT NULL
);

CREATE TABLE password_changes (
    id INTEGER PRIMARY KEY,
    username TEXT NOT NULL REFERENCES users(username),
    changed_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TRIGGER record_password_change
AFTER UPDATE OF password_hash ON users
WHEN NEW.password_hash <> OLD.password_hash
BEGIN
    INSERT INTO password_changes (username)
    VALUES (NEW.username);
END;
