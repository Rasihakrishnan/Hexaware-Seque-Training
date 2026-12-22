USE retail_inventory;
-- Correct a supplier phone number
SELECT supplier_id, supplier_name, supplier_phone FROM supplier WHERE supplier_id = 1;
UPDATE supplier SET supplier_phone = '9840011111' WHERE supplier_id = 1;
SELECT supplier_id, supplier_name, supplier_phone FROM supplier WHERE supplier_id = 1;

-- Remove discontinued SKUs (child rows first, because of ON DELETE RESTRICT)
SELECT sku, product_name FROM product WHERE is_discontinued = TRUE;
DELETE FROM stock WHERE sku IN (SELECT sku FROM product WHERE is_discontinued = TRUE);
DELETE FROM product WHERE is_discontinued = TRUE;
SELECT sku, product_name FROM product WHERE is_discontinued = TRUE;

-- System databases
SHOW DATABASES;
-- TABLE_ROWS is only an estimate for InnoDB tables
SELECT TABLE_NAME, ENGINE, TABLE_ROWS FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'retail_inventory' ORDER BY TABLE_NAME;
