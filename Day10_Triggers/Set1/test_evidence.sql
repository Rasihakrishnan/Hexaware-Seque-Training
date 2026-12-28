USE price10;
UPDATE product_price SET price=110 WHERE pid=1;
UPDATE product_price SET price=price+10;
UPDATE product_price SET price=50 WHERE pid=1; -- rejected
SELECT * FROM product_price; SELECT * FROM price_audit;
SELECT TRIGGER_NAME,EVENT_MANIPULATION,ACTION_TIMING,EVENT_OBJECT_TABLE FROM information_schema.TRIGGERS WHERE TRIGGER_SCHEMA='price10';
