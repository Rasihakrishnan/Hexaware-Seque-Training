USE loan_db;
-- Q1 loans overdue by more than 3 instalments
SELECT l.loan_id, c.cust_name, COUNT(*) AS overdue FROM loans l JOIN customers c ON c.cust_id=l.cust_id JOIN repayments r ON r.loan_id=l.loan_id WHERE r.paid_date IS NULL AND r.due_date<'2026-12-28' GROUP BY l.loan_id, c.cust_name HAVING COUNT(*)>3;
-- Q2 customers with loans in more than one branch
SELECT c.cust_name, COUNT(DISTINCT l.branch_id) AS branches FROM customers c JOIN loans l ON l.cust_id=c.cust_id GROUP BY c.cust_id, c.cust_name HAVING branches>1;
-- Q3 guarantors who are also borrowers (loans joined with itself through guarantors)
SELECT DISTINCT c.cust_name FROM loans a JOIN guarantors g ON g.loan_id=a.loan_id JOIN loans b ON b.cust_id=g.cust_id JOIN customers c ON c.cust_id=b.cust_id;
-- Q4 branches with no loans
SELECT b.branch_name FROM branches b LEFT JOIN loans l ON l.branch_id=b.branch_id WHERE l.loan_id IS NULL;
-- Q5 loan list
SELECT l.loan_id, c.cust_name, b.branch_name, l.amount FROM loans l JOIN customers c ON c.cust_id=l.cust_id JOIN branches b ON b.branch_id=l.branch_id;
-- Q6 customers with no loan
SELECT c.cust_name FROM customers c LEFT JOIN loans l ON l.cust_id=c.cust_id WHERE l.loan_id IS NULL;
-- Q7 total loan per branch, all branches
SELECT b.branch_name, IFNULL(SUM(l.amount),0) AS total FROM loans l RIGHT JOIN branches b ON b.branch_id=l.branch_id GROUP BY b.branch_id, b.branch_name;
-- Q8 loans with no guarantor
SELECT l.loan_id FROM loans l LEFT JOIN guarantors g ON g.loan_id=l.loan_id WHERE g.cust_id IS NULL;
-- Q9 amount paid per loan
SELECT l.loan_id, IFNULL(SUM(r.amount),0) AS paid FROM loans l LEFT JOIN repayments r ON r.loan_id=l.loan_id AND r.paid_date IS NOT NULL GROUP BY l.loan_id;
-- Q10 borrower and guarantor names
SELECT b.cust_name AS borrower, g2.cust_name AS guarantor FROM loans l JOIN guarantors g ON g.loan_id=l.loan_id JOIN customers b ON b.cust_id=l.cust_id JOIN customers g2 ON g2.cust_id=g.cust_id;
-- T2a correlated: exposure above branch average per customer
SELECT l.cust_id, l.branch_id, SUM(l.amount) AS exposure FROM loans l GROUP BY l.cust_id, l.branch_id HAVING exposure > (SELECT SUM(x.amount)/COUNT(DISTINCT x.cust_id) FROM loans x WHERE x.branch_id=l.branch_id);
-- T2b uncorrelated: exposure above overall customer average
SELECT cust_id, SUM(amount) AS exposure FROM loans GROUP BY cust_id HAVING exposure > (SELECT SUM(amount)/COUNT(DISTINCT cust_id) FROM loans);
-- T3 loan but no repayment in last 60 days
SELECT c.cust_name FROM customers c WHERE EXISTS (SELECT 1 FROM loans l WHERE l.cust_id=c.cust_id) AND NOT EXISTS (SELECT 1 FROM loans l JOIN repayments r ON r.loan_id=l.loan_id WHERE l.cust_id=c.cust_id AND r.paid_date>=DATE_SUB('2026-12-28', INTERVAL 60 DAY));
-- T4 branches whose highest loan beats the average of branch maximums
SELECT branch_id, MAX(amount) AS highest FROM loans GROUP BY branch_id HAVING highest > (SELECT AVG(m) FROM (SELECT MAX(amount) AS m FROM loans GROUP BY branch_id) t);
