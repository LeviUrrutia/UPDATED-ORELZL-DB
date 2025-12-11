/*
Which employee is overloaded with trips or underutilized?
- For identifying which employee is overloaded with trips or underutilized. 
Great for staffing and scheduling of employees to trips.
*/

WITH monthly_trips AS (
    SELECT
        e.employee_id,
        e.employee_name AS ename,
        DATE_TRUNC('month', t.transaction_date) AS month,
        COUNT(*) AS trip_count
    FROM employee e
    LEFT JOIN employee_connect_transaction ect
        ON e.employee_id = ect.employee_id
    LEFT JOIN transaction t
        ON ect.transaction_id = t.transaction_id
    GROUP BY
        e.employee_id,
        e.employee_name,
        DATE_TRUNC('month', t.transaction_date)
),
quota AS (
    SELECT 
        27 AS monthly_quota
)   
SELECT
    mt.employee_id,
    mt.ename,
    TO_CHAR(mt.month, 'Month') AS month_name,
    mt.trip_count,
    q.monthly_quota,
    CASE 
        WHEN mt.trip_count > q.monthly_quota THEN 'Exceeded'
        WHEN mt.trip_count = q.monthly_quota THEN 'Target Attained'
        ELSE 'Fail to meet qouta'
    END AS status
FROM monthly_trips mt
CROSS JOIN quota q
GROUP BY mt.trip_count, mt.employee_id, mt.ename, month_name, q.monthly_quota
ORDER BY month_name;

