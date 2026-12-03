-- Write your PostgreSQL query statement below
SELECT
    p.project_id,
    ROUND(AVG(e.experience_years)::numeric, 2) AS average_years
FROM Project p
JOIN Employee e
    ON p.employee_id = e.employee_id
GROUP BY p.project_id;

/*
WITH ProjectExperience AS (
    SELECT
        p.project_id,
        e.experience_years
    FROM Project p
    JOIN Employee e
        ON p.employee_id = e.employee_id
)
SELECT
    project_id,
    ROUND(AVG(experience_years)::numeric, 2) AS average_years
FROM ProjectExperience
GROUP BY project_id;
*/

/*
SELECT
    project_id,
    ROUND(AVG(experience_years)::numeric, 2) AS average_years
FROM (
    SELECT
        p.project_id,
        e.experience_years
    FROM Project p
    JOIN Employee e
        ON p.employee_id = e.employee_id
) t
GROUP BY project_id;
*/

/*
SELECT DISTINCT
    p.project_id,
    ROUND(
        (
            SELECT AVG(e.experience_years)
            FROM Project p2
            JOIN Employee e
                ON p2.employee_id = e.employee_id
            WHERE p2.project_id = p.project_id
        )::numeric,
        2
    ) AS average_years
FROM Project p;
*/