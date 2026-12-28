USE bank_db;
-- DELETE, TRUNCATE and DROP on test tables
CREATE TABLE test_t(id INT AUTO_INCREMENT PRIMARY KEY, v INT);
INSERT INTO test_t(v) VALUES(1),(2);
START TRANSACTION; DELETE FROM test_t; ROLLBACK; SELECT * FROM test_t;
DELETE FROM test_t; INSERT INTO test_t(v) VALUES(3); SELECT * FROM test_t;
START TRANSACTION; TRUNCATE test_t; ROLLBACK; SELECT COUNT(*) AS rows_after_truncate_rollback FROM test_t;
INSERT INTO test_t(v) VALUES(4); SELECT * FROM test_t;
DROP TABLE test_t; SHOW TABLES;
-- insert, update, delete
INSERT INTO account(account_no,customer_id,account_type,balance,opened_on) VALUES('AC000005',1,'CURRENT',100,'2026-09-25');
UPDATE account SET balance=balance+500 WHERE account_no='AC000002';
DELETE FROM account WHERE account_no='AC000005';
-- last quarter (Jul to Sep 2026) with balance above 10000
SELECT a.account_no,c.name,a.balance,a.opened_on FROM account a JOIN customer c ON c.customer_id=a.customer_id
WHERE a.opened_on BETWEEN '2026-07-01' AND '2026-09-30' AND a.balance>10000 AND a.account_type IN('SAVINGS','CURRENT') AND (c.name LIKE 'A%' OR c.name LIKE 'R%');
-- ALTER TABLE
ALTER TABLE account ADD kyc_status VARCHAR(10) NOT NULL DEFAULT 'PENDING';
ALTER TABLE manager RENAME TO relationship_manager;
ALTER TABLE account DROP CHECK chk_type;
DESCRIBE account; SHOW TABLES;
