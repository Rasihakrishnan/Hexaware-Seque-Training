USE insurance_db;
-- Q1 Policies expiring in 30 days
SELECT CONCAT(SUBSTRING(policy_no,1,3),'****',SUBSTRING(policy_no,8)) AS policy, end_date, DATEDIFF(end_date,'2026-12-28') AS days_left FROM policies WHERE status='ACTIVE' AND end_date BETWEEN '2026-12-28' AND DATE_ADD('2026-12-28', INTERVAL 30 DAY);
-- Q2 Premium per product
SELECT p.product, SUM(r.amount) AS premium, ROUND(100*SUM(r.amount)/MAX(t.total),1) AS share_pct FROM policies p INNER JOIN premiums r ON r.policy_no=p.policy_no CROSS JOIN (SELECT SUM(amount) AS total FROM premiums) t GROUP BY p.product;
-- Q3 Customers with more than one active policy
SELECT CONCAT(c.first_name,' ',c.last_name) AS customer, COUNT(*) AS policies FROM customers c JOIN policies p ON p.customer_id=c.customer_id WHERE p.status='ACTIVE' GROUP BY c.customer_id, c.first_name, c.last_name HAVING COUNT(*)>1;
-- Q4 Claim ratio per product
SELECT p.product, ROUND(100*IFNULL(SUM(c.amount),0)/SUM(r.amount),1) AS claim_ratio FROM policies p JOIN premiums r ON r.policy_no=p.policy_no LEFT JOIN claims c ON c.policy_no=p.policy_no GROUP BY p.product;
-- Q4b Ratio above 60 percent
SELECT p.product, ROUND(100*SUM(c.amount)/SUM(r.amount),1) AS claim_ratio FROM policies p JOIN premiums r ON r.policy_no=p.policy_no LEFT JOIN claims c ON c.policy_no=p.policy_no GROUP BY p.product HAVING SUM(c.amount)/SUM(r.amount)>0.6;
-- Q5 Policies without claims
SELECT p.policy_no, p.product FROM policies p LEFT JOIN claims c ON c.policy_no=p.policy_no WHERE c.claim_id IS NULL;
-- Q6 Average premium by age band
SELECT CASE WHEN c.age<30 THEN 'Under 30' WHEN c.age<50 THEN '30-49' ELSE '50+' END AS age_band, ROUND(AVG(r.amount),2) AS avg_premium FROM customers c JOIN policies p ON p.customer_id=c.customer_id JOIN premiums r ON r.policy_no=p.policy_no GROUP BY age_band;
-- Q7 Monthly new policies
SELECT DATE_FORMAT(start_date,'%Y-%m') AS month, COUNT(*) AS new_policies FROM policies GROUP BY month ORDER BY month;
-- Q8 Top 5 agents by premium
SELECT a.agent_name, SUM(r.amount) AS premium FROM agents a JOIN policies p ON p.agent_id=a.agent_id JOIN premiums r ON r.policy_no=p.policy_no GROUP BY a.agent_id, a.agent_name ORDER BY premium DESC LIMIT 5;
