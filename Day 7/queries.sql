-- Day 7 — Fraud Pattern Detection & Risk Scoring
-- Query 1: High-Risk Payment Patterns
USE olist_db;

WITH payment_analysis AS (
  SELECT
    p.order_id,
    c.customer_unique_id,
    c.customer_city,
    c.customer_state,
    o.order_purchase_timestamp,
    p.payment_type,
    p.payment_value,
    p.payment_installments,
    ROUND(AVG(p.payment_value) OVER
      (PARTITION BY p.payment_type), 2)   AS avg_payment_by_type,
    ROUND((p.payment_value - AVG(p.payment_value) OVER
      (PARTITION BY p.payment_type)) /
      STDDEV(p.payment_value) OVER
      (PARTITION BY p.payment_type), 2)   AS payment_z_score,
    COUNT(*) OVER
      (PARTITION BY c.customer_unique_id
       ORDER BY o.order_purchase_timestamp
       RANGE BETWEEN INTERVAL 1 DAY PRECEDING
       AND CURRENT ROW)                    AS orders_last_24h
  FROM order_payments p
  JOIN orders o ON p.order_id = o.order_id
  JOIN customers c ON o.customer_id = c.customer_id
  WHERE o.order_status = 'delivered'
)
SELECT
  order_id,
  customer_unique_id,
  customer_city,
  payment_type,
  payment_value,
  payment_installments,
  payment_z_score,
  orders_last_24h,
  CASE
    WHEN payment_z_score > 3
      THEN 'HIGH: Unusual amount for type'
    WHEN payment_installments >= 12 AND payment_value > 5000
      THEN 'HIGH: Risky installment combo'
    WHEN orders_last_24h >= 5
      THEN 'HIGH: Velocity spike'
    WHEN payment_z_score BETWEEN 2 AND 3
      THEN 'MEDIUM: Above normal amount'
    ELSE 'LOW'
  END AS fraud_risk_payment
FROM payment_analysis
WHERE payment_z_score > 2
   OR orders_last_24h >= 5
   OR (payment_installments >= 12 AND payment_value > 5000)
ORDER BY payment_z_score DESC
LIMIT 30;



-- Query 2: Seller Fraud Indicators (Sudden Changes)
WITH seller_daily AS (
  SELECT
    i.seller_id,
    DATE(o.order_purchase_timestamp)      AS order_date,
    COUNT(DISTINCT o.order_id)            AS orders_that_day,
    COUNT(DISTINCT CASE WHEN o.order_status = 'cancelled'
      THEN o.order_id END)                AS cancelled_that_day,
    ROUND(AVG(r.review_score), 2)         AS avg_rating_that_day
  FROM order_items i
  JOIN orders o ON i.order_id = o.order_id
  JOIN sellers s ON i.seller_id = s.seller_id
  LEFT JOIN order_reviews r ON o.order_id = r.order_id
  GROUP BY i.seller_id, order_date
  HAVING orders_that_day >= 5
),
seller_daily_with_lag AS (
  SELECT
    seller_id,
    order_date,
    orders_that_day,
    cancelled_that_day,
    avg_rating_that_day,
    LAG(orders_that_day) OVER
      (PARTITION BY seller_id
       ORDER BY order_date)                AS prev_day_orders,
    LAG(avg_rating_that_day) OVER
      (PARTITION BY seller_id
       ORDER BY order_date)                AS prev_day_rating,
    ROUND(((orders_that_day - LAG(orders_that_day) OVER
      (PARTITION BY seller_id ORDER BY order_date)) * 100.0 /
      LAG(orders_that_day) OVER
      (PARTITION BY seller_id ORDER BY order_date)), 1)
                                           AS order_spike_pct,
    ROUND((avg_rating_that_day - LAG(avg_rating_that_day) OVER
      (PARTITION BY seller_id ORDER BY order_date)), 2)
                                           AS rating_drop
  FROM seller_daily
)
SELECT
  seller_id,
  order_date,
  orders_that_day,
  cancelled_that_day,
  ROUND(cancelled_that_day * 100.0 / orders_that_day, 1)
                                           AS cancel_rate_pct,
  avg_rating_that_day,
  prev_day_orders,
  order_spike_pct,
  rating_drop,
  CASE
    WHEN cancelled_that_day * 100.0 / orders_that_day >= 30
      THEN 'CRITICAL: High cancellation'
    WHEN order_spike_pct >= 200 THEN 'HIGH: 3x+ order surge'
    WHEN rating_drop <= -1.0 THEN 'HIGH: Sudden rating collapse'
    WHEN cancelled_that_day * 100.0 / orders_that_day >= 15
      THEN 'MEDIUM: Elevated cancellations'
    WHEN order_spike_pct >= 100 THEN 'MEDIUM: 2x order increase'
    ELSE 'LOW'
  END AS seller_fraud_risk
FROM seller_daily_with_lag
WHERE cancelled_that_day * 100.0 / orders_that_day >= 15
   OR ABS(order_spike_pct) >= 100
   OR ABS(rating_drop) >= 0.5
ORDER BY cancel_rate_pct DESC
LIMIT 30;



-- Query 3:  Buyer Fraud Pattern (Repeat Returns)
USE olist_db;

WITH customer_stats AS (
  SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_customer_orders,
    COUNT(DISTINCT CASE WHEN o.order_status IN ('cancelled', 'unavailable')
      THEN o.order_id END) AS cancelled_orders
  FROM customers c
  JOIN orders o ON c.customer_id = o.customer_id
  GROUP BY c.customer_unique_id
)
SELECT
  c.customer_unique_id,
  c.customer_city,
  c.customer_state,
  o.order_id,
  o.order_purchase_timestamp,
  o.order_status,
  r.review_score,
  cs.total_customer_orders,
  cs.cancelled_orders,
  ROUND(cs.cancelled_orders * 100.0 / cs.total_customer_orders, 1) AS cancel_rate_customer,
  CASE
    WHEN cs.cancelled_orders * 100.0 / cs.total_customer_orders >= 50
      THEN 'CRITICAL: Serial canceller'
    WHEN cs.cancelled_orders >= 10
      THEN 'HIGH: Multiple cancellations'
    WHEN r.review_score = 1
      THEN 'HIGH: Repeated 1-star pattern'
    WHEN cs.cancelled_orders * 100.0 / cs.total_customer_orders >= 25
      THEN 'MEDIUM: Frequent canceller'
    WHEN cs.cancelled_orders >= 5
      THEN 'MEDIUM: Several cancellations'
    ELSE 'LOW'
  END AS buyer_fraud_risk
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_reviews r ON o.order_id = r.order_id
JOIN customer_stats cs ON c.customer_unique_id = cs.customer_unique_id
WHERE cs.cancelled_orders >= 3
   OR cs.cancelled_orders * 100.0 / cs.total_customer_orders >= 25
ORDER BY cancel_rate_customer DESC
LIMIT 30;


-- Query 4: Geographic Anomalies (Impossible Locations)
USE olist_db;

WITH velocity_check AS (
  SELECT
    o.order_id,
    c.customer_city,
    c.customer_state,
    s.seller_city,
    s.seller_state,
    CASE
      WHEN c.customer_state = s.seller_state THEN 'Same State'
      ELSE 'Different State'
    END AS location_match,
    COUNT(*) OVER
      (PARTITION BY c.customer_unique_id
       ORDER BY o.order_purchase_timestamp
       RANGE BETWEEN INTERVAL 1 DAY PRECEDING
       AND CURRENT ROW)                    AS orders_same_day
  FROM orders o
  JOIN customers c ON o.customer_id = c.customer_id
  JOIN order_items i ON o.order_id = i.order_id
  JOIN sellers s ON i.seller_id = s.seller_id
  WHERE o.order_status = 'delivered'
)
SELECT
  order_id,
  customer_city,
  customer_state,
  seller_city,
  seller_state,
  location_match,
  orders_same_day,
  CASE
    WHEN orders_same_day >= 10
      THEN 'CRITICAL: Buying frenzy detected'
    WHEN orders_same_day >= 5
      THEN 'MEDIUM: Rapid purchase pattern'
    ELSE 'LOW'
  END AS geographic_fraud_risk
FROM velocity_check
WHERE orders_same_day >= 5
ORDER BY orders_same_day DESC
LIMIT 30;


-- Query 5: Composite Fraud Score (Final Detection)
WITH fraud_signals AS (
  SELECT
    o.order_id,
    c.customer_unique_id,
    i.seller_id,
    o.order_purchase_timestamp,
    p.payment_value,
    p.payment_installments,
    r.review_score,
    o.order_status,
    CASE WHEN p.payment_value >
      (SELECT AVG(payment_value) * 2
       FROM order_payments) THEN 1 ELSE 0 END
                                           AS signal_high_value,
    CASE WHEN p.payment_installments >= 12
      AND p.payment_value > 5000 THEN 1 ELSE 0 END
                                           AS signal_risky_installments,
    CASE WHEN r.review_score <= 2
      OR r.review_score IS NULL THEN 1 ELSE 0 END
                                           AS signal_bad_review,
    CASE WHEN COUNT(*) OVER
      (PARTITION BY c.customer_unique_id
       ORDER BY o.order_purchase_timestamp
       RANGE BETWEEN INTERVAL 1 DAY PRECEDING
       AND CURRENT ROW) >= 5 THEN 1 ELSE 0 END
                                           AS signal_velocity,
    CASE WHEN o.order_status IN ('cancelled', 'unavailable')
      THEN 1 ELSE 0 END
                                           AS signal_cancellation
  FROM orders o
  JOIN customers c ON o.customer_id = c.customer_id
  JOIN order_items i ON o.order_id = i.order_id
  JOIN order_payments p ON o.order_id = p.order_id
  LEFT JOIN order_reviews r ON o.order_id = r.order_id
)
SELECT
  order_id,
  customer_unique_id,
  seller_id,
  order_purchase_timestamp,
  payment_value,
  payment_installments,
  review_score,
  (signal_high_value * 20 +
   signal_risky_installments * 25 +
   signal_bad_review * 15 +
   signal_velocity * 30 +
   signal_cancellation * 10)                AS fraud_score,
  CASE
    WHEN (signal_high_value * 20 +
          signal_risky_installments * 25 +
          signal_bad_review * 15 +
          signal_velocity * 30 +
          signal_cancellation * 10) >= 70
      THEN 'CRITICAL: Block Order'
    WHEN (signal_high_value * 20 +
          signal_risky_installments * 25 +
          signal_bad_review * 15 +
          signal_velocity * 30 +
          signal_cancellation * 10) >= 50
      THEN 'HIGH: Manual Review Required'
    WHEN (signal_high_value * 20 +
          signal_risky_installments * 25 +
          signal_bad_review * 15 +
          signal_velocity * 30 +
          signal_cancellation * 10) >= 30
      THEN 'MEDIUM: Monitor'
    ELSE 'LOW: Approve'
  END                                      AS fraud_decision
FROM fraud_signals
WHERE (signal_high_value * 20 +
       signal_risky_installments * 25 +
       signal_bad_review * 15 +
       signal_velocity * 30 +
       signal_cancellation * 10) >= 30
ORDER BY fraud_score DESC
LIMIT 30;


