# Introduction 
Jump inside of the data job market. I focused on data analyst jobs where high-demand skills meet high salaries in data analytics. 

For SQL queries - [project_sql folder](/project_sql/)

# Background 
In this project, I follow along with Luke Barousse's "SQL for Data Analytics" course. Barousee lays the foundations for SQL query writting, database management (PostgreSQL), and project management (GitHub). Using his in-depth data set [SQL Course](https://lukebarousse.com/sql), he walks through unpacking job titles, salaries, locations, and essential skills. 

### Questions answered in the SQL queries: 
1. What are the top-paying data analyst jobs?
2. What skills are required for these top-paying jobs? 
3. What skills are most in demand for data analyst? 
4. Which skills are associated with higher salaries? 
5. What are the most optimal skills to learn?

# Tools I Used
For this analysis, I learned to leverage key tools: 

- **SQL**: The key tool that allowed me to query the database and unlock critical analysis points. 
- **PostgreSQL**: The database mangement system. 
- **Git & Github**: Version control system used for sharing SQL scripts and analysis. 

# The Analysis
Each query for this project investigated specific aspects of the data analyst job market.

### 1. Top Paying Data Analyst Jobs
To find the highest paying jobs. I filtered data anlayst positions by average yearly salary and location, focusing on remote jobs. 
```sql
SELECT
    job_id,
    job_title, 
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date,
    company_dim.name AS company_name
FROM 
    job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE 
    job_title_short = 'Data Analyst' AND 
    job_location = 'Anywhere' AND 
    salary_year_avg IS NOT NULL
ORDER BY 
    salary_year_avg DESC
LIMIT 10

``` 

### 2. Top Paying Jobs Skills

The second query finds the highest paying skills that are key for the highest paying jobs. These insights show what skills are important to develop for job-seekers like myself. 

```sql
WITH top_paying_jobs AS (
    SELECT
        job_id,
        job_title, 
        job_location,
        job_schedule_type,
        salary_year_avg,
        job_posted_date,
        company_dim.name AS company_name
    FROM 
        job_postings_fact
    LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
    WHERE 
        job_title_short = 'Data Analyst' AND 
        job_location = 'Anywhere' AND 
        salary_year_avg IS NOT NULL
    ORDER BY 
        salary_year_avg DESC
    LIMIT 10
) 

SELECT * 
FROM top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
    salary_year_avg DESC
```

### 3. Top Demanded Skills
To find the highest demanded skills, this query uses the count aggregation to find the skills that are most frequently mentioned in job listings. 

```sql
SELECT 
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM 
    job_postings_fact 
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND
    job_work_from_home = True
GROUP BY 
    skills
ORDER BY
    demand_count DESC
LIMIT 5
```

### 4. Top Paying Skills 
The fourth query builds off the third by focusing on the highest paying skills in job postings. 

```sql
SELECT 
    skills,
    ROUND(AVG(salary_year_avg),0) AS avg_salary
FROM 
    job_postings_fact 
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND 
    salary_year_avg IS NOT NULL
GROUP BY 
    skills
ORDER BY
    avg_salary DESC
LIMIT 25
```

### 5. Optimal Skills 
The final query uses CTE's to combine the work from the previous queries to give great insight. By combining the highest paying skills and most in demand skills, job-seekers like myself can see optimize their skillset. 

```sql
WITH skills_demand AS (
    SELECT 
        skills_dim.skill_id,
        skills_dim.skills,
        COUNT(skills_job_dim.job_id) AS demand_count
    FROM 
        job_postings_fact 
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short = 'Data Analyst' AND
        job_work_from_home = True AND 
        salary_year_avg IS NOT NULL
    GROUP BY 
        skills_dim.skill_id
), average_salary AS (
    SELECT 
        skills_job_dim.skill_id,
        ROUND(AVG(job_postings_fact.salary_year_avg),0) AS avg_salary
    FROM 
        job_postings_fact 
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short = 'Data Analyst' AND 
        salary_year_avg IS NOT NULL AND 
        job_work_from_home = TRUE
    GROUP BY 
        skills_job_dim.skill_id
)

SELECT 
    skills_demand.skill_id,
    skills_demand.skills,
    demand_count,
    avg_salary
FROM 
    skills_demand
INNER JOIN average_salary ON average_salary.skill_id = skills_demand.skill_id
WHERE 
    demand_count > 10
ORDER BY 
    demand_count DESC,
    avg_salary DESC
LIMIT 25
```

# What I Learned
Along with learning the foundations of SQL and database management. This project uncovered important insights on the data job market. Showing that high demand skills include popular languages like SQL, Python, Excel and the highest paying skills are often cloud based like AWS or Azure. 

# Conclusions
This project was completed with the guidance and instruction of Luke Barousse's SQL for Data Analytics. I was able to not only learn foundational skills for data analytics but also see the skills that are most important and profitable for jobs in the data world. I developed the ability to construct SQL queries, set up a local database server, and utilize GitHub's version control to track progress and publicize projects. This project adds valuable skills and experience for my journey into the ever changing data world. 
