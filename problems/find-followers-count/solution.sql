-- Write your PostgreSQL query statement below
SELECT
    user_id,
    COUNT(*) AS followers_count
FROM Followers
GROUP BY user_id
ORDER BY user_id ASC;

/*
SELECT
    user_id,
    COUNT(DISTINCT follower_id) AS followers_count
FROM Followers
GROUP BY user_id
ORDER BY user_id;
*/

/*
WITH FollowerCounts AS (
    SELECT
        user_id,
        COUNT(*) AS followers_count
    FROM Followers
    GROUP BY user_id
)
SELECT
    user_id,
    followers_count
FROM FollowerCounts
ORDER BY user_id;
*/

/*
SELECT
    user_id,
    followers_count
FROM (
    SELECT
        user_id,
        COUNT(*) AS followers_count
    FROM Followers
    GROUP BY user_id
) t
ORDER BY user_id;
*/

/*
SELECT DISTINCT
    user_id,
    COUNT(*) OVER (
        PARTITION BY user_id
    ) AS followers_count
FROM Followers
ORDER BY user_id;
*/