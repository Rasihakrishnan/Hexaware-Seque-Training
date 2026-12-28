USE ins9;
CREATE VIEW vw_policy_due AS SELECT p.pid,c.name,c.phone,p.premium,p.due_date FROM policies p JOIN customers c ON c.cid=p.cid WHERE p.status='ACTIVE' AND p.due_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(),INTERVAL 30 DAY);
SELECT * FROM vw_policy_due;
