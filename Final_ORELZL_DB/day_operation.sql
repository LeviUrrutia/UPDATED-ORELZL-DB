/*
What day is the busiest day of the week?
- Provides insights where you analyze which day usually contains the most transaction.
Helpful for staffinf purposes.
*/

SELECT
    TO_CHAR(t.transaction_date, 'Day') AS day_of_week,
    COUNT(t.transaction_id) AS trip_count
FROM transaction AS t
LEFT JOIN product_connect_transaction AS pct
    ON t.transaction_id = pct.transaction_id
LEFT JOIN product AS p
    ON pct.product_id = p.product_id
LEFT JOIN company AS c
    ON p.company_id = c.company_id
GROUP BY
    EXTRACT(DOW FROM t.transaction_date),
    TO_CHAR(t.transaction_date, 'Day')
ORDER BY
    EXTRACT(DOW FROM t.transaction_date);
