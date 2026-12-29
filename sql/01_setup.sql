CREATE TABLE IF NOT EXISTS survey_responses(
    respondent_id TEXT,
    wave INTEGER,
    status TEXT,
    completion_date TEXT
);

DELETE FROM survey_responses;
