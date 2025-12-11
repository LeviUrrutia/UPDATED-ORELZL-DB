/*
What is the average trip per company?
- provide the average trip per company to show activity pattern
- limit the average count per month
*/

SELECT
    m.company_name,
    FLOOR(AVG(m.trip_count)) AS avg_trip_per_month
FROM (
    SELECT
        c.company_name,
        DATE_TRUNC('month', t.transaction_date) AS month,
        COUNT(t.transaction_id) AS trip_count
    FROM transaction AS t
    LEFT JOIN product_connect_transaction AS pct
        ON t.transaction_id = pct.transaction_id
    LEFT JOIN product AS p
        ON pct.product_id = p.product_id
    LEFT JOIN company AS c
        ON p.company_id = c.company_id
    GROUP BY
        c.company_name,
        DATE_TRUNC('month', t.transaction_date)
) AS m
GROUP BY
    m.company_name
ORDER BY
    avg_trip_per_month DESC;



    