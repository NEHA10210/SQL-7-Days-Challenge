-- DAY 4: Sales Funnel Conversion Analysis
-- Query 1: Order Status Funnel
USE olist_db;

WITH order_funnel AS (
  SELECT
    order_status,
    COUNT(*)                             AS total_orders,
    ROUND(COUNT(*) * 100.0 /
      SUM(COUNT(*)) OVER(), 2)           AS percentage
  FROM orders
  GROUP BY order_status
)
SELECT
  order_status,
  total_orders,
  percentage,
  ROUND(SUM(total_orders) OVER
    (ORDER BY total_orders DESC), 0)     AS running_total
FROM order_funnel
ORDER BY total_orders DESC;


-- Query 2: Monthly Revenue Growth Rate
USE olist_db;

WITH monthly_revenue AS (
  SELECT
    DATE_FORMAT(o.order_purchase_timestamp,
      '%Y-%m')                           AS month,
    ROUND(SUM(p.payment_value), 2)       AS revenue
  FROM orders o
  JOIN order_payments p ON o.order_id = p.order_id
  WHERE o.order_status = 'delivered'
  GROUP BY month
)
SELECT
  month,
  revenue,
  LAG(revenue) OVER
    (ORDER BY month)                     AS prev_month_revenue,
  ROUND((revenue - LAG(revenue) OVER
    (ORDER BY month)) * 100.0 /
    LAG(revenue) OVER
    (ORDER BY month), 1)                 AS growth_rate_pct
FROM monthly_revenue
ORDER BY month;


-- Query 3: Revenue by Product Category
SELECT
  COALESCE(t.product_category_name_english,
           p.product_category_name,
           'Unknown')                    AS category,
  COUNT(DISTINCT i.order_id)            AS total_orders,
  ROUND(SUM(i.price), 2)               AS total_revenue,
  ROUND(AVG(i.price), 2)               AS avg_product_price,
  ROUND(SUM(i.price) * 100.0 /
    (SELECT SUM(price)
     FROM order_items), 2)              AS revenue_share_pct
FROM order_items i
JOIN products p ON i.product_id = p.product_id
LEFT JOIN category_translation t
  ON p.product_category_name = t.product_category_name
GROUP BY category
ORDER BY total_revenue DESC
LIMIT 15;

-- Query 4: Quarterly Revenue Trend
WITH quarterly AS (
  SELECT
    YEAR(o.order_purchase_timestamp)     AS year,
    QUARTER(o.order_purchase_timestamp)  AS quarter,
    COUNT(DISTINCT o.order_id)           AS total_orders,
    ROUND(SUM(p.payment_value), 2)       AS quarterly_revenue,
    COUNT(DISTINCT o.customer_id)        AS unique_customers
  FROM orders o
  JOIN order_payments p ON o.order_id = p.order_id
  WHERE o.order_status = 'delivered'
  GROUP BY year, quarter
)
SELECT
  CONCAT(year, ' Q', quarter)           AS period,
  total_orders,
  quarterly_revenue,
  unique_customers,
  ROUND(quarterly_revenue /
    total_orders, 2)                     AS revenue_per_order,
  ROUND((quarterly_revenue -
    LAG(quarterly_revenue)
    OVER (ORDER BY year, quarter))
    * 100.0 /
    LAG(quarterly_revenue)
    OVER (ORDER BY year, quarter), 1)   AS qoq_growth_pct
FROM quarterly
ORDER BY year, quarter;


-- Query 5: Top 3 Categories by Quarter
WITH category_quarterly AS (
  SELECT
    CONCAT(YEAR(o.order_purchase_timestamp),
      ' Q', QUARTER(o.order_purchase_timestamp)) AS period,
    COALESCE(t.product_category_name_english,
             p.product_category_name)            AS category,
    ROUND(SUM(i.price), 2)                       AS revenue
  FROM order_items i
  JOIN orders o ON i.order_id = o.order_id
  JOIN products p ON i.product_id = p.product_id
  LEFT JOIN category_translation t
    ON p.product_category_name = t.product_category_name
  WHERE o.order_status = 'delivered'
  GROUP BY period, category
)
SELECT
  period,
  category,
  revenue,
  category_rank
FROM (
  SELECT
    period,
    category,
    revenue,
    RANK() OVER
      (PARTITION BY period
       ORDER BY revenue DESC)           AS category_rank
  FROM category_quarterly
) AS ranked
WHERE category_rank <= 3
ORDER BY period, category_rank;



