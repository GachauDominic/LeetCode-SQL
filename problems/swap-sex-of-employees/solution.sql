-- Write your PostgreSQL query statement below
UPDATE Salary
SET sex = CASE
            WHEN sex = 'm' THEN 'f'
            ELSE 'm'
          END;

/*
UPDATE Salary
SET sex = CASE sex
            WHEN 'm' THEN 'f'
            WHEN 'f' THEN 'm'
          END;
*/

/*
UPDATE Salary
SET sex = TRANSLATE(sex, 'mf', 'fm');
*/

/*
UPDATE Salary
SET sex = (
    CASE
        WHEN sex = 'm' THEN 'f'
        ELSE 'm'
    END
);
*/