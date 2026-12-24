-- Write your PostgreSQL query statement below
SELECT product_id
FROM Products
WHERE low_fats = 'Y'
  AND recyclable = 'Y';

/*
SELECT product_id
FROM Products
WHERE low_fats IN ('Y')
  AND recyclable IN ('Y');
*/

/*
SELECT product_id
FROM Products
WHERE CASE
    WHEN low_fats = 'Y'
     AND recyclable = 'Y'
    THEN TRUE
    ELSE FALSE
END;
*/

/*
SELECT product_id
FROM (
    SELECT *
    FROM Products
    WHERE low_fats = 'Y'
) AS LowFatProducts
WHERE recyclable = 'Y';
*/

/*
WITH LowFatProducts AS (
    SELECT *
    FROM Products
    WHERE low_fats = 'Y'
)
SELECT product_id
FROM LowFatProducts
WHERE recyclable = 'Y';
*/