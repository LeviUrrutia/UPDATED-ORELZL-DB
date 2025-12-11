/*
Which product is most in-demand for clients and 
which product has the most supplies in suppliers?
- Identify which product is in-demand to clients.
- Align which product specification is in stock usually from the suppliers
*/

SELECT
    c.company_name,
    t.transaction_type,
    p.product_id,
    COUNT(pct.product_id) AS transaction_count,
    p.thickness,
    p.diameter
FROM product AS p
JOIN product_connect_transaction AS pct
    ON p.product_id = pct.product_id
JOIN transaction AS t
    ON t.transaction_id = pct.transaction_id
JOIN company AS c
    ON c.company_id = p.company_id
WHERE 
    c.company_name IS NULL OR c.company_name ILIKE '%scrap%' = FALSE --exclude scrap
GROUP BY
    pct.product_id, p.thickness, p.diameter, company_name,
    p.product_id, t.transaction_type
ORDER BY
    transaction_type DESC, transaction_count DESC