USE hosp10;
DELIMITER //
CREATE TRIGGER t_bi BEFORE INSERT ON admissions FOR EACH ROW
BEGIN
  DECLARE c INT; DECLARE o INT;
  SELECT capacity,occupied INTO c,o FROM wards WHERE ward_id=NEW.ward_id FOR UPDATE;
  IF o>=c THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Ward is full'; END IF;
END //
CREATE TRIGGER t_bu BEFORE UPDATE ON admissions FOR EACH ROW
BEGIN
  IF NEW.ward_id<>OLD.ward_id AND (SELECT occupied>=capacity FROM wards WHERE ward_id=NEW.ward_id) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Ward is full'; END IF;
END //
CREATE TRIGGER t_ai AFTER INSERT ON admissions FOR EACH ROW
BEGIN
  UPDATE wards SET occupied=occupied+1 WHERE ward_id=NEW.ward_id;
  INSERT INTO admission_audit(action,adm_id,new_patient,at_time) VALUES('INSERT',NEW.adm_id,NEW.patient,NOW());
END //
CREATE TRIGGER t_au AFTER UPDATE ON admissions FOR EACH ROW
BEGIN
  UPDATE wards SET occupied=occupied-1 WHERE ward_id=OLD.ward_id;
  UPDATE wards SET occupied=occupied+1 WHERE ward_id=NEW.ward_id;
  INSERT INTO admission_audit(action,adm_id,old_patient,new_patient,at_time) VALUES('UPDATE',NEW.adm_id,OLD.patient,NEW.patient,NOW());
END //
CREATE TRIGGER t_ad AFTER DELETE ON admissions FOR EACH ROW
BEGIN
  UPDATE wards SET occupied=occupied-1 WHERE ward_id=OLD.ward_id;
  INSERT INTO admission_audit(action,adm_id,old_patient,at_time) VALUES('DELETE',OLD.adm_id,OLD.patient,NOW());
END //
DELIMITER ;
