-- Lecture 5, 1:14:54–1:15:40. Run transactions.sql first so Alice has a zero balance.
-- The CHECK error is part of the example. Keep the SQLite shell running to execute ROLLBACK.
.bail off
SELECT id, name, balance FROM accounts ORDER BY id;

BEGIN TRANSACTION;
UPDATE accounts SET balance = balance + 10 WHERE id = 2;
UPDATE accounts SET balance = balance - 10 WHERE id = 1;

-- The default CHECK response cancels the failing statement. Roll back the prior credit as well.
ROLLBACK;

SELECT id, name, balance FROM accounts ORDER BY id;
