-- Write your PostgreSQL query statement below
SELECT
    query_name,
    ROUND(
        AVG(rating::numeric / position),
        2
    ) AS quality,
    ROUND(
        AVG(
            CASE
                WHEN rating < 3 THEN 1
                ELSE 0
            END
        ) * 100,
        2
    ) AS poor_query_percentage
FROM Queries
GROUP BY query_name;

/*
SELECT
    query_name,
    ROUND(
        AVG(rating::numeric / position),
        2
    ) AS quality,
    ROUND(
        COUNT(*) FILTER (
            WHERE rating < 3
        ) * 100.0
        / COUNT(*),
        2
    ) AS poor_query_percentage
FROM Queries
GROUP BY query_name;
*/

/*
SELECT
    query_name,
    ROUND(
        AVG(rating::numeric / position),
        2
    ) AS quality,
    ROUND(
        SUM(
            CASE
                WHEN rating < 3 THEN 1
                ELSE 0
            END
        )::numeric
        * 100
        / COUNT(*),
        2
    ) AS poor_query_percentage
FROM Queries
GROUP BY query_name;
*/

/*
SELECT
    query_name,
    ROUND(AVG(quality_score), 2) AS quality,
    ROUND(AVG(is_poor) * 100, 2) AS poor_query_percentage
FROM (
    SELECT
        query_name,
        rating::numeric / position AS quality_score,
        CASE
            WHEN rating < 3 THEN 1
            ELSE 0
        END AS is_poor
    FROM Queries
) q
GROUP BY query_name;
*/