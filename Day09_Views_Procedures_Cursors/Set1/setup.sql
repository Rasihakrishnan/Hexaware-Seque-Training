DROP DATABASE IF EXISTS shop9; CREATE DATABASE shop9; USE shop9;
CREATE TABLE products(pid INT PRIMARY KEY, name VARCHAR(20), price INT, cost_price INT, supplier VARCHAR(20), stock INT);
CREATE TABLE orders(oid INT AUTO_INCREMENT PRIMARY KEY, customer VARCHAR(20), order_date DATE, status VARCHAR(10));
CREATE TABLE order_lines(oid INT, pid INT, qty INT, price INT);
CREATE TABLE followups(id INT AUTO_INCREMENT PRIMARY KEY, oid INT, note VARCHAR(30));
INSERT INTO products VALUES(1,'Pen',10,6,'ABC',100),(2,'Bag',500,300,'XYZ',4);
INSERT INTO orders(customer,order_date,status) VALUES('Old1','2026-12-01','PENDING'),('Old2','2026-12-10','PENDING');
