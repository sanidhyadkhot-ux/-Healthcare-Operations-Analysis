-- 03_clean_admissions_cte.sql
-- Removes duplicate admission records using ROW_NUMBER().

WITH ranked_admissions AS (
    SELECT
        admission_id,
        patient_id,
        hospital_name,
        region,
        patient_age,
        gender,
        admission_date,
        discharge_date,
        admission_type,
        diagnosis,
        outcome,
        ROW_NUMBER() OVER (
            PARTITION BY patient_id, hospital_name, admission_date, discharge_date
            ORDER BY admission_id
        ) AS row_num
    FROM hospital_admissions_raw
    WHERE admission_date IS NOT NULL
      AND discharge_date IS NOT NULL
      AND discharge_date >= admission_date
),
cleaned_admissions AS (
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
    FROM ranked_admissions
    WHERE row_num = 1
)
SELECT *
FROM cleaned_admissions;
