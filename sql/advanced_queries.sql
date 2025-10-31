-- Advanced Zomato analysis queries

USE zomato_data;

-- 1. Monthly Revenue and Average Order Value (AOV)
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       COUNT(order_id) AS orders,
       ROUND(SUM(order_amount),2) AS revenue,
       ROUND(AVG(order_amount),2) AS aov
FROM zomato_orders
GROUP BY month
ORDER BY month;

-- 2. Top 10 Restaurants by Revenue and Average Rating
SELECT restaurant_name,
       COUNT(order_id) AS orders,
       ROUND(SUM(order_amount),2) AS revenue,
       ROUND(AVG(rating),2) AS avg_rating
FROM zomato_orders
GROUP BY restaurant_name
ORDER BY revenue DESC
LIMIT 10;

-- 3. Peak Order Hours
SELECT HOUR(order_time) AS hour_of_day,
       COUNT(*) AS orders
FROM zomato_orders
GROUP BY hour_of_day
ORDER BY orders DESC
LIMIT 10;

-- 4. Delivery Time vs Rating (bucketed)
SELECT
  CASE
    WHEN delivery_time_min <= 20 THEN '0-20'
    WHEN delivery_time_min <= 30 THEN '21-30'
    WHEN delivery_time_min <= 45 THEN '31-45'
    WHEN delivery_time_min <= 60 THEN '46-60'
    ELSE '60+'
  END AS delivery_bucket,
  ROUND(AVG(rating),2) AS avg_rating,
  COUNT(*) AS orders
FROM zomato_orders
GROUP BY delivery_bucket
ORDER BY FIELD(delivery_bucket, '0-20','21-30','31-45','46-60','60+');

-- 5. RFM-like: Recency (last order), Frequency (orders/customer), Monetary (sum)
-- Note: recency requires a reference date. Replace '2025-10-31' with current date in production
SELECT customer_id,
       MAX(order_date) AS last_order,
       DATEDIFF('2025-10-31', MAX(order_date)) AS recency_days,
       COUNT(order_id) AS frequency,
       ROUND(SUM(order_amount),2) AS monetary
FROM zomato_orders
GROUP BY customer_id
ORDER BY monetary DESC
LIMIT 20;

-- 6. Repeat customers revenue share
SELECT is_repeat_customer, COUNT(*) AS orders, ROUND(SUM(order_amount),2) AS revenue,
       ROUND(100*SUM(order_amount)/ (SELECT SUM(order_amount) FROM zomato_orders),2) AS revenue_pct
FROM zomato_orders
GROUP BY is_repeat_customer;

-- 7. Cuisine popularity by city
SELECT city, cuisine_type, COUNT(*) AS orders
FROM zomato_orders
GROUP BY city, cuisine_type
ORDER BY city, orders DESC;
