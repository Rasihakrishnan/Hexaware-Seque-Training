USE shop9;
DELIMITER //
CREATE PROCEDURE sp_followup()
BEGIN
  DECLARE done INT DEFAULT 0; DECLARE v_oid INT;
  DECLARE c CURSOR FOR SELECT oid FROM orders WHERE status='PENDING' AND DATEDIFF(CURDATE(),order_date)>3;
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done=1;
  OPEN c;
  read_loop: LOOP
    FETCH c INTO v_oid;
    IF done=1 THEN LEAVE read_loop; END IF;
    INSERT INTO followups(oid,note) VALUES(v_oid,'Pending more than 3 days');
  END LOOP;
  CLOSE c;
END //
DELIMITER ;

CALL sp_followup(); SELECT * FROM followups;
-- same thing set-based
DELETE FROM followups;
INSERT INTO followups(oid,note) SELECT oid,'Pending more than 3 days' FROM orders WHERE status='PENDING' AND DATEDIFF(CURDATE(),order_date)>3;
SELECT * FROM followups;
