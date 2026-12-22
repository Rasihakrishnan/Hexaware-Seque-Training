USE retail_inventory;

INSERT INTO category (category_name) VALUES
('Grocery'),
('Dairy'),
('Beverages'),
('Snacks'),
('Household'),
('PersonalCare'),
('Stationery'),
('Frozen'),
('Bakery'),
('Toys');

INSERT INTO supplier (supplier_name, supplier_phone) VALUES
('Agro Traders', '9840000001'),
('Milky Traders', '9840000002'),
('Fresh Traders', '9840000003'),
('Crunch Traders', '9840000004'),
('Clean Traders', '9840000005'),
('Care Traders', '9840000006'),
('Paper Traders', '9840000007'),
('Cool Traders', '9840000008'),
('Bake Traders', '9840000009'),
('Play Traders', '9840000010');

INSERT INTO warehouse (warehouse_name) VALUES
('Coimbatore'),
('Chennai'),
('Madurai'),
('Salem'),
('Trichy'),
('Erode'),
('Tiruppur'),
('Vellore'),
('Hosur'),
('Karur');

INSERT INTO product (sku, product_name, category_id, supplier_id, reorder_level, is_discontinued) VALUES
('SKU001', 'Rice 5kg', 1, 1, 11, FALSE),
('SKU002', 'Milk 1L', 2, 2, 12, FALSE),
('SKU003', 'Orange Juice', 3, 3, 13, FALSE),
('SKU004', 'Potato Chips', 4, 4, 14, FALSE),
('SKU005', 'Detergent', 5, 5, 15, FALSE),
('SKU006', 'Shampoo', 6, 6, 16, FALSE),
('SKU007', 'Notebook', 7, 7, 17, FALSE),
('SKU008', 'Green Peas', 8, 8, 18, FALSE),
('SKU009', 'Bread', 9, 9, 19, FALSE),
('SKU010', 'Puzzle', 10, 10, 20, FALSE),
('SKU011', 'Old Soda', 3, 3, 21, TRUE),
('SKU012', 'Old Biscuit', 4, 4, 22, TRUE);

INSERT INTO stock (sku, warehouse_id, quantity) VALUES
('SKU001', 1, 15),
('SKU002', 2, 30),
('SKU003', 3, 45),
('SKU004', 4, 60),
('SKU005', 5, 75),
('SKU006', 6, 90),
('SKU007', 7, 105),
('SKU008', 8, 120),
('SKU009', 9, 135),
('SKU010', 10, 150),
('SKU011', 1, 0),
('SKU012', 2, 0);

