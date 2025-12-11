/*
Does the transactions increase or decrease per month?
- Provide insights whether the monthly trips increases or decreases.
This shows the activity pattern of the company's monthly operational percentage.
Valuable for determining seasonal transaction rate.
*/

WITH monthly AS (
    SELECT
        transaction_type,
        DATE_TRUNC('month', transaction_date) AS month,
        COUNT(transaction_id) AS trip_count
    FROM transaction
    GROUP BY
        transaction_type,
        DATE_TRUNC('month', transaction_date)
),
with_change AS (
    SELECT
        transaction_type,
        month,
        trip_count,
        LAG(trip_count) OVER (PARTITION BY transaction_type ORDER BY month) AS prev_trip_count
    FROM monthly
)
SELECT
    transaction_type,
    month,
    trip_count,
    prev_trip_count,
    CASE 
        WHEN prev_trip_count IS NULL THEN NULL
        ELSE ROUND(((trip_count - prev_trip_count) * 100.0 / prev_trip_count), 2)
    END AS percent_change
FROM with_change
ORDER BY
    transaction_type,
    month;


