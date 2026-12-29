-- 1
SELECT * 
FROM survey_responses 
WHERE respondent_id IS NULL OR TRIM(respondent_id) = '';

-- 2
SELECT * 
FROM survey_responses
WHERE wave NOT IN (1,2) 
OR wave IS NULL;

-- 3
SELECT * 
FROM survey_responses 
WHERE status NOT IN ('Complete', 'Partial', 'Refused')
OR wave IS NULL;

-- 4
SELECT respondent_id, wave, COUNT(*) duplicated_res_wave
FROM survey_responses
GROUP BY respondent_id, wave
HAVING COUNT(*) > 1;

-- 5
SELECT * 
FROM survey_responses 
WHERE status = 'Complete' 
AND (completion_date IS NULL OR TRIM(completion_date) = '');