-- Lecture 5, 1:06:04–1:08:19. Run on a fresh copy of the sample bank.db.
.schema accounts
SELECT id, name, balance FROM accounts ORDER BY id;

-- Each statement commits separately when no transaction is open.
UPDATE accounts SET balance = balance + 10 WHERE id = 2;
SELECT id, name, balance FROM accounts ORDER BY id;

UPDATE accounts SET balance = balance - 10 WHERE id = 1;
SELECT id, name, balance FROM accounts ORDER BY id;

-- Restore the starting balances for the transaction example.
UPDATE accounts SET balance = balance - 10 WHERE id = 2;
UPDATE accounts SET balance = balance + 10 WHERE id = 1;
SELECT id, name, balance FROM accounts ORDER BY id;
