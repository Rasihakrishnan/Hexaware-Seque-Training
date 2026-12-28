DROP DATABASE IF EXISTS hosp10; CREATE DATABASE hosp10; USE hosp10;
CREATE TABLE wards(ward_id INT PRIMARY KEY, capacity INT, occupied INT DEFAULT 0);
CREATE TABLE admissions(adm_id INT PRIMARY KEY, ward_id INT, patient VARCHAR(20), FOREIGN KEY(ward_id) REFERENCES wards(ward_id));
CREATE TABLE admission_audit(id INT AUTO_INCREMENT PRIMARY KEY, action VARCHAR(10), adm_id INT, old_patient VARCHAR(20), new_patient VARCHAR(20), at_time DATETIME);
INSERT INTO wards(ward_id,capacity) VALUES(1,2),(2,5);
