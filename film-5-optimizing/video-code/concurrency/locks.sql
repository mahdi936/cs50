-- In both terminals, open the same local copy of bank.db.
-- In terminal A, execute BEGIN IMMEDIATE and pause before COMMIT.
-- In terminal B, try BEGIN IMMEDIATE. It can start after A releases its lock.
.timeout 3000
BEGIN IMMEDIATE;
SELECT id, name, balance FROM accounts ORDER BY id;
COMMIT;
