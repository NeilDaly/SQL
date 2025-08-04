/*
    Question: What are the top skills based on salary?
    - Look at the Average Salary associated with each skill for Data Analyst Positions
    - Focuses on roles with specified salaries, regardless of location
    - Why? It reveals how different skills impact salary levels for Data Analysts and 
        helps identify the most financially rewarding skills to acquire or improve
*/

SELECT
    skills AS skill_name,
    ROUND(AVG(salary_year_avg), 0) AS rounded_salary_average
FROM
    job_postings_fact AS jobs
INNER JOIN
    skills_job_dim AS ID_Table ON
    ID_Table.job_id = jobs.job_id
INNER JOIN
    skills_dim AS skills ON
    skills.skill_id = ID_Table.skill_id
WHERE
    job_title_short = 'Data Analyst' AND
    salary_year_avg IS NOT NULL AND
    job_work_from_home = TRUE
GROUP BY
    skills
ORDER BY
    rounded_salary_average DESC
LIMIT 25