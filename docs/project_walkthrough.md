# Project Walkthrough

## 1. Objective

Analyse hospital admissions data to identify operational patterns, quality issues, mortality risk, and length-of-stay trends.

## 2. Data Preparation

Raw hospital admission datasets often include:

- Duplicate admission records
- Missing discharge dates
- Inconsistent outcomes
- Null age or region values
- Incorrect length-of-stay values

The cleaning layer standardises fields and removes duplicates using SQL window functions.

## 3. Analysis Flow

1. Create staging table.
2. Load raw hospital admission data.
3. Run data quality checks.
4. Create cleaned admission CTE.
5. Build KPI queries.
6. Create dashboard-ready views.

## 4. Business Insights Expected

- Hospitals with low admission volume may require capacity review.
- High mortality regions require clinical quality investigation.
- Longer average length of stay may indicate delayed discharge or case complexity.
- Weekend discharge patterns may reveal staffing or operational bottlenecks.

## 5. What Recruiters Should Notice

This project demonstrates practical SQL skills used in real analyst roles: cleaning, ranking, KPI modelling, date handling, and business storytelling.
