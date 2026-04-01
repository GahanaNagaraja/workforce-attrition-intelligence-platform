-- ============================================================
-- HR PEOPLE ANALYTICS — SQL ANALYSIS QUERIES
-- Dataset: IBM HR Analytics (ibm_hr_processed.csv)
-- ============================================================


-- ============================================================
-- QUERY 1: Overall Attrition Summary KPIs
-- ============================================================
SELECT
    COUNT(*)                                          AS total_employees,
    SUM(AttritionFlag)                                AS total_attritions,
    ROUND(100.0 * SUM(AttritionFlag) / COUNT(*), 2)   AS attrition_rate_pct,
    ROUND(AVG(MonthlyIncome), 2)                       AS avg_monthly_income,
    ROUND(AVG(Age), 1)                                 AS avg_age,
    ROUND(AVG(YearsAtCompany), 1)                      AS avg_tenure_years
FROM hr_employees;


-- ============================================================
-- QUERY 2: Attrition Rate by Department
-- ============================================================
SELECT
    Department,
    COUNT(*)                                          AS headcount,
    SUM(AttritionFlag)                                AS attritions,
    ROUND(100.0 * SUM(AttritionFlag) / COUNT(*), 2)   AS attrition_rate_pct,
    ROUND(AVG(MonthlyIncome), 2)                       AS avg_income,
    ROUND(AVG(JobSatisfaction), 2)                     AS avg_job_satisfaction
FROM hr_employees
GROUP BY Department
ORDER BY attrition_rate_pct DESC;


-- ============================================================
-- QUERY 3: Attrition by Job Role
-- ============================================================
SELECT
    JobRole,
    Department,
    COUNT(*)                                          AS headcount,
    SUM(AttritionFlag)                                AS attritions,
    ROUND(100.0 * SUM(AttritionFlag) / COUNT(*), 2)   AS attrition_rate_pct,
    ROUND(AVG(MonthlyIncome), 0)                       AS avg_income
FROM hr_employees
GROUP BY JobRole, Department
ORDER BY attrition_rate_pct DESC;


-- ============================================================
-- QUERY 4: Tenure Cohort Analysis
-- ============================================================
SELECT
    CASE
        WHEN YearsAtCompany BETWEEN 0 AND 2  THEN '0–2 Years'
        WHEN YearsAtCompany BETWEEN 3 AND 5  THEN '3–5 Years'
        WHEN YearsAtCompany BETWEEN 6 AND 10 THEN '6–10 Years'
        ELSE '10+ Years'
    END                                               AS tenure_cohort,
    COUNT(*)                                          AS headcount,
    SUM(AttritionFlag)                                AS attritions,
    ROUND(100.0 * SUM(AttritionFlag) / COUNT(*), 2)   AS attrition_rate_pct
FROM hr_employees
GROUP BY tenure_cohort
ORDER BY
    CASE tenure_cohort
        WHEN '0–2 Years'   THEN 1
        WHEN '3–5 Years'   THEN 2
        WHEN '6–10 Years'  THEN 3
        ELSE 4
    END;


-- ============================================================
-- QUERY 5: Age Group vs Attrition
-- ============================================================
SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18–25'
        WHEN Age BETWEEN 26 AND 35 THEN '26–35'
        WHEN Age BETWEEN 36 AND 45 THEN '36–45'
        ELSE '46–60'
    END                                               AS age_group,
    COUNT(*)                                          AS headcount,
    SUM(AttritionFlag)                                AS attritions,
    ROUND(100.0 * SUM(AttritionFlag) / COUNT(*), 2)   AS attrition_rate_pct,
    ROUND(AVG(MonthlyIncome), 0)                       AS avg_income
FROM hr_employees
GROUP BY age_group
ORDER BY
    CASE age_group
        WHEN '18–25' THEN 1
        WHEN '26–35' THEN 2
        WHEN '36–45' THEN 3
        ELSE 4
    END;


-- ============================================================
-- QUERY 6: Compensation Analysis — Income Band vs Attrition
-- ============================================================
WITH income_bands AS (
    SELECT *,
        NTILE(4) OVER (ORDER BY MonthlyIncome) AS income_quartile
    FROM hr_employees
)
SELECT
    CASE income_quartile
        WHEN 1 THEN 'Q1 – Low'
        WHEN 2 THEN 'Q2 – Mid-Low'
        WHEN 3 THEN 'Q3 – Mid-High'
        WHEN 4 THEN 'Q4 – High'
    END                                               AS income_band,
    COUNT(*)                                          AS headcount,
    SUM(AttritionFlag)                                AS attritions,
    ROUND(100.0 * SUM(AttritionFlag) / COUNT(*), 2)   AS attrition_rate_pct,
    ROUND(MIN(MonthlyIncome), 0)                       AS min_income,
    ROUND(MAX(MonthlyIncome), 0)                       AS max_income
FROM income_bands
GROUP BY income_quartile
ORDER BY income_quartile;


-- ============================================================
-- QUERY 7: Overtime Impact on Attrition
-- ============================================================
SELECT
    OverTime,
    COUNT(*)                                          AS headcount,
    SUM(AttritionFlag)                                AS attritions,
    ROUND(100.0 * SUM(AttritionFlag) / COUNT(*), 2)   AS attrition_rate_pct,
    ROUND(AVG(WorkLifeBalance), 2)                    AS avg_worklife_balance,
    ROUND(AVG(JobSatisfaction), 2)                    AS avg_job_satisfaction
FROM hr_employees
GROUP BY OverTime;


-- ============================================================
-- QUERY 8: Job Satisfaction vs Attrition
-- ============================================================
SELECT
    CASE JobSatisfaction
        WHEN 1 THEN '1 – Very Low'
        WHEN 2 THEN '2 – Low'
        WHEN 3 THEN '3 – High'
        WHEN 4 THEN '4 – Very High'
    END                                               AS satisfaction_level,
    COUNT(*)                                          AS headcount,
    SUM(AttritionFlag)                                AS attritions,
    ROUND(100.0 * SUM(AttritionFlag) / COUNT(*), 2)   AS attrition_rate_pct
FROM hr_employees
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;


-- ============================================================
-- QUERY 9: High Risk Employee Segment
-- Employees with multiple attrition risk factors
-- ============================================================
SELECT
    EmployeeNumber,
    Age,
    Department,
    JobRole,
    MonthlyIncome,
    YearsAtCompany,
    OverTime,
    JobSatisfaction,
    WorkLifeBalance,
    AttritionFlag,
    -- Risk score: count of risk factors present
    (
        CASE WHEN OverTime = 'Yes'           THEN 1 ELSE 0 END +
        CASE WHEN JobSatisfaction <= 2        THEN 1 ELSE 0 END +
        CASE WHEN WorkLifeBalance <= 2        THEN 1 ELSE 0 END +
        CASE WHEN YearsAtCompany <= 2         THEN 1 ELSE 0 END +
        CASE WHEN MonthlyIncome < 3000        THEN 1 ELSE 0 END
    )                                                 AS risk_score
FROM hr_employees
WHERE (
    CASE WHEN OverTime = 'Yes'           THEN 1 ELSE 0 END +
    CASE WHEN JobSatisfaction <= 2        THEN 1 ELSE 0 END +
    CASE WHEN WorkLifeBalance <= 2        THEN 1 ELSE 0 END +
    CASE WHEN YearsAtCompany <= 2         THEN 1 ELSE 0 END +
    CASE WHEN MonthlyIncome < 3000        THEN 1 ELSE 0 END
) >= 3
ORDER BY risk_score DESC, MonthlyIncome ASC;


-- ============================================================
-- QUERY 10: Gender & Diversity Breakdown
-- ============================================================
SELECT
    Gender,
    Department,
    COUNT(*)                                          AS headcount,
    SUM(AttritionFlag)                                AS attritions,
    ROUND(100.0 * SUM(AttritionFlag) / COUNT(*), 2)   AS attrition_rate_pct,
    ROUND(AVG(MonthlyIncome), 0)                       AS avg_income
FROM hr_employees
GROUP BY Gender, Department
ORDER BY Department, Gender;


-- ============================================================
-- QUERY 11: Years Since Last Promotion vs Attrition
-- ============================================================
SELECT
    CASE
        WHEN YearsSinceLastPromotion = 0          THEN 'Recently Promoted'
        WHEN YearsSinceLastPromotion BETWEEN 1 AND 3 THEN '1–3 Years Ago'
        WHEN YearsSinceLastPromotion BETWEEN 4 AND 7 THEN '4–7 Years Ago'
        ELSE '8+ Years Ago'
    END                                               AS promotion_recency,
    COUNT(*)                                          AS headcount,
    SUM(AttritionFlag)                                AS attritions,
    ROUND(100.0 * SUM(AttritionFlag) / COUNT(*), 2)   AS attrition_rate_pct
FROM hr_employees
GROUP BY promotion_recency
ORDER BY attrition_rate_pct DESC;


-- ============================================================
-- QUERY 12: Estimated Turnover Cost Analysis
-- Assumption: replacement cost = 50% of annual salary
-- ============================================================
SELECT
    Department,
    SUM(AttritionFlag)                                AS attritions,
    ROUND(AVG(MonthlyIncome) * 12 * 0.5, 0)           AS est_replacement_cost_per_head,
    ROUND(SUM(AttritionFlag) * AVG(MonthlyIncome) * 12 * 0.5, 0) AS total_turnover_cost_usd
FROM hr_employees
GROUP BY Department
ORDER BY total_turnover_cost_usd DESC;
