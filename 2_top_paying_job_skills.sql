/*
    Question: What skills are required for the top-paying data analyst jobs?
    - Use the top 10 highest-paying Data Analyst jobs from first query
    - Add the specific skills required for these roles
    - Why? It provides a detailed look at which high-paying jobs demand certain skills,
        helping job seekers understand which skills to develop that align with top salaries

*/

WITH top_paying_jobs AS
(
    SELECT
        job_id,
        company_name.name,
        job_title,
        salary_year_avg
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
)

SELECT
    top_paying_jobs.*,
    skills
FROM 
    top_paying_jobs
INNER JOIN
    skills_job_dim AS skillIDs ON
    skillIDs.job_id = top_paying_jobs.job_id
INNER JOIN
    skills_dim AS skills ON
    skills.skill_id = skillIDs.skill_id
ORDER BY
        salary_year_avg DESC
