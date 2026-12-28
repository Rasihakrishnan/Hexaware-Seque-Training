DROP DATABASE IF EXISTS telecom_db; CREATE DATABASE telecom_db; USE telecom_db;
CREATE TABLE plans(plan_id INT PRIMARY KEY, plan_name VARCHAR(20), data_limit_mb INT);
CREATE TABLE subscribers(sub_id INT PRIMARY KEY, name VARCHAR(20), circle VARCHAR(20), plan_id INT, FOREIGN KEY(plan_id) REFERENCES plans(plan_id));
CREATE TABLE call_records(record_id INT AUTO_INCREMENT PRIMARY KEY, sub_id INT, minutes INT, data_mb INT, FOREIGN KEY(sub_id) REFERENCES subscribers(sub_id));
CREATE TABLE invoices(invoice_id INT PRIMARY KEY, sub_id INT, amount DECIMAL(8,2), invoice_date DATE, due_date DATE, paid_date DATE, FOREIGN KEY(sub_id) REFERENCES subscribers(sub_id));
INSERT INTO plans VALUES
(1,'Basic',1000),
(2,'Plus',3000);
INSERT INTO subscribers VALUES
(1,'Arun','Tamil Nadu',1),
(2,'Priya','Tamil Nadu',2),
(3,'Ravi','Kerala',2),
(4,'Meena','Kerala',1);
INSERT INTO call_records(sub_id,minutes,data_mb) VALUES
(1,100,800),
(1,50,600),
(2,200,2000),
(3,80,3500);
INSERT INTO invoices VALUES
(1,1,199,'2026-11-01','2026-11-15',NULL),
(2,2,399,'2026-11-01','2026-11-15','2026-11-10'),
(3,3,399,'2026-12-01','2026-12-15',NULL),
(4,4,199,'2026-12-05','2026-12-30',NULL);
