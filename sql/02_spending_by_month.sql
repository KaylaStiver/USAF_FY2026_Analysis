-- Dialect: SQLite
SELECT 
    SUBSTR(award_latest_action_date, 1, 7) AS month,
    COUNT(*) AS total_awards,
    ROUND(SUM(total_obligated_amount) / 1000000000.0, 2) AS total_billions,
    ROUND(
        (SUM(total_obligated_amount) * 100.0) / (
            SELECT SUM(total_obligated_amount) 
            FROM awards 
            WHERE award_latest_action_date BETWEEN "2025-10-01" AND "2026-09-30"
        ), 
        1
    ) AS pct_of_fy2026_spending
FROM awards
WHERE award_latest_action_date BETWEEN "2025-10-01" AND "2026-09-30"
GROUP BY month
ORDER BY month ASC;