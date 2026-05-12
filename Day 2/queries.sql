-- DAY 2 — Customer Segmentation (RFM Analysis)
-- Query 1: Customer Order Summary
USE olist_db;

SELECT
  c.customer_unique_id,
  COUNT(DISTINCT o.order_id)          AS total_orders,
  ROUND(SUM(p.payment_value), 2)      AS total_spent,
  ROUND(AVG(p.payment_value), 2)      AS avg_order_value,
  MIN(o.order_purchase_timestamp)     AS first_order,
  MAX(o.order_purchase_timestamp)     AS last_order
FROM customers c
JOIN orders         o ON c.customer_id   = o.customer_id
JOIN order_payments p ON o.order_id      = p.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_unique_id
ORDER BY total_spent DESC
LIMIT 20;


-- Query 2: Customer Segmentation with CASE WHEN
SELECT
  customer_unique_id,
  total_orders,
  total_spent,
  CASE
    WHEN total_orders >= 3
     AND total_spent  >= 500  THEN 'High Value'
    WHEN total_orders >= 2
     OR  total_spent  >= 200  THEN 'Mid Value'
    ELSE                           'Low Value'
  END AS customer_segment
FROM (
  SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id)      AS total_orders,
    ROUND(SUM(p.payment_value), 2)  AS total_spent
  FROM customers c
  JOIN orders         o ON c.customer_id = o.customer_id
  JOIN order_payments p ON o.order_id    = p.order_id
  WHERE o.order_status = 'delivered'
  GROUP BY c.customer_unique_id
) AS customer_summary
ORDER BY total_spent DESC
LIMIT 20;


-- Query 3: Segment Summary (the LinkedIn post numbers)
SELECT
  customer_segment,
  COUNT(*)                            AS total_customers,
  ROUND(AVG(total_spent), 2)          AS avg_lifetime_value,
  ROUND(SUM(total_spent), 2)          AS segment_revenue,
  ROUND(AVG(total_orders), 1)         AS avg_orders_per_customer,
  ROUND(COUNT(*) * 100.0 /
    (SELECT COUNT(DISTINCT customer_unique_id)
     FROM customers), 1)              AS pct_of_customers
FROM (
  SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id)      AS total_orders,
    ROUND(SUM(p.payment_value), 2)  AS total_spent,
    CASE
      WHEN COUNT(DISTINCT o.order_id) >= 3
       AND SUM(p.payment_value) >= 500  THEN 'High Value'
      WHEN COUNT(DISTINCT o.order_id) >= 2
       OR  SUM(p.payment_value) >= 200  THEN 'Mid Value'
      ELSE                               'Low Value'
    END AS customer_segment
  FROM customers c
  JOIN orders         o ON c.customer_id = o.customer_id
  JOIN order_payments p ON o.order_id    = p.order_id
  WHERE o.order_status = 'delivered'
  GROUP BY c.customer_unique_id
) AS segmented
GROUP BY customer_segment
ORDER BY avg_lifetime_value DESC;


-- Query 4: One time vs Repeat customers
USE olist_db;

SELECT
  CASE
    WHEN total_orders = 1  THEN 'One-time buyer'
    WHEN total_orders = 2  THEN 'Returning buyer'
    WHEN total_orders >= 3 THEN 'Loyal buyer'
  END                               AS buyer_type,
  COUNT(*)                          AS total_customers,
  ROUND(AVG(total_spent), 2)        AS avg_spent,
  ROUND(COUNT(*) * 100.0 /
    (SELECT COUNT(DISTINCT customer_unique_id)
     FROM customers), 1)            AS pct_of_customers
FROM (
  SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id)      AS total_orders,
    ROUND(SUM(p.payment_value), 2)  AS total_spent
  FROM customers c
  JOIN orders         o ON c.customer_id = o.customer_id
  JOIN order_payments p ON o.order_id    = p.order_id
  WHERE o.order_status = 'delivered'
  GROUP BY c.customer_unique_id
) AS base
GROUP BY buyer_type
ORDER BY avg_spent DESC;



