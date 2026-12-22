-- Write your PostgreSQL query statement below
SELECT
    event_day AS day,
    emp_id,
    SUM(out_time - in_time) AS total_time
FROM Employees
GROUP BY event_day, emp_id;

/*
SELECT
    day,
    emp_id,
    SUM(time_spent) AS total_time
FROM (
    SELECT
        event_day AS day,
        emp_id,
        out_time - in_time AS time_spent
    FROM Employees
) AS employee_time
GROUP BY day, emp_id;
*/

/*
-- Write your PostgreSQL query statement below
SELECT
    e.event_day AS day,
    e.emp_id,
    SUM(e.out_time) - SUM(e.in_time) AS total_time 
FROM
    employees e
GROUP BY e.event_day , e.emp_id
*/

/*
WITH EmployeeDuration AS (
    SELECT
        event_day,
        emp_id,
        out_time - in_time AS duration
    FROM Employees
)
SELECT
    event_day AS day,
    emp_id,
    SUM(duration) AS total_time
FROM EmployeeDuration
GROUP BY event_day, emp_id;
*/