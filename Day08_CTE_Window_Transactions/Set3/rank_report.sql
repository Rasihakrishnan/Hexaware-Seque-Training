USE stock8;
-- Task 2: below category average
SELECT name,category,stock FROM products p WHERE stock<(SELECT AVG(stock) FROM products x WHERE x.category=p.category);
-- Task 3: top 3 by sales in each category
WITH t AS (SELECT p.category,p.name,SUM(s.amount) AS total FROM sales s JOIN products p ON p.pid=s.pid GROUP BY p.category,p.pid,p.name),
r AS (SELECT t.*, ROW_NUMBER() OVER (PARTITION BY category ORDER BY total DESC) AS rn FROM t)
SELECT * FROM r WHERE rn<=3;
-- Task 4: month on month (assumes no missing months)
SELECT pid,sale_month,amount, amount-LAG(amount) OVER w AS change_from_last, LEAD(amount) OVER w AS next_month FROM sales WINDOW w AS (PARTITION BY pid ORDER BY sale_month);
