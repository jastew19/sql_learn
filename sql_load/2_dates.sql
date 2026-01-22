SELECT 
    name AS company_name,
    EXTRACT(QUARTER from job_posted_date) AS job_quarter
    
FROM 
    job_postings_fact
LEFT JOIN
    company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE 
    EXTRACT(QUARTER from job_posted_date) = 2 AND 
    job_posted_date > '2023-01-01' AND job_health_insurance = TRUE;

