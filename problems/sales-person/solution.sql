-- Write your PostgreSQL query statement below
SELECT name
FROM SalesPerson
WHERE sales_id NOT IN (
    SELECT o.sales_id
    FROM Orders o
    JOIN Company c
        ON o.com_id = c.com_id
    WHERE c.name = 'RED'
);

/*
SELECT s.name
FROM SalesPerson s
WHERE NOT EXISTS (
    SELECT 1
    FROM Orders o
    JOIN Company c
        ON o.com_id = c.com_id
    WHERE c.name = 'RED'
      AND o.sales_id = s.sales_id
);
*/

/*
SELECT s.name
FROM SalesPerson s
LEFT JOIN (
    SELECT DISTINCT o.sales_id
    FROM Orders o
    JOIN Company c
        ON o.com_id = c.com_id
    WHERE c.name = 'RED'
) r
ON s.sales_id = r.sales_id
WHERE r.sales_id IS NULL;
*/

/*
(PostgreSQL-specific):
SELECT name
FROM SalesPerson
EXCEPT
SELECT s.name
FROM SalesPerson s
JOIN Orders o
    ON s.sales_id = o.sales_id
JOIN Company c
    ON o.com_id = c.com_id
WHERE c.name = 'RED';
*/