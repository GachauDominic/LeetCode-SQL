-- Write your PostgreSQL query statement below
SELECT
    a1.machine_id,
    ROUND(
        AVG(a2.timestamp - a1.timestamp)::numeric,
        3
    ) AS processing_time
FROM Activity a1
JOIN Activity a2
    ON a1.machine_id = a2.machine_id
   AND a1.process_id = a2.process_id
WHERE a1.activity_type = 'start'
  AND a2.activity_type = 'end'
GROUP BY a1.machine_id;

/*
SELECT
    machine_id,
    ROUND(
        AVG(processing_time)::numeric,
        3
    ) AS processing_time
FROM (
    SELECT
        machine_id,
        process_id,
        MAX(CASE
            WHEN activity_type = 'end'
            THEN timestamp
        END)
        -
        MIN(CASE
            WHEN activity_type = 'start'
            THEN timestamp
        END) AS processing_time
    FROM Activity
    GROUP BY machine_id, process_id
) t
GROUP BY machine_id;
*/

/*
WITH ProcessTimes AS (
    SELECT
        machine_id,
        process_id,
        MAX(timestamp) FILTER (
            WHERE activity_type = 'end'
        )
        -
        MAX(timestamp) FILTER (
            WHERE activity_type = 'start'
        ) AS processing_time
    FROM Activity
    GROUP BY machine_id, process_id
)
SELECT
    machine_id,
    ROUND(
        AVG(processing_time)::numeric,
        3
    ) AS processing_time
FROM ProcessTimes
GROUP BY machine_id;
*/

/*
WITH ProcessTimes AS (
    SELECT
        a1.machine_id,
        a1.process_id,
        a2.timestamp - a1.timestamp AS processing_time
    FROM Activity a1
    JOIN Activity a2
        ON a1.machine_id = a2.machine_id
       AND a1.process_id = a2.process_id
    WHERE a1.activity_type = 'start'
      AND a2.activity_type = 'end'
)
SELECT
    machine_id,
    ROUND(
        AVG(processing_time)::numeric,
        3
    ) AS processing_time
FROM ProcessTimes
GROUP BY machine_id;
*/

/*
SELECT
    a.machine_id,
    ROUND(
        AVG(
            (
                SELECT a2.timestamp
                FROM Activity a2
                WHERE a2.machine_id = a.machine_id
                  AND a2.process_id = a.process_id
                  AND a2.activity_type = 'end'
            ) - a.timestamp
        )::numeric,
        3
    ) AS processing_time
FROM Activity a
WHERE a.activity_type = 'start'
GROUP BY a.machine_id;
*/