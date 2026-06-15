-- 04_healthcare_kpis.sql
-- Core healthcare operations KPIs.

WITH cleaned_admissions AS (
    SELECT
        *,
        CASE
            WHEN patient_age < 18 THEN 'Paediatric'
            WHEN patient_age BETWEEN 18 AND 64 THEN 'Adult'
            WHEN patient_age >= 65 THEN 'Senior'
            ELSE 'Unknown'
        END AS age_group,
        CAST(discharge_date - admission_date AS DECIMAL(10,2)) AS length_of_stay_days,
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
    COUNT(*) AS total_admissions,
    ROUND(AVG(length_of_stay_days), 2) AS average_length_of_stay,
    ROUND(
        100.0 * SUM(CASE WHEN LOWER(outcome) IN ('death', 'deceased', 'expired') THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS mortality_rate_pct,
    COUNT(DISTINCT hospital_name) AS hospital_count,
    COUNT(DISTINCT patient_id) AS unique_patients
FROM cleaned_admissions
WHERE row_num = 1;
