-- Write your PostgreSQL query statement below
SELECT *
FROM Users
WHERE mail ~ '^[A-Za-z][A-Za-z0-9_.-]*@leetcode\.com$';

/*
SELECT *
FROM Users
WHERE mail SIMILAR TO
'[A-Za-z][A-Za-z0-9_.-]*@leetcode\.com';
*/

/*
SELECT *
FROM Users
WHERE mail LIKE '%@leetcode.com'
  AND mail ~ '^[A-Za-z]'
  AND mail ~ '^[A-Za-z][A-Za-z0-9_.-]*@leetcode\.com$';
*/

/*
WITH ValidEmails AS (
    SELECT *
    FROM Users
    WHERE mail ~
          '^[A-Za-z][A-Za-z0-9_.-]*@leetcode\.com$'
)
SELECT *
FROM ValidEmails;
*/

/*
SELECT *
FROM Users
WHERE regexp_like(
    mail,
    '^[A-Za-z][A-Za-z0-9_.-]*@leetcode\.com$'
);
*/