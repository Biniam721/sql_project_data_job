CREATE TABLE job_appied (
    job_id INT,
    appication_sent_date DATE,
    custom_resume BOOLEAN,
    resume_fie_name VARCHAR(255),
    cover_letter_sent BOOLEAN,
    cover_letter_file_name VARCHAR(255),
    status VARCHAR(50)
    );

SELECT * FROM job_appied;


INSERT INTO job_appied (
    job_id,
    appication_sent_date,
    custom_resume,
    resume_fie_name,
    cover_letter_sent,
    cover_letter_file_name,
    status
)
VALUES (
    1,
    '2024-06-01',
    TRUE,
    'resume_software_engineer.pdf',
    TRUE,
    'cover_letter_software_engineer.pdf',
    'Applied'
),
(
    2,
    '2024-06-05',
    FALSE,
    'resume_generic.pdf',
    FALSE,
    NULL,
    'Applied'
),
(
    3,
    '2024-06-10',
    TRUE,
    'resume_data_scientist.pdf',
    TRUE,
    'cover_letter_data_scientist.pdf',
    'Interview Scheduled'
),
(
    4,
    '2024-06-15',
    FALSE,
    'resume_generic.pdf',
    FALSE,
    NULL,
    'Rejected'
),
(
    5,
    '2024-06-20',
    TRUE,
    'resume_product_manager.pdf',
    TRUE,
    'cover_letter_product_manager.pdf',
    'Offer Received'
);

SELECT * FROM job_appied;
delete from job_appied where job_id = 1;

DROP TABLE job_appied;
--exercise1
SELECT 
    salary_year_avg,
    salary_hour_avg,
    job_schedule_type,
    job_posted_date ::DATE AS job_posted_date
FROM job_postings_fact
WHERE
    job_posted_date >= '2023-06-01'
ORDER BY job_schedule_type;

--exercise 2
SELECT
    COUNT(job_id) AS job_posted_count,
    EXTRACT(MONTH FROM job_posted_date  AT TIME ZONE 'UTC' AT TIME ZONE 'America/New_York' ) AS job_posted_month
FROM job_postings_fact
GROUP BY job_posted_month
ORDER BY job_posted_month;

--exercise 3
SELECT
    company_dim.name,
    job_postings_fact.job_health_insurance,
    EXTRACT(QUARTER FROM job_postings_fact.job_posted_date) AS job_posted_quarter
FROM job_postings_fact
JOIN company_dim ON job_postings_fact.job_id = company_dim.company_id
WHERE 
  (EXTRACT(YEAR FROM job_postings_fact.job_posted_date) = 2023
  AND EXTRACT(QUARTER FROM job_postings_fact.job_posted_date) = 2)
  AND job_postings_fact.job_health_insurance = TRUE;