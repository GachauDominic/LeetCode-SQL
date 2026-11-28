-- Write your PostgreSQL query statement below
SELECT
    id,
    COUNT(*) AS num
FROM (
    SELECT requester_id AS id
    FROM RequestAccepted

    UNION ALL

    SELECT accepter_id AS id
    FROM RequestAccepted
) t
GROUP BY id
ORDER BY num DESC
LIMIT 1;

/*
WITH Friends AS (
    SELECT requester_id AS id
    FROM RequestAccepted

    UNION ALL

    SELECT accepter_id
    FROM RequestAccepted
)
SELECT
    id,
    COUNT(*) AS num
FROM Friends
GROUP BY id
ORDER BY num DESC
LIMIT 1;
*/

/*
Follow-up: Return All People Tied for Most Friends

WITH Friends AS (
    SELECT requester_id AS id
    FROM RequestAccepted

    UNION ALL

    SELECT accepter_id
    FROM RequestAccepted
),
Counts AS (
    SELECT
        id,
        COUNT(*) AS num
    FROM Friends
    GROUP BY id
)
SELECT
    id,
    num
FROM Counts
WHERE num = (
    SELECT MAX(num)
    FROM Counts
);

Alternative with RANK():
WITH Friends AS (
    SELECT requester_id AS id
    FROM RequestAccepted

    UNION ALL

    SELECT accepter_id
    FROM RequestAccepted
),
Counts AS (
    SELECT
        id,
        COUNT(*) AS num,
        RANK() OVER (
            ORDER BY COUNT(*) DESC
        ) AS rnk
    FROM Friends
    GROUP BY id
)
SELECT
    id,
    num
FROM Counts
WHERE rnk = 1;
*/