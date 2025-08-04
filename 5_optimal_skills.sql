/*
    Question: What are the most optimal skills to learn (aka it's in High demand AND high paying)?
    - Identify skills in high demand and associated with high average salaries for Data Analyst roles
    - Concentrates on remote positions with specified salaries
    - Why? Targets skills that offer job security (high demand) and financial benefits (high salaries),
        offering strategic insights for career development in data analyst
*/

WITH top_remote_demanded_skills AS
(
    SELECT
        skills.skill_id,
        skills.skills,
        COUNT(ID_Table.skill_id) AS job_demand
    FROM
        job_postings_fact AS jobs
    INNER JOIN
        skills_job_dim AS ID_Table ON
        jobs.job_id = ID_Table.job_id
    INNER JOIN
        skills_dim AS skills ON
        skills.skill_id = ID_Table.skill_id
    WHERE
        job_title_short = 'Data Analyst' AND
        salary_year_avg IS NOT NULL AND
        job_work_from_home = TRUE
    GROUP BY
        skills.skill_id
),

top_remote_paying_skills AS
(
    SELECT
        IDS.skill_id,
        ROUND(AVG(jobs.salary_year_avg), 0) AS average_salary
    FROM
        job_postings_fact AS jobs
    INNER Join
        skills_job_dim AS IDS ON
        jobs.job_id = IDS.job_id
    INNER JOIN
        skills_dim AS skillnames ON
        skillnames.skill_id = IDS.skill_id
    WHERE
        job_title_short = 'Data Analyst' AND
        salary_year_avg IS NOT NULL AND
        job_work_from_home = TRUE
    GROUP BY
        IDS.skill_id
)

SELECT
    top_remote_demanded_skills.skill_id,
    top_remote_demanded_skills.skills,
    top_remote_demanded_skills.job_demand,
    average_salary
FROM
    top_remote_demanded_skills
INNER JOIN
    top_remote_paying_skills ON top_remote_demanded_skills.skill_id = top_remote_paying_skills.skill_id
WHERE
    job_demand > 10
ORDER BY
    job_demand DESC, 
    average_salary DESC
LIMIT 25