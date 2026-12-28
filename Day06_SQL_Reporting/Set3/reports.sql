USE telecom_db;
-- Q1 Call minutes per plan
SELECT p.plan_name, SUM(c.minutes) AS minutes FROM plans p JOIN subscribers s ON s.plan_id=p.plan_id JOIN call_records c ON c.sub_id=s.sub_id GROUP BY p.plan_id, p.plan_name;
-- Q2 Subscribers over data limit
SELECT s.name, SUM(c.data_mb) AS used_mb, p.data_limit_mb FROM subscribers s JOIN plans p ON p.plan_id=s.plan_id JOIN call_records c ON c.sub_id=s.sub_id GROUP BY s.sub_id, s.name, p.data_limit_mb HAVING SUM(c.data_mb)>p.data_limit_mb;
-- Q3 Month-wise revenue billed
SELECT DATE_FORMAT(invoice_date,'%Y-%m') AS month, SUM(amount) AS revenue FROM invoices GROUP BY month ORDER BY month;
-- Q4 Invoices overdue over 15 days
SELECT CONCAT('INV-',LPAD(invoice_id,5,'0')) AS invoice_no, DATEDIFF('2026-12-28',due_date) AS days_overdue, CASE WHEN DATEDIFF('2026-12-28',due_date)>15 THEN 'OVERDUE' END AS status FROM invoices WHERE paid_date IS NULL AND DATEDIFF('2026-12-28',due_date)>15;
-- Q5 Subscribers with no usage
SELECT s.name FROM subscribers s LEFT JOIN call_records c ON c.sub_id=s.sub_id WHERE c.record_id IS NULL;
-- Q6 ARPU by circle
SELECT UPPER(s.circle) AS circle, ROUND(SUM(i.amount)/COUNT(DISTINCT s.sub_id),2) AS arpu FROM subscribers s LEFT JOIN invoices i ON i.sub_id=s.sub_id GROUP BY s.circle;
-- Q7 Plan popularity
SELECT p.plan_name, COUNT(s.sub_id) AS subscribers FROM plans p LEFT JOIN subscribers s ON s.plan_id=p.plan_id GROUP BY p.plan_id, p.plan_name ORDER BY subscribers DESC;
-- Q8 Top 10 data consumers
SELECT s.name, SUM(c.data_mb) AS used_mb FROM subscribers s JOIN call_records c ON c.sub_id=s.sub_id GROUP BY s.sub_id, s.name ORDER BY used_mb DESC LIMIT 10;
-- NULL demo
SELECT SUM(u.mb) AS total, ROUND(AVG(u.mb),1) AS avg_skips_null, ROUND(AVG(IFNULL(u.mb,0)),1) AS avg_ifnull, ROUND(AVG(COALESCE(u.mb,0)),1) AS avg_coalesce FROM subscribers s LEFT JOIN (SELECT sub_id, SUM(data_mb) AS mb FROM call_records GROUP BY sub_id) u ON u.sub_id=s.sub_id;
-- Revenue per plan and circle
SELECT p.plan_name, s.circle, SUM(i.amount) AS revenue FROM invoices i JOIN subscribers s ON s.sub_id=i.sub_id JOIN plans p ON p.plan_id=s.plan_id GROUP BY p.plan_name, s.circle ORDER BY p.plan_name, s.circle;
