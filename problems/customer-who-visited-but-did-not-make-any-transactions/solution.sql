-- Write your PostgreSQL query statement below
SELECT
    v.customer_id,
    COUNT(*) AS count_no_trans
FROM Visits v
LEFT JOIN Transactions t
    ON v.visit_id = t.visit_id
WHERE t.transaction_id IS NULL
GROUP BY v.customer_id;

/*
SELECT
    v.customer_id,
    COUNT(*) AS count_no_trans
FROM Visits v
WHERE NOT EXISTS (
    SELECT 1
    FROM Transactions t
    WHERE t.visit_id = v.visit_id
)
GROUP BY v.customer_id;
*/

/*
SELECT
    customer_id,
    COUNT(*) AS count_no_trans
FROM Visits
WH*RE visit_id NOT IN (
    SELECT vi*it_id
    FROM Transactions
    WH*RE visit_id IS NOT NULL
)
GROUP BY*customer_id;
*/

/*
WITH NoTransactionVisi*s AS (
    SELECT
        v.visit_*d,
        v.customer_id
    FROM Visits v
    LEFT JOIN Transactions t
        ON v.visit_id = t.visit_id
    WHERE t.transaction_id IS NULL
)
SELECT
    customer_id,
    COUNT(*) AS count_no_trans
FROM NoTransactionVisits
GROUP BY customer_id;
*/