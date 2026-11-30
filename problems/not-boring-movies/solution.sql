-- Write your PostgreSQL query statement below
SELECT id, movie, description, rating
FROM Cinema
WHERE id % 2 = 1 AND description != 'boring'
ORDER BY rating DESC;

/*
SELECT *
FROM Cinema
WHERE id % 2 = 1
  AND description <> 'boring'
ORDER BY rating DESC;
*/

/*
SELECT *
FROM Cinema
WHERE MOD(id, 2) = 1
  AND description <> 'boring'
ORDER BY rating DESC;
*/

/*
SELECT *
FROM Cinema
WHERE CASE
          WHEN id % 2 = 1
           AND description <> 'boring'
          THEN TRUE
          ELSE FALSE
      END
ORDER BY rating DESC;
*/