CREATE DATABASE IF NOT EXISTS zomato_data;
USE zomato_data;

CREATE TABLE IF NOT EXISTS zomato_orders (
    order_id INT PRIMARY KEY,
    restaurant_name VARCHAR(150),
    city VARCHAR(100),
    customer_id INT,
    order_date DATE,
    order_time TIME,
    delivery_time_min INT,
    rating DECIMAL(2,1),
    order_amount DECIMAL(10,2),
    payment_method VARCHAR(50),
    cuisine_type VARCHAR(50),
    items_count INT,
    is_repeat_customer TINYINT,
    promo_used TINYINT,
    delivery_type VARCHAR(50)
);
