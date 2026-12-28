USE price10;
DELIMITER //
CREATE TRIGGER trg_price_audit AFTER UPDATE ON product_price FOR EACH ROW
BEGIN
  IF OLD.price<>NEW.price THEN
    INSERT INTO price_audit(pid,old_price,new_price,changed_by,changed_at) VALUES(OLD.pid,OLD.price,NEW.price,USER(),NOW());
  END IF;
END //
CREATE TRIGGER trg_price_check BEFORE UPDATE ON product_price FOR EACH ROW
BEGIN
  IF NEW.price<NEW.cost THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Price cannot be below cost'; END IF;
END //
DELIMITER ;
