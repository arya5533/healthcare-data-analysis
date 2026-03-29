CREATE TABLE healthcare (
    name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    blood_type VARCHAR(10),
    medical_condition VARCHAR(100),
    date_of_admission DATE,
    doctor VARCHAR(100),
    hospital VARCHAR(150),
    insurance_provider VARCHAR(100),
    billing_amount NUMERIC,
    room_number INT,
    admission_type VARCHAR(50),
    discharge_date DATE,
    medication VARCHAR(100),
    test_results VARCHAR(50)
);
SELECT * FROM healthcare;

SELECT COUNT (*) FROM healthcare

SELECT AVG(age) FROM healthcare

SELECT MIN(age), MAX(age) FROM healthcare;

SELECT SUM(billing_amount) FROM healthcare;

-- Check how names will look after fixing
SELECT name, INITCAP(name) AS fixed_name
FROM healthcare;

-- Fix names to proper case
UPDATE healthcare
SET name = INITCAP(name);

SELECT name FROM healthcare; --checking proper name

SELECT DISTINCT gender FROM healthcare; --checking gender

SELECT name, age, COUNT(*)-- check duplicate
FROM healthcare
GROUP BY name, age
HAVING COUNT(*) > 1;

DELETE FROM healthcare  --delete duplicate
WHERE ctid NOT IN (
    SELECT MIN(ctid)
    FROM healthcare
    GROUP BY name, age, gender
);

-- Diseases with more than 50 patients
SELECT medical_condition, COUNT(*) AS total
FROM healthcare
GROUP BY medical_condition
HAVING COUNT(*) > 50;

-- Hospitals with more than 100 patients
SELECT hospital, COUNT(*) AS total_patients
FROM healthcare
GROUP BY hospital
HAVING COUNT(*) > 100;

SELECT medical_condition, COUNT(*) --dses wise patient
FROM healthcare
GROUP BY medical_condition
ORDER BY COUNT(*) DESC;

SELECT gender, COUNT(*) --gndr wise count
FROM healthcare
GROUP BY gender;

SELECT hospital, COUNT(*)  --hospital wise patient
FROM healthcare
GROUP BY hospital
ORDER BY COUNT(*) DESC;

SELECT hospital, AVG(billing_amount) --avg billing per hospital
FROM healthcare
GROUP BY hospital
ORDER BY AVG(billing_amount) DESC;

SELECT name, billing_amount  --expnsv patient
FROM healthcare
ORDER BY billing_amount DESC
LIMIT 10;

SELECT EXTRACT(YEAR FROM date_of_admission) AS year, COUNT(*) --year wise addm
FROM healthcare
GROUP BY year
ORDER BY year;

-- Female patients (age 25–45) from Delhi or Mumbai
SELECT name, age, gender
FROM healthcare
WHERE gender = 'Female'
  AND age BETWEEN 25 AND 45;

  -- Rank patients by billing
SELECT name, billing_amount,
       RANK() OVER (ORDER BY billing_amount DESC) AS rank
FROM healthcare;

  SELECT STDDEV(billing_amount) FROM healthcare; --stendrddeviation
  SELECT VARIANCE(billing_amount) FROM healthcare; --variance
--median
  SELECT PERCENTILE_CONT(0.5) 
WITHIN GROUP (ORDER BY billing_amount) 
FROM healthcare;

-- Avg billing per hospital
SELECT hospital, AVG(billing_amount), STDDEV(billing_amount)
FROM healthcare
GROUP BY hospital;

-- Full statistical summary
SELECT 
    AVG(billing_amount) AS avg,
    MIN(billing_amount) AS min,
    MAX(billing_amount) AS max,
    STDDEV(billing_amount) AS std_dev
FROM healthcare;