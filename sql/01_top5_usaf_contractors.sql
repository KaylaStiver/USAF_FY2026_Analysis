-- Dialect: SQLite
SELECT 
    recipient_parent_name,
    COUNT(*) AS total_awards,
    ROUND(SUM(total_obligated_amount) / 1000000000.0, 1) AS total_billions,
	ROUND(
	(SUM(total_obligated_amount) * 100.0) / (
		SELECT SUM(total_obligated_amount) 
		FROM awards 
        ), 
	1
    ) AS pct_of_fy2026_spending
FROM awards 
GROUP BY recipient_parent_name 
ORDER BY SUM(total_obligated_amount) DESC 
LIMIT 5;