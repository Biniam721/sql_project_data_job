SELECT
    skills_job_dim.job_id,
    skills.skill_id,
    skills.skills as skill_name,
    skills.type as skill_type
FROM skills_job_dim
INNER JOIN skills_dim as skills on skills.skill_id = skills_job_dim.skill_id
WHERE skills_job_dim.job_id IN (
    SELECT 
        job_id 
    FROM job_postings_fact 
    WHERE 
        EXTRACT(quarter FROM job_posted_date) = 1 AND salary_year_avg >= 70000
        )

UNION

SELECT
    job_postings_fact.job_id,
    null as skill_id,
    null as skill_name,
    null as skill_type
FROM job_postings_fact
WHERE 
    EXTRACT(quarter FROM job_posted_date) = 1 AND salary_year_avg >= 70000
    AND job_postings_fact.job_id NOT IN (
        SELECT job_id 
        FROM skills_job_dim
    );