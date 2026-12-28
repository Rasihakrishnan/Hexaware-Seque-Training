USE bank_db;
INSERT INTO branch(branch_name) VALUES
('RS Puram'),
('Gandhipuram');
INSERT INTO manager(manager_name,branch_id) VALUES
('Suresh',1),
('Latha',2);
INSERT INTO customer(name,address,manager_id) VALUES
('Arun','Coimbatore',1),
('Priya','Erode',1),
('Ravi','Salem',2),
('Meena','Tiruppur',2);
INSERT INTO account(account_no,customer_id,account_type,balance,opened_on) VALUES
('AC000001',1,'SAVINGS',50000,'2026-07-10'),
('AC000002',2,'CURRENT',8000,'2026-08-05'),
('AC000003',3,'SAVINGS',120000,'2026-09-20'),
('AC000004',4,'SAVINGS',30000,'2026-03-15');
