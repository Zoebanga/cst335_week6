-- Load CSV files from the /data folder into DuckDB tables
-- Run AFTER schema.sql

COPY dim_date
FROM 'data/dim_date.csv'
(HEADER, DELIMITER ',');

COPY dim_item
FROM 'data/dim_item.csv'
(HEADER, DELIMITER ',');

COPY dim_campus
FROM 'data/dim_campus.csv'
(HEADER, DELIMITER ',');

-- fact_loans contains blank fields for return_date_key and loan_duration_days
COPY fact_loans
FROM 'data/fact_loans.csv'
(HEADER, DELIMITER ',', NULLSTR '');

-- Sanity check: row counts
SELECT 'dim_date' AS table_name, COUNT(*) AS rows FROM dim_date
UNION ALL
SELECT 'dim_item', COUNT(*) FROM dim_item
UNION ALL
SELECT 'dim_campus', COUNT(*) FROM dim_campus
UNION ALL
SELECT 'fact_loans', COUNT(*) FROM fact_loans;
