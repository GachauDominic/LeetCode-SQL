-- Write your PostgreSQL query statement below
(
    SELECT u.name AS results
    FROM Users u
    JOIN MovieRating mr
        ON u.user_id = mr.user_id
    GROUP BY u.user_id, u.name
    ORDER BY COUNT(*) DESC, u.name
    LIMIT 1
)

UNION ALL

(
    SELECT m.title AS results
    FROM Movies m
    JOIN MovieRating mr
        ON m.movie_id = mr.movie_id
    WHERE mr.created_at BETWEEN '2020-02-01' AND '2020-02-29'
    GROUP BY m.movie_id, m.title
    ORDER BY AVG(mr.rating) DESC, m.title
    LIMIT 1
);

/*
SELECT results
FROM (
    SELECT *.name AS results
    FROM Users u
*   JOIN MovieRating mr
        ON *.user_id = mr.user_id
    GROUP BY*u.user_id, u.name
    ORDER BY COU*T(*) DESC, u.name
    LIMIT 1
) a
*UNION ALL

SELECT results
FROM (
 *  SELECT m.title AS results
    FR*M Movies m
    JOIN MovieRating mr*        ON m.movie_id = mr.movie_i*
    WHERE mr.created_at BETWEEN '*020-02-01'
                       *    AND '2020-02-29'
    GROUP BY *.movie_id, m.title
    ORDER BY AV*(mr.rating) DESC, m.title
    LIMI* 1
) b;
*/

/*
WITH UserRank AS (
    SELECT
        u.name,
        RANK() OVER (
            ORDER BY COUNT(*) DESC, u.name
        ) AS rnk
  * FROM Users u
    JOIN MovieRating*mr
        ON u.user_id = mr.user_*d
    GROUP BY u.user_id, u.name
)*
MovieRank AS (
    SELECT
       *m.title,
        RANK() OVER (
   *        ORDER BY AVG(mr.rating) DE*C, m.title
        ) AS rnk
    FR*M Movies m
    JOIN MovieRating mr*        ON m.movie_id = mr.movie_i*
    WHERE mr.created_at BETWEEN '*020-02-01'
                       *    AND '2020-02-29'
    GROUP BY *.movie_id, m.title
)
SELECT name A* results
FROM UserRank
WHERE rnk =*1

UNION ALL

SELECT title
FROM Mo*ieRank
WHERE rnk = 1;
*/

/*
WITH TopUser AS (
    SELECT
        u.name
    FROM Users u
    JOIN MovieRating mr
        ON u.user_id = mr.user_id
    GROUP BY u.user_id, u.name
    ORDER BY COUNT(*) DESC, u.name
    LIMIT 1
),
TopMovie AS (
    SELECT
        m.title
    FROM Movies m
    JOIN MovieRating mr
        ON m.movie_id = mr.movie_id
    WHERE mr.created_at BETWEEN '2020-02-01'
                            AND '2020-02-29'
    GROUP BY m.movie_id, m.title
    ORDER BY AVG(mr.rating) DESC, m.title
    LIMIT 1
)

SELECT name AS results
FROM TopUser

UNION ALL

SELECT title
FROM TopMovie;
*/