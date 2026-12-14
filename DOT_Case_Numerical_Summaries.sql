/* MySQL 8.0 numerical summaries for project_data.

   Assumes econ.project_data has these columns:
     `pct_21`
     `rate_fatal`
     
*/

WITH
percent_sorted AS (
    SELECT
        pct_21 AS value,
        ROW_NUMBER() OVER (
            ORDER BY pct_21
        ) AS rn,
        COUNT(*) OVER () AS observation_count
    FROM econ.project_data
    WHERE pct_21 IS NOT NULL
),
accident_sorted AS (
    SELECT
        rate_fatal AS value,
        ROW_NUMBER() OVER (
            ORDER BY rate_fatal
        ) AS rn,
        COUNT(*) OVER () AS observation_count
    FROM econ.project_data
    WHERE rate_fatal IS NOT NULL
),
percent_positions AS (
    SELECT
        observation_count,
        (observation_count - 1) * 0.25 + 1 AS h25,
        (observation_count - 1) * 0.50 + 1 AS h50,
        (observation_count - 1) * 0.75 + 1 AS h75
    FROM percent_sorted
    LIMIT 1
),
accident_positions AS (
    SELECT
        observation_count,
        (observation_count - 1) * 0.25 + 1 AS h25,
        (observation_count - 1) * 0.50 + 1 AS h50,
        (observation_count - 1) * 0.75 + 1 AS h75
    FROM accident_sorted
    LIMIT 1
),
percent_quartiles AS (
    SELECT
        (SELECT lower_value.value
                + (p.h25 - FLOOR(p.h25)) * (upper_value.value - lower_value.value)
         FROM percent_sorted lower_value
         JOIN percent_sorted upper_value
           ON upper_value.rn = CEILING(p.h25)
         WHERE lower_value.rn = FLOOR(p.h25)
        ) AS first_quartile,
        (SELECT lower_value.value
                + (p.h50 - FLOOR(p.h50)) * (upper_value.value - lower_value.value)
         FROM percent_sorted lower_value
         JOIN percent_sorted upper_value
           ON upper_value.rn = CEILING(p.h50)
         WHERE lower_value.rn = FLOOR(p.h50)
        ) AS median,
        (SELECT lower_value.value
                + (p.h75 - FLOOR(p.h75)) * (upper_value.value - lower_value.value)
         FROM percent_sorted lower_value
         JOIN percent_sorted upper_value
           ON upper_value.rn = CEILING(p.h75)
         WHERE lower_value.rn = FLOOR(p.h75)
        ) AS third_quartile
    FROM percent_positions p
),
accident_quartiles AS (
    SELECT
        (SELECT lower_value.value
                + (p.h25 - FLOOR(p.h25)) * (upper_value.value - lower_value.value)
         FROM accident_sorted lower_value
         JOIN accident_sorted upper_value
           ON upper_value.rn = CEILING(p.h25)
         WHERE lower_value.rn = FLOOR(p.h25)
        ) AS first_quartile,
        (SELECT lower_value.value
                + (p.h50 - FLOOR(p.h50)) * (upper_value.value - lower_value.value)
         FROM accident_sorted lower_value
         JOIN accident_sorted upper_value
           ON upper_value.rn = CEILING(p.h50)
         WHERE lower_value.rn = FLOOR(p.h50)
        ) AS median,
        (SELECT lower_value.value
                + (p.h75 - FLOOR(p.h75)) * (upper_value.value - lower_value.value)
         FROM accident_sorted lower_value
         JOIN accident_sorted upper_value
           ON upper_value.rn = CEILING(p.h75)
         WHERE lower_value.rn = FLOOR(p.h75)
        ) AS third_quartile
    FROM accident_positions p
),
percent_stats AS (
    SELECT
        COUNT(value) AS count_value,
        MIN(value) AS minimum,
        AVG(value) AS mean_value,
        MAX(value) AS maximum,
        STDDEV_SAMP(value) AS standard_deviation,
        MAX(value) - MIN(value) AS range_value
    FROM percent_sorted
),
accident_stats AS (
    SELECT
        COUNT(value) AS count_value,
        MIN(value) AS minimum,
        AVG(value) AS mean_value,
        MAX(value) AS maximum,
        STDDEV_SAMP(value) AS standard_deviation,
        MAX(value) - MIN(value) AS range_value
    FROM accident_sorted
),
percent_mode AS (
    SELECT pct_21 AS mode_value
    FROM econ.project_data
    WHERE pct_21 IS NOT NULL
    GROUP BY pct_21
    HAVING COUNT(*) > 1
    ORDER BY COUNT(*) DESC, pct_21
    LIMIT 1
),
accident_mode AS (
    SELECT rate_fatal AS mode_value
    FROM econ.project_data
    WHERE rate_fatal IS NOT NULL
    GROUP BY rate_fatal
    HAVING COUNT(*) > 1
    ORDER BY COUNT(*) DESC, rate_fatal
    LIMIT 1
)
SELECT 'Count' AS statistic,
       percent_stats.count_value AS percent_under_21,
       accident_stats.count_value AS fatal_accidents_per_1000
FROM percent_stats
CROSS JOIN accident_stats

UNION ALL
SELECT 'Minimum',
       percent_stats.minimum,
       accident_stats.minimum
FROM percent_stats
CROSS JOIN accident_stats

UNION ALL
SELECT '1st Quartile',
       percent_quartiles.first_quartile,
       accident_quartiles.first_quartile
FROM percent_quartiles
CROSS JOIN accident_quartiles

UNION ALL
SELECT 'Median',
       percent_quartiles.median,
       accident_quartiles.median
FROM percent_quartiles
CROSS JOIN accident_quartiles

UNION ALL
SELECT 'Mean',
       percent_stats.mean_value,
       accident_stats.mean_value
FROM percent_stats
CROSS JOIN accident_stats

UNION ALL
SELECT '3rd Quartile',
       percent_quartiles.third_quartile,
       accident_quartiles.third_quartile
FROM percent_quartiles
CROSS JOIN accident_quartiles

UNION ALL
SELECT 'Maximum',
       percent_stats.maximum,
       accident_stats.maximum
FROM percent_stats
CROSS JOIN accident_stats

UNION ALL
SELECT 'Standard Deviation',
       percent_stats.standard_deviation,
       accident_stats.standard_deviation
FROM percent_stats
CROSS JOIN accident_stats

UNION ALL
SELECT 'Range',
       percent_stats.range_value,
       accident_stats.range_value
FROM percent_stats
CROSS JOIN accident_stats

UNION ALL
SELECT 'Mode',
       (SELECT mode_value FROM percent_mode),
       (SELECT mode_value FROM accident_mode);
