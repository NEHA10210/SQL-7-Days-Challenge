-- Query 1: Business Summary
USE olist_db;

SELECT
  COUNT(DISTINCT o.order_id)     AS total_orders,
  COUNT(DISTINCT o.customer_id)  AS unique_customers,
  COUNT(DISTINCT i.seller_id)    AS unique_sellers,
  ROUND(SUM(p.payment_value), 2) AS total_revenue,
  ROUND(AVG(p.payment_value), 2) AS avg_order_value
FROM orders o
JOIN order_items    i ON o.order_id = i.order_id
JOIN order_payments p ON o.order_id = p.order_id
WHERE o.order_status = 'delivered';

-- Query 2: Monthly Revenue Trend
SELECT
  DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS month,
  COUNT(DISTINCT o.order_id)                        AS total_orders,
  ROUND(SUM(p.payment_value), 2)                    AS monthly_revenue
FROM orders o
JOIN order_payments p ON o.order_id = p.order_id
WHERE o.order_status = 'delivered'
GROUP BY month
ORDER BY month;


-- Query 3: Payment Type Breakdown
SELECT
  payment_type,
  COUNT(*)                                          AS total_transactions,
  ROUND(SUM(payment_value), 2)                      AS total_revenue,
  ROUND(AVG(payment_installments), 1)               AS avg_installments,
  ROUND(COUNT(*) * 100.0 /
    (SELECT COUNT(*) FROM order_payments), 1)       AS usage_pct
FROM order_payments
GROUP BY payment_type
ORDER BY total_revenue DESC;


-- Query 4: Top 10 States by Orders
SELECT
  c.customer_state,
  COUNT(o.order_id) AS total_orders
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY total_orders DESC
LIMIT 10;


-- Query 5: Order Status Breakdown
SELECT
  order_status,
  COUNT(*)                                          AS order_count,
  ROUND(COUNT(*) * 100.0 /
    (SELECT COUNT(*) FROM orders), 1)               AS percentage
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;
