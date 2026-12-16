-- =====================================================================
-- Project 4 - Management reporting queries against the star schema
-- Revenue is ALWAYS SUM(quantity * historical unit_price_ugx) from the fact table.
-- Each query is separated by a line beginning with '-- name:' so the notebook can run them one by one.
-- In VS Code (SQLTools extension) click "Run on active connection" above any query to run it.
-- =====================================================================
-- @conn Project4 Sales Warehouse

-- name: q1_total_revenue
SELECT COUNT(*)                          AS sale_lines,
       SUM(f.quantity)                   AS units_sold,
       SUM(f.quantity * f.unit_price_ugx) AS total_revenue_ugx
FROM fact_sales f;

-- name: q2_revenue_by_month
SELECT d.year_month,
       COUNT(*)                           AS sale_lines,
       SUM(f.quantity)                    AS units_sold,
       SUM(f.quantity * f.unit_price_ugx) AS revenue_ugx
FROM fact_sales f
JOIN dim_date d ON d.date_key = f.date_key
GROUP BY d.year_month
ORDER BY d.year_month;

-- name: q3_revenue_by_branch
SELECT b.branch_name,
       b.region,
       COUNT(*)                           AS sale_lines,
       SUM(f.quantity)                    AS units_sold,
       SUM(f.quantity * f.unit_price_ugx) AS revenue_ugx,
       ROUND(100.0 * SUM(f.quantity * f.unit_price_ugx) /
             (SELECT SUM(quantity * unit_price_ugx) FROM fact_sales), 1) AS pct_of_total
FROM fact_sales f
JOIN dim_branch b ON b.branch_key = f.branch_key
GROUP BY b.branch_name, b.region
ORDER BY revenue_ugx DESC;

-- name: q4_revenue_by_category
SELECT p.category,
       COUNT(*)                           AS sale_lines,
       SUM(f.quantity)                    AS units_sold,
       SUM(f.quantity * f.unit_price_ugx) AS revenue_ugx,
       ROUND(100.0 * SUM(f.quantity * f.unit_price_ugx) /
             (SELECT SUM(quantity * unit_price_ugx) FROM fact_sales), 1) AS pct_of_total
FROM fact_sales f
JOIN dim_product p ON p.product_key = f.product_key
GROUP BY p.category
ORDER BY revenue_ugx DESC;

-- name: q5_top5_products
SELECT p.product_id,
       p.product_name,
       p.category,
       SUM(f.quantity)                    AS units_sold,
       SUM(f.quantity * f.unit_price_ugx) AS revenue_ugx
FROM fact_sales f
JOIN dim_product p ON p.product_key = f.product_key
GROUP BY p.product_id, p.product_name, p.category
ORDER BY revenue_ugx DESC
LIMIT 5;

-- name: q6_branch_by_month
SELECT d.year_month,
       b.branch_name,
       SUM(f.quantity * f.unit_price_ugx) AS revenue_ugx
FROM fact_sales f
JOIN dim_date d   ON d.date_key   = f.date_key
JOIN dim_branch b ON b.branch_key = f.branch_key
GROUP BY d.year_month, b.branch_name
ORDER BY d.year_month, b.branch_name;

-- name: q7_branch_by_category
SELECT b.branch_name,
       p.category,
       SUM(f.quantity * f.unit_price_ugx) AS revenue_ugx
FROM fact_sales f
JOIN dim_branch b  ON b.branch_key  = f.branch_key
JOIN dim_product p ON p.product_key = f.product_key
GROUP BY b.branch_name, p.category
ORDER BY b.branch_name, p.category;
