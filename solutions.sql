-- 1. Which countries have the highest total plastic-related investment?
SELECT location, SUM(value_sup_production) as total_investment
FROM investors
GROUP BY location
ORDER BY total_investment DESC
LIMIT 10;

-- 2. Which countries contribute most to mismanaged plastic waste?
SELECT entity, mismanaged_waste_percent AS mm_waste_share
FROM mm_waste 
ORDER BY mm_waste_share DESC
LIMIT 10;

-- 3. Which investor type contributes the most total value to SUP polymer production?
SELECT investor_type, SUM(value_sup_production) AS total_value_usd_bn
FROM investors
GROUP BY investor_type
ORDER BY total_value_usd_bn DESC;

-- 4. Which state-owned investors have the highest shareholding values?
SELECT equity_owner AS investor_name, value_sup_production AS investment_usd_bn
FROM investors 
WHERE investor_type = "State Owner"
ORDER BY investment_usd_bn DESC
LIMIT 10;

-- 5. How much plastic production is concentrated in the top 10 producers?
SELECT sum(production_sup) AS top10_total_sup_production_mmt
FROM (
	SELECT production_sup
	FROM producers
	ORDER BY production_sup DESC
	LIMIT 10
	);
	
-- 6. Which countries have both above-average waste?
WITH stats AS (
    SELECT 
        AVG(mismanaged_waste_percent) AS avg_waste
    FROM mm_waste
)
SELECT 
    m.entity,
    m.mismanaged_waste_percent
FROM mm_waste AS m, stats
WHERE m.mismanaged_waste_percent > stats.avg_waste
ORDER BY m.mismanaged_waste_percent DESC;

-- 7. Which countries have both above-average investment?
WITH stats AS (
    SELECT 
        AVG(value_sup_production) AS avg_investment
    FROM investors
)
SELECT 
    i.equity_owner,
    i.value_sup_production
FROM investors AS i, stats
WHERE i.value_sup_production > stats.avg_investment
ORDER BY i.value_sup_production DESC;

-- 8. How has global plastic growth production evolved over the decades?
SELECT
    (year / 10) * 10 AS decade,
    ROUND(AVG(global_plastics_production), 2) AS avg_production_mmt
FROM global_production
GROUP BY decade
ORDER BY decade ASC;

-- 9. Which country has the largest banks investing SUP production?
SELECT
    headquarters_location AS country,
    SUM(total_value_share_SUP_prod) AS total_bank_value_usd_bn
FROM banks
GROUP BY headquarters_location
ORDER BY total_bank_value_usd_bn DESC
LIMIT 10;

-- 10. What is the combined influence of banks and investors by country?
SELECT
    COALESCE(b.headquarters_location, i.location) AS country,
    COALESCE(SUM(b.total_value_share_SUP_prod), 0) +
    COALESCE(SUM(i.value_sup_production), 0) AS total_combined_investment_usd_bn
FROM banks AS b
FULL OUTER JOIN investors AS i
    ON b.headquarters_location = i.location
GROUP BY country
ORDER BY total_combined_investment_usd_bn DESC
LIMIT 10;



