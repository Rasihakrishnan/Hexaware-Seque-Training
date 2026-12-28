USE bank8;
DELIMITER //
CREATE PROCEDURE transfer(IN p_from INT, IN p_to INT, IN p_amt DECIMAL(10,2))
BEGIN
  DECLARE v_bal DECIMAL(10,2); DECLARE v_status VARCHAR(10);
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
  START TRANSACTION;
  SELECT balance,status INTO v_bal,v_status FROM accounts WHERE acc_id=p_from FOR UPDATE;
  IF v_status<>'ACTIVE' OR v_bal<p_amt THEN
    ROLLBACK; SELECT 'Transfer rejected' AS result;
  ELSE
    UPDATE accounts SET balance=balance-p_amt WHERE acc_id=p_from;
    UPDATE accounts SET balance=balance+p_amt WHERE acc_id=p_to;
    INSERT INTO txns(acc_id,amount,balance_after,txn_date) SELECT acc_id,-p_amt,balance,CURDATE() FROM accounts WHERE acc_id=p_from;
    INSERT INTO txns(acc_id,amount,balance_after,txn_date) SELECT acc_id,p_amt,balance,CURDATE() FROM accounts WHERE acc_id=p_to;
    COMMIT; SELECT 'Transfer done' AS result;
  END IF;
END //
DELIMITER ;

-- Task 1: good transfer, low balance, blocked account
CALL transfer(1,2,1000);
CALL transfer(2,1,999999);
CALL transfer(3,1,100);
-- Task 2: failure after debit, then rollback
SELECT * FROM accounts;
START TRANSACTION;
UPDATE accounts SET balance=balance-500 WHERE acc_id=1;
INSERT INTO txns(acc_id,amount,balance_after,txn_date) VALUES(777,500,500,CURDATE()); -- fails on purpose
ROLLBACK;
SELECT * FROM accounts;
-- Task 3: undo only the fee
START TRANSACTION;
UPDATE accounts SET balance=balance-500 WHERE acc_id=1;
UPDATE accounts SET balance=balance+500 WHERE acc_id=2;
SAVEPOINT before_fee;
UPDATE accounts SET balance=balance-10 WHERE acc_id=1;
UPDATE accounts SET balance=balance+10 WHERE acc_id=9;
ROLLBACK TO SAVEPOINT before_fee;
COMMIT;
SELECT * FROM accounts;
