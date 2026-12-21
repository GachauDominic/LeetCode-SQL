-- Write your PostgreSQL query statement below
SELECT
    m.employee_id,
    m.name,
    COUNT(e.employee_id) AS reports_count,
    ROUND(AVG(e.age)) AS average_age
FROM Employees m
JOIN Employees e
    ON m.employee_id = e.reports_to
GROUP BY m.employee_id, m.name
ORDER BY m.employee_id;

/*
WITH ManagerStats AS (
    SELECT
        reports_to,
        COUNT(*) AS reports_count,
        ROUND(AVG(age)) AS average_age
    FROM Employees
    WHERE reports_to IS NOT NULL
    GROUP BY reports_to
)
SELECT
    m.employee_id,
    m.name,
    s.reports_count,
    s.average_age
FROM Employees m
JOIN ManagerStats s
    ON m.employee_id = s.reports_to
ORDER BY m.employee_id;
*/

/*
SELECT
    m.employee_id,
    m.name,
    s.reports_count,
    s.average_age
FROM Employees m
JOIN (
    SELECT
        reports_to,
        COUNT(*) AS reports_count,
        ROUND(AVG(age)) AS average_age
    FROM Employees
    WHERE reports_to IS NOT NULL
    GROUP BY reports_to
) s
    ON m.employee_id = s.reports_to
ORDER BY m.employee_id;
*/

/*
SELECT
    m.employee_id,
    m.name,
    COUNT(e.employee_id) AS reports_count,
    ROUND(AVG(e.age)) AS average_age
FROM Employees m
LEFT JOIN Employees e
    ON m.employee_id = e.reports_to
GROUP BY m.employee_id, m.name
HAVING COUNT(e.employee_id) >= 1
ORDER BY m.employee_id;
*/

/*
SELECT
    m.employee_id,
    m.name,
    (
        SELECT COUNT(*)
        FROM Employees e
        WHERE e.reports_to = m.employee_id
    ) AS reports_count,
    (
        SELECT ROUND(AVG(e.age))
        FROM Employees e
        WHERE e.reports_to = m.employee_id
    ) AS average_age
FROM Employees m
WHERE EXISTS (
    SELECT 1
    FROM Employees e
    WHERE e.reports_to = m.employee_id
)
ORDER BY m.employee_id;
*/
