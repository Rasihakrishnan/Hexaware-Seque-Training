USE bank8;
-- Task 4: statement with previous balance
WITH st AS (SELECT acc_id,txn_id,txn_date,amount,balance_after FROM txns WHERE txn_date>='2026-12-01' AND txn_date<'2027-01-01')
SELECT acc_id, ROW_NUMBER() OVER w AS sl_no, txn_date, amount, LAG(balance_after) OVER w AS previous_balance, balance_after
FROM st WINDOW w AS (PARTITION BY acc_id ORDER BY txn_date,txn_id);
