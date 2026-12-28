USE air8;
DELIMITER //
CREATE PROCEDURE book(IN p_f VARCHAR(6), IN p_s VARCHAR(4), IN p_name VARCHAR(20), IN p_fare INT)
BEGIN
  DECLARE v VARCHAR(10);
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
  START TRANSACTION;
  SELECT status INTO v FROM seats WHERE flight=p_f AND seat=p_s FOR UPDATE;
  IF v='FREE' THEN
    INSERT INTO bookings(flight,seat,passenger,fare) VALUES(p_f,p_s,p_name,p_fare);
    UPDATE seats SET status='BOOKED' WHERE flight=p_f AND seat=p_s;
    COMMIT; SELECT 'Booked' AS result;
  ELSE
    ROLLBACK; SELECT 'Seat not available' AS result;
  END IF;
END //
DELIMITER ;

CALL book('AI101','1A','Arun',5000);
CALL book('AI101','1B','Priya',5000);
CALL book('AI101','1C','Ravi',4000);
CALL book('AI102','1A','Meena',6000);
CALL book('AI102','1B','John',3000);
CALL book('AI101','1A','Late',5000);
