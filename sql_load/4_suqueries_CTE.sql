WITH company_jobs AS (
    SELECT
        company_id,
        COUNT(job_id) AS number_of_jobs
    FROM 
        job_postings_fact
    GROUP BY    
        company_id
    ORDER BY 
        number_of_jobs DESC
)

SELECT 
    company_jobs.number_of_jobs,
    company_dim.name AS company_name,
    CASE  
        WHEN company_jobs.number_of_jobs < 10 THEN 'SMALL'
        WHEN company_jobs.number_of_jobs BETWEEN 10 AND 50 THEN 'MEDIUM'
        ELSE 'LARGE'
    END AS company_size_category
FROM
    company_jobs
LEFT JOIN company_dim ON company_jobs.company_id = company_dim.company_id




