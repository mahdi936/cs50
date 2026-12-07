CREATE DATABASE IF NOT EXISTS cs50_prepared;
USE cs50_prepared;

CREATE TABLE accounts (
    id INT PRIMARY KEY,
    balance DECIMAL(8, 2) NOT NULL CHECK (balance >= 0)
);

INSERT INTO accounts (id, balance)
VALUES (1, 25.00), (2, 70.50);

-- Bind client-provided values separately from the query text.
PREPARE balance_check FROM 'SELECT id, balance FROM accounts WHERE id = ?';
SET @account_id = 1;
EXECUTE balance_check USING @account_id;
SET @account_id = 2;
EXECUTE balance_check USING @account_id;
DEALLOCATE PREPARE balance_check;
