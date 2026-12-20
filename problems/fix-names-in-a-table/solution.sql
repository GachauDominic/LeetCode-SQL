-- Write your PostgreSQL query statement below
SELECT
    user_id,
    INITCAP(LOWER(name)) AS name
FROM Users
ORDER BY user_id;

/*
SELECT
    user_id,
    UPPER(LEFT(name, 1)) ||
    LOWER(SUBSTRING(name FROM 2)) AS name
FROM Users
ORDER BY user_id;
*/

/*
SELECT
    user_id,
    UPPER(SUBSTRING(name FROM 1 FOR 1)) ||
    LOWER(SUBSTRING(name FROM 2)) AS name
FROM Users
ORDER BY user_id;
*/

/*
SELECT
    user_id,
    CONCAT(
        UPPER(LEFT(name, 1)),
        LOWER(RIGHT(name, LENGTH(name) - 1))
    ) AS name
FROM Users
ORDER BY user_id;
*/