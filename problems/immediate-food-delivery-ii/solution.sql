-- Write your PostgreSQL query statement below
SELECT
    ROUND(
        AVG(
            CASE
                WHEN d.order_date = d.customer_pref_delivery_date
                THEN 1
                ELSE 0
            END
        ) * 100,
        2
    ) AS immediate_percentage
FROM Delivery d
JOIN (
    SELECT
        customer_id,
        MIN(order_date) AS first_order
    FROM Delivery
    GROUP BY customer_id
) f
ON d.customer_id = f.customer_id
AND d.order_date = f.first_order;

/*
WITH FirstOrders AS (
    SELECT
        customer_id,
        MIN(order_date) AS first_order
    FROM Delivery
    GROUP BY customer_id
)
SELECT
    ROUND(
        AVG(
            CASE
                WHEN d.order_date = d.customer_pref_delivery_date
                THEN 1
                ELSE 0
            END
        ) * 100,
        2
    ) AS immediate_percentage
FROM Delivery d
JOIN FirstOrders f
    ON d.customer_id = f.customer_id
   AND d.order_date = f.first_order;
*/

/*
WITH RankedOrders AS (
    SELECT *,
           ROW_NUMBER() OVER (
 *             PARTITION BY customer*id
               ORDER BY order_d*te
           ) AS rn
    FROM Del*very
)
SELECT
    ROUND(
        A*G(
            CASE
              * WHEN order_date = customer_pref_d*livery_date
                THEN 1*                ELSE 0
           *END
        ) * 100,
        2
   *) AS immediate_percentage
FROM Ran*edOrders
WHERE rn = 1;
*/

/*
WITH FirstOrders AS (
    SELECT *
    FROM (
        SELECT *,
               ROW_NUMBER() OVER (
                   PARTITION BY customer_id
                   ORDER BY order_date
               ) AS rn
        FROM Delivery
    ) t
    WHERE rn = 1
)
SELECT
    ROUND(
        100.0 *
        COUNT(*) FILTER (
            WHERE order_date = customer_pref_delivery_date
        )
        / COUNT(*),
        2
    ) AS immediate_percentage
FROM FirstOrders;
*/