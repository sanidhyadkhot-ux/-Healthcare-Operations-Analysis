# Healthcare Operations Analysis — SQL Portfolio Project

![Dashboard Preview](assets/streamlit_dashboard_screenshot.png)

![Streamlit App Preview](assets/streamlit_app_preview.png)

## Project Summary

This project analyses hospital admission performance using a real-world healthcare admissions dataset source: **HDHI Hospital Admissions Dataset on Kaggle**.

The project is designed as an interview-ready SQL case study covering data cleaning, duplicate handling, mortality analysis, admission ranking, length-of-stay KPIs, age-group segmentation, and time-based discharge analysis.

> Dataset source: HDHI Hospital Admissions Dataset — Kaggle  
> Original project brief source: DatabySumit, “5 SQL Projects to Ace Any Data Interview”

## Business Problem

Hospital operations teams need to monitor admission volume, mortality outcomes, length of stay, and discharge patterns across regions and patient groups. Raw hospital admission data often contains duplicate records, missing values, inconsistent discharge dates, and operational noise.

This project answers practical healthcare analytics questions:

- Which hospitals have the lowest admission rates?
- What is the mortality rate by region and age group?
- What is the Average Length of Stay (ALOS)?
- How can duplicate admission records be identified and removed?
- How do discharge patterns vary by day of week?

## Skills Demonstrated

- SQL CTEs
- `ROW_NUMBER()` duplicate detection
- `CASE WHEN` patient bucketing
- Window functions and ranking
- Date calculations
- KPI aggregation
- Data quality checks
- Healthcare operations analytics
- GitHub-ready documentation

## Repository Structure

```text
healthcare_operations_analysis/
├── README.md
├── data/
│   ├── raw/                 # Add Kaggle dataset here
│   └── sample/              # Small sample + demo dataset for testing SQL and Streamlit
├── sql/
│   ├── 01_create_schema.sql
│   ├── 02_data_quality_checks.sql
│   ├── 03_clean_admissions_cte.sql
│   ├── 04_healthcare_kpis.sql
│   ├── 05_interview_questions.sql
│   └── 06_dashboard_views.sql
├── app/
│   ├── streamlit_app.py     # Interactive portfolio demo
│   └── README_streamlit.md
├── src/
│   └── generate_sample_data.py
├── assets/
│   ├── healthcare_ops_dashboard_preview.png
│   ├── streamlit_dashboard_screenshot.png
│   └── streamlit_app_preview.png
└── docs/
    └── project_walkthrough.md
```

## Dataset Setup

1. Download the HDHI Hospital Admissions dataset from Kaggle.
2. Place the downloaded CSV file inside:

```text
data/raw/
```

3. Rename the file to:

```text
hospital_admissions.csv
```

4. Run the SQL scripts in order using PostgreSQL, SQLite, DuckDB, or your preferred SQL engine.

A small sample dataset is included in `data/sample/sample_hospital_admissions.csv` so the project can be reviewed without downloading the full Kaggle dataset.

## Key KPIs

| KPI | Definition |
|---|---|
| Total Admissions | Count of cleaned admission records |
| Mortality Rate | Death outcomes divided by total admissions |
| ALOS | Average length of stay in days |
| Admission Rate Ranking | Hospital-level admission volume ranking |
| Daily Discharge Rate | Discharges grouped by day of week |
| Age Group Distribution | Paediatric, Adult, and Senior patient segmentation |

## SQL Interview Questions Answered

### 1. Hospitals with the lowest admission rates
Ranks hospitals by admission volume to identify low-utilisation facilities.

### 2. Mortality rate by region and age group
Uses `CASE WHEN` and grouped aggregation to calculate mortality patterns.

### 3. Average Length of Stay and Daily Discharge Rate
Uses date differences and decimal casting to calculate operational throughput.

### 4. Duplicate admission records
Uses `ROW_NUMBER()` to flag repeated patient-hospital-admission combinations.

### 5. Patient bucket distribution by discharge day
Segments patients into Paediatric, Adult, and Senior groups, then analyses discharge patterns.


## Streamlit Interactive Demo

This project now includes an interactive Streamlit dashboard so recruiters can review the analysis without setting up a BI tool.

Run locally from the project root:

```bash
pip install -r requirements.txt
streamlit run app/streamlit_app.py
```

The app includes:

- KPI cards for admissions, mortality, ALOS, duplicates, and emergency share
- Region and admission-type filters
- Admissions trend with mortality overlay
- Operational risk matrix for ALOS vs mortality
- Hospital concentration treemap
- Discharge pattern heatmap
- CSV upload option for the Kaggle HDHI dataset

Dashboard screenshots are saved in the `assets/` folder for GitHub README and portfolio use.

## Dashboard Concept

The dashboard is designed as a senior analyst-style healthcare operations command centre, focusing on:

- Admission efficiency
- Mortality monitoring
- Regional risk concentration
- Age-group discharge behaviour
- Operational bottlenecks


