-- 1. Executive KPIs
SELECT
    SUM(Total_Units) AS total_units,
    SUM(Good_Units) AS good_units,
    ROUND(100.0 * SUM(Defective_Units) / SUM(Total_Units), 2) AS defect_rate_pct,
    ROUND(100.0 * SUM(Downtime_Min) / SUM(Planned_Time_Min), 2) AS downtime_rate_pct,
    ROUND(100.0 * AVG(OEE), 2) AS average_oee_pct,
    ROUND(SUM(Total_Cost_EUR), 2) AS total_cost_eur
FROM production;

-- 2. Monthly trend
SELECT
    Month,
    SUM(Total_Units) AS total_units,
    SUM(Good_Units) AS good_units,
    ROUND(100.0 * SUM(Defective_Units) / SUM(Total_Units), 2) AS defect_rate_pct,
    ROUND(100.0 * AVG(OEE), 2) AS average_oee_pct,
    ROUND(SUM(Total_Cost_EUR) / SUM(Good_Units), 2) AS cost_per_good_unit
FROM production
GROUP BY Month
ORDER BY Month;

-- 3. Machine ranking
SELECT
    Machine_ID,
    Machine_Type,
    ROUND(100.0 * AVG(OEE), 2) AS average_oee_pct,
    SUM(Downtime_Min) AS downtime_min,
    ROUND(100.0 * SUM(Defective_Units) / SUM(Total_Units), 2) AS defect_rate_pct
FROM production
GROUP BY Machine_ID, Machine_Type
ORDER BY average_oee_pct DESC;

-- 4. Shift comparison
SELECT
    Shift,
    SUM(Total_Units) AS total_units,
    ROUND(100.0 * AVG(OEE), 2) AS average_oee_pct,
    ROUND(100.0 * SUM(Defective_Units) / SUM(Total_Units), 2) AS defect_rate_pct
FROM production
GROUP BY Shift
ORDER BY average_oee_pct DESC;

-- 5. Critical production records for root-cause analysis
SELECT Date, Plant, Machine_ID, Shift, Product, Downtime_Min, Defective_Units, ROUND(100.0 * OEE, 2) AS oee_pct
FROM production
WHERE Status = 'Critical'
ORDER BY OEE ASC, Downtime_Min DESC
LIMIT 25;
