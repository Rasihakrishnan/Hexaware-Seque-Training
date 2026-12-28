USE shop9;
DELIMITER //
CREATE PROCEDURE sp_place_order(IN p_cust VARCHAR(20), IN p_pid INT, IN p_qty INT, OUT p_oid INT)
BEGIN
  DECLARE v_stock INT; DECLARE v_price INT;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
  START TRANSACTION;
  SELECT stock,price INTO v_stock,v_price FROM products WHERE pid=p_pid FOR UPDATE;
  IF p_qty<=0 OR v_stock IS NULL OR v_stock<p_qty THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Invalid quantity or not enough stock';
  END IF;
  INSERT INTO orders(customer,order_date,status) VALUES(p_cust,CURDATE(),'PENDING');
  SET p_oid=LAST_INSERT_ID();
  INSERT INTO order_lines VALUES(p_oid,p_pid,p_qty,v_price);
  UPDATE products SET stock=stock-p_qty WHERE pid=p_pid;
  COMMIT;
END //
CREATE FUNCTION fn_order_total_with_tax(p_oid INT) RETURNS DECIMAL(10,2) READS SQL DATA
BEGIN
  RETURN (SELECT IFNULL(SUM(qty*price),0)*1.18 FROM order_lines WHERE oid=p_oid);
END //
DELIMITER ;

CALL sp_place_order('Arun',1,5,@o); SELECT @o AS order_no;
CALL sp_place_order('Priya',2,100,@o); -- error from SIGNAL
SELECT oid,customer,fn_order_total_with_tax(oid) AS total_with_tax FROM orders;
SELECT * FROM vw_order_summary;
