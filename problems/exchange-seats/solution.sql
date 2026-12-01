-- Write your PostgreSQL query statement below
SELECT
    CASE
        WHEN id % 2 = 1 AND id = (SELECT MAX(id) FROM Seat)
            THEN id
        WHEN id % 2 = 1
            THEN id + 1
        ELSE id - 1
    END AS id,
    student
FROM Seat
ORDER BY id;

/*
SELECT
    CASE
        WHEN id % 2 = 1 AND id = (SELECT MAX(id) FROM Seat)
            THEN id
        WHEN id % 2 = 1
            THEN id + 1
        ELSE id - 1
    END AS id,
    student
FROM Seat
ORDER BY id;
*/

/*
*ELECT
    CASE
        WHEN id % 2*= 1
             AND id = (SELECT *OUNT(*) FROM Seat)
             TH*N id
        WHEN id % 2 = 1
     *       THEN id + 1
        ELSE id*- 1
    END AS id,
    student
FRO* Seat
ORDER BY id;
*/

/*
SELECT
  * id,
    CASE
        WHEN id % 2 * 1
            THEN COALESCE(
    *            LEAD(student) OVER (OR*ER BY id),
                 studen*
            )
        ELSE
      *     LAG(student) OVER (ORDER BY i*)
    END AS student
FROM Seat
ORD*R BY id;
*/

/*
SELE*T
    s.id,
    CASE
        WHEN *.id % 2 = 1
            THEN COALE*CE(s2.student, s.student)
        *LSE
            s1.student
    END*AS student
FROM Seat s
LEFT JOIN S*at s1
    ON s.id = s1.id + 1
LEFT*JOIN Seat s2
    ON s.id = s2.id -*1
ORDER BY s.id;
*/