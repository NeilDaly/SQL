/*
    Question: What are the top paying data analyst jobs?
    -- Identify the top 10 higest-paying Data Analyst Roles that are available remotely
    - Focuses on job postings with specified salaries (remove nulls)
    - Why? Highlight the top paying oppurtunities for Data Analysts, offering insights into employment options
*/

SELECT
    job_id,
    company_name.name,
    job_title,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date
FROM
    job_postings_fact AS jobs
LEFT JOIN
    company_dim AS company_name ON
    company_name.company_id = jobs.company_id
WHERE
    job_title_short = 'Data Analyst' AND
    job_location = 'Anywhere' AND
    salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 10
