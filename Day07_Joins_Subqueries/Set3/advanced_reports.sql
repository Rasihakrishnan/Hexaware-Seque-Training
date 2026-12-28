USE returns_db;
-- Q1 products with return rate above 10 percent
SELECT p.prod_name, ROUND(100*SUM(IFNULL(r.qty,0))/SUM(s.qty),1) AS rate FROM products p JOIN sales s ON s.prod_id=p.prod_id LEFT JOIN returns_t r ON r.sale_id=s.sale_id GROUP BY p.prod_id, p.prod_name HAVING rate>10;
-- Q2 customers with returns but no refund
SELECT DISTINCT c.cust_name FROM customers c JOIN sales s ON s.cust_id=c.cust_id JOIN returns_t r ON r.sale_id=s.sale_id LEFT JOIN refunds f ON f.return_id=r.return_id WHERE f.refund_id IS NULL;
-- Q3 stores by refund value, highest first
SELECT st.store_name, IFNULL(SUM(f.amount),0) AS refund FROM stores st LEFT JOIN sales s ON s.store_id=st.store_id LEFT JOIN returns_t r ON r.sale_id=s.sale_id LEFT JOIN refunds f ON f.return_id=r.return_id GROUP BY st.store_id, st.store_name ORDER BY refund DESC;
-- Q4 employees and managers
SELECT e.emp_name, IFNULL(m.emp_name,'No manager') AS manager FROM employees e LEFT JOIN employees m ON m.emp_id=e.manager_id;
-- Q5 products never sold
SELECT p.prod_name FROM products p LEFT JOIN sales s ON s.prod_id=p.prod_id WHERE s.sale_id IS NULL;
-- Q6 returns with product name
SELECT r.return_id, p.prod_name, r.reason FROM returns_t r JOIN sales s ON s.sale_id=r.sale_id JOIN products p ON p.prod_id=s.prod_id;
-- Q7 returns without a sale
SELECT r.return_id, r.reason FROM returns_t r LEFT JOIN sales s ON s.sale_id=r.sale_id WHERE s.sale_id IS NULL;
-- Q8 number of sales per store, all stores
SELECT st.store_name, COUNT(s.sale_id) AS sales_count FROM sales s RIGHT JOIN stores st ON st.store_id=s.store_id GROUP BY st.store_id, st.store_name;
-- Q9 stores in the same region
SELECT a.store_name, b.store_name AS same_region FROM stores a JOIN stores b ON a.region=b.region AND a.store_id<b.store_id;
-- Q10 total refund per reason
SELECT r.reason, SUM(f.amount) AS total FROM returns_t r JOIN refunds f ON f.return_id=r.return_id GROUP BY r.reason;
-- T2a NOT IN problem: gives no rows because of NULL
SELECT sale_id FROM sales WHERE sale_id NOT IN (SELECT sale_id FROM returns_t);
-- T2b fixed with NOT EXISTS
SELECT s.sale_id FROM sales s WHERE NOT EXISTS (SELECT 1 FROM returns_t r WHERE r.sale_id=s.sale_id);
-- T3a ANY: store refund higher than at least one other store in region
CREATE OR REPLACE VIEW store_refund AS SELECT st.store_id, st.store_name, st.region, IFNULL(SUM(f.amount),0) AS refund FROM stores st LEFT JOIN sales s ON s.store_id=st.store_id LEFT JOIN returns_t r ON r.sale_id=s.sale_id LEFT JOIN refunds f ON f.return_id=r.return_id GROUP BY st.store_id, st.store_name, st.region;
SELECT a.store_name, a.refund FROM store_refund a WHERE a.refund > ANY (SELECT b.refund FROM store_refund b WHERE b.region=a.region AND b.store_id<>a.store_id);
-- T3b ALL: higher than every other store in region (a store alone in its region also passes)
SELECT a.store_name, a.refund FROM store_refund a WHERE a.refund > ALL (SELECT b.refund FROM store_refund b WHERE b.region=a.region AND b.store_id<>a.store_id);
-- T4a nested: customers who bought a returned product
SELECT cust_name FROM customers WHERE cust_id IN (SELECT cust_id FROM sales WHERE prod_id IN (SELECT prod_id FROM sales WHERE sale_id IN (SELECT sale_id FROM returns_t)));
-- T4b nested: refunds above average
SELECT refund_id, amount FROM refunds WHERE amount > (SELECT AVG(amount) FROM refunds);
