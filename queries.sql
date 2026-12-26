-- ============================================================================
-- Cookie Cats Mobile Game A/B Test & Retention Analysis (SQLite / ANSI SQL)
-- Dataset: cookie_cats.csv (90,189 players, gate_30 vs gate_40)
-- ============================================================================

-- 1. Data Quality & Outlier Check
-- Check sample size, duplicate users, zero-round installs, and extreme outliers
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT userid) AS unique_users,
    SUM(CASE WHEN sum_gamerounds = 0 THEN 1 ELSE 0 END) AS zero_round_users,
    ROUND(100.0 * SUM(CASE WHEN sum_gamerounds = 0 THEN 1 ELSE 0 END) / COUNT(*), 2) AS zero_round_pct,
    MAX(sum_gamerounds) AS max_rounds,
    SUM(CASE WHEN sum_gamerounds > 10000 THEN 1 ELSE 0 END) AS extreme_outliers
FROM cookie_cats;

-- 2. A/B Test Summary: D1 & D7 Retention by Variant (Raw vs Outlier-Cleaned)
SELECT
    version,
    COUNT(*) AS users,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM cookie_cats), 2) AS share_pct,
    ROUND(AVG(sum_gamerounds), 2) AS avg_rounds_raw,
    ROUND(AVG(CASE WHEN sum_gamerounds <= 10000 THEN sum_gamerounds END), 2) AS avg_rounds_clean,
    ROUND(100.0 * AVG(retention_1), 2) AS d1_retention_pct,
    ROUND(100.0 * AVG(retention_7), 2) AS d7_retention_pct,
    ROUND(100.0 * SUM(CASE WHEN retention_1 = 1 AND retention_7 = 1 THEN 1 ELSE 0 END) / SUM(retention_1), 2) AS d7_given_d1_pct
FROM cookie_cats
GROUP BY version
ORDER BY version;

-- 3. Behavioral Engagement Cohorts (Where Does Retention Drop?)
WITH cohorts AS (
    SELECT
        version,
        CASE
            WHEN sum_gamerounds = 0 THEN '1. 0 rounds (never played)'
            WHEN sum_gamerounds BETWEEN 1 AND 10 THEN '2. 1-10 rounds'
            WHEN sum_gamerounds BETWEEN 11 AND 29 THEN '3. 11-29 rounds (pre-gate)'
            WHEN sum_gamerounds BETWEEN 30 AND 99 THEN '4. 30-99 rounds (gate zone)'
            ELSE '5. 100+ rounds (core players)'
        END AS engagement_cohort,
        retention_1,
        retention_7
    FROM cookie_cats
    WHERE sum_gamerounds <= 10000
)
SELECT
    engagement_cohort,
    version,
    COUNT(*) AS users,
    ROUND(100.0 * AVG(retention_1), 2) AS d1_ret_pct,
    ROUND(100.0 * AVG(retention_7), 2) AS d7_ret_pct
FROM cohorts
GROUP BY engagement_cohort, version
ORDER BY engagement_cohort, version;

-- 4. Exposed Users Only (sum_gamerounds >= 30, users who actually reached the first gate)
SELECT
    version,
    COUNT(*) AS exposed_users,
    ROUND(100.0 * AVG(retention_1), 2) AS d1_retention_pct,
    ROUND(100.0 * AVG(retention_7), 2) AS d7_retention_pct
FROM cookie_cats
WHERE sum_gamerounds >= 30
  AND sum_gamerounds <= 10000
GROUP BY version
ORDER BY version;
