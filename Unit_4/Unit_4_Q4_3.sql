-- Name: Ashutosh Jha
-- Roll Number: RU-25-10320
-- Unit Number: 4
-- Question Number: 4.3
-- Practical Title: Transaction Schedule & Concurrency Control Simulator

CREATE TABLE bank_account (
    account_id INT PRIMARY KEY,
    holder_name VARCHAR(80) NOT NULL,
    balance NUMERIC(12,2) NOT NULL CHECK (balance >= 0)
);

INSERT INTO bank_account VALUES (101, 'Aarav', 5000.00), (102, 'Priya', 3000.00);

BEGIN;
UPDATE bank_account SET balance = balance - 1000.00 WHERE account_id = 101;
UPDATE bank_account SET balance = balance + 1000.00 WHERE account_id = 102;
COMMIT;

BEGIN;
UPDATE bank_account SET balance = balance - 500.00 WHERE account_id = 101;

ROLLBACK;

BEGIN;
SELECT balance FROM bank_account WHERE account_id = 101 FOR UPDATE;
UPDATE bank_account SET balance = balance - 200.00 WHERE account_id = 101;
COMMIT;

SELECT * FROM bank_account ORDER BY account_id;