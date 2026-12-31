-- Write your PostgreSQL query statement below
SELECT employee_id
FROM Employees
WHERE salary < 30000
  AND manager_id IS NOT NULL
  AND manager_id NOT IN (
      SELECT employee_id
      FROM Employees
  )
ORDER BY employee_id;

/*
SELECT
    e.employee_id
FROM Employees e
WHERE e.salary < 30000
  AND e.manager_id IS NOT NULL
  AND NOT EXISTS (
      SELECT 1
      FROM Employees m
      WHERE m.employee_id = e.manager_id
  )
ORDER BY e.employee_id;
*/

/*
SELECT
    e.employee_id
FROM Employees e
LEFT JOIN Employees m
    ON e.manager_id = m.employee_id
WHERE e.salary < 30000
  AND e.manager_id IS NOT NULL
  AND m.employee_id IS NULL
ORDER BY e.employee_id;
*/

/*
SELECT
    e.employee_id
FROM Employees e
LEFT JOIN Employees m
    ON e.manager_id = m.employee_id
WHERE e.salary < 30000
  AND e.manager_id IS NOT NULL
  AND m.employee_id IS NULL
ORDER BY e.employee_id;
*/

/*
WITH LowSalaryEmployees AS (
    SELECT
        employee_id,
        manager_id
    FROM Employees
    WHERE salary < 30000
      AND manager_id IS NOT NULL
)
SELECT
    l.employee_id
FROM LowSalaryEmployees l
LEFT JOIN Employees m
    ON l.manager_id = m.employee_id
WHERE m.employee_id IS NULL
ORDER BY l.employee_id;
*/

/*
WITH ExistingManagers AS (
    SELECT employee_id
    FROM Employees
)
SELECT
    employee_id
FROM Employees
WHERE salary < 30000
  AND manager_id IS NOT NULL
  AND manager_id NOT IN (
      SELECT employee_id
      FROM ExistingManagers
  )
ORDER BY employee_id;
*/