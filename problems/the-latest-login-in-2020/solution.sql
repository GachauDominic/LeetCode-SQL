-- Write your PostgreSQL query statement below
SELECT
    user_id,
    MAX(time_stamp) AS last_stamp
FROM Logins
WHERE time_stamp >= '2020-01-01'
  AND time_stamp < '2021-01-01'
GROUP BY user_id;

/*
SELECT
    user_id,
    MAX(time_stamp) AS last_stamp
FROM Logins
WHERE EXTRACT(YEAR FROM time_stamp) = 2020
GROUP BY user_id;
*/

/*
SELECT
    user_id,
    MAX(time_stamp) AS last_stamp
FROM Logins
WHERE DATE_TRUNC('year', time_stamp) = TIMESTAMP '2020-01-01'
GROUP BY user_id;
*/

/*
WITH Logins2020 AS (
    SELECT
        user_id,
        time_stamp
    FROM Logins
    WHERE time_stamp >= '2020-01-01'
      AND time_stamp < '2021-01-01'
)
SELECT
    user_id,
    MAX(time_stamp) AS last_stamp
FROM Logins2020
GROUP BY user_id;
*/

/*
SELECT
    user_id,
    time_stamp AS last_stamp
FROM (
    SELECT
        user_id,
        time_stamp,
        ROW_NUMBER() OVER (
            PARTITION BY user_id
            ORDER BY time_stamp DESC
        ) AS rn
    FROM Logins
    WHERE time_stamp >= '2020-01-01'
      AND time_stamp < '2021-01-01'
) AS ranked_logins
WHERE rn = 1;
*/
