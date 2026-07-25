CREATE DATABASE IF NOT EXISTS sales_analytics;
USE sales_analytics;

CREATE TABLE IF NOT EXISTS sales (
    row_id INT,
    order_id INT,
    order_date DATE,
    order_priority VARCHAR(20),
    order_quantity INT,
    sales DECIMAL(12,2),
    discount DECIMAL(5,4),
    ship_mode VARCHAR(30),
    profit DECIMAL(12,2),
    unit_price DECIMAL(10,2),
    shipping_cost DECIMAL(10,2),
    customer_name VARCHAR(100),
    province VARCHAR(50),
    region VARCHAR(50),
    customer_segment VARCHAR(30),
    product_category VARCHAR(50),
    product_sub_category VARCHAR(50),
    product_name VARCHAR(150),
    product_container VARCHAR(30),
    product_base_margin DECIMAL(5,2),
    ship_date DATE,
    days_to_ship INT
);
