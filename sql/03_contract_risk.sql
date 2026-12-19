-- Dialect: SQLite
SELECT 
	CASE
        WHEN type_of_contract_pricing IN (
            "COST PLUS FIXED FEE",
            "COST PLUS INCENTIVE FEE",
            "COST NO FEE",
            "COST PLUS AWARD FEE",
            "COST SHARING"
        ) THEN "High Risk (Cost-Reimbursement)"
        WHEN type_of_contract_pricing IN (
            "FIXED PRICE INCENTIVE",
            "FIXED PRICE LEVEL OF EFFORT",
            "TIME AND MATERIALS",
            "LABOR HOURS",
            "FIXED PRICE WITH ECONOMIC PRICE ADJUSTMENT",
            "FIXED PRICE AWARD FEE",
            "FIXED PRICE REDETERMINATION"
        ) THEN "Moderate Risk (Hybrid & T&M)"
        WHEN type_of_contract_pricing = "FIRM FIXED PRICE"
            THEN "Low Risk (Firm-Fixed-Price)"
        ELSE "Other"
    END AS risk_tier,
	COUNT(*) AS total_awards,
    ROUND(SUM(total_obligated_amount) / 1000000000.0, 2) AS total_billions,
	ROUND(
		(SUM(total_obligated_amount) * 100.0) / (
            SELECT SUM(total_obligated_amount) 
            FROM awards 
        ), 
        1
    ) AS pct_of_fy2026_spending
FROM awards 
GROUP BY risk_tier
ORDER BY total_billions DESC;