-- Example data cleaning steps for zomato_orders
USE zomato_data;

-- Remove exact duplicate rows (if any)
DELETE t1 FROM zomato_orders t1
INNER JOIN zomato_orders t2 
WHERE
    t1.order_id > t2.order_id
    AND t1.order_id = t2.order_id;

-- Standardize payment_method values
UPDATE zomato_orders SET payment_method = 'UPI' WHERE LOWER(payment_method) LIKE '%upi%';
UPDATE zomato_orders SET payment_method = 'Credit Card' WHERE LOWER(payment_method) LIKE '%credit%';
UPDATE zomato_orders SET payment_method = 'Debit Card' WHERE LOWER(payment_method) LIKE '%debit%';
UPDATE zomato_orders SET payment_method = 'Wallet' WHERE LOWER(payment_method) LIKE '%wallet%';

-- Fill missing ratings with -1 to mark unrated orders
UPDATE zomato_orders SET rating = -1 WHERE rating IS NULL;

-- Remove unreasonable delivery times (> 300 mins)
DELETE FROM zomato_orders WHERE delivery_time_min > 300;
