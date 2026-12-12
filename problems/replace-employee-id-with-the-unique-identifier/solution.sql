-- Write your PostgreSQL query statement below
SELECT
    eu.unique_id,
    e.name
FROM Employees e
LEFT JOIN EmployeeUNI eu
    ON e.id = eu.id;

/*
SELECT
    eu.unique_id,
    e.name
FROM EmployeeUNI eu
RIGHT JOIN Employees e
    ON eu.id = e.id;
*/

/*
SELECT
    eu.unique_id,
    e.name
FROM Employees e
FULL OUTER JOIN EmployeeUNI eu
    ON e.id = eu.id
WHERE e.id IS NOT NULL;
*/

/*
SELECT
    (
        SELECT unique_id
        FROM EmployeeUNI eu
        WHERE eu.id = e.id
    ) AS unique_id,
    e.name
FROM Employees e;
*/