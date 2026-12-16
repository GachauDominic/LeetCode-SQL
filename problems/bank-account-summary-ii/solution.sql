-- Write your PostgreSQL query statement below
SELECT
    u.name,
    SUM(t.amount) AS balance
FROM Users u
JOIN Transactions t
    ON u.account = t.account
GROUP BY u.account, u.name
HAVING SUM(t.amount) > 10000;

/*
WITH AccountBalances AS (
    SELECT
        account,
        SUM(amount) AS balance
    FROM Transactions
    GROUP BY account
)
SELECT
    u.name,
    a.balance
FROM Users u
JOIN AccountBalances a
    ON u.account = a.account
WHERE a.balance > 10000;
*/

/*
SELECT
    u.name,
    t.balance
FROM Users u
JOIN (
    SELECT
        account,
        SUM(amount) AS balance
    FROM Transactions
    GROUP BY account
) t
    ON u.account = t.account
WHERE t.balance > 10000;
*/

/*
SELECT
    u.name,
    (
        SELECT SUM(t.amount)
        FROM Transactions t
        WHERE t.account = u.account
    ) AS balance
FROM Users u
WHERE (
    SELECT SUM(t.amount)
    FROM Transactions t
    WHERE t.account = u.account
) > 10000;
*/