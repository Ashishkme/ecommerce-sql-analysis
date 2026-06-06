-- ============================================================
-- E-COMMERCE DATA ANALYSIS (Brazilian Olist Dataset)
-- Author: Ashish Kumar
-- Dataset: 550,000+ rows across 8 tables
-- Tools: PostgreSQL, pgAdmin
-- ============================================================

-- ============================================================
-- DATABASE SETUP
-- ============================================================

CREATE TABLE customers (
    customer_id VARCHAR(100),
    customer_unique_id VARCHAR(100),
    customer_zip_code_prefix VARCHAR(100),
    customer_city VARCHAR(100),
    customer_state VARCHAR(100)
);

CREATE TABLE orders (
    order_id VARCHAR(100),
    customer_id VARCHAR(100),
    order_status VARCHAR(100),
    order_purchase_timestamp VARCHAR(100),
    order_approved_at VARCHAR(100),
    order_delivered_carrier_date VARCHAR(100),
    order_delivered_customer_date VARCHAR(100),
    order_estimated_delivery_date VARCHAR(100)
);

CREATE TABLE order_items (
    order_id VARCHAR(100),
    order_item_id VARCHAR(100),
    product_id VARCHAR(100),
    seller_id VARCHAR(100),
    shipping_limit_date VARCHAR(100),
    price VARCHAR(100),
    freight_value VARCHAR(100)
);

CREATE TABLE products (
    product_id VARCHAR(100),
    product_category_name VARCHAR(100),
    product_name_length VARCHAR(100),
    product_description_length VARCHAR(100),
    product_photos_qty VARCHAR(100),
    product_weight_g VARCHAR(100),
    product_length_cm VARCHAR(100),
    product_height_cm VARCHAR(100),
    product_width_cm VARCHAR(100)
);

CREATE TABLE sellers (
    seller_id VARCHAR(100),
    seller_zip_code_prefix VARCHAR(100),
    seller_city VARCHAR(100),
    seller_state VARCHAR(100)
);

CREATE TABLE payments (
    order_id VARCHAR(100),
    payment_sequential VARCHAR(100),
    payment_type VARCHAR(100),
    payment_installments VARCHAR(100),
    payment_value VARCHAR(100)
);

CREATE TABLE reviews (
    review_id VARCHAR(100),
    order_id VARCHAR(100),
    review_score VARCHAR(100),
    review_comment_title VARCHAR(200),
    review_comment_message VARCHAR(500),
    review_creation_date VARCHAR(100),
    review_answer_timestamp VARCHAR(100)
);

CREATE TABLE category_translation (
    product_category_name VARCHAR(100),
    product_category_name_english VARCHAR(100)
);


-- ============================================================
-- QUERY 1: Total Revenue Overview
-- Business Question: What is the overall business performance?
-- Result: R$13.5M revenue across 112,650 orders
-- ============================================================
SELECT 
    ROUND(SUM(price::DECIMAL), 2) AS total_revenue,
    ROUND(AVG(price::DECIMAL), 2) AS average_order_value,
    COUNT(*) AS total_orders
FROM order_items
WHERE price != 'price';


-- ============================================================
-- QUERY 2: Top 10 Product Categories by Revenue
-- Business Question: Which categories drive the most revenue?
-- Result: Health & Beauty leads with R$1.25M
-- ============================================================
SELECT 
    ct.product_category_name_english AS category,
    ROUND(SUM(oi.price::DECIMAL), 2) AS revenue,
    COUNT(*) AS items_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN category_translation ct ON p.product_category_name = ct.product_category_name
WHERE oi.price != 'price'
GROUP BY ct.product_category_name_english
ORDER BY revenue DESC
LIMIT 10;


-- ============================================================
-- QUERY 3: Monthly Revenue Trend
-- Business Question: How has revenue grown over time?
-- Result: Business grew from R$267 to R$1M+ monthly
-- ============================================================
SELECT 
    DATE_TRUNC('month', order_purchase_timestamp::TIMESTAMP) AS month,
    ROUND(SUM(oi.price::DECIMAL), 2) AS monthly_revenue,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_purchase_timestamp != 'order_purchase_timestamp'
AND oi.price != 'price'
GROUP BY DATE_TRUNC('month', order_purchase_timestamp::TIMESTAMP)
ORDER BY month ASC;


-- ============================================================
-- QUERY 4: Top 10 Customers by Spending
-- Business Question: Who are our most valuable customers?
-- Result: VIP customers identified for targeted marketing
-- ============================================================
SELECT 
    c.customer_unique_id,
    c.customer_city,
    c.customer_state,
    ROUND(SUM(oi.price::DECIMAL), 2) AS total_spent,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE oi.price != 'price'
AND c.customer_unique_id != 'customer_unique_id'
GROUP BY c.customer_unique_id, c.customer_city, c.customer_state
ORDER BY total_spent DESC
LIMIT 10;


-- ============================================================
-- QUERY 5: Delivery Performance Analysis
-- Business Question: How reliable is our delivery service?
-- Result: 91.89% on-time delivery rate across 96,470 orders
-- ============================================================
SELECT 
    COUNT(*) AS total_orders,
    SUM(CASE WHEN order_delivered_customer_date::TIMESTAMP <= order_estimated_delivery_date::TIMESTAMP 
        THEN 1 ELSE 0 END) AS on_time,
    SUM(CASE WHEN order_delivered_customer_date::TIMESTAMP > order_estimated_delivery_date::TIMESTAMP 
        THEN 1 ELSE 0 END) AS late,
    ROUND(100.0 * SUM(CASE WHEN order_delivered_customer_date::TIMESTAMP <= order_estimated_delivery_date::TIMESTAMP 
        THEN 1 ELSE 0 END) / COUNT(*), 2) AS on_time_percentage
FROM orders
WHERE order_status = 'delivered'
AND order_delivered_customer_date != 'order_delivered_customer_date'
AND order_estimated_delivery_date != 'order_estimated_delivery_date';


-- ============================================================
-- QUERY 6: Customer Review Score by Category
-- Business Question: Which categories have happiest customers?
-- Result: CDs/DVDs and children's fashion top rated at 4.6+
-- ============================================================
SELECT 
    ct.product_category_name_english AS category,
    ROUND(AVG(r.review_score::DECIMAL), 2) AS avg_rating,
    COUNT(r.review_id) AS total_reviews
FROM reviews r
JOIN orders o ON r.order_id = o.order_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
JOIN category_translation ct ON p.product_category_name = ct.product_category_name
WHERE r.review_score != 'review_score'
GROUP BY ct.product_category_name_english
ORDER BY avg_rating DESC
LIMIT 10;


-- ============================================================
-- QUERY 7: Top 10 Sellers by Revenue
-- Business Question: Who are our highest performing sellers?
-- Result: Top sellers concentrated in São Paulo state
-- ============================================================
SELECT 
    s.seller_id,
    s.seller_city,
    s.seller_state,
    ROUND(SUM(oi.price::DECIMAL), 2) AS total_revenue,
    COUNT(DISTINCT oi.order_id) AS total_orders
FROM sellers s
JOIN order_items oi ON s.seller_id = oi.seller_id
WHERE oi.price != 'price'
AND s.seller_id != 'seller_id'
GROUP BY s.seller_id, s.seller_city, s.seller_state
ORDER BY total_revenue DESC
LIMIT 10;


-- ============================================================
-- QUERY 8: Payment Method Analysis
-- Business Question: How do customers prefer to pay?
-- Result: Credit card dominates at 74% of all transactions
-- ============================================================
SELECT 
    payment_type,
    COUNT(*) AS total_transactions,
    ROUND(SUM(payment_value::DECIMAL), 2) AS total_value,
    ROUND(AVG(payment_value::DECIMAL), 2) AS avg_transaction_value
FROM payments
WHERE payment_type != 'payment_type'
GROUP BY payment_type
ORDER BY total_transactions DESC;


-- ============================================================
-- QUERY 9: Customer Distribution by State
-- Business Question: Where are our customers located?
-- Result: São Paulo has 42% of all customers
-- ============================================================
SELECT 
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS total_customers,
    ROUND(100.0 * COUNT(DISTINCT customer_unique_id) / 
        (SELECT COUNT(DISTINCT customer_unique_id) FROM customers 
         WHERE customer_unique_id != 'customer_unique_id'), 2) AS percentage
FROM customers
WHERE customer_unique_id != 'customer_unique_id'
GROUP BY customer_state
ORDER BY total_customers DESC
LIMIT 10;


-- ============================================================
-- QUERY 10: Customer Retention Analysis
-- Business Question: How many customers return for repeat purchases?
-- Result: 96.88% are one-time buyers — retention strategy needed!
-- ============================================================
SELECT 
    CASE 
        WHEN order_count = 1 THEN 'One-time Customer'
        WHEN order_count = 2 THEN 'Returning Customer'
        ELSE 'Loyal Customer (3+ orders)'
    END AS customer_type,
    COUNT(*) AS total_customers,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM (
    SELECT 
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS order_count
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    WHERE c.customer_unique_id != 'customer_unique_id'
    GROUP BY c.customer_unique_id
) AS customer_orders
GROUP BY customer_type
ORDER BY total_customers DESC;
