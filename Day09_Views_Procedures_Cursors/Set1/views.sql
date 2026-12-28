USE shop9;
CREATE VIEW vw_order_summary AS SELECT o.oid,o.customer,o.status,p.name,l.qty,l.price FROM orders o JOIN order_lines l ON l.oid=o.oid JOIN products p ON p.pid=l.pid;
CREATE VIEW vw_low_stock AS SELECT pid,name,stock FROM products WHERE stock<10 WITH CHECK OPTION;
SELECT * FROM vw_low_stock;
UPDATE vw_low_stock SET stock=6 WHERE pid=2;
UPDATE vw_low_stock SET stock=50 WHERE pid=2; -- error: CHECK OPTION
