/*
How long does an employee remain idle before being assigned to a trip?
- Give valuable insights on trip assignments. Provides the company information on
employee handling. Helps identify inefficiencies.
*/


WITH calendar AS (
    -- Create a daily calendar covering your entire transaction range
    SELECT 
        d::date AS day
    FROM generate_series(
            (SELECT MIN(transaction_date) FROM transaction),
            (SELECT MAX(transaction_date) FROM transaction),
            interval '1 day'
        ) AS d
),
employee_days AS (
    -- Cross join each employee to every calendar day
    SELECT 
        e.employee_id,
        e.employee_name AS ename,
        c.day
    FROM employee e
    CROSS JOIN calendar c
),
employee_worked_days AS (
    -- Mark which days each employee had trips
    SELECT DISTINCT
        ect.employee_id,
        t.transaction_date AS worked_day
    FROM employee_connect_transaction ect
    JOIN transaction t
        ON ect.transaction_id = t.transaction_id
),
idle_status AS (
    -- Identify if employee was idle on a day
    SELECT 
        ed.employee_id,
        ed.ename,
        ed.day,
        CASE 
            WHEN ewd.worked_day IS NULL THEN 1  -- idle day
            ELSE 0                              -- worked day
        END AS is_idle
    FROM employee_days ed
    LEFT JOIN employee_worked_days ewd
        ON ed.employee_id = ewd.employee_id
       AND ed.day = ewd.worked_day
),
monthly_idle AS (
    -- Count idle days per month
    SELECT
        employee_id,
        ename,
        date_trunc('month', day) AS month,
        SUM(is_idle) AS idle_days_in_month
    FROM idle_status
    GROUP BY employee_id, ename, date_trunc('month', day)
)
SELECT
    employee_id,
    ename,
    ROUND(AVG(idle_days_in_month), 2) AS avg_idle_days_per_month
FROM monthly_idle
GROUP BY employee_id, ename
ORDER BY avg_idle_days_per_month DESC;



