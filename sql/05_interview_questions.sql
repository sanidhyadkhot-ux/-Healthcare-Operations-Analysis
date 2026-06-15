-- 05_interview_questions.sql
-- Answers to the interview questions from the project brief.

WITH cleaned_admissions AS (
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
        CAST(discharge_date - admission_date AS DECIMAL(10,2)) AS length_of_stay_days,
        ROW_NUMBER() OVER (
            PARTITION BY patient_id, hospital_name, admission_date, discharge_date
            ORDER BY admission_id
        ) AS row_num
    FROM hospital_admissions_raw
    WHERE admission_date IS NOT NULL
      AND discharge_date IS NOT NULL
      AND discharge_date >= admission_date
),
final_admissions AS (
    SELECT * FROM cleaned_admissions WHERE row_num = 1
)

-- Q1. Hospitals with the lowest admission rates and ranking
SELECT
    hospital_name,
    COUNT(*) AS total_admissions,
    RANK() OVER (ORDER BY COUNT(*) ASC) AS lowest_admission_rank
FROM final_admissions
GROUP BY hospital_name
ORDER BY lowest_admission_rank;

-- Q2. Mortality rate by region and age group
SELECT
    region,
    age_group,
    COUNT(*) AS total_admissions,
    SUM(CASE WHEN LOWER(outcome) IN ('death', 'deceased', 'expired') THEN 1 ELSE 0 END) AS mortality_count,
    ROUND(
        100.0 * SUM(CASE WHEN LOWER(outcome) IN ('death', 'deceased', 'expired') THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS mortality_rate_pct
FROM final_admissions
GROUP BY region, age_group
ORDER BY mortality_rate_pct DESC;

-- Q3. Average Length of Stay by hospital
SELECT
    hospital_name,
    ROUND(AVG(length_of_stay_days), 2) AS average_length_of_stay
FROM final_admissions
GROUP BY hospital_name
ORDER BY average_length_of_stay DESC;

-- Q4. Average Daily Discharge Rate
SELECT
    EXTRACT(DOW FROM discharge_date) AS discharge_day_number,
    TO_CHAR(discharge_date, 'Day') AS discharge_day_name,
    COUNT(*) AS discharge_count,
    ROUND(COUNT(*) * 1.0 / COUNT(DISTINCT discharge_date), 2) AS avg_daily_discharge_rate
FROM final_admissions
GROUP BY EXTRACT(DOW FROM discharge_date), TO_CHAR(discharge_date, 'Day')
ORDER BY discharge_day_number;

-- Q5. Discharge distribution by age group and day of week
SELECT
    age_group,
    TO_CHAR(discharge_date, 'Day') AS discharge_day_name,
    COUNT(*) AS discharge_count
FROM final_admissions
GROUP BY age_group, TO_CHAR(discharge_date, 'Day')
ORDER BY age_group, discharge_count DESC;
