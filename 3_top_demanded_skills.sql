/*
    Question: What are the most in-demand skills for data analysts?
    - Join job postings to inner join table similar to Query 2
    - Identify the top 5 in-demand skills for a data analyst
    - Focus on all job postings
    - Why? Retrieves the top 5 skills with the highest demand in the job market
        providing insights into the most valuable skills for job seekers
*/

SELECT 
    skills.skills,
    COUNT(IDTable.skill_id) AS demand_count
FROM
    job_postings_fact AS jobs
INNER JOIN
    skills_job_dim AS IDTable ON 
    IDTable.job_id = jobs.job_id
INNER JOIN
    skills_dim AS skills ON
    skills.skill_id = IDTable.skill_id
WHERE
    job_title_short = 'Data Analyst' AND
    job_work_from_home = TRUE
GROUP BY
    skills.skills
ORDER BY
    demand_count DESC
LIMIT 5


