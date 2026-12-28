DROP DATABASE IF EXISTS stock8; CREATE DATABASE stock8; USE stock8;
CREATE TABLE products(pid INT PRIMARY KEY, name VARCHAR(20), category VARCHAR(20), stock INT);
CREATE TABLE orders(oid INT AUTO_INCREMENT PRIMARY KEY, customer VARCHAR(20));
CREATE TABLE order_lines(oid INT, pid INT, qty INT, FOREIGN KEY(oid) REFERENCES orders(oid));
CREATE TABLE sales(pid INT, sale_month DATE, amount INT);
INSERT INTO products VALUES(1,'Pen','Stationery',50),(2,'Book','Stationery',5),(3,'Bag','Accessories',20),(4,'Cap','Accessories',2),(5,'Eraser','Stationery',40),(6,'File','Stationery',30);
INSERT INTO sales VALUES(1,'2026-10-01',500),(1,'2026-11-01',700),(1,'2026-12-01',600),(2,'2026-10-01',900),(2,'2026-11-01',800),(3,'2026-11-01',1500),(3,'2026-12-01',1800),(5,'2026-11-01',100),(6,'2026-11-01',300);
