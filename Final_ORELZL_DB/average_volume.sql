/*
What is the average volume/weight delivered per company?
- Identify the average weight delivered to a client.
- Include the product specification.
*/

SELECT
    c.company_name,
    FLOOR(AVG(t.load_weight)) AS average_weight
FROM transaction t
JOIN product_connect_transaction pct
    ON pct.transaction_id = t.transaction_id
JOIN product p
    ON p.product_id = pct.product_id
JOIN company c
    ON c.company_id = p.company_id
WHERE 
    t.transaction_type = 'deliver'
    AND c.company_name NOT ILIKE '%scrap%'     -- exclude scrap companies
GROUP BY
    c.company_name
ORDER BY
    average_weight DESC;
