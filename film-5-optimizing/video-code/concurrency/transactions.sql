-- Execute on a fresh copy of the lecture's bank.db.
SELECT id, name, balance FROM accounts ORDER BY id;

BEGIN TRANSACTION;
UPDATE accounts SET balance = balance + 10 WHERE id = 2;
-- A separate connection running observe.sql still sees the original balances.
UPDATE accounts SET balance = balance - 10 WHERE id = 1;
-- The separate connection still sees the original balances until COMMIT.
COMMIT;

SELECT id, name, balance FROM accounts ORDER BY id;
