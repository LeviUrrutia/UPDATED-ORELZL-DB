/* How many trips did an employee do in a span of 6 months?
- Calculate trip count for each employee
- Display which company does a specific employee usually do transactions with
*/

WITH trip_counts AS (
SELECT
    e.employee_name AS name,
    e.employee_id,
    c.company_name,
    c.company_id,
    COUNT(t.transaction_id) AS trips_to_company
FROM transaction t
LEFT JOIN employee_connect_transaction AS ect
    ON t.transaction_id = ect.transaction_id
LEFT JOIN employee AS e
    ON ect.employee_id = e.employee_id
LEFT JOIN product_connect_transaction AS pct
    ON t.transaction_id = pct.transaction_id
LEFT JOIN product AS p
    ON pct.product_id = p.product_id
LEFT JOIN company AS c
    ON p.company_id = c.company_id
WHERE t.transaction_date >= DATE '2025-01-01'
    AND t.transaction_date <  DATE '2025-07-01'
    /*
    include when you want to exclude 'Scrap'
    AND (c.company_name IS NULL OR c.company_name ILIKE '%scrap%' = FALSE)
    */
GROUP BY 
    e.employee_id, name,
    c.company_id, c.company_name
),
ranked AS (
    SELECT *,
    ROW_NUMBER() OVER(
        PARTITION BY employee_id
            ORDER BY trips_to_company DESC
        ) AS rn
    FROM trip_counts
)
SELECT 
    employee_id,
    name,
    trips_to_company AS top_company_trips,
    company_name AS top_company
FROM ranked
WHERE rn = 1
ORDER BY top_company_trips DESC;    



