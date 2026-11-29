-- Write your PostgreSQL query statement below
SELECT
    x,
    y,
    z,
    CASE
        WHEN x + y > z
         AND x + z > y
         AND y + z > x
        THEN 'Yes'
        ELSE 'No'
    END AS triangle
FROM Triangle;

/*
SELECT
    x,
    y,
    z,
    CASE
        WHEN x + y + z - GREATEST(x, y, z) > GREATEST(x, y, z)
        THEN 'Yes'
        ELSE 'No'
    END AS triangle
FROM Triangle;
*/

/*
SELECT
    x,
    y,
    z,
    CASE
        WHEN NOT (
            x + y <= z
            OR x + z <= y
            OR y + z <= x
        )
        THEN 'Yes'
        ELSE 'No'
    END AS triangle
FROM Triangle;
*/