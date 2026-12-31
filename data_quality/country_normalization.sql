-- PostgreSQL Data Quality Investigation
-- Issue: Inconsistent text formatting affecting SQL aggregation
-- Author: Md Abdul Muktadir
-- Date: 2026-12-31

-- Step 1: Create sample dataset
CREATE TABLE country_test (
    id SERIAL PRIMARY KEY,
    country VARCHAR(50)
);

-- Step 2: Insert inconsistent country names
INSERT INTO country_test (country)
VALUES
    ('Germany'),
    ('GERMANY'),
    ('germany'),
    (' Germany '),
    ('Bangladesh'),
    ('BANGLADESH'),
    ('bangladesh'),
    (' Bangladesh ');

-- Step 3: Reproduce the aggregation problem
SELECT
    country,
    COUNT(*) AS total_records
FROM country_test
GROUP BY country
ORDER BY country;

-- Step 4: Normalize country names using LOWER and TRIM
SELECT
    LOWER(TRIM(country)) AS normalized_country,
    COUNT(*) AS total_records
FROM country_test
GROUP BY LOWER(TRIM(country))
ORDER BY normalized_country;

-- Step 5: Regression test
SELECT
    CASE
        WHEN COUNT(DISTINCT LOWER(TRIM(country))) = 2
             AND COUNT(*) = 8
        THEN 'PASSED'
        ELSE 'FAILED'
    END AS regression_test
FROM country_test;

-- Expected results:
-- Before normalization: 8 distinct groups
-- After normalization: 2 distinct groups
-- bangladesh: 4 records
-- germany: 4 records
-- Regression test: PASSED
