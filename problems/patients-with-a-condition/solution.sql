-- Write your PostgreSQL query statement below
SELECT
    patient_id,
    patient_name,
    conditions
FROM Patients
WHERE conditions LIKE 'DIAB1%'
   OR conditions LIKE '% DIAB1%';

/*
SELECT
    patient_id,
    patient_name,
    conditions
FROM Patients
WHERE conditions ~ '(^| )DIAB1';
*/

/*
SELECT
    patient_id,
    patient_name,
    conditions
FROM Patients
WHERE POSITION('DIAB1' IN conditions) = 1
   OR POSITION(' DIAB1' IN conditions) > 0;
*/

/*
SELECT
    patient_id,
    patient_name,
    conditions
FROM Patients
WHERE EXISTS (
    SELECT 1
    FROM unnest(string_to_array(conditions, ' ')) AS code
    WHERE code LIKE 'DIAB1%'
);
*/

/*
SELECT
    patient_id,
    patient_name,
    conditions
FROM Patients
WHERE conditions SIMILAR TO '(DIAB1%|% DIAB1%)';
*/