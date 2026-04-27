-- ============================================================
-- FILE: 03_analysis_queries.sql
-- Project: SQL Data Analysis Case Study
-- Author: Bhavesh Raut
--
-- 18 queries that answer real business questions.
-- Organized into sections:
--   A. Basic Counts & Overviews    (Q1–Q4)
--   B. Sales & Revenue             (Q5–Q8)
--   C. Customer Analysis           (Q9–Q11)
--   D. Product & Category          (Q12–Q14)
--   E. Time-based Trends           (Q15–Q16)
--   F. Advanced / Business Insight (Q17–Q18)
--
-- All queries tested on SQLite 3.45
-- Revenue = quantity * unit_price * (1 - discount)
-- Profit  = revenue - (quantity * cost_price)
-- ============================================================


-- ============================================================
-- SECTION A: Basic Counts & Overview
-- ============================================================


-- Q1. How many customers, orders, and products do we have?
-- Just a quick sanity check - first thing I run on any new dataset
SELECT
    (SELECT COUNT(*) FROM customers)  AS total_customers,
    (SELECT COUNT(*) FROM orders)     AS total_orders,
    (SELECT COUNT(*) FROM products)   AS total_products,
    (SELECT COUNT(*) FROM order_items)AS total_line_items;


-- Q2. Order status breakdown
-- How many orders were delivered vs returned vs cancelled vs pending?
SELECT
    order_status,
    COUNT(*)                                    AS order_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders), 1) AS pct
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;


-- Q3. Customers by region and segment
-- Useful to understand where our customer base is concentrated
SELECT
    region,
    segment,
    COUNT(*) AS customer_count
FROM customers
GROUP BY region, segment
ORDER BY region, customer_count DESC;


-- Q4. Product list with category info
-- Simple join - shows all products with their category and sub-category
SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    c.sub_category,
    p.unit_price,
    p.cost_price,
    ROUND((p.unit_price - p.cost_price) * 100.0 / p.unit_price, 1) AS margin_pct
FROM products p
JOIN categories c ON p.category_id = c.category_id
ORDER BY c.category_name, p.unit_price DESC;


-- ============================================================
-- SECTION B: Sales & Revenue
-- ============================================================


-- Q5. Total revenue and profit (overall business health)
-- This is the first number any business wants to see.
-- Note: excluding Returned and Cancelled orders from revenue
SELECT
    COUNT(DISTINCT o.order_id)                     AS delivered_orders,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount)), 2)
                                                   AS total_revenue,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount))
        - SUM(oi.quantity * p.cost_price), 2)      AS total_profit,
    ROUND(
        (SUM(oi.quantity * oi.unit_price * (1 - oi.discount))
        - SUM(oi.quantity * p.cost_price))
        * 100.0
        / SUM(oi.quantity * oi.unit_price * (1 - oi.discount))
    , 1)                                           AS profit_margin_pct
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p     ON oi.product_id = p.product_id
WHERE o.order_status NOT IN ('Returned', 'Cancelled');


-- Q6. Revenue and profit by category
-- Which category is actually making money?
-- Expected finding: Technology has best margins
SELECT
    c.category_name,
    COUNT(DISTINCT o.order_id)                      AS orders,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount)), 0)
                                                    AS revenue,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount))
        - SUM(oi.quantity * p.cost_price), 0)       AS profit,
    ROUND(
        (SUM(oi.quantity * oi.unit_price * (1 - oi.discount))
        - SUM(oi.quantity * p.cost_price))
        * 100.0
        / SUM(oi.quantity * oi.unit_price * (1 - oi.discount))
    , 1)                                            AS margin_pct
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p     ON oi.product_id = p.product_id
JOIN categories c   ON p.category_id = c.category_id
WHERE o.order_status NOT IN ('Returned', 'Cancelled')
GROUP BY c.category_name
ORDER BY revenue DESC;


-- Q7. Revenue by region (which geography drives the most business?)
SELECT
    cu.region,
    COUNT(DISTINCT o.order_id)                      AS orders,
    COUNT(DISTINCT o.customer_id)                   AS unique_customers,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount)), 0)
                                                    AS revenue,
    ROUND(
        SUM(oi.quantity * oi.unit_price * (1 - oi.discount))
        / COUNT(DISTINCT o.order_id)
    , 0)                                            AS avg_order_value
FROM orders o
JOIN customers  cu ON o.customer_id = cu.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status NOT IN ('Returned', 'Cancelled')
GROUP BY cu.region
ORDER BY revenue DESC;


-- Q8. Revenue by customer segment (Consumer vs Corporate vs Home Office)
SELECT
    cu.segment,
    COUNT(DISTINCT o.order_id)                      AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount)), 0)
                                                    AS total_revenue,
    ROUND(
        SUM(oi.quantity * oi.unit_price * (1 - oi.discount))
        / COUNT(DISTINCT o.order_id)
    , 0)                                            AS avg_order_value
FROM orders o
JOIN customers   cu ON o.customer_id = cu.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status NOT IN ('Returned', 'Cancelled')
GROUP BY cu.segment
ORDER BY total_revenue DESC;


-- ============================================================
-- SECTION C: Customer Analysis
-- ============================================================


-- Q9. Top 10 customers by total revenue
-- These are the most valuable customers - worth keeping happy
SELECT
    cu.customer_name,
    cu.city,
    cu.segment,
    COUNT(DISTINCT o.order_id)                       AS order_count,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount)), 0)
                                                     AS lifetime_revenue
FROM customers cu
JOIN orders      o  ON cu.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status NOT IN ('Returned', 'Cancelled')
GROUP BY cu.customer_id
ORDER BY lifetime_revenue DESC
LIMIT 10;


-- Q10. Customers who have never placed a second order (one-time buyers)
-- In a real company this would feed into a retention campaign
SELECT
    cu.customer_name,
    cu.city,
    cu.segment,
    COUNT(o.order_id) AS order_count
FROM customers cu
LEFT JOIN orders o ON cu.customer_id = o.customer_id
GROUP BY cu.customer_id
HAVING COUNT(o.order_id) = 1
ORDER BY cu.customer_name;


-- Q11. Repeat customers (ordered 3 or more times)
-- These are our loyal customers
SELECT
    cu.customer_name,
    cu.city,
    cu.region,
    COUNT(o.order_id)                                AS total_orders,
    MIN(o.order_date)                                AS first_order,
    MAX(o.order_date)                                AS last_order
FROM customers cu
JOIN orders o ON cu.customer_id = o.customer_id
GROUP BY cu.customer_id
HAVING COUNT(o.order_id) >= 3
ORDER BY total_orders DESC;


-- ============================================================
-- SECTION D: Product & Category Performance
-- ============================================================


-- Q12. Top 10 products by revenue
SELECT
    p.product_name,
    c.category_name,
    c.sub_category,
    SUM(oi.quantity)                                 AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount)), 0)
                                                     AS revenue
FROM order_items oi
JOIN products   p ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
JOIN orders     o ON oi.order_id = o.order_id
WHERE o.order_status NOT IN ('Returned', 'Cancelled')
GROUP BY p.product_id
ORDER BY revenue DESC
LIMIT 10;


-- Q13. Sub-category profit margin analysis
-- This shows which sub-categories are actually profitable
-- Tables tend to have thin or negative margins after discounts
SELECT
    c.category_name,
    c.sub_category,
    COUNT(DISTINCT o.order_id)                       AS orders,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount)), 0)
                                                     AS revenue,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount))
        - SUM(oi.quantity * p.cost_price), 0)        AS profit,
    ROUND(
        (SUM(oi.quantity * oi.unit_price * (1 - oi.discount))
        - SUM(oi.quantity * p.cost_price))
        * 100.0
        / NULLIF(SUM(oi.quantity * oi.unit_price * (1 - oi.discount)), 0)
    , 1)                                             AS margin_pct
FROM order_items oi
JOIN products   p ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
JOIN orders     o ON oi.order_id = o.order_id
WHERE o.order_status NOT IN ('Returned', 'Cancelled')
GROUP BY c.category_id
ORDER BY margin_pct DESC;


-- Q14. Impact of discounts on profit
-- Key insight: large discounts usually destroy profit
-- Grouping into 4 discount buckets to see the pattern
SELECT
    CASE
        WHEN discount = 0            THEN '0% - No Discount'
        WHEN discount <= 0.10        THEN '1-10% Discount'
        WHEN discount <= 0.20        THEN '11-20% Discount'
        ELSE                              '21%+ Discount'
    END                                              AS discount_band,
    COUNT(*)                                         AS line_items,
    ROUND(AVG(discount * 100), 1)                    AS avg_discount_pct,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount))
        - SUM(oi.quantity * p.cost_price), 0)        AS total_profit
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders   o ON oi.order_id = o.order_id
WHERE o.order_status NOT IN ('Returned', 'Cancelled')
GROUP BY discount_band
ORDER BY avg_discount_pct;


-- ============================================================
-- SECTION E: Time-Based Trends
-- ============================================================


-- Q15. Monthly order count and revenue (2022 vs 2023 comparison)
-- Helps spot seasonal patterns and year-over-year growth
SELECT
    date_format('%Y', order_date)          AS year,
    date_format('%m', order_date)          AS month,
    COUNT(DISTINCT o.order_id)          AS orders,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount)), 0) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status NOT IN ('Returned', 'Cancelled')
GROUP BY year, month
ORDER BY year, month;


-- Q16. Quarterly revenue comparison: 2022 vs 2023
SELECT
    date_format('%Y', o.order_date)         AS year,
    CASE
        WHEN CAST(date_format('%m', o.order_date) AS signed) BETWEEN 1 AND 3  THEN 'Q1'
        WHEN CAST(date_format('%m', o.order_date) AS signed) BETWEEN 4 AND 6  THEN 'Q2'
        WHEN CAST(date_format('%m', o.order_date) AS signed) BETWEEN 7 AND 9  THEN 'Q3'
        ELSE 'Q4'
    END                                  AS quarter,
    COUNT(DISTINCT o.order_id)           AS orders,
    ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount)), 0)
                                         AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status NOT IN ('Returned', 'Cancelled')
GROUP BY year, quarter
ORDER BY year, quarter;


-- ============================================================
-- SECTION F: Advanced / Business Insight Queries
-- ============================================================


-- Q17. Ship mode usage and average delivery time
-- How long does each shipping method actually take?
SELECT
    ship_mode,
    COUNT(*)                                          AS order_count,
    ROUND(AVG(DATEDIFF(ship_date, order_date)), 1)
                                                      AS avg_days_to_ship
FROM orders
WHERE ship_date IS NOT NULL
  AND order_status = 'Delivered'
GROUP BY ship_mode
ORDER BY avg_days_to_ship;


-- Q18. Customers at risk of churn (last order was 6+ months ago)
-- In a real company, these would be flagged for a re-engagement email
-- Using 2023-12-31 as "today" since that's the latest data we have
SELECT
    cu.customer_name,
    cu.email,
    cu.city,
    cu.segment,
    MAX(o.order_date)   AS last_order_date,
    ROUND(DATEDIFF('2023-12-31', MAX(o.order_date)))
                        AS days_since_last_order
FROM customers cu
JOIN orders o ON cu.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY cu.customer_id
HAVING days_since_last_order > 180
ORDER BY days_since_last_order DESC;
