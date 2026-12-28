USE tel9;
DELIMITER //
CREATE PROCEDURE sp_recharge(IN p_sid INT, IN p_plan INT, IN p_amt INT, OUT p_balance INT)
BEGIN
  DECLARE v_amt INT; DECLARE v_units INT; DECLARE v_days INT;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
  START TRANSACTION;
  SELECT amount,units,days INTO v_amt,v_units,v_days FROM plans WHERE plan_id=p_plan;
  IF v_amt IS NULL OR v_amt<>p_amt THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Wrong plan or amount'; END IF;
  UPDATE subscribers SET balance=balance+v_units, valid_till=DATE_ADD(GREATEST(valid_till,CURDATE()),INTERVAL v_days DAY) WHERE sid=p_sid AND type='PREPAID';
  IF ROW_COUNT()=0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Prepaid subscriber not found'; END IF;
  INSERT INTO recharges(sid,plan_id,amount,on_date) VALUES(p_sid,p_plan,p_amt,CURDATE());
  SELECT balance INTO p_balance FROM subscribers WHERE sid=p_sid;
  COMMIT;
END //
CREATE FUNCTION fn_validity_days_left(p_sid INT) RETURNS INT READS SQL DATA
BEGIN
  RETURN (SELECT GREATEST(DATEDIFF(valid_till,CURDATE()),0) FROM subscribers WHERE sid=p_sid);
END //
DELIMITER ;

CALL sp_recharge(1,1,199,@b); SELECT @b AS new_balance;
CALL sp_recharge(1,1,50,@b); -- error shown
SELECT sid,name,fn_validity_days_left(sid) AS days_left FROM vw_prepaid_subscribers LIMIT 5;
SELECT * FROM vw_recharge_summary;
