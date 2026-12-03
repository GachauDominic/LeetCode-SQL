-- Write your PostgreSQL query statement below
SELECT
    p.product_name,
    s.year,
    s.price
FROM Sales s
JOIN Product p
    ON s.product_id = p.product_id;

/*
SELECT
    p.product_name,
    s.year,
    s.price
FROM Sales s
INNER JOIN Product p
    ON p.product_id = s.product_id;
*/

/*
WITH SalesInfo AS (
    SELECT
        p.product_name,
        s.year,
        s.price
    FROM Sales s
    JOIN Product p
        ON s.product_id = p.product_id
)
SELECT *
FROM SalesInfo;
*/

/*
SELECT
    product_name,
    year,
    price
FROM (
    SELECT
        p.product_name,
        s.year,
        s.price
    FROM Sales s
    JOIN Product p
        ON s.product_id = p.product_id
) t;
*/