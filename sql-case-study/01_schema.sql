-- ============================================================
-- FILE: 01_schema.sql
-- Project: SQL Data Analysis Case Study
-- Author: Bhavesh Raut
--
-- Creates 5 tables: customers, categories, products,
-- orders, order_items
--
-- Running on SQLite - no server setup needed.
-- Open in DB Browser for SQLite or run via Python.
--
-- Schema is simple but realistic. I kept it to 5 tables
-- because that's enough to write meaningful JOIN queries
-- without overcomplicating things.
-- ============================================================


-- Clean slate - drop tables if they already exist
-- (order matters because of foreign keys)
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;


-- ----------------------------------------------------------------
-- TABLE 1: customers
-- ----------------------------------------------------------------
CREATE TABLE customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    region VARCHAR(20),      -- North / South / East / West
    segment VARCHAR(20)      -- Consumer / Corporate / Home Office
);


-- ----------------------------------------------------------------
-- TABLE 2: categories
-- Keeping this separate from products so I can GROUP BY
-- category without always joining - also better data quality
-- ----------------------------------------------------------------
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL, 
    sub_category VARCHAR(50) NOT NULL
);


-- ----------------------------------------------------------------
-- TABLE 3: products
-- unit_price = what customer pays (list price)
-- cost_price = what it costs the company (for profit calc)
-- ----------------------------------------------------------------
CREATE TABLE products (
    product_id VARCHAR(50) PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INT, unit_price int,  cost_price int,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);


-- ----------------------------------------------------------------
-- TABLE 4: orders
-- Header-level order info. Line items go in order_items.
-- ----------------------------------------------------------------
CREATE TABLE orders (
    order_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    order_status varchar(50),
    
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);



-- ----------------------------------------------------------------
-- TABLE 5: order_items
-- One row per product per order.
-- discount is 0.0 to 0.5 (fraction, not percentage)
-- Revenue formula:  quantity * unit_price * (1 - discount)
-- Profit formula:   revenue - (quantity * cost_price)
-- ----------------------------------------------------------------
CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id VARCHAR(50),
    product_id VARCHAR(50),
    quantity int,
    sales DECIMAL(10,2),
    unit_price INT,
    discount DECIMAL(4,2),
    profit DECIMAL(10,2),
    
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);