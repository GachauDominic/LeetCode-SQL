-- Write your PostgreSQL query statement below
SELECT
    s.product_id,
    s.year AS first_year,
    s.quantity,
    s.price
FROM Sales s
JOIN (
    SELECT
        product_id,
        MIN(year) AS first_year
    FROM Sales
    GROUP BY product_id
) f
ON s.product_id = f.product_id
AND s.year = f.first_year;

/*
SELECT
    product_id,
    year AS first_year,
    quantity,
    price
FROM Sales s
WHERE year = (
    SELECT MIN(year)
    FROM Sales
    WHERE product_id = s.product_id
);
*/

/*
WITH FirstYear AS (
    SELECT
        product_id,
        MIN(year) AS first_year
    FROM Sales
    GROUP BY product_id
)
SELECT
    s.product_id,
    s.year AS first_year,
    s.quantity,
    s.price
FROM Sales s
JOIN FirstYear f
    ON s.product_id = f.product_id
   AND s.year = f.first_year;
*/

/*
SELECT
    product_id,
    year AS first_year,
    quantity,
    price
FROM (
    SELECT
        product_id,
        year,
        quantity,
        price,
        DENSE_RANK() OVER (
            PARTITION BY product_id
            ORDER BY year
        ) AS rnk
    FROM Sales
) t
WHERE rnk = 1;
*/

/*
SELECT
    product_id,
    year AS first_year,
    quantity,
    price
FROM (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY product_id
            ORDER BY year
        ) AS rn
    FROM Sales
) t
WHERE rn = 1;
*/