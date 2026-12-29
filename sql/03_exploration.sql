SELECT COUNT(*) AS total_rows FROM survey_responses;

SELECT * FROM survey_responses LIMIT 5;

-- 2
SELECT COUNT(DISTINCT respondent_id) AS unique_respondents
FROM survey_responses;

-- 3
SELECT COUNT(respondent_id) AS count_submissions, wave
FROM survey_responses
GROUP BY wave;

-- 4
SELECT COUNT(respondent_id) AS count_submissions, wave
FROM survey_responses
WHERE status = 'Complete'
GROUP BY wave;

-- 5
SELECT respondent_id
FROM survey_responses
WHERE wave IN (1,2)
GROUP BY respondent_id
HAVING COUNT(DISTINCT wave) = 2;

-- 6
SELECT respondent_id, wave, COUNT(*) AS submission_count
FROM survey_responses
GROUP BY respondent_id, wave
HAVING COUNT(*) > 1
ORDER BY submission_count DESC  ;

-- 7
SELECT * 
FROM survey_responses 
ORDER BY completion_date DESC
LIMIT 5;

-- 8
SELECT COUNT(*) 
FROM survey_responses 
WHERE completion_date IS NULL
    OR TRIM(completion_date) = '';