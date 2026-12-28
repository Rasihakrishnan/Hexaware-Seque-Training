-- Open two query windows. Run A, then B within a few seconds.
-- WINDOW A
USE bank8;
SELECT @@autocommit;
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
START TRANSACTION; SELECT balance FROM accounts WHERE acc_id=2; DO SLEEP(4); SELECT balance AS read_committed_again FROM accounts WHERE acc_id=2; COMMIT;
SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;
START TRANSACTION; SELECT balance FROM accounts WHERE acc_id=2; DO SLEEP(4); SELECT balance AS repeatable_read_again FROM accounts WHERE acc_id=2; COMMIT;

-- WINDOW B
USE bank8;
UPDATE accounts SET balance=balance+1 WHERE acc_id=2;
DO SLEEP(4);
UPDATE accounts SET balance=balance+1 WHERE acc_id=2;
