-- Write your PostgreSQL query statement below
SELECT
    u.user_id AS buyer_id,
    u.join_date,
    COUNT(o.order_id) AS orders_in_2019
FROM Users u
LEFT JOIN Orders o
    ON u.user_id = o.buyer_id
   AND EXTRACT(YEAR FROM o.order_date) = 2019
GROUP BY u.user_id, u.join_date;

/*
SELECT
    u.user_id AS buyer_id,
    u.join_date,
    COUNT(o.order_id) AS orders_in_2019
FROM Users u
LEFT JOIN Orders o
    ON u.user_id = o.buyer_id
   AND o.order_date BETWEEN '2019-01-01'
                        AND '2019-12-31'
GROUP BY u.user_id, u.join_date;
*/

/*
WITH Orders2019 AS (
    SELECT
        buyer_id,
        COUNT(*) AS order_count
    FROM Orders
    WHERE order_date BETWEEN '2019-01-01'
                         AND '2019-12-31'
    GROUP BY buyer_id
)
SELECT
    u.user_id AS buyer_id,
    u.join_date,
    COALESCE(o.order_count, 0) AS orders_in_2019
FROM Users u
LEFT JOIN Orders2019 o
    ON u.user_id = o.buyer_id;
*/

/*
SELECT
    u.user_id AS buyer_id,
    u.join_date,
    (
        SELECT COUNT(*)
        FROM Orders o
        WHERE o.buyer_id = u.user_id
          AND o.order_date BETWEEN '2019-01-01'
                               AND '2019-12-31'
    ) AS orders_in_2019
FROM Users u;
*/
