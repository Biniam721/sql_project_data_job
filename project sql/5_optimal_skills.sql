/*
Answer: What are the most optimal skills to earn (aka it's in high demand and a high paying skill)?
- Identify skills in high demand and associated with high average salaries for Data Anayst roles
- Concentrates on remote positions with specified salaries to ensure relevance to job seekers seeking remote work
- why? Targets skills that offer job security (high demand) and financial benefits (high salary),
  offering strategic insights for career development in data anaysis.

*/

WITH demand_skills AS (
    SELECT
        skills_dim.skill_id,
        skills AS skill_name,
        COUNT(skills_job_dim.job_id) AS demand_count
    FROM
        job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short = 'Data Analyst' AND
        job_work_from_home = TRUE
    GROUP BY skills_dim.skill_id
),
salary_skills AS (
    SELECT
        skills_dim.skill_id,
        skills_dim.skills AS skill_name,
        ROUND(AVG(salary_year_avg), 0) AS average_salary
    FROM job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short = 'Data Analyst' AND
        job_work_from_home = TRUE AND
        salary_year_avg IS NOT NULL
    GROUP BY skills_dim.skill_id
    )

SELECT 
    demand_skills.skill_id,
    demand_skills.skill_name,
    demand_skills.demand_count,
    salary_skills.average_salary
FROM demand_skills
INNER JOIN salary_skills ON demand_skills.skill_id = salary_skills.skill_id
WHERE    demand_skills.demand_count > 10 AND
    salary_skills.average_salary > 80000
ORDER BY average_salary DESC, demand_count DESC
LIMIT 25;