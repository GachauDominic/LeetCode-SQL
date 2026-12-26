-- Write your PostgreSQL query statement below
SELECT
    'Low Salary' AS category,
    COUNT(*) AS accounts_count
FROM Accounts
WHERE income < 20000

UNION ALL

SELECT
    'Average Salary' AS category,
    COUNT(*) AS accounts_count
FROM Accounts
WHERE income BETWEEN 20000 AND 50000

UNION ALL

SELECT
    'High Salary' AS category,
    COUNT(*) AS accounts_count
FROM Accounts
WHERE income > 50000;

/*
SELECT
    'Low Salary' AS category,
    COUNT(*) FILTER (WHERE income < 20000) AS accounts_count
FROM Accounts

UNION ALL

SELECT
    'Average Salary',
    COUNT(*) FILTER (
        WHERE income BETWEEN 20000 AND 50000
    )
FROM Accounts

UNION ALL

SELECT
    'High Salary',
    COUNT(*) FILTER (WHERE income > 50000)
FROM Accounts;
*/

/*
SELECT
    'Low Salary' AS category,
    SUM(CASE WHEN income < 20000 THEN 1 ELSE 0 END) AS accounts_count
FROM Accounts

UNION ALL

SELECT
    'Average Salary',
    SUM(CASE WHEN income BETWEEN 20000 AND 50000 THEN 1 ELSE 0 END)
FROM Accounts

UNION ALL

SELECT
    'High Salary',
    SUM(CASE WHEN income > 50000 THEN 1 ELSE 0 END)
FROM Accounts;
*/

/*
WITH SalaryCategories AS (
    SELECT 'Low Salary' AS category
    UNION ALL
    SELECT 'Average Salary'
    UNION ALL
    SELECT 'High Salary'
),
CategorizedAccounts AS (
    SELECT
        account_id,
        CASE
            WHEN income < 20000 THEN 'Low Salary'
            WHEN income BETWEEN 20000 AND 50000 THEN 'Average Salary'
            ELSE 'High Salary'
        END AS category
    FROM Accounts
)
SELECT
    sc.category,
    COUNT(ca.account_id) AS accounts_count
FROM SalaryCategories sc
LEFT JOIN CategorizedAccounts ca
    ON sc.category = ca.category
GROUP BY sc.category;
*/

/*
SELECT
    c.category,
    (
        SELECT COUNT(*)
        FROM Accounts a
        WHERE CASE
            WHEN a.income < 20000 THEN 'Low Salary'
            WHEN a.income <= 50000 THEN 'Average Salary'
            ELSE 'High Salary'
        END = c.category
    ) AS accounts_count
FROM (
    VALUES
        ('Low Salary'),
        ('Average Salary'),
        ('High Salary')
) AS c(category);
*/
