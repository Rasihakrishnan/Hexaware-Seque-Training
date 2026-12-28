USE tel9;
CREATE VIEW vw_prepaid_subscribers AS SELECT sid,name,balance,valid_till FROM subscribers WHERE type='PREPAID';
CREATE VIEW vw_recharge_summary AS SELECT sid,COUNT(*) AS recharges,SUM(amount) AS total FROM recharges GROUP BY sid;
SELECT * FROM vw_prepaid_subscribers LIMIT 5;
