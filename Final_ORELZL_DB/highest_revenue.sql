/*
Which top companies generate high revenues?
- provide insights on each company revenues
- sort company revenue from highest to lowest
- display product amount and expenses for data validation
- limit the data type of transaction = 'deliver'
*/

SELECT
    c.company_name,
    SUM(t.net_product_cost) AS total_amount,
    SUM(t.expenditures) AS total_expense,
    SUM(t.net_product_cost - t.expenditures) AS total_revenue
FROM transaction AS t
LEFT JOIN product_connect_transaction AS pct
    ON t.transaction_id = pct.transaction_id
LEFT JOIN product AS p
    ON pct.product_id = p.product_id
LEFT JOIN company AS c
    ON p.company_id = c.company_id
WHERE t.transaction_type = 'deliver'
GROUP BY company_name
ORDER BY total_revenue DESC
