-- Write your PostgreSQL query statement below
SELECT DISTINCT
    author_id AS id
FROM Views
WHERE author_id = viewer_id
ORDER BY id;

/*
SELECT
    author_id AS id
FROM Views
WHERE author_id = viewer_id
GROUP BY author_id
ORDER BY author_id;
*/

/*
WITH SelfViews AS (
    SELECT
        author_id
    FROM Views
    WHERE author_id = viewer_id
)
SELECT DISTINCT
    author_id AS id
FROM SelfViews
ORDER BY id;
*/

/*
SELECT DISTINCT
    id
FROM (
    SELECT
        author_id AS id
    FROM Views
    WHERE author_id = viewer_id
) t
ORDER BY id;
*/

/*
SELECT DISTINCT
    v1.author_id AS id
FROM Views v1
WHERE EXISTS (
    SELECT 1
    FROM Views v2
    WHERE v2.author_id = v1.author_id
      AND v2.author_id = v2.viewer_id
)
ORDER BY id;
*/