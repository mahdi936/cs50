.bail off
-- Use a fresh copy of the lecture database. This example expects a CHECK failure.
SELECT id, balance FROM accounts ORDER BY id;

BEGIN TRANSACTION;
UPDATE accounts
SET balance = balance + 10
WHERE id = 2;

-- Roll back the entire transaction if the debit violates the balance constraint.
UPDATE OR ROLLBACK accounts
SET balance = balance - 30
WHERE id = 1;

SELECT id, balance FROM accounts ORDER BY id;
