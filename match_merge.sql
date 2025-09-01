---------------------------------------------------
-- Healthcare 360 - Match & Merge Project
-- SQL Script: match_merge.sql
-- Author: Deepanshu Singh
---------------------------------------------------

-- Step 1: Preview data
SELECT * FROM patients LIMIT 10;

-- Step 2: Count total records
SELECT COUNT(*) AS total_records 
FROM patients;

-- Step 3: Find duplicates by Name + Age
SELECT Name, Age, COUNT(*) AS dup_count
FROM patients
GROUP BY Name, Age
HAVING COUNT(*) > 1;

-- Step 4: Find duplicates by Name + Age + Hospital
SELECT Name, Age, Hospital, COUNT(*) AS dup_count
FROM patients
GROUP BY Name, Age, Hospital
HAVING COUNT(*) > 1;

-- Step 5: Create standardized view
DROP VIEW IF EXISTS patients_standardized;

CREATE VIEW patients_standardized AS
SELECT 
    LOWER(TRIM(Name)) AS norm_name,
    Age,
    LOWER(TRIM(Hospital)) AS norm_hospital,
    LOWER(TRIM(Doctor)) AS norm_doctor,
    Date_of_Admission AS admission_date,
    Discharge_Date AS discharge_date,
    Insurance_Provider AS insurance_provider,
    Billing_Amount AS billing_amount,
    Medical_Condition AS medical_condition,
    Admission_Type AS admission_type,
    Room_Number AS room_number,
    Medication,
    Test_Results AS test_results
FROM patients;

-- Step 6: Detect duplicates after standardization
SELECT norm_name, Age, norm_hospital, COUNT(*) AS dup_count
FROM patients_standardized
GROUP BY norm_name, Age, norm_hospital
HAVING COUNT(*) > 1;

-- Step 7: Create Golden Records (latest admission record kept)
WITH ranked AS (
    SELECT *,
           ROW_NUMBER() OVER (
             PARTITION BY norm_name, Age, norm_hospital
             ORDER BY admission_date DESC
           ) AS rn
    FROM patients_standardized
)
SELECT * 
FROM ranked
WHERE rn = 1;
