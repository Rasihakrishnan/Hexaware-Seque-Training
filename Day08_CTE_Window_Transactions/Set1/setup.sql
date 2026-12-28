DROP DATABASE IF EXISTS bank8; CREATE DATABASE bank8; USE bank8;
CREATE TABLE accounts(acc_id INT PRIMARY KEY, name VARCHAR(20), balance DECIMAL(10,2), status VARCHAR(10)) ENGINE=InnoDB;
CREATE TABLE txns(txn_id INT AUTO_INCREMENT PRIMARY KEY, acc_id INT, amount DECIMAL(10,2), balance_after DECIMAL(10,2), txn_date DATE, FOREIGN KEY(acc_id) REFERENCES accounts(acc_id)) ENGINE=InnoDB;
INSERT INTO accounts VALUES(1,'Arun',10000,'ACTIVE'),(2,'Priya',5000,'ACTIVE'),(3,'Ravi',2000,'BLOCKED'),(9,'Bank Fees',0,'ACTIVE');
INSERT INTO txns(acc_id,amount,balance_after,txn_date) VALUES(1,12000,12000,'2026-12-01'),(1,-2000,10000,'2026-12-05'),(2,5000,5000,'2026-12-03');
