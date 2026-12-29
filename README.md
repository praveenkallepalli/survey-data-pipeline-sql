# Survey Data Pipeline (SQL)

A reproducible SQLite project for exploring and validating synthetic, multi-wave survey submissions. Built to demonstrate practical SQL skills in survey data processing, data quality and repeatable ingestion.

## Project scope

- **Data:** 3,100 synthetic survey submissions across two waves.
- **Fields:** `respondent_id`, `wave`, `status`, `completion_date`.
- **Workflow:** Import raw CSV data, explore response patterns, flag data-quality issues and test validation rules against controlled examples.
- **Environment:** SQLite in GitHub Codespaces; no local installation required.

All respondent data is synthetic. This repository does not contain employer or client data.

## Repository structure

| Path | Purpose |
|---|---|
| `data/raw/` | Synthetic source CSV |
| `sql/01_setup.sql` | Create the survey table and prepare it for full refresh |
| `sql/02_load.sql` | Import the CSV using SQLite CLI commands |
| `sql/03_exploration.sql` | Explore submissions, respondents, waves and duplicates |
| `sql/04_validation.sql` | Flag missing, invalid or duplicate records |
| `sql/05_validation_tests.sql` | Test validation logic using a temporary fixture and expected counts |
| `docs/` | Supporting documentation |

## Run the pipeline

Open the repository in GitHub Codespaces and run the following from the repository root:

1. Create the database and prepare the raw table using `sql/01_setup.sql`.
2. Import the synthetic CSV using `sql/02_load.sql`.
3. Run `sql/03_exploration.sql` to explore the data.
4. Run `sql/04_validation.sql` to identify data-quality issues.
5. Run `sql/05_validation_tests.sql` to check the validation logic.

The import expects the source CSV at `data/raw/survey_responses.csv`, with a header and columns in the same order as the table schema.

The setup and load scripts implement a **full refresh**: rerunning both should leave the database with **3,100 submissions**, rather than appending another copy.

The generated `survey.db` file is not a source artifact and should be excluded from Git.

## Data-quality checks

The validation queries flag:

1. Missing or blank respondent IDs.
2. Waves outside the expected values (1 and 2), including NULL.
3. Unexpected or NULL interview statuses.
4. Multiple submissions for the same respondent and wave.
5. Completed interviews with missing or blank completion dates.

Validation findings are **diagnostic**, not automatic deletions. In particular, repeated respondent-wave submissions may be legitimate and require investigation.

The test script uses controlled records and compares observed violation counts with expected counts. Its PASS/FAIL output is informational; it does not currently stop execution on failure.

## Current limitations

- Uses a single raw response table, not a relational warehouse.
- Does not yet resolve duplicate submissions or harmonise questionnaire variables across waves.
- Full-refresh loading is simple and is not an atomic, failure-safe ingestion transaction.
- Validation tests are SQL-based checks, not an automated CI test suite.

Future work will focus on SQL transformations, deduplication rules and analysis-ready data models.