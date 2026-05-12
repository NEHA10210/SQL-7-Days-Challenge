-- Day 6 — Anomaly Detection & Supply Chain Delays
-- Query 1: Late Delivery Detection
USE olist_db;

SELECT
  o.order_id,
  o.order_purchase_timestamp,
  o.order_estimated_delivery_date,
  o.order_delivered_customer_date,
  DATEDIFF(o.order_estimated_delivery_date,
           o.order_delivered_customer_date)  AS days_late,
  c.customer_state,
  i.seller_id,
  s.seller_city,
  r.review_score
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items i ON o.order_id = i.order_id
JOIN sellers s ON i.seller_id = s.seller_id
LEFT JOIN order_reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
AND DATEDIFF(o.order_estimated_delivery_date,
             o.order_delivered_customer_date) > 0
ORDER BY days_late DESC
LIMIT 20;


-- Query 2: Seller Quality Drop Detection
WITH seller_monthly AS (
  SELECT
    i.seller_id,
    s.seller_city,
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS month,
    COUNT(DISTINCT o.order_id)                        AS orders_that_month,
    ROUND(AVG(r.review_score), 2)                     AS avg_rating_month,
    COUNT(CASE WHEN r.review_score <= 2 THEN 1 END)  AS poor_reviews
  FROM order_items i
  JOIN orders o ON i.order_id = o.order_id
  JOIN sellers s ON i.seller_id = s.seller_id
  JOIN order_reviews r ON o.order_id = r.order_id
  WHERE o.order_status = 'delivered'
  GROUP BY i.seller_id, s.seller_city, month
  HAVING orders_that_month >= 5
)
SELECT
  seller_id,
  seller_city,
  month,
  orders_that_month,
  avg_rating_month,
  poor_reviews,
  LAG(avg_rating_month) OVER
    (PARTITION BY seller_id
     ORDER BY month)                  AS prev_month_rating,
  ROUND(avg_rating_month - LAG(avg_rating_month) OVER
    (PARTITION BY seller_id
     ORDER BY month), 2)              AS rating_change,
  CASE
    WHEN (LAG(avg_rating_month) OVER
      (PARTITION BY seller_id
       ORDER BY month) - avg_rating_month) >= 0.5
      THEN 'ALERT: Major Quality Drop'
    WHEN (LAG(avg_rating_month) OVER
      (PARTITION BY seller_id
       ORDER BY month) - avg_rating_month) >= 0.2
      THEN 'Warning: Quality declining'
    ELSE 'Normal'
  END                                 AS quality_alert
FROM seller_monthly
ORDER BY rating_change, month DESC
LIMIT 30;


-- Query 3: Revenue Spike Detection (Z-Score)
USE olist_db;

WITH daily_revenue AS (
  SELECT
    DATE(o.order_purchase_timestamp)        AS order_date,
    ROUND(SUM(p.payment_value), 2)          AS daily_revenue,
    COUNT(DISTINCT o.order_id)              AS daily_orders
  FROM orders o
  JOIN order_payments p ON o.order_id = p.order_id
  WHERE o.order_status = 'delivered'
  GROUP BY order_date
),
revenue_stats AS (
  SELECT
    order_date,
    daily_revenue,
    daily_orders,
    ROUND(AVG(daily_revenue) OVER(), 2)     AS avg_revenue,
    ROUND(STDDEV(daily_revenue) OVER(), 2)  AS stddev_revenue,
    ROUND((daily_revenue - AVG(daily_revenue) OVER()) /
          STDDEV(daily_revenue) OVER(), 2)  AS z_score
  FROM daily_revenue
)
SELECT
  order_date,
  daily_revenue,
  daily_orders,
  avg_revenue,
  stddev_revenue,
  z_score,
  CASE
    WHEN z_score > 2 THEN 'SPIKE: Unusually High'
    WHEN z_score < -2 THEN 'DIP: Unusually Low'
    WHEN z_score BETWEEN 1 AND 2 THEN 'Above normal'
    WHEN z_score BETWEEN -2 AND -1 THEN 'Below normal'
    ELSE 'Normal'
  END AS anomaly_type
FROM revenue_stats
ORDER BY ABS(z_score) DESC
LIMIT 20;



-- Query 4: Regional Delivery Anomalies
USE olist_db;

WITH regional_delivery AS (
  SELECT
    c.customer_state,
    ROUND(AVG(DATEDIFF(
      o.order_delivered_customer_date,
      o.order_purchase_timestamp)), 1)    AS avg_delivery_days,
    ROUND(STDDEV(DATEDIFF(
      o.order_delivered_customer_date,
      o.order_purchase_timestamp)), 1)    AS stddev_days,
    COUNT(DISTINCT o.order_id)            AS total_orders,
    COUNT(CASE WHEN DATEDIFF(
      o.order_estimated_delivery_date,
      o.order_delivered_customer_date) > 0
      THEN 1 END)                         AS late_orders
  FROM orders o
  JOIN customers c ON o.customer_id = c.customer_id
  WHERE o.order_status = 'delivered'
  GROUP BY c.customer_state
  HAVING total_orders >= 50
)
SELECT
  customer_state,
  avg_delivery_days,
  stddev_days,
  total_orders,
  late_orders,
  ROUND(late_orders * 100.0 / total_orders, 1) AS late_order_pct,
  CASE
    WHEN (late_orders * 100.0 / total_orders) >= 15
      THEN 'CRITICAL: High late rate'
    WHEN (late_orders * 100.0 / total_orders) >= 10
      THEN 'WARNING: Elevated late rate'
    WHEN stddev_days >= 5
      THEN 'ALERT: Inconsistent delivery'
    ELSE 'Normal'
  END AS regional_alert
FROM regional_delivery
ORDER BY late_order_pct DESC;


-- Query 5: Product Category Anomalies
WITH category_reviews AS (
  SELECT
    COALESCE(t.product_category_name_english,
             p.product_category_name)        AS category,
    COUNT(DISTINCT o.order_id)              AS total_orders,
    COUNT(DISTINCT CASE WHEN r.review_score <= 2
      THEN o.order_id END)                 AS poor_review_orders,
    COUNT(DISTINCT CASE WHEN r.review_score >= 4
      THEN o.order_id END)                 AS good_review_orders,
    ROUND(AVG(r.review_score), 2)          AS avg_rating
  FROM order_items i
  JOIN orders o ON i.order_id = o.order_id
  JOIN products p ON i.product_id = p.product_id
  LEFT JOIN category_translation t
    ON p.product_category_name = t.product_category_name
  LEFT JOIN order_reviews r ON o.order_id = r.order_id
  WHERE o.order_status = 'delivered'
  GROUP BY category
  HAVING total_orders >= 50
)
SELECT
  category,
  total_orders,
  poor_review_orders,
  good_review_orders,
  ROUND(poor_review_orders * 100.0 / total_orders, 1) AS poor_review_pct,
  avg_rating
FROM category_reviews
ORDER BY poor_review_pct DESC
LIMIT 20;
