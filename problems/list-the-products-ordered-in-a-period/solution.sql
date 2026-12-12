-- Write your PostgreSQL query statement below
SELECT
    p.product_name,
    SUM(o.unit) AS unit
FROM Products p
JOIN Orders o
    ON p.product_id = o.product_id
WHERE o.order_date BETWEEN '2020-02-01' AND '2020-02-29'
GROUP BY
    p.product_id,
    p.product_name
HAVING SUM(o.unit) >= 100;

/*
WITH FebruarySales AS (
    SELECT
        product_id,
        SUM(unit) AS total_units
    FROM Orders
    WHERE order_date BETWEEN '2020-02-01' AND '2020-02-29'
    GROUP BY product_id
)
SELECT
    p.product_name,
    f.total_units AS unit
FROM Products p
JOIN FebruarySales f
    ON p.product_id = f.product_id
WHERE f.total_units >= 100;
*/

/*
SELECT
    p.product_name,
    s.total_units AS unit
FROM Products p
JOIN (
    SELECT
        product_id,
        SUM(unit) AS total_units
    FROM Orders
    WHERE order_date BETWEEN '2020-02-01' AND '2020-02-29'
    GROUP BY product_id
) s
ON p.product_id = s.product_id
WHERE s.total_units >= 100;
*/

/*
SELECT
    p.product_name,
    SUM(o.unit) AS unit
FROM Products p
JOIN Orders o
    ON p.product_id = o.product_id
WHERE EXTRACT(YEAR FROM o.order_date) = 2020
  AND EXTRACT(MONTH FROM o.order_date) = 2
GROUP BY
    p.product_id,
    p.product_name
HAVING SUM(o.unit) >= 100;
*/