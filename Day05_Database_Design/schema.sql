-- Day 5 Set 1: Retail Inventory (MySQL 8.4)
DROP DATABASE IF EXISTS retail_inventory;
CREATE DATABASE retail_inventory;
USE retail_inventory;

CREATE TABLE category (
  category_id INT AUTO_INCREMENT PRIMARY KEY,
  category_name VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE supplier (
  supplier_id INT AUTO_INCREMENT PRIMARY KEY,
  supplier_name VARCHAR(100) NOT NULL,
  supplier_phone VARCHAR(15) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE warehouse (
  warehouse_id INT AUTO_INCREMENT PRIMARY KEY,
  warehouse_name VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE product (
  sku VARCHAR(10) PRIMARY KEY,
  product_name VARCHAR(100) NOT NULL,
  category_id INT NOT NULL,
  supplier_id INT NOT NULL,
  reorder_level INT NOT NULL DEFAULT 10 CHECK (reorder_level >= 0),
  is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
  FOREIGN KEY (category_id) REFERENCES category(category_id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  FOREIGN KEY (supplier_id) REFERENCES supplier(supplier_id)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE stock (
  sku VARCHAR(10) NOT NULL,
  warehouse_id INT NOT NULL,
  quantity INT NOT NULL DEFAULT 0 CHECK (quantity >= 0),
  PRIMARY KEY (sku, warehouse_id),
  FOREIGN KEY (sku) REFERENCES product(sku)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  FOREIGN KEY (warehouse_id) REFERENCES warehouse(warehouse_id)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;
