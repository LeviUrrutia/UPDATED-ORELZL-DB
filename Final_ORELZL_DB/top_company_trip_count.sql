/*
How many trips does each company generate for the span of 6 months?
- Give insight on company trip count to identify client/supplier activities
*/
SELECT
c.company_name,
COUNT(t.transaction_id) AS trip_count
FROM transaction t
LEFT JOIN product_connect_transaction AS pct
    ON t.transaction_id = pct.transaction_id
LEFT JOIN product AS p
    ON pct.product_id = p.product_id
LEFT JOIN company AS c
    ON p.company_id = c.company_id
GROUP BY
c.company_name
ORDER BY
trip_count DESC
