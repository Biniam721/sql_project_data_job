-- Top Paying Data Analyst Skills
/*
 - Identify the Top 10 Highest-paying Data Anayst roles that are available remotey.
 - Focuses on job postings with specified salaries.
 - Why? Aims to highlight the top-paying opportunities for Data Analysts, offering insights into employment options and location flexibility.
*/

SELECT
    job_id, 
    job_title,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_Posted_date :: DATE
FROM
    job_postings_fact ASjpf
WHERE
    job_title_short = 'Data Analyst' AND
    salary_year_avg IS NOT NULL AND
    job_location = 'Anywhere'
ORDER BY salary_year_avg DESC
LIMIT 10;