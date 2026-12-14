-- Write your PostgreSQL query statement below
SELECT
    sell_date,
    COUNT(DISTINCT product) AS num_sold,
    STRING_AGG(
        DISTINCT product,
        ',' ORDER BY product
    ) AS products
FROM Activities
GROUP BY sell_date
ORDER BY sell_date;

/*
WITH ProductSales AS (
    SELECT
        sell_date,
        product
    FROM Activities
)
SELECT
    sell_date,
    COUNT(DISTINCT product) AS num_sold,
    STRING_AGG(
        DISTINCT product,
        ',' ORDER BY product
    ) AS products
FROM ProductSales
GROUP BY sell_date
ORDER BY sell_date;
*/

/*
WITH DistinctProducts AS (
    SELECT DISTINCT
        sell_date,
        product
    FROM Activities
)
SELECT
    sell_date,
    COUNT(*) AS num_sold,
    STRING_AGG(
        product,
        ',' ORDER BY product
    ) AS products
FROM DistinctProducts
GROUP BY sell_date
ORDER BY sell_date;
*/

/*
SELECT
    sell_date,
    COUNT(*) AS num_sold,
    STRING_AGG(
        product,
        ',' ORDER BY product
    ) AS products
FROM (
    SELECT DISTINCT
        sell_date,
        product
    FROM Activities
) t
GROUP BY sell_date
ORDER BY sell_date;
*/

/*
SELECT
    sell_date,
    COUNT(DISTINCT product) AS num_sold,
    ARRAY_TO_STRING(
        ARRAY_AGG(
            DISTINCT product
            ORDER BY product
        ),
        ','
    ) AS products
FROM Activities
GROUP BY sell_date
ORDER BY sell_date;
*/