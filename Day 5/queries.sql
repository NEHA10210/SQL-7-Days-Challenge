-- DAY 5: Employee Performance Ranking
-- Query 1:Seller Performance Summary
USE olist_db;
SELECT
  i.seller_id,
  s.seller_city,
  s.seller_state,
  COUNT(DISTINCT i.order_id)            AS total_orders,
  ROUND(AVG(r.review_score), 2)         AS avg_rating,
  COUNT(CASE WHEN r.review_score = 5
    THEN 1 END)                         AS five_star_count,
  COUNT(CASE WHEN r.review_score = 1
    THEN 1 END)                         AS one_star_count,
  ROUND(AVG(DATEDIFF(
    o.order_delivered_customer_date,
    o.order_purchase_timestamp)), 1)    AS avg_delivery_days
FROM order_items i
JOIN orders o ON i.order_id = o.order_id
JOIN sellers s ON i.seller_id = s.seller_id
JOIN order_reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
GROUP BY i.seller_id, s.seller_city, s.seller_state
HAVING total_orders >= 10
ORDER BY avg_rating DESC
LIMIT 30;

-- Query 2: Seller Ranking with RANK vs DENSE_RANK

WITH seller_scores AS (
  SELECT
    i.seller_id,
    s.seller_city,
    s.seller_state,
    COUNT(DISTINCT i.order_id)            AS total_orders,
    ROUND(AVG(r.review_score), 2)         AS avg_rating,
    ROUND(AVG(DATEDIFF(
      o.order_delivered_customer_date,
      o.order_purchase_timestamp)), 1)    AS avg_delivery_days
  FROM order_items i
  JOIN orders o ON i.order_id = o.order_id
  JOIN sellers s ON i.seller_id = s.seller_id
  JOIN order_reviews r ON o.order_id = r.order_id
  WHERE o.order_status = 'delivered'
  GROUP BY i.seller_id, s.seller_city, s.seller_state
  HAVING total_orders >= 10
)
SELECT
  seller_id,
  seller_city,
  avg_rating,
  total_orders,
  RANK() OVER
    (ORDER BY avg_rating DESC)           AS rank_with_ties,
  DENSE_RANK() OVER
    (ORDER BY avg_rating DESC)           AS dense_rank_no_gaps,
  ROW_NUMBER() OVER
    (ORDER BY avg_rating DESC)           AS row_number_seq
FROM seller_scores
ORDER BY avg_rating DESC
LIMIT 20;



-- Query 3: Seller Tiers using NTILE
WITH seller_scores AS (
  SELECT
    i.seller_id,
    s.seller_city,
    s.seller_state,
    COUNT(DISTINCT i.order_id)            AS total_orders,
    ROUND(AVG(r.review_score), 2)         AS avg_rating,
    ROUND(AVG(DATEDIFF(
      o.order_delivered_customer_date,
      o.order_purchase_timestamp)), 1)    AS avg_delivery_days
  FROM order_items i
  JOIN orders o ON i.order_id = o.order_id
  JOIN sellers s ON i.seller_id = s.seller_id
  JOIN order_reviews r ON o.order_id = r.order_id
  WHERE o.order_status = 'delivered'
  GROUP BY i.seller_id, s.seller_city, s.seller_state
  HAVING total_orders >= 10
)
SELECT
  seller_id,
  seller_city,
  avg_rating,
  total_orders,
  NTILE(4) OVER
    (ORDER BY avg_rating DESC, total_orders DESC)
    AS seller_tier,
  CASE
    WHEN NTILE(4) OVER
      (ORDER BY avg_rating DESC, total_orders DESC) = 1
      THEN 'Platinum Seller'
    WHEN NTILE(4) OVER
      (ORDER BY avg_rating DESC, total_orders DESC) = 2
      THEN 'Gold Seller'
    WHEN NTILE(4) OVER
      (ORDER BY avg_rating DESC, total_orders DESC) = 3
      THEN 'Silver Seller'
    ELSE 'Bronze Seller'
  END                                     AS tier_badge
FROM seller_scores
ORDER BY avg_rating DESC
LIMIT 40;


-- Query 4: State-wise Seller Rankings
WITH seller_by_state AS (
  SELECT
    s.seller_state,
    i.seller_id,
    s.seller_city,
    COUNT(DISTINCT i.order_id)            AS total_orders,
    ROUND(AVG(r.review_score), 2)         AS avg_rating
  FROM order_items i
  JOIN orders o ON i.order_id = o.order_id
  JOIN sellers s ON i.seller_id = s.seller_id
  JOIN order_reviews r ON o.order_id = r.order_id
  WHERE o.order_status = 'delivered'
  GROUP BY s.seller_state, i.seller_id, s.seller_city
)
SELECT
  seller_state,
  seller_id,
  seller_city,
  avg_rating,
  total_orders,
  state_rank,
  volume_rank_state
FROM (
  SELECT
    seller_state,
    seller_id,
    seller_city,
    avg_rating,
    total_orders,
    RANK() OVER
      (PARTITION BY seller_state
       ORDER BY avg_rating DESC)         AS state_rank,
    RANK() OVER
      (PARTITION BY seller_state
       ORDER BY total_orders DESC)       AS volume_rank_state
  FROM seller_by_state
) AS ranked
WHERE state_rank <= 3
ORDER BY seller_state, state_rank;



-- Query 5: Seller Scorecard with Composite Score
WITH seller_metrics AS (
  SELECT
    i.seller_id,
    s.seller_city,
    s.seller_state,
    COUNT(DISTINCT i.order_id)            AS total_orders,
    ROUND(AVG(r.review_score), 2)         AS avg_rating,
    COUNT(CASE WHEN r.review_score >= 4
      THEN 1 END) * 100 / COUNT(*)        AS positive_review_pct,
    ROUND(AVG(DATEDIFF(
      o.order_delivered_customer_date,
      o.order_purchase_timestamp)), 1)    AS avg_delivery_days
  FROM order_items i
  JOIN orders o ON i.order_id = o.order_id
  JOIN sellers s ON i.seller_id = s.seller_id
  JOIN order_reviews r ON o.order_id = r.order_id
  WHERE o.order_status = 'delivered'
  GROUP BY i.seller_id, s.seller_city, s.seller_state
  HAVING total_orders >= 20
)
SELECT
  seller_id,
  seller_city,
  seller_state,
  total_orders,
  avg_rating,
  positive_review_pct,
  avg_delivery_days,
  ROUND(
    (avg_rating / 5 * 40) +
    (positive_review_pct / 100 * 30) +
    ((30 - LEAST(avg_delivery_days, 30)) / 30 * 30), 1
  )                                       AS composite_score,
  RANK() OVER
    (ORDER BY
      (avg_rating / 5 * 40) +
      (positive_review_pct / 100 * 30) +
      ((30 - LEAST(avg_delivery_days, 30)) / 30 * 30)
      DESC)                               AS overall_rank
FROM seller_metrics
ORDER BY composite_score DESC
LIMIT 25;


