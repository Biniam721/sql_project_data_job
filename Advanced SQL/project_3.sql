SELECT
    job_title_short,
    job_via,
    search_location,
    job_posted_date :: DATE,
    salary_year_avg
from
    (SELECT *
    FROM january_jobs
    UNION ALL
    SELECT *
    FROM february_jobs
    UNION ALL
    SELECT *
    FROM march_jobs
    ) AS quarter_1_jobs
WHERE 
    salary_year_avg > 70000 AND job_title_short = 'Data Analyst'
ORDER BY salary_year_avg DESC