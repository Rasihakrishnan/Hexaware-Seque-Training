DROP DATABASE IF EXISTS price10; CREATE DATABASE price10; USE price10;
CREATE TABLE product_price(pid INT PRIMARY KEY, price INT, cost INT);
CREATE TABLE price_audit(id INT AUTO_INCREMENT PRIMARY KEY, pid INT, old_price INT, new_price INT, changed_by VARCHAR(50), changed_at DATETIME);
INSERT INTO product_price VALUES(1,100,60),(2,200,150),(3,300,200);
