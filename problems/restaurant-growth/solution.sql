-- Write your PostgreSQL query statement below
WITH daily_sales AS (
    SELECT
        visited_on,
        SUM(amount) AS daily_amount
    FROM Customer
    GROUP BY visited_on
)
SELECT
    visited_on,
    amount,
    ROUND(amount::numeric / 7, 2) AS average_amount
FROM (
    SELECT
        visited_on,
        SUM(daily_amount) OVER (
            ORDER BY visited_on
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ) AS amount,
        ROW_NUMBER() OVER (
            ORDER BY visited_on
        ) AS rn
    FROM daily_sales
) t
WHERE rn >= 7
ORDER BY visited_on;

/*
WITH daily_sales AS (
    SELECT
        visited_on,
        SUM(amount) AS daily_amount
    FROM Customer
    GROUP BY visited_on
)
SELECT
    d1.visited_on,
    SUM(d2.daily_amount) AS amount,
    ROUND(
        SUM(d2.daily_amount)::numeric / 7,
        2
    ) AS average_amount
FROM daily_sales d1
JOIN daily_sales d2
    ON d2.visited_on BETWEEN
       d1.visited_on - INTERVAL '6 days'
       AND d1.visited_on
GROUP BY d1.visited_on
HAVING COUNT(*) = 7
ORDER BY d1.visited_on;
*/

/*
WITH daily_sales AS (
    SELECT
        visited_on,
        SUM(amount) AS daily_amount
    FROM Customer
    GROUP BY visited_on
)
SELECT
    d1.visited_on,
    (
        SELECT SUM(d2.daily_amount)
        FROM daily_sales d2
        WHERE d2.visited_on BETWEEN
              d1.visited_on - INTERVAL '6 days'
              AND d1.visited_on
    ) AS amount,
    ROUND(
        (
            SELECT SUM(d2.daily_amount)
            FROM daily_sales d2
            WHERE d2.visited_on BETWEEN
                  d1.visited_on - INTERVAL '6 days'
                  AND d1.visited_on
        )::numeric / 7,
        2
    ) AS average_amount
FROM daily_sales d1
WHERE (
    SELECT COUNT(*)
    FROM daily_sales d2
    WHERE d2.visited_on BETWEEN
          d1.visited_on - INTERVAL '6 days'
          AND d1.visited_on
) = 7
ORDER BY d1.visited_on;
*/