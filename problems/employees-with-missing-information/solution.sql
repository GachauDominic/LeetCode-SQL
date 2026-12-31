-- Write your PostgreSQL query statement below
SELECT
    COALESCE(e.employee_id, s.employee_id) AS employee_id
FROM Employees e
FULL OUTER JOIN Salaries s
    ON e.employee_id = s.employee_id
WHERE e.employee_id IS NULL
   OR s.employee_id IS NULL
ORDER BY employee_id;

/*
SELECT employee_id
FROM Employees
WHERE employee_id NOT IN (
    SELECT employee_id
    FROM Salaries
)

UNION ALL

SELECT employee_id
FROM Salaries
WHERE employee_id NOT IN (
    SELECT employee_id
    FROM Employees
)

ORDER BY employee_id;
*/

/*
SELECT e.employee_id
FROM Employees e
WHERE NOT EXISTS (
    SELECT 1
    FROM Salaries s
    WHERE s.employee_id = e.employee_id
)

UNION ALL

SELECT s.employee_id
FROM Salaries s
WHERE NOT EXISTS (
    SELECT 1
    FROM Employees e
    WHERE e.employee_id = s.employee_id
)

ORDER BY employee_id;
*/

/*
SELECT employee_id
FROM (
    (SELECT employee_id FROM Employees
     EXCEPT
     SELECT employee_id FROM Salaries)

    UNION

    (SELECT employee_id FROM Salaries
     EXCEPT
     SELECT employee_id FROM Employees)
) AS missing_employees
ORDER BY employee_id;
*/

/*
SELECT e.employee_id
FROM Employees e
LEFT JOIN Salaries s
    ON e.employee_id = s.employee_id
WHERE s.employee_id IS NULL

UNION ALL

SELECT s.employee_id
FROM Salaries s
LEFT JOIN Employees e
    ON s.employee_id = e.employee_id
WHERE e.employee_id IS NULL

ORDER BY employee_id;
*/

/*
SELECT employee_id
FROM (
    SELECT employee_id FROM Employees
    UNION ALL
    SELECT employee_id FROM Salaries
) AS combined
GROUP BY employee_id
HAVING COUNT(*) = 1
ORDER BY employee_id;
*/

/*
SELECT
    CASE
        WHEN e.employee_id IS NULL THEN s.employee_id
        ELSE e.employee_id
    END AS employee_id
FROM Employees e
FULL OUTER JOIN Salaries s
    ON e.employee_id = s.employee_id
WHERE e.employee_id IS NULL
   OR s.employee_id IS NULL
ORDER BY employee_id;
*/