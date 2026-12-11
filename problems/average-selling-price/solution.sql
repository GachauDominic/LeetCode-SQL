-- Write your PostgreSQL query statement below
SELECT
    p.product_id,
    ROUND(
        COALESCE(
            SUM(u.units * p.price)::numeric
            / NULLIF(SUM(u.units), 0),
            0
        ),
        2
    ) AS average_price
FROM Prices p
LEFT JOIN UnitsSold u
    ON p.product_id = u.product_id
   AND u.purchase_date BETWEEN p.start_date
                           AND p.end_date
GROUP BY p.product_id;

/*
SELECT
    product_id,
    ROUND(
        COALESCE(
            SUM(total_value)::numeric
            / NULLIF(SUM(total_units), 0),
            0
        ),
        2
    ) AS average_price
FROM (
    SELECT
        p.product_id,
        u.units * p.price AS total_value,
        u.units AS total_units
    FROM Prices p
    LEFT JOIN UnitsSold u
        ON p.product_id = u.product_id
       AND u.purchase_date BETWEEN p.start_date
                               AND p.end_date
) t
GROUP BY product_id;
*/

/*
WITH SalesValue AS (
    SELECT
        p.product_id,
        u.units,
        p.price
    FROM Prices p
    LEFT JOIN UnitsSold u
        ON p.product_id = u.product_id
       AND u.purchase_date BETWEEN p.start_date
                               AND p.end_date
)
SELECT
    product_id,
    ROUND(
        COALESCE(
            SUM(units * price)::numeric
            / NULLIF(SUM(units), 0),
            0
        ),
        2
    ) AS average_price
FROM SalesValue
GROUP BY product_id;
*/