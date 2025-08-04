# Introduction
For this section, I conducted an analysis of the data job market using SQL queries. I focused on data analyst roles and was particularly interested in identifying the top-paying jobs, most in-demand skills, and where high demand meets high salary in data analytics.

# Background
The purpose behind this project was to navigate the data analyst job market more effectively by determining the highest-paying and most in-demand skills. The data used included insights on job titles, salaries, locations, and essential skills.

**The questions I focused on answering through SQL queries were:**

1. What are the top-paying data analyst jobs?  
2. What skills are required for these top-paying jobs?  
3. What skills are most in demand for data analysts?  
4. Which skills are associated with higher salaries?  
5. What are the most optimal skills to learn?

# Tools Used
To explore the data analyst job market, I used several key tools:
- **SQL:** The core of my analysis. This allowed me to query the database and extract key insights.
- **PostgreSQL:** Used as the database management system to host the job data.
- **Visual Studio Code:** My preferred IDE for writing and executing queries.
- **Git and GitHub:** Essential for version control and tracking code history. Also useful for sharing SQL code and collaborating with others.

# Analysis
Each query in this project was broken into its own section to explore a specific aspect of the data analyst job market.

---

**1. Top-Paying Data Analyst Jobs**
To identify the highest-paying roles, I filtered data analyst positions by average yearly salary and location, focusing on remote jobs. This query highlights the top opportunities in the field.

```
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
```

Here’s a breakdown of the top data analyst jobs in 2023:
- **Wide Salary Range:** The top 10 highest-paying data analyst roles range from $184,000 to $650,000, indicating substantial earning potential.
- **Diverse Employers:** Companies such as AT&T and Meta offer high salaries, showing strong interest across various industries.
- **Job Title Variety:** Job titles range from Data Analyst to Director of Analytics, reflecting the wide scope of roles within data analytics.

### Results

![Question 1 Result](/Images/Question%201%20Result.png)

---

**2. Skills Required for Top-Paying Jobs**  
For this, I joined the Job Postings table with the Skills data to determine what skills were needed for the highest-paying jobs. This query offered great insight into what employers value most for high-compensation roles.

```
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
```

The breakdown of the most demanded skills for the top 10 highest-paying data analyst jobs in 2023:

- **SQL:** Leading the list with 8 mentions.
- **Python:** Close behind with 7 mentions.
- **Tableau:** Highly sought after with 6 mentions.  
  Other in-demand tools include **R**, **Snowflake**, **Pandas**, and **Excel**.

### Results

![Question 2 Result](/Images/Question%202%20Result.png)

---

**3. Most In-Demand Skills for Data Analysts**  
This query helped identify the skills that appear most frequently in job postings for data analysts. It highlights where the demand is concentrated.

```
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
```

The most in-demand skills for data analysts in 2023:

- **SQL** and **Excel** are the most frequently listed, underscoring their importance for data processing and spreadsheet manipulation.
- **Programming and visualization tools** such as **Python**, **Tableau**, and **Power BI** are essential. These tools support data storytelling and decision-making.

### Results

![Question 3 Result](/Images/Question%203%20Result.png)

---

**4. Skills Associated with Higher Salaries**  
This section examined which skills are linked to higher average salaries.

```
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
```

Top-paying skills for data analysts:
- **High Demand for Big Data & ML Skills:** Analysts with expertise in PySpark, Couchbase, DataRobot, Jupyter, Pandas, and NumPy command high salaries. These tools reflect the value of data processing and predictive modeling.  

- **Software Development & Deployment Proficiency:** Skills like GitLab, Kubernetes, and Airflow show that proficiency in data pipeline management and automation bridges the gap between analytics and engineering.

- **Cloud Computing Expertise:** Tools such as Elasticsearch, Databricks, and GCP reflect the growing importance of cloud-based environments. Proficiency in these tools significantly boosts earning potential.

### Results

![Question 4 Result](/Images/Question%204%20Result.png)

---

**5. Most Optimal Skills to Learn**  
This section brings together earlier queries to identify the skills that are both in high demand and associated with high salaries. These insights help prioritize skill development.

```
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
```

The most optimal skills for data analysts in 2023:

- **High-Demand Programming Languages:** **Python** and **R** are in high demand, with 236 and 148 mentions respectively. Their average salaries are ~$101,397 and ~$100,499. While widely used, they’re also highly valued.
- **Cloud Tools and Technologies:** Specialized tools such as **Snowflake**, **Azure**, **AWS**, and **BigQuery** show high demand with competitive average salaries. This reflects the growing role of cloud platforms and big data in analytics.
- **Business Intelligence and Visualization Tools:** Tools like **Tableau** and **Looker** are highly sought after, with demand counts of 230 and 49. Their average salaries are ~$99,288 and ~$103,795, respectively. These tools are critical for turning data into actionable insights.
- **Database Technologies:** Skills in **Oracle**, **SQL Server**, and **NoSQL** have average salaries ranging from $97,786 to $104,534. This indicates the continued importance of data storage, retrieval, and management expertise.

### Results

![Question 5 Result](/Images/Question%205%20Result.png)

---

# What I Learned
- **Complex Query Crafting:** I mastered advanced SQL practices like table joins and using `WHERE` clauses for high-level filtering.
- **Data Aggregation:** I became proficient in using `GROUP BY`, along with aggregate functions such as `COUNT()` and `AVG()`.
- **Analytical Thinking:** I improved my real-world problem-solving by turning business questions into meaningful and insightful SQL queries.

# Conclusions

**Insights**
From my analysis, there were many general insights that were observed


1. **Top-Paying Jobs:** Remote data analyst roles offer significant salary ranges, with the highest reaching $650,000.
2. **Skills for Top-Paying Roles:** SQL is a key requirement for high-salary positions.
3. **Most In-Demand Skills:** SQL is not only the most valuable for salary but also the most requested overall.
4. **Skills with Higher Salaries:** Specialized tools like **SVN** and **Solidity** are tied to top salaries, indicating demand for niche expertise.
5. **Optimal Skill Set:** SQL is both high in demand and high in salary, making it the most valuable core skill for data analysts looking to increase their market value.

**Closing Thoughts**
This project improved my SQL skills and gave me valuable insights into the job market for data analysts. The findings from the analysis serve as a guide to prioritizing skill development and job search efforts. This is especially helpful for aspiring data analysts such as myself as they can best position themselves in a competitive job market by focusing on the skills in high demand that return the highest salaries. This deep dive exploration really highlights the importance of continuous learning and adaption to the ever changing landscape and emerging trends in the data analytics field.