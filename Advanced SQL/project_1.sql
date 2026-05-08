-- Create a new tabes january_jobs, february_jobs, and march_jobs with the same structure as the jobs table

-- Create the january_jobs table
CREATE TABLE january_jobs AS
    SELECT *
    FROM job_postings_fact
    WHERE extract(month FROM job_posted_date) = 1;

-- Create the february_jobs table
CREATE TABLE february_jobs AS
    SELECT *
    FROM job_postings_fact
    WHERE extract(month FROM job_posted_date) = 2;  

-- Create the march_jobs table
CREATE TABLE march_jobs AS
    SELECT *
    FROM job_postings_fact
    WHERE extract(month FROM job_posted_date) = 3;


select * from january_jobs limit 5;
select * from february_jobs limit 5;
select * from march_jobs limit 5;

-- categorice the saaries from each job postings
select 
    count(job_id) as job_count,
    case
        when salary_year_avg < 50000 then 'Low Salary'
        when salary_year_avg >= 50000 and salary_year_avg < 100000 then 'Standard'
        when salary_year_avg >= 100000 then 'High Salary'
        else 'Unknown Salary'
    end as salary_buckets
from job_postings_fact
where
    job_title_short = 'Data Analyst'
group by
    salary_year_avg
ORDER BY
    salary_buckets;

select 
    skills_dim.skill_id,
    skills_dim.skills as skill_name,
    top_skills.skill_count
from skills_dim  
join 
    (select 
        skill_id,
        count(*) as skill_count
    from skills_job_dim
    GROUP BY skill_id
    ORDER BY skill_count DESC
    LIMIT 5
    )
as top_skills 
on skills_dim.skill_id = top_skills.skill_id
order by top_skills.skill_count desc;


SELECT
    company_job_count.company_id,
    company_job_count.job_count,
    CASE
        WHEN company_job_count.job_count < 10 THEN 'Small'
        WHEN company_job_count.job_count BETWEEN 10 AND 50 THEN 'Medium'
        ELSE 'Large'
    END AS company_size
FROM (
    SELECT
        company_id,
        COUNT(job_id) AS job_count
    FROM job_postings_fact
    GROUP BY company_id
) AS company_job_count
ORDER BY company_job_count.job_count DESC;