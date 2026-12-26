-- Write your PostgreSQL query statement below
SELECT
    employee_id,
    CASE
        WHEN employee_id % 2 = 1
         AND name NOT LIKE 'M%'
        THEN salary
        ELSE 0
    END AS bonus
FROM Employees
ORDER BY employee_id;

/*
SELECT
    employee_id,
    CASE
        WHEN employee_id % 2 <> 0
         AND LEFT(name, 1) <> 'M'
        THEN salary
        ELSE 0
    END AS bonus
FROM Employees
ORDER BY employee_id;
*/

/*
SELECT
    employee_id,
    CASE
        WHEN MOD(employee_id, 2) = 1
         AND SUBSTRING(name FROM 1 FOR 1) <> 'M'
        THEN salary
        ELSE 0
    END AS bonus
FROM Employees
ORDER BY employee_id;
*/

/*
WITH EmployeeBonus AS (
    SELECT
        employee_id,
        salary,
        CASE
            WHEN employee_id % 2 = 1
             AND name NOT LIKE 'M%'
            THEN TRUE
            ELSE FALSE
        END AS eligible
    FROM Employees
)
SELECT
    employee_id,
    CASE
        WHEN eligible THEN salary
        ELSE 0
    END AS bonus
FROM EmployeeBonus
ORDER BY employee_id;
*/

/*
SELECT
    employee_id,
    salary AS bonus
FROM Employees
WHERE employee_id % 2 = 1
  AND name NOT LIKE 'M%'

UNION ALL

SELECT
    employee_id,
    0 AS bonus
FROM Employees
WHERE employee_id % 2 = 0
   OR name LIKE 'M%'

ORDER BY employee_id;
*/
