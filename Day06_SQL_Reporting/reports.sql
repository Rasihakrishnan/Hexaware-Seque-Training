USE retail_sales;
-- Q1. Top 5 products by revenue (gross, before order discount)
SELECT UPPER(p.product_name) AS product, ROUND(SUM(oi.quantity*oi.unit_price),2) AS revenue
FROM products p JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name ORDER BY revenue DESC, p.product_id LIMIT 5;
-- Q2. Month-wise sales
SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS month, ROUND(SUM(oi.quantity*oi.unit_price),2) AS sales
FROM orders o JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_date,'%Y-%m') ORDER BY month;
-- Q3. Customers with more than three orders
SELECT CONCAT(c.first_name,' ',c.last_name) AS customer, COUNT(*) AS order_count
FROM customers c JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name HAVING COUNT(*) > 3 ORDER BY order_count DESC, c.customer_id;
-- Q4. Average basket value per city
SELECT c.city, ROUND(AVG(t.total),2) AS avg_basket
FROM (SELECT order_id, SUM(quantity*unit_price) AS total FROM order_items GROUP BY order_id) t
JOIN orders o ON o.order_id = t.order_id JOIN customers c ON c.customer_id = o.customer_id
GROUP BY c.city ORDER BY avg_basket DESC;
-- Q5. Orders without payment
SELECT o.order_id, DATE_FORMAT(o.order_date,'%d %b %Y') AS ordered_on, DATEDIFF('2026-12-22',o.order_date) AS days_pending
FROM orders o LEFT JOIN payments p ON o.order_id = p.order_id
WHERE p.payment_id IS NULL ORDER BY o.order_id;
-- Q6. Customers with no orders
SELECT CONCAT(c.first_name,' ',c.last_name) AS customer, UPPER(c.city) AS city
FROM customers c LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL ORDER BY c.customer_id;
-- Q7. Revenue share by product category
SELECT p.category, SUM(oi.quantity*oi.unit_price) AS revenue,
  CONCAT(ROUND(100*SUM(oi.quantity*oi.unit_price)/(SELECT SUM(quantity*unit_price) FROM order_items),2),'%') AS share
FROM products p JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.category ORDER BY revenue DESC;
-- Q8. Day with the highest sales (also the daily report: remove LIMIT)
SELECT DATE_FORMAT(o.order_date,'%d %b %Y') AS sales_day, SUM(oi.quantity*oi.unit_price) AS sales
FROM orders o JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_date ORDER BY sales DESC, o.order_date LIMIT 1;
-- Q9. NULL behaviour demonstration (task 3)
SELECT COUNT(*) AS all_rows, COUNT(discount) AS with_discount, SUM(discount) AS total_discount,
  ROUND(AVG(discount),2) AS avg_ignoring_null, ROUND(AVG(IFNULL(discount,0)),2) AS avg_null_as_zero
FROM orders;
