CREATE TEMP TABLE test_responses (
    respondent_id TEXT,
    wave INTEGER,
    status TEXT,
    completion_date TEXT
);

INSERT INTO test_responses VALUES
    ('R101', 1, 'Complete', '2026-04-10'),
    (NULL, 1, 'Complete', '2026-04-11'),
    ('', 2, 'Partial', NULL),
    ('   ', 2, 'Refused', NULL),
    ('R103', 4, 'Refused', NULL),
    ('R103', NULL, 'Partial', NULL),
    ('', '   ', 'Partial', NULL),
    ('R106', 1, 'CC', '2026-04-10'),
    ('R105', 1, 'COMP', '2026-04-11'),
    ('R104', 2, NULL, NULL),
    ('R105', 1, 'Partial', NULL),
    ('R105', 1, 'Refused', NULL),
    ('R105', 1, 'Partial', NULL),
    ('R101', 1, 'Complete', NULL),
    ('R101', 1, 'Complete', ''),
    ('R101', 1, 'Complete', '    ');


-- 1
SELECT
    'missing_respondent_id' AS test_name,
    4 AS expected,
    COUNT(*) AS actual,
    CASE
        WHEN COUNT(*) = 4 THEN 'PASS'
        ELSE 'FAIL'
    END AS result
FROM test_responses
WHERE respondent_id IS NULL
   OR TRIM(respondent_id) = '';

-- 2
SELECT 'invalid_wave_values' AS test_name,
3 AS expected,
COUNT(*) AS actual,
CASE
    WHEN COUNT(*) = 3 THEN 'PASS'
    ELSE 'FAIL'
END AS result
FROM test_responses
WHERE wave NOT IN (1,2) 
OR wave IS NULL;

-- 3
SELECT 'invalid_statuses' AS test_name,
3 AS expected,
COUNT(*) AS actual,
CASE
    WHEN COUNT(*) = 3 THEN 'PASS'
    ELSE 'FAIL'
END AS result
FROM test_responses
WHERE status NOT IN ('Complete', 'Partial', 'Refused')
OR status IS NULL;

-- 4
WITH duplicated_groups AS(
    SELECT respondent_id, wave, COUNT(*) duplicated_res_wave
    FROM test_responses
    GROUP BY respondent_id, wave
    HAVING COUNT(*) > 1  
)
SELECT 'duplicate_res_wave' AS test_name,
2 AS expected,
COUNT(*) AS actual,
CASE
    WHEN COUNT(*) = 2 THEN 'PASS'
    ELSE 'FAIL'
END AS result
FROM duplicated_groups;

-- 5
SELECT 'invalid_complete_dates' AS test_name,
3 AS expected,
COUNT(*) AS actual,
CASE
    WHEN COUNT(*) = 3 THEN 'PASS'
    ELSE 'FAIL'
END AS result
FROM test_responses
WHERE status = 'Complete' 
AND (completion_date IS NULL OR TRIM(completion_date) = '');

-- 6
WITH invalid_complete_dates AS (
    SELECT * 
    FROM test_responses
    WHERE status = 'Complete'
        AND (
          completion_date IS NULL
          OR TRIM(completion_date) = ''
      )
)
SELECT
    'partial_not_flagged' AS test_name,
    0 AS expected,
    COUNT(*) AS actual,
    CASE
        WHEN COUNT(*) = 0 THEN 'PASS'
        ELSE 'FAIL'
    END AS result
FROM invalid_complete_dates
WHERE status = 'Partial';