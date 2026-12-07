-- Local fixture for practicing an authorized credential update and its audit trail.
PRAGMA foreign_keys = ON;

CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL
);

CREATE TABLE password_changes (
    id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id),
    changed_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TRIGGER record_password_change
AFTER UPDATE OF password_hash ON users
WHEN OLD.password_hash <> NEW.password_hash
BEGIN
    INSERT INTO password_changes (user_id)
    VALUES (NEW.id);
END;

-- Opaque sample values demonstrate the trigger without storing a password.
BEGIN;
INSERT INTO users (username, password_hash)
VALUES ('demo', 'previous-hash-placeholder');

UPDATE users
SET password_hash = 'rotated-hash-placeholder'
WHERE username = 'demo';
COMMIT;

SELECT users.username, password_changes.changed_at
FROM password_changes
JOIN users ON users.id = password_changes.user_id
ORDER BY password_changes.id;
