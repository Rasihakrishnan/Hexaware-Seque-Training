USE bank10;
INSERT INTO account_transaction VALUES(1,1,500,CURDATE()); UPDATE account_transaction SET amount=600 WHERE txn_id=1; DELETE FROM account_transaction WHERE txn_id=1;
SELECT * FROM audit; SELECT * FROM accounts;
-- one statement, account 3 breaks the rule: all 5 are undone
START TRANSACTION; UPDATE accounts SET balance=balance-500; SELECT acc_id,balance FROM accounts; ROLLBACK;
-- five statements: only account 3 fails, we decide to commit or rollback
START TRANSACTION;
UPDATE accounts SET balance=balance-500 WHERE acc_id=1;
UPDATE accounts SET balance=balance-500 WHERE acc_id=2;
UPDATE accounts SET balance=balance-500 WHERE acc_id=3;
UPDATE accounts SET balance=balance-500 WHERE acc_id=4;
UPDATE accounts SET balance=balance-500 WHERE acc_id=5;
SELECT acc_id,balance FROM accounts; ROLLBACK;
