-- Total Revenue
SELECT 
    ROUND(SUM(payment_value),2) AS total_revenue
FROM payments;


-- Total Orders
SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM orders;


-- Average Order Value
SELECT
    ROUND(SUM(payment_value) / COUNT(DISTINCT order_id),2) AS average_order_value
from payments;


-- Monthly Revenue Trend
SELECT
    strftime('%Y-%m', order_purchase_timestamp) AS month,
    ROUND(SUM(payment_value),2) AS revenue
FROM orders
JOIN payments
    ON orders.order_id = payments.order_id
GROUP BY month
ORDER BY month;


-- Monthly Orders Count
SELECT 
    strftime('%Y-%m', order_purchase_timestamp) AS month,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY month
ORDER BY month;


-- Top 10 Categories by Revenue
SELECT
    product_category_name_english,
    SUM(price) AS total_revenue
FROM order_itmes
JOIN products
    ON order_itmes.product_id = products.product_id
JOIN category_translation
    ON products.product_category_name = category_translation.product_category_name
GROUP BY product_category_name_english
ORDER BY total_revenue
LIMIT 10;


-- Top 10 Sellers by Revenue
SELECT
    seller_id,
    ROUND(SUM(price),2) AS total_revenue
FROM order_itmes
GROUP BY seller_id
ORDER BY SUM(price) DESC
LIMIT 10;


-- Average Delivery Days
SELECT
    ROUND(AVG(julianday(order_delivered_customer_date) - 
        julianday(order_purchase_timestamp)),2) AS average_delivery_days
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;


-- Top Average Seller's Order Price 
SELECT 
    seller_id,
    ROUND(AVG(price),2) AS avg_order_price,
    COUNT(*) AS total_orders
FROM order_itmes
GROUP BY seller_id
HAVING COUNT(*) >= 10
ORDER BY AVG(price) DESC
LIMIT 10;


-- Average Review Score
SELECT
    ROUND(AVG(review_score),2) AS avg_review_score
FROM reviews;


-- Review Score Count
SELECT
    review_score,
    COUNT(review_id) AS total_reviews
FROM reviews
GROUP BY review_score;


-- Average Delivery Time by Review Score
SELECT
    review_score,
    ROUND(AVG(julianday(order_delivered_customer_date) -
        julianday(order_purchase_timestamp)),2) AS avg_delivery_day
FROM reviews
JOIN orders
ON reviews.order_id = orders.order_id
GROUP BY review_score
ORDER BY review_score;


-- Late Delivery Rate
WITH t1 AS (
    SELECT
        order_id,
        (julianday(order_delivered_customer_date) -
            julianday(order_estimated_delivery_date)) AS long_delivery,
        CASE
            WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 1
            ELSE 0
        END AS is_late
    FROM orders
    WHERE order_delivered_customer_date IS NOT NULL
)
SELECT 
    ROUND(SUM(is_late) * 100.0 / COUNT(*),2) AS pct_late_delivery
FROM t1;


-- Top 10 States by Orders
SELECT
    customer_city,
    COUNT(order_id) AS total_orders
FROM customers
JOIN orders
    ON customers.customer_id = orders.customer_id
GROUP BY customer_city
ORDER BY total_orders DESC
LIMIT 10;


-- Top 10 States by Revenue
SELECT
    customer_state,
    ROUND(SUM(price),2) AS total_revenue
FROM customers
JOIN orders
    ON customers.customer_id = orders.customer_id
JOIN order_itmes
    ON orders.order_id = order_itmes.order_id
GROUP BY customer_state
ORDER BY total_revenue DESC
LIMIT 10;