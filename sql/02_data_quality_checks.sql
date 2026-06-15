-- 02_data_quality_checks.sql
-- Run these checks before building cleaned views.

-- 1. Total records
SELECT COUNT(*) AS total_raw_records
FROM hospital_admissions_raw;

-- 2. Null check by critical fields
SELECT
    SUM(CASE WHEN admission_id IS NULL THEN 1 ELSE 0 END) AS null_admission_id,
    SUM(CASE WHEN patient_id IS NULL THEN 1 ELSE 0 END) AS null_patient_id,
    SUM(CASE WHEN hospital_name IS NULL THEN 1 ELSE 0 END) AS null_hospital_name,
    SUM(CASE WHEN region IS NULL THEN 1 ELSE 0 END) AS null_region,
    SUM(CASE WHEN patient_age IS NULL THEN 1 ELSE 0 END) AS null_patient_age,
    SUM(CASE WHEN admission_date IS NULL THEN 1 ELSE 0 END) AS null_admission_date,
    SUM(CASE WHEN discharge_date IS NULL THEN 1 ELSE 0 END) AS null_discharge_date,
    SUM(CASE WHEN outcome IS NULL THEN 1 ELSE 0 END) AS null_outcome
FROM hospital_admissions_raw;

-- 3. Negative or impossible length of stay
SELECT *
FROM hospital_admissions_raw
WHERE discharge_date < admission_date;

-- 4. Duplicate admission candidates
SELECT
    patient_id,
    hospital_name,
    admission_date,
    discharge_date,
    COUNT(*) AS duplicate_count
FROM hospital_admissions_raw
GROUP BY patient_id, hospital_name, admission_date, discharge_date
HAVING COUNT(*) > 1;
