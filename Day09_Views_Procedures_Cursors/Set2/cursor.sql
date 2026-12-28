USE ins9;
DELIMITER //
CREATE PROCEDURE sp_lapse()
BEGIN
  DECLARE done INT DEFAULT 0; DECLARE v_pid INT;
  DECLARE c CURSOR FOR SELECT pid FROM policies WHERE paid='N' AND due_date<CURDATE() AND status='ACTIVE';
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done=1;
  OPEN c;
  read_loop: LOOP
    FETCH c INTO v_pid;
    IF done=1 THEN LEAVE read_loop; END IF;
    UPDATE policies SET status='LAPSED' WHERE pid=v_pid;
    INSERT INTO audit_log(pid,action) VALUES(v_pid,'LAPSED');
  END LOOP;
  CLOSE c;
END //
DELIMITER ;

START TRANSACTION;
CALL sp_lapse(); SELECT * FROM policies;
ROLLBACK;
-- set-based
START TRANSACTION;
INSERT INTO audit_log(pid,action) SELECT pid,'LAPSED' FROM policies WHERE paid='N' AND due_date<CURDATE() AND status='ACTIVE';
UPDATE policies SET status='LAPSED' WHERE paid='N' AND due_date<CURDATE() AND status='ACTIVE';
COMMIT;
SELECT * FROM policies; SELECT * FROM audit_log;
