USE tel9;
DELIMITER //
CREATE PROCEDURE sp_notify()
BEGIN
  DECLARE done INT DEFAULT 0; DECLARE v_id INT;
  DECLARE c CURSOR FOR SELECT sid FROM subscribers WHERE type='PREPAID' AND balance<50;
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done=1;
  OPEN c;
  read_loop: LOOP
    FETCH c INTO v_id;
    IF done=1 THEN LEAVE read_loop; END IF;
    INSERT INTO notifications(sid,msg) VALUES(v_id,'Low balance');
  END LOOP;
  CLOSE c;
END //
DELIMITER ;

SET @t=NOW(6); CALL sp_notify(); SELECT TIMESTAMPDIFF(MICROSECOND,@t,NOW(6))/1000 AS cursor_ms;
SELECT COUNT(*) FROM notifications; TRUNCATE notifications;
SET @t=NOW(6); INSERT INTO notifications(sid,msg) SELECT sid,'Low balance' FROM subscribers WHERE type='PREPAID' AND balance<50; SELECT TIMESTAMPDIFF(MICROSECOND,@t,NOW(6))/1000 AS insert_select_ms;
SELECT COUNT(*) FROM notifications;
