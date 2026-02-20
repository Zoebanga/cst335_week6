-- CST 335 Week 6 — OLAP Queries (Star Schema)
-- Each query demonstrates OLAP behavior: aggregation, slicing, drill-down, and KPI-style metrics.

-- 1) Total loans by month and item category
-- OLAP behavior: aggregation + slicing by time (month) and category.
SELECT
  d.year,
  d.month,
  d.month_name,
  i.item_category,
  COUNT(*) AS total_loans
FROM fact_loans f
JOIN dim_date d ON f.loan_date_key = d.date_key
JOIN dim_item i ON f.item_key = i.item_key
GROUP BY d.year, d.month, d.month_name, i.item_category
ORDER BY d.year, d.month, total_loans DESC;

-- 2) Average loan duration by campus (returned loans only)
-- OLAP behavior: measure aggregation (AVG) + grouping by campus.
SELECT
  c.campus_name,
  ROUND(AVG(f.loan_duration_days), 2) AS avg_loan_days,
  COUNT(*) AS returned_loans
FROM fact_loans f
JOIN dim_campus c ON f.campus_key = c.campus_key
WHERE f.is_returned = 1
GROUP BY c.campus_name
ORDER BY avg_loan_days DESC;

-- 3) Top 3 item categories by annual usage (2026)
-- OLAP behavior: ranking/top-N results used in dashboards.
SELECT
  i.item_category,
  COUNT(*) AS total_loans
FROM fact_loans f
JOIN dim_date d ON f.loan_date_key = d.date_key
JOIN dim_item i ON f.item_key = i.item_key
WHERE d.year = 2026
GROUP BY i.item_category
ORDER BY total_loans DESC
LIMIT 3;

-- 4) Loans by semester and campus
-- OLAP behavior: cube-like grouping (semester x campus).
SELECT
  d.year,
  d.semester,
  c.campus_name,
  COUNT(*) AS total_loans
FROM fact_loans f
JOIN dim_date d ON f.loan_date_key = d.date_key
JOIN dim_campus c ON f.campus_key = c.campus_key
GROUP BY d.year, d.semester, c.campus_name
ORDER BY d.year, d.semester, total_loans DESC;

-- 5) Overdue vs returned vs not returned counts by month
-- OLAP behavior: KPI breakdown over time (time series).
SELECT
  d.year,
  d.month,
  d.month_name,
  SUM(CASE WHEN f.is_returned = 1 THEN 1 ELSE 0 END) AS returned_count,
  SUM(CASE WHEN f.is_overdue = 1 THEN 1 ELSE 0 END) AS overdue_count,
  SUM(CASE WHEN f.is_returned = 0 THEN 1 ELSE 0 END) AS not_returned_count
FROM fact_loans f
JOIN dim_date d ON f.loan_date_key = d.date_key
GROUP BY d.year, d.month, d.month_name
ORDER BY d.year, d.month;

-- 6) Drill-down example: within February, break category down to item_type
-- OLAP behavior: drill-down from category -> type for deeper analysis.
SELECT
  d.year,
  d.month_name,
  i.item_category,
  i.item_type,
  COUNT(*) AS loans
FROM fact_loans f
JOIN dim_date d ON f.loan_date_key = d.date_key
JOIN dim_item i ON f.item_key = i.item_key
WHERE d.year = 2026 AND d.month = 2
GROUP BY d.year, d.month_name, i.item_category, i.item_type
ORDER BY loans DESC, i.item_category, i.item_type;
