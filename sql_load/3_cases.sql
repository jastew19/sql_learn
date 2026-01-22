SELECT 
    COUNT(job_id) as number_of_jobs,
    CASE
        WHEN salary_year_avg < 60000 THEN 'Low Salary'
        WHEN salary_year_avg BETWEEN 60000 and 85000 THEN 'Medium Salary'
        WHEN salary_year_avg > 85000 THEN 'High Salary'
        ELSE 'Not listed'
    END AS salary_category
FROM 
    job_postings_fact
WHERE
    job_title_short = 'Data Analyst'
GROUP BY 
    salary_category
ORDER BY 
    salary_category;

