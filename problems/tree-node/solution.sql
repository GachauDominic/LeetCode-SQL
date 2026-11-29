-- Write your PostgreSQL query statement below
SELECT
    id,
    CASE
        WHEN p_id IS NULL THEN 'Root'
        WHEN id NOT IN (
            SELECT DISTINCT p_id
            FROM Tree
            WHERE p_id IS NOT NULL
        ) THEN 'Leaf'
        ELSE 'Inner'
    END AS type
FROM Tree;

/*
SELECT
    t1.id,
    CASE
        WHEN t1.p_id IS NULL THEN 'Root'
        WHEN EXISTS (
            SELECT 1
            FROM Tree t2
            WHERE t2.p_id = t1.id
        ) THEN 'Inner'
        ELSE 'Leaf'
    END AS type
FROM Tree t1;
*/

/*
SELECT
    t1.id,
    CASE
        WHEN t1.p_id IS NULL THEN 'Root'
        WHEN t2.id IS NOT NULL THEN 'Inner'
        ELSE 'Leaf'
    END AS type
FROM Tree t1
LEFT JOIN Tree t2
    ON t1.id = t2.p_id
GROUP BY
    t1.id,
    t1.p_id,
    t2.id;
*/

/*
WITH Parents AS (
    SELECT DISTINCT p_id
    FROM Tree
    WHERE p_id IS NOT NULL
)
SELECT
    t.id,
    CASE
        WHEN t.p_id IS NULL THEN 'Root'
        WHEN t.id IN (
            SELECT p_id FROM Parents
        ) THEN 'Inner'
        ELSE 'Leaf'
    END AS type
FROM Tree t;
*/