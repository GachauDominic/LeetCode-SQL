-- Write your PostgreSQL query statement below
SELECT
    s.student_id,
    s.student_name,
    sub.subject_name,
    COUNT(e.subject_name) AS attended_exams
FROM Students s
CROSS JOIN Subjects sub
LEFT JOIN Examinations e
    ON s.student_id = e.student_id
   AND sub.subject_name = e.subject_name
GROUP BY
    s.student_id,
    s.student_name,
    sub.subject_name
ORDER BY
    s.student_id,
    sub.subject_name;

/*
WITH StudentSubjects AS (
    SELECT
        s.student_id,
        s.student_name,
        sub.subject_name
    FROM Students s
    CROSS JOIN Subjects sub
)
SELECT
    ss.student_id,
    ss.student_name,
    ss.subject_name,
    COUNT(e.subject_name) AS attended_exams
FROM StudentSubjects ss
LEFT JOIN Examinations e
    ON ss.student_id = e.student_id
   AND ss.subject_name = e.subject_name
GROUP BY
    ss.student_id,
    ss.student_name,
    ss.subject_name
ORDER BY
    ss.student_id,
    ss.subject_name;
*/

/*
SELECT
    s.student_id,
    s.student_name,
    sub.subject_name,
    (
        SELECT COUNT(*)
        FROM Examinations e
        WHERE e.student_id = s.student_id
          AND e.subject_name = sub.subject_name
    ) AS attended_exams
FROM Students s
CROSS JOIN Subjects sub
ORDER BY
    s.student_id,
    sub.subject_name;
*/