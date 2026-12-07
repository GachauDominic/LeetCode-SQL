-- Write your PostgreSQL query statement below
SELECT
    activity_date AS day,
    COUNT(DISTINCT user_id) AS active_users
FROM Activity
WHERE activity_date BETWEEN '2019-06-28' AND '2019-07-27'
GROUP BY activity_date;

/*
WITH DailyActivity AS (
    SELECT
        activity_date,
        user_id
    FROM Activity
    WHERE activity_date BETWEEN '2019-06-28' AND '2019-07-27'
)
SELECT
    activity_date AS day,
    COUNT(DISTINCT user_id) AS active_users
FROM DailyActivity
GROUP BY activity_date;
*/

/*
SELECT
    activity_date AS day,
    COUNT(*) AS active_users
FROM (
    SELE*T DISTINCT
        activity_date,
*       user_id
    FROM Activity
    WHERE activity_date BETWEEN '201*-06-28' AND '2019-07-27'
) t
GROUP*BY activity_date;
*/