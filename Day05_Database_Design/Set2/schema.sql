DROP DATABASE IF EXISTS bank_db; CREATE DATABASE bank_db; USE bank_db;
CREATE TABLE branch(branch_id INT AUTO_INCREMENT PRIMARY KEY, branch_name VARCHAR(40) NOT NULL UNIQUE);
CREATE TABLE manager(manager_id INT AUTO_INCREMENT PRIMARY KEY, manager_name VARCHAR(40) NOT NULL, branch_id INT NOT NULL, FOREIGN KEY(branch_id) REFERENCES branch(branch_id));
CREATE TABLE customer(customer_id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(40) NOT NULL, address VARCHAR(80) NOT NULL, manager_id INT NOT NULL, FOREIGN KEY(manager_id) REFERENCES manager(manager_id));
CREATE TABLE account(account_id INT AUTO_INCREMENT PRIMARY KEY, account_no CHAR(8) NOT NULL UNIQUE, customer_id INT NOT NULL, account_type VARCHAR(10) NOT NULL, balance DECIMAL(12,2) NOT NULL, opened_on DATE NOT NULL,
 CONSTRAINT chk_balance CHECK(balance>=0), CONSTRAINT chk_type CHECK(account_type IN('SAVINGS','CURRENT')), FOREIGN KEY(customer_id) REFERENCES customer(customer_id));
