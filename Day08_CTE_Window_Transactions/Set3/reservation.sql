USE stock8;
DELIMITER //
CREATE PROCEDURE reserve(IN p_cust VARCHAR(20), IN p_pid INT, IN p_qty INT)
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
  START TRANSACTION;
  INSERT INTO orders(customer) VALUES(p_cust);
  SET @o=LAST_INSERT_ID();
  UPDATE products SET stock=stock-p_qty WHERE pid=p_pid AND stock>=p_qty;
  IF ROW_COUNT()=0 THEN
    ROLLBACK; SELECT 'Not enough stock, rolled back' AS result;
  ELSE
    INSERT INTO order_lines VALUES(@o,p_pid,p_qty);
    COMMIT; SELECT 'Order placed' AS result;
  END IF;
END //
DELIMITER ;

CALL reserve('Arun',1,5);
CALL reserve('Priya',4,10);
SELECT * FROM orders; SELECT * FROM order_lines; SELECT pid,stock FROM products;
-- payment failed: release the stock of order 1
START TRANSACTION;
UPDATE products p JOIN order_lines l ON l.pid=p.pid SET p.stock=p.stock+l.qty WHERE l.oid=1;
DELETE FROM order_lines WHERE oid=1;
DELETE FROM orders WHERE oid=1;
COMMIT;
SELECT pid,stock FROM products;
-- non-transactional table: rollback does not work
CREATE TABLE log_myisam(msg VARCHAR(30)) ENGINE=MyISAM;
START TRANSACTION; INSERT INTO log_myisam VALUES('order placed'); ROLLBACK;
SELECT * FROM log_myisam;
