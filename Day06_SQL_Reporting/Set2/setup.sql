DROP DATABASE IF EXISTS insurance_db; CREATE DATABASE insurance_db; USE insurance_db;
CREATE TABLE agents(agent_id INT PRIMARY KEY, agent_name VARCHAR(30));
CREATE TABLE customers(customer_id INT PRIMARY KEY, first_name VARCHAR(20), last_name VARCHAR(20), age INT);
CREATE TABLE policies(policy_no CHAR(10) PRIMARY KEY, customer_id INT, agent_id INT, product VARCHAR(20), start_date DATE, end_date DATE, status VARCHAR(10), FOREIGN KEY(customer_id) REFERENCES customers(customer_id), FOREIGN KEY(agent_id) REFERENCES agents(agent_id));
CREATE TABLE premiums(policy_no CHAR(10), amount DECIMAL(10,2), FOREIGN KEY(policy_no) REFERENCES policies(policy_no));
CREATE TABLE claims(claim_id INT PRIMARY KEY, policy_no CHAR(10), amount DECIMAL(10,2), FOREIGN KEY(policy_no) REFERENCES policies(policy_no));
INSERT INTO agents VALUES
(1,'Asha'),
(2,'Bala'),
(3,'Chitra');
INSERT INTO customers VALUES
(1,'Arun','Kumar',24),
(2,'Priya','Raman',35),
(3,'Vikram','Singh',52),
(4,'Divya','Nair',41);
INSERT INTO policies VALUES
('POL0000001',1,1,'Health','2026-01-15','2027-01-14','ACTIVE'),
('POL0000002',1,2,'Motor','2026-11-01','2027-10-31','ACTIVE'),
('POL0000003',2,2,'Health','2026-12-05','2027-12-04','ACTIVE'),
('POL0000004',3,3,'Life','2026-01-10','2027-01-09','ACTIVE'),
('POL0000005',4,1,'Motor','2025-10-01','2026-09-30','EXPIRED');
INSERT INTO premiums VALUES
('POL0000001',10000),
('POL0000002',5000),
('POL0000003',12000),
('POL0000004',20000),
('POL0000005',6000);
INSERT INTO claims VALUES
(1,'POL0000001',15000),
(2,'POL0000002',2000),
(3,'POL0000005',8000);
