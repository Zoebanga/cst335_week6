-- Drop tables if they exist (so reruns don't fail)

DROP TABLE IF EXISTS fact_loans;
DROP TABLE IF EXISTS dim_date;
DROP TABLE IF EXISTS dim_item;
DROP TABLE IF EXISTS dim_campus;

-- Date Dimension
CREATE TABLE dim_date (
  date_key INTEGER PRIMARY KEY,
  full_date DATE,
  year INTEGER,
  month INTEGER,
  day INTEGER,
  month_name VARCHAR,
  semester VARCHAR
);

-- Item Dimension
CREATE TABLE dim_item (
  item_key INTEGER PRIMARY KEY,
  item_category VARCHAR,
  item_type VARCHAR
);

-- Campus Dimension
CREATE TABLE dim_campus (
  campus_key INTEGER PRIMARY KEY,
  campus_name VARCHAR
);

-- Fact Table
CREATE TABLE fact_loans (
  loan_key INTEGER PRIMARY KEY,
  loan_date_key INTEGER,
  due_date_key INTEGER,
  return_date_key INTEGER,
  item_key INTEGER,
  campus_key INTEGER,
  loan_duration_days INTEGER,
  is_returned INTEGER,
  is_overdue INTEGER
);