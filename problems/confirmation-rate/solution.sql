-- Write your PostgreSQL query statement below
SELECT
    s.user_id,
    COALESCE(
        ROUND(
            COUNT(*) FILTER (WHERE c.action = 'confirmed')::NUMERIC
            / NULLIF(COUNT(c.user_id), 0),
            2
        ),
        0
    ) AS confirmation_rate
FROM Signups s
LEFT JOIN Confirmations c
    ON s.user_id = c.user_id
GROUP BY s.user_id;

/*
SELECT
    s.user_id,
    COALESCE(
        ROUND(
            AVG(
                CASE
                    WHEN c.action = 'confirmed' THEN 1.0
                    WHEN c.action = 'timeout' THEN 0.0
                END
            ),
            2
        ),
        0
    ) AS confirmation_rate
FROM Signups s
LEFT JOIN Confirmations c
    ON s.user_id = c.user_id
GROUP BY s.user_id;
*/

/*
SELECT
    s.user_id,
    COALESCE(
        ROUND(
            SUM(
                CASE
                    WHEN c.action = 'confirmed' THEN 1
                    ELSE 0
                END
            )::NUMERIC
            / NULLIF(COUNT(c.user_id), 0),
            2
        ),
        0
    ) AS confirmation_rate
FROM Signups s
LEFT JOIN Confirmations c
    ON s.user_id = c.user_id
GROUP BY s.user_id;
*/

/*
WITH ConfirmationStats AS (
    SELECT
        user_id,
        COUNT(*) AS total_requests,
        COUNT(*) FILTER (
            WHERE action = 'confirmed'
        ) AS confirmed_requests
    FROM Confirmations
    GROUP BY user_id
)
SELECT
    s.user_id,
    COALESCE(
        ROUND(
            cs.confirmed_requests::NUMERIC
            / NULLIF(cs.total_requests, 0),
            2
        ),
        0
    ) AS confirmation_rate
FROM Signups s
LEFT JOIN ConfirmationStats cs
    ON s.user_id = cs.user_id;
*/

/*
SELECT
    s.user_id,
    COALESCE(
        ROUND(
            (
                SELECT COUNT(*)::NUMERIC
                FROM Confirmations c
                WHERE c.user_id = s.user_id
                  AND c.action = 'confirmed'
            )
            /
            NULLIF(
                (
                    SELECT COUNT(*)
                    FROM Confirmations c
                    WHERE c.user_id = s.user_id
                ),
                0
            ),
            2
        ),
        0
    ) AS confirmation_rate
FROM Signups s;
*/

/*
SELECT
    s.user_id,
    COALESCE(
        ROUND(
            AVG((c.action = 'confirmed')::INT),
            2
        ),
        0
    ) AS confirmation_rate
FROM Signups s
LEFT JOIN Confirmations c
    ON s.user_id = c.user_id
GROUP BY s.user_id;
*/