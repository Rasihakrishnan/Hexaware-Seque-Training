USE retail_inventory;
-- 1. Duplicate key
INSERT INTO product (sku, product_name, category_id, supplier_id) VALUES ('SKU001','Duplicate',1,1);
-- 2. Missing parent (category 99 does not exist)
INSERT INTO product (sku, product_name, category_id, supplier_id) VALUES ('SKU099','Orphan',99,1);
-- 3. Negative quantity
INSERT INTO stock (sku, warehouse_id, quantity) VALUES ('SKU001',2,-5);
-- 4. NULL in a mandatory column
INSERT INTO product (sku, product_name, category_id, supplier_id) VALUES ('SKU100',NULL,1,1);
