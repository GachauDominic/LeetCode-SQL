-- Write your PostgreSQL query statement below
SELECT person_name
FROM (
    SELECT
        person_name,
        turn,
        SUM(weight) OVER (
            ORDER BY turn
        ) AS total_weight
    FROM Queue
) t
WHERE total_weight <= 1000
ORDER BY turn DESC
LIMIT 1;

/*
SELECT person_name
FROM Queue q1
WHERE (
    SELECT SUM(weight)
    FROM Queue q2
    WHERE q2.turn <= q1.turn
) <= 1000
ORDER BY turn DESC
LIMIT 1;
*/

/*
SELECT q1.person_name
FROM Queue q1
JOIN Queue q2
    ON q2.turn <= q1.turn
GROUP BY
    q1.person_id,
    q1.person_name,
    q1.turn
HAVING SUM(q2.weight) <= 1000
ORDER BY q1.turn DESC
LIMIT 1;
*/