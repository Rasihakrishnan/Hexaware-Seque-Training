USE ins9;
DELIMITER //
CREATE FUNCTION fn_premium_with_no_claim_discount(p_pid INT) RETURNS DECIMAL(10,2) READS SQL DATA
BEGIN
  DECLARE v DECIMAL(10,2);
  SELECT premium INTO v FROM policies WHERE pid=p_pid;
  IF NOT EXISTS(SELECT 1 FROM claims WHERE pid=p_pid) THEN SET v=v*0.90; END IF;
  RETURN v;
END //
CREATE PROCEDURE sp_renew_policy(IN p_pid INT, INOUT p_count INT)
BEGIN
  DECLARE v_status VARCHAR(10); DECLARE v_old DECIMAL(10,2); DECLARE v_new DECIMAL(10,2);
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
  START TRANSACTION;
  SELECT status,premium INTO v_status,v_old FROM policies WHERE pid=p_pid FOR UPDATE;
  IF v_status IS NULL OR v_status<>'ACTIVE' THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Policy is not active'; END IF;
  IF EXISTS(SELECT 1 FROM claims WHERE pid=p_pid AND status='PENDING') THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Claim is pending'; END IF;
  SET v_new=fn_premium_with_no_claim_discount(p_pid);
  UPDATE policies SET premium=v_new, due_date=DATE_ADD(due_date,INTERVAL 1 YEAR) WHERE pid=p_pid;
  INSERT INTO audit_log(pid,action,old_premium,new_premium) VALUES(p_pid,'RENEWED',v_old,v_new);
  COMMIT;
  SET p_count=p_count+1;
END //
DELIMITER ;

SELECT pid,premium,fn_premium_with_no_claim_discount(pid) AS renewal_premium FROM policies;
SET @n=0;
CALL sp_renew_policy(1,@n);
CALL sp_renew_policy(2,@n); -- error: claim pending
SELECT @n AS processed; SELECT * FROM audit_log;
