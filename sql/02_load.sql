.mode csv
.import --skip 1 data/raw/survey_data.csv survey_responses

SELECT COUNT(*) AS total_rows
FROM survey_responses;