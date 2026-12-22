-- Tables and sample data (MySQL 8.4)
DROP DATABASE IF EXISTS retail_sales;
CREATE DATABASE retail_sales;
USE retail_sales;
CREATE TABLE customers (customer_id INT PRIMARY KEY, first_name VARCHAR(30) NOT NULL, last_name VARCHAR(30) NOT NULL, city VARCHAR(30) NOT NULL);
CREATE TABLE products (product_id INT PRIMARY KEY, product_name VARCHAR(50) NOT NULL, category VARCHAR(30) NOT NULL);
CREATE TABLE orders (order_id INT PRIMARY KEY, customer_id INT NOT NULL, order_date DATE NOT NULL, discount DECIMAL(8,2) NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id));
CREATE TABLE order_items (order_id INT, product_id INT, quantity INT NOT NULL CHECK (quantity > 0), unit_price DECIMAL(8,2) NOT NULL,
  PRIMARY KEY (order_id, product_id), FOREIGN KEY (order_id) REFERENCES orders(order_id), FOREIGN KEY (product_id) REFERENCES products(product_id));
CREATE TABLE payments (payment_id INT AUTO_INCREMENT PRIMARY KEY, order_id INT NOT NULL UNIQUE, amount DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (order_id) REFERENCES orders(order_id));

INSERT INTO customers VALUES (1,'Arun','Kumar','Coimbatore'),(2,'Priya','Raman','Chennai'),(3,'Vikram','Singh','Coimbatore'),(4,'Divya','Nair','Madurai'),(5,'Karthik','Raja','Chennai'),(6,'Meena','Iyer','Salem');
INSERT INTO products VALUES (1,'Rice 5kg','Grocery'),(2,'Milk 1L','Dairy'),(3,'Cheese','Dairy'),(4,'Juice','Beverages'),(5,'Coffee','Beverages'),(6,'Detergent','Household'),(7,'Soap','Household');
INSERT INTO orders VALUES (101,1,'2026-09-05',20),(102,2,'2026-09-12',NULL),(103,1,'2026-09-20',NULL),(104,3,'2026-10-02',50),(105,1,'2026-10-15',NULL),(106,4,'2026-10-15',30),(107,2,'2026-11-01',NULL),(108,1,'2026-11-10',40),(109,3,'2026-11-25',NULL),(110,2,'2026-12-03',NULL),(111,2,'2026-12-10',10),(112,4,'2026-12-15',NULL);
INSERT INTO order_items VALUES (101,1,2,350),(101,2,4,60),(102,5,1,450),(103,6,2,220),(104,1,3,350),(104,3,2,180),(105,4,5,120),(106,5,2,450),(106,7,6,40),(107,1,1,350),(107,4,2,120),(108,3,3,180),(108,6,1,220),(109,2,10,60),(110,5,1,450),(111,1,4,350),(112,7,5,40);
INSERT INTO payments (order_id, amount) SELECT order_id, SUM(quantity*unit_price) FROM order_items WHERE order_id NOT IN (109,112) GROUP BY order_id;
