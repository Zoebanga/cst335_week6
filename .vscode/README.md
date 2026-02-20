# CST 335 Week 6 — Dimensional Modeling & OLAP with DuckDB

## Star Schema Overview
This project implements a small equipment lending analytics warehouse using a star schema.

Fact Table:
- fact_loans (one row per loan transaction)

Dimensions:
- dim_date
- dim_item
- dim_campus

## Grain
One row in fact_loans represents one equipment loan transaction for one item at one campus, including loan, due, and return information.

## How to Run
1. Open DuckDB in VS Code.
2. Run schema.sql.
3. Run load_data.sql.
4. Run olap_queries.sql.

## OLAP Queries Included
- Loans by month and category
- Average duration by campus
- Top categories by usage
- Semester and campus breakdown
- Overdue vs returned analysis
- Drill-down by item type

## AI Assistance
AI tools were used to help draft schema structure and query patterns. All code was reviewed and executed successfully.
