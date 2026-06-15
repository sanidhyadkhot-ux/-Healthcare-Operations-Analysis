-- Healthcare Operations Analysis
-- 01_create_schema.sql
-- SQL dialect: PostgreSQL-friendly

DROP TABLE IF EXISTS hospital_admissions_raw;

CREATE TABLE hospital_admissions_raw (
    admission_id        VARCHAR(50),
    patient_id          VARCHAR(50),
    hospital_name       VARCHAR(150),
    region              VARCHAR(100),
    patient_age         INTEGER,
    gender              VARCHAR(20),
    admission_date      DATE,
    discharge_date      DATE,
    admission_type      VARCHAR(50),
    diagnosis           VARCHAR(150),
    outcome             VARCHAR(50)
);

-- PostgreSQL load example:
-- COPY hospital_admissions_raw
-- FROM '/absolute/path/to/data/raw/hospital_admissions.csv'
-- DELIMITER ',' CSV HEADER;
