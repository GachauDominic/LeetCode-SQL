-- Write your PostgreSQL query statement below
SELECT
    employee_id,
    department_id
FROM Employee
WHERE primary_flag = 'Y'

UNION

SELECT
    employee_id,
    department_id
FROM Employee
GROUP BY employee_id, department_id
HAVING employee_id IN (
    SELECT employee_id
    FROM Employee
    GROUP BY employee_id
    HAVING COUNT(*) = 1
);

/*
SELECT
    employee_id,
    department_id
FROM Employee e
WHERE primary_flag = 'Y'
   OR (
       SELECT COUNT(*)
       FROM Employee e2
       WHERE e2.employee_id = e.employee_id
   ) = 1;
*/

/*
SELECT
    employee_id,
    department_id
FROM (
    SELECT
        employee_id,
        department_id,
        primary_flag,
        COUNT(*) OVER (
            PARTITION BY employee_id
        ) AS department_count
    FROM Employee
) AS e
WHERE primary_flag = 'Y'
   OR department_count = 1;
*/

/*
WITH DepartmentCounts AS (
    SELECT
        employee_id,
        COUNT(*) AS total_departments
    FROM Employee
    GROUP BY employee_id
)
SELECT
    e.employee_id,
    e.department_id
FROM Employee e
JOIN DepartmentCounts d
    ON e.employee_id = d.employee_id
WHERE e.primary_flag = 'Y'
   OR d.total_departments = 1;
*/

/*
SELECT
    e.employee_id,
    e.department_id
FROM Employee e
WHERE e.primary_flag = 'Y'
   OR NOT EXISTS (
       SELECT 1
       FROM Employee e2
       WHERE e2.employee_id = e.employee_id
         AND e2.department_id <> e.department_id
   );
*/

/*
SELECT DISTINCT ON (employee_id)
    employee_id,
    department_id
FROM Employee
ORDER BY
    employee_id,
    -- CASE WHEN primary_flag = 'Y' THEN 0 ELSE 1 END;
*/