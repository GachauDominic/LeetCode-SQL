-- Write your PostgreSQL query statement below
SELECT
    date_id,
    make_name,
    COUNT(DISTINCT lead_id) AS unique_leads,
    COUNT(DISTINCT partner_id) AS unique_partners
FROM DailySales
GROUP BY date_id, make_name;

/*
WITH SalesCounts AS (
    SELECT
        date_id,
        make_name,
        COUNT(DISTINCT lead_id) AS unique_leads,
        COUNT(DISTINCT partner_id) AS unique_partners
    FROM DailySales
    GROUP BY date_id, make_name
)
SELECT
    date_id,
    make_name,
    unique_leads,
    unique_partners
FROM SalesCounts;
*/

/*
SELECT
    date_id,
    make_name,
    unique_leads,
    unique_partners
FROM (
    SELECT
        date_id,
        make_name,
        COUNT(DISTINCT lead_id) AS unique_leads,
        COUNT(DISTINCT partner_id) AS unique_partners
    FROM DailySales
    GROUP BY date_id, make_name
) t;
*/

/*
WITH Leads AS (
    SELECT
        date_id,
        make_name,
        COUNT(DISTINCT lead_id) AS unique_leads
    FROM DailySales
    GROUP BY date_id, make_name
),
Partners AS (
    SELECT
        date_id,
        make_name,
        COUNT(DISTINCT partner_id) AS unique_partners
    FROM DailySales
    GROUP BY date_id, make_name
)
SELECT
    l.date_id,
    l.make_name,
    l.unique_leads,
    p.unique_partners
FROM Leads l
JOIN Partners p
    ON l.date_id = p.date_id
   AND l.make_name = p.make_name;
*/

/*
SELECT
    date_id,
    make_name,
    CARDINALITY(
        ARRAY_AGG(DISTINCT lead_id)
    ) AS unique_leads,
    CARDINALITY(
        ARRAY_AGG(DISTINCT partner_id)
    ) AS unique_partners
FROM DailySales
GROUP BY date_id, make_name;
*/