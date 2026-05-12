-- DAY 3 : HR Attrition & Salary Analysis
-- Query 1:Overall Delivery Performance
USE olist_db;

SELECT
  ROUND(AVG(DATEDIFF(
    order_delivered_customer_date,
    order_purchase_timestamp)), 1)     AS avg_delivery_days,
  ROUND(AVG(DATEDIFF(
    order_estimated_delivery_date,
    order_purchase_timestamp)), 1)     AS avg_promised_days,
  ROUND(AVG(DATEDIFF(
    order_estimated_delivery_date,
    order_delivered_customer_date)), 1) AS avg_days_early_or_late,
  COUNT(CASE WHEN order_delivered_customer_date
    > order_estimated_delivery_date
    THEN 1 END)                        AS late_orders,
  COUNT(CASE WHEN order_delivered_customer_date
    <= order_estimated_delivery_date
    THEN 1 END)                        AS ontime_orders
FROM orders
WHERE order_status = 'delivered'
AND order_delivered_customer_date IS NOT NULL;


-- Query 2: finds worst late sellers!
SELECT
  i.seller_id,
  s.seller_city,
  s.seller_state,
  COUNT(DISTINCT i.order_id)              AS total_orders,
  ROUND(AVG(DATEDIFF(
    o.order_delivered_customer_date,
    o.order_purchase_timestamp)), 1)      AS avg_delivery_days,
  ROUND(AVG(DATEDIFF(
    o.order_estimated_delivery_date,
    o.order_delivered_customer_date)), 1) AS avg_days_vs_promise,
  COUNT(CASE WHEN o.order_delivered_customer_date
    > o.order_estimated_delivery_date
    THEN 1 END)                           AS late_orders
FROM order_items i
JOIN orders  o ON i.order_id  = o.order_id
JOIN sellers s ON i.seller_id = s.seller_id
WHERE o.order_status = 'delivered'
AND o.order_delivered_customer_date IS NOT NULL
GROUP BY i.seller_id, s.seller_city, s.seller_state
HAVING total_orders >= 30
ORDER BY avg_days_vs_promise ASC
LIMIT 10;


-- Query 3: delivery speed vs review score!
USE olist_db;

SELECT
  r.review_score,
  COUNT(*)                           AS total_reviews,
  ROUND(AVG(DATEDIFF(
    o.order_delivered_customer_date,
    o.order_purchase_timestamp)), 1) AS avg_delivery_days
FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
AND o.order_delivered_customer_date IS NOT NULL
GROUP BY r.review_score
ORDER BY r.review_score DESC;


-- Query 4: best sellers!
SELECT
  i.seller_id,
  s.seller_city,
  s.seller_state,
  COUNT(DISTINCT i.order_id)            AS total_orders,
  ROUND(AVG(DATEDIFF(
    o.order_delivered_customer_date,
    o.order_purchase_timestamp)), 1)    AS avg_delivery_days,
  ROUND(AVG(r.review_score), 2)         AS avg_review_score,
  COUNT(CASE WHEN r.review_score = 5
    THEN 1 END)                         AS five_star_reviews
FROM order_items   i
JOIN orders        o ON i.order_id  = o.order_id
JOIN sellers       s ON i.seller_id = s.seller_id
JOIN order_reviews r ON o.order_id  = r.order_id
WHERE o.order_status = 'delivered'
AND o.order_delivered_customer_date IS NOT NULL
GROUP BY i.seller_id, s.seller_city, s.seller_state
HAVING total_orders >= 50
AND avg_review_score >= 4.5
ORDER BY avg_review_score DESC, total_orders DESC
