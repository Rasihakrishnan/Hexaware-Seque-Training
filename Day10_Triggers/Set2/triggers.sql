USE bank10;
DELIMITER //
CREATE TRIGGER t_ai AFTER INSERT ON account_transaction FOR EACH ROW
BEGIN INSERT INTO audit(action,txn_id,new_amount,at_time) VALUES('INSERT',NEW.txn_id,NEW.amount,NOW()); END //
CREATE TRIGGER t_au AFTER UPDATE ON account_transaction FOR EACH ROW
BEGIN INSERT INTO audit(action,txn_id,old_amount,new_amount,at_time) VALUES('UPDATE',NEW.txn_id,OLD.amount,NEW.amount,NOW()); END //
CREATE TRIGGER t_ad AFTER DELETE ON account_transaction FOR EACH ROW
BEGIN INSERT INTO audit(action,txn_id,old_amount,at_time) VALUES('DELETE',OLD.txn_id,OLD.amount,NOW()); END //
CREATE TRIGGER t_bal BEFORE UPDATE ON accounts FOR EACH ROW
BEGIN IF NEW.type='SAVINGS' AND NEW.balance<0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Savings balance cannot be negative'; END IF; END //
CREATE TRIGGER t_last AFTER INSERT ON account_transaction FOR EACH ROW
BEGIN UPDATE accounts SET last_txn_date=NEW.txn_date WHERE acc_id=NEW.acc_id; END //
DELIMITER ;
