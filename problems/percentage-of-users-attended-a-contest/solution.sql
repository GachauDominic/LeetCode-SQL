-- Write your PostgreSQL query statement below
SELECT
    contest_id,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Users),
        2
    ) AS percentage
FROM Register
GROUP BY contest_id
ORDER BY
    percentage DESC,
    contest_id ASC;

/*
SELECT
    contest_id,
    ROUND(
        COUNT(DISTINCT user_id) * 100.0 /
        (SELECT COUNT(*) FROM Users),
        2
    ) AS percentage
FROM Register
GROUP BY contest_id
ORDER BY
    percentage DESC,
    contest_id ASC;
*/

/*
WITH TotalUsers AS (
    SELECT COUNT(*) AS total_users
    FROM Users
),
ContestRegistrations AS (
    SELECT
        contest_id,
        COUNT(*) AS registered_users
    FROM Register
    GROUP BY contest_id
)
SELECT
    c.contest_id,
    ROUND(
        c.registered_users * 100.0 /
        t.total_users,
        2
    ) AS percentage
FROM ContestRegistrations c
CROSS JOIN TotalUsers t
ORDER BY
    percentage DESC,
    c.contest_id ASC;
*/

/*
SELECT
    contest_id,
    ROUND(
        registered_users * 100.0 /
        (SELECT COUNT(*) FROM Users),
        2
    ) AS percentage
FROM (
    SELECT
        contest_id,
        COUNT(*) AS registered_users
    FROM Register
    GROUP BY contest_id
) t
ORDER BY
    percentage DESC,
    contest_id ASC;
*/

/*
SELECT
    r.contest_id,
    ROUND(
        COUNT(u.user_id) * 100.0 /
        (SELECT COUNT(*) FROM Users),
        2
    ) AS percentage
FROM Register r
JOIN Users u
    ON r.user_id = u.user_id
GROUP BY r.contest_id
ORDER BY
    percentage DESC,
    r.contest_id ASC;
*/    