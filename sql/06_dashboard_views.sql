-- 06_dashboard_views.sql
-- Dashboard-ready views for BI tools.

CREATE OR REPLACE VIEW vw_healthcare_cleaned_admissions AS
WITH ranked AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY patient_id, hospital_name, admission_date, discharge_date
            ORDER BY admission_id
        ) AS row_num
    FROM hospital_admissions_raw
    WHERE admission_date IS NOT NULL
      AND discharge_date IS NOT NULL
      AND discharge_date >= admission_date
)
SELECT
    admission_id,
    patient_id,
    hospital_name,
    COALESCE(region, 'Unknown') AS region,
    patient_age,
    gender,
    admission_date,
    discharge_date,
    admission_type,
    diagnosis,
    outcome,
    CASE
        WHEN patient_age < 18 THEN 'Paediatric'
        WHEN patient_age BETWEEN 18 AND 64 THEN 'Adult'
        WHEN patient_age >= 65 THEN 'Senior'
        ELSE 'Unknown'
    END AS age_group,
    CAST(discharge_date - admission_date AS DECIMAL(10,2)) AS length_of_stay_days
FROM ranked
WHERE row_num = 1;

CREATE OR REPLACE VIEW vw_healthcare_kpi_summary AS
SELECT
    COUNT(*) AS total_admissions,
    COUNT(DISTINCT patient_id) AS unique_patients,
    COUNT(DISTINCT hospital_name) AS hospital_count,
    ROUND(AVG(length_of_stay_days), 2) AS average_length_of_stay,
    ROUND(100.0 * SUM(CASE WHEN LOWER(outcome) IN ('death', 'deceased', 'expired') THEN 1 ELSE 0 END) / COUNT(*), 2) AS mortality_rate_pct
FROM vw_healthcare_cleaned_admissions;

CREATE OR REPLACE VIEW vw_mortality_by_region_age AS
SELECT
    region,
    age_group,
    COUNT(*) AS total_admissions,
    SUM(CASE WHEN LOWER(outcome) IN ('death', 'deceased', 'expired') THEN 1 ELSE 0 END) AS mortality_count,
    ROUND(100.0 * SUM(CASE WHEN LOWER(outcome) IN ('death', 'deceased', 'expired') THEN 1 ELSE 0 END) / COUNT(*), 2) AS mortality_rate_pct
FROM vw_healthcare_cleaned_admissions
GROUP BY region, age_group;
