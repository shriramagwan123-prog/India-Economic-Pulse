SELECT
    year,
    COUNT(*) AS quarters_reported,
    ROUND(AVG(real_gdp_yoy_pct), 2) AS avg_real_growth_pct,
    ROUND(AVG(nominal_gdp_yoy_pct), 2) AS avg_nominal_growth_pct
FROM gdp_quarterly
WHERE real_gdp_yoy_pct IS NOT NULL
GROUP BY year
ORDER BY year;

SELECT
    date,
    month,
    ROUND(inflation, 2) AS headline_cpi_pct
FROM cpi_monthly
WHERE sector = 'Combined' AND inflation >= 6.0
ORDER BY date;

SELECT
    effective_date,
    repo_rate,
    sdf_rate,
    crr
FROM rbi_policy_rates
WHERE effective_date >= '2025-01-01'
ORDER BY effective_date;