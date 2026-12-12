-- Write your PostgreSQL query statement below
SELECT
    stock_name,
    SUM(
        CASE
            WHEN operation = 'Sell' THEN price
            ELSE -price
        END
    ) AS capital_gain_loss
FROM Stocks
GROUP BY stock_name;

/*
SELECT
    stock_name,
    SUM(price) FILTER (
        WHERE operation = 'Sell'
    )
    -
    SUM(price) FILTER (
        WHERE operation = 'Buy'
    ) AS capital_gain_loss
FROM Stocks
GROUP BY stock_name;
*/

/*
WITH StockProfit AS (
    SELECT
        stock_name,
        CASE
            WHEN operation = 'Sell'
            THEN price
            ELSE -price
        END AS amount
    FROM Stocks
)
SELECT
    stock_name,
    SUM(amount) AS capital_gain_loss
FROM StockProfit
GROUP BY stock_name;
*/

/*
SELECT
    stock_name,
    SUM(amount) AS capital_gain_loss
FROM (
    SELECT
        stock_name,
        CASE
            WHEN operation = 'Sell'
            THEN price
            ELSE -price
        END AS amount
    FROM Stocks
) t
GROUP BY stock_name;
*/