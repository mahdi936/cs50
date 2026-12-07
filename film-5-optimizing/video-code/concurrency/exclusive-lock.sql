-- Compare an exclusive transaction with locks.sql using a local copy of bank.db.
.timeout 3000
PRAGMA journal_mode = DELETE;
BEGIN EXCLUSIVE;
SELECT id, name, balance FROM accounts ORDER BY id;
COMMIT;
