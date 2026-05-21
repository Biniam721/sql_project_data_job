# Introduction
📊 Dive into the data job market! Focusing on data analyst roles, this project explores top-paying jobs, in-demand skills, and where high demand meets high salary in data analytics.

SQL queries? Check them out here: [project sql folder](/project%20sql/)

# Background
As the demand for Data Analysts continues to grow, employers are increasingly seeking professionals with advanced technical and analytical skills. Modern analytics roles now extend beyond traditional reporting and visualization, incorporating areas such as machine learning, cloud technologies, automation, and data engineering. This analysis investigates the top-paying skills in Data Analyst job postings to better understand which technologies are most strongly associated with high-salary opportunities in 2023.

### The questions i wanted to answer through my SQL queries were:

1. What are the top-paying jobs for my role
2. What are the skis required for these top-paying roles
3. what are the most in-demand skills for my role
4. what are the top skills based on salary for my role
5. what are the most optima skillsto earn

# 🛠️ Tools I Used
For my deep dive into the data analyst job market, I harnessed the power of several key tools:

- **SQL** – Used to query, filter, and analyze job posting data
- **PostgreSQL** – Database management system used for data exploration
- **Visual Studio Code** – Used for writing and managing SQL queries
- **Git & GitHub** – Version control and project documentation
- **Markdown** – Used to create and format the project README file

# The Analysis
Each query for this project aimed at investigating specific aspects of the data analyst job market. Here's how I approached each question:

### 1. What are the top-paying jobs for my role
Identify the Top 10 Highest-paying Data Analyst roles that are available remotely. Focuses on job postings with specified salaries. Why? Aims to highlight the top-paying opportunities for Data Analysts, offering insights into employment options and location flexibility.

```sql
SELECT
    job_id, 
    job_title,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_Posted_date :: DATE,
    name as company_name
FROM
    job_postings_fact AS jpf
LEFT JOIN company_dim ON jpf.company_id = company_dim.company_id    
WHERE
    job_title_short = 'Data Analyst' AND
    salary_year_avg IS NOT NULL AND
    job_location = 'Anywhere'
ORDER BY salary_year_avg DESC
LIMIT 10;
```
🔍Here's the breakdown of the top data analyst jobs in 2023:
- The top-paying Data Analyst roles showed a **wide salary range**, highlighting significant differences in compensation across specialized analytics positions
- High-paying opportunities came from **diverse employers**, including technology, healthcare, telecommunications, and social media companies
- There was noticeable **job title variety**, showing that high-paying analytics roles extend beyond the standard “Data Analyst” title into more specialized and leadership-focused positions

![Top Paying Roles](images/top_paying.png)
*Bar graph visualizing the salary for the top 10 salaries for data anaysts; ChatGPT generated this graph from my SQL query results*

### 2. What are the skis required for these top-paying roles
Use the top 10 highest-paying Data Analyst jobs from first query. Add the specific skills required for these roles. why? It provides a detailed look at which high-paying jobs demand certain skills, helping job seekers understand which skills to develop that align with top salaries.

```sql

WITH top_paying_jobs AS(
    SELECT
        job_id, 
        job_title,
        job_location,
        job_schedule_type,
        salary_year_avg,
        job_Posted_date :: DATE,
        company_dim.name as company_name
    FROM
        job_postings_fact AS jpf
    LEFT JOIN company_dim ON jpf.company_id = company_dim.company_id    
    WHERE
        job_title_short = 'Data Analyst' AND
        salary_year_avg IS NOT NULL AND
        job_location = 'Anywhere'
    ORDER BY salary_year_avg DESC
    LIMIT 10
)
```

🔍 Breakdown of the Most In-Demand Skills for High-Paying Data Analyst Jobs

- **SQL** appeared as one of the most frequently required skills, reinforcing its importance as a core skill for high-paying Data Analyst roles
- Tools related to **data visualization and business intelligence**, such as Tableau and Power BI, were highly demanded across top-paying positions
- Programming and analytical tools including **Python**, Excel, and cloud-related technologies showed strong demand, highlighting the growing need for technical and data-driven problem-solving skills

![Top Paying Skills]()

### 3. what are the most in-demand skills for my role
join jobl postings to inner join table to query 2. Identify the top 5 in-demand skills for a data analyst role. Focus on all job postings. why? Retrives the top 5 skills with the highest demand in the job marker, providing insights into the most vauabebe skis for job seekers.

```sql
SELECT
    skills AS skill_name,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM
    job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND
    job_work_from_home = TRUE
GROUP BY skills
ORDER BY demand_count DESC
LIMIT 5;
```
🔍Here's the breakdown of the most demanded skills for data analysts in 2023

- **SQL** was the most requested skill with over 92,000 job postings, making it the foundational skill for Data Analyst roles
- **Excel**, **Tableau**, and **Power BI** remained highly demanded, showing the continued importance of reporting, spreadsheet analysis, and data visualization skills
- **Python** ranked among the top in-demand skills, reflecting the growing need for automation, data processing, and advanced analytics capabilities in modern data roles

![Top Demanded Skills](images/demand_skill.png)
*Table of top demand skills for data analysts*

### 4. what are the top skills based on salary for my role
Look at the average salary associated with each skill for data analyst postions. Focuses on roles with specified salaries, regardless of location or schedule type. Why? It reveals how different skills impact salary leves for data analytics and helps identify the most financially rewarding skills to acquire or improve.

```sql
SELECT
    skills AS skill_name,
    ROUND(AVG(salary_year_avg), 0) AS average_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND
    salary_year_avg IS NOT NULL
GROUP BY skills
ORDER BY average_salary DESC
LIMIT 25;
```

🔍Here's a breakdown of the results for top paying skills for data analysts:
- Specialized and emerging technologies such as **SVN**, **Solidity**, and **Couchbase** were associated with some of the highest average salaries, indicating strong demand for niche technical expertise
- AI, Machine Learning, and Big Data tools including **PyTorch**, **TensorFlow**, **Keras**, **MXNet**, and **Hugging Face** appeared frequently, highlighting the growing influence of AI-driven analytics roles
- Cloud infrastructure, automation, and engineering technologies such as **Terraform**, **Kafka**, **Ansible**, **GitLab**, and **VMware** were strongly connected to high-paying opportunities, showing the increasing overlap between Data Analytics and Data Engineering skills.

![Top Paying skills](images/Paying_skill.png)
*Table of top paying skills for data analysts in 2023*

### 5. what are the most optima skillsto earn
Identify skills in high demand and associated with high average salaries for Data Anayst roles. Concentrates on remote positions with specified salaries to ensure relevance to job seekers seeking remote work. why? Targets skills that offer job security (high demand) and financial benefits (high salary), offering strategic insights for career development in data anaysis.

```sql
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

SELEC
```

🔍Here's a breakdown of the most optimal skills for data analysts in 2023:
- Skills such as **PySpark**, **Databricks**, **Airflow**, and **Kubernetes** combined both high demand and high average salaries, making them some of the most valuable technical skills for Data Analysts in 2023
- Python ecosystem tools including **Pandas**, **NumPy**, and **Jupyter** appeared frequently, highlighting the importance of programming, data manipulation, and analytical workflows in modern analytics roles
- Cloud, DevOps, and collaboration technologies like **GitLab**, **Bitbucket**, **Linux**, and **Atlassian** were also associated with strong salaries, reflecting the growing integration between Data Analytics, Data Engineering, and software development practices

![Optima Skills](images/optimal.png)
*Table of the most optimal skills fro data analysts in 2023*

# What I Learned

Through this project, I strengthened my SQL and data analysis skills by working with real-world job posting data. I learned how to use joins, CTEs, aggregations, filtering, and ordering techniques to answer business-focused questions and uncover meaningful insights from large datasets.

I also gained a deeper understanding of the Data Analyst job market in 2023. The analysis showed that SQL remains the most essential skill for analysts, while technologies related to Python, cloud platforms, machine learning, and data engineering are becoming increasingly valuable for higher-paying roles.

Additionally, I learned the importance of combining technical analysis with data visualization and storytelling to communicate insights effectively through a professional project README.


# Conclusions

The analysis revealed that the highest-paying Data Analyst jobs were strongly associated with remote work, specialized technical skills, and advanced analytical capabilities. While traditional tools like SQL, Excel, and Tableau remained highly demanded, emerging technologies related to AI, cloud computing, and data engineering were linked to some of the highest salaries.

The findings also showed that employers increasingly value analysts who can work beyond basic reporting by integrating programming, automation, and scalable data technologies into their workflows.

Overall, this project demonstrates that Data Analysts who develop a combination of analytical, programming, and engineering skills are better positioned to access high-demand and high-paying opportunities in the evolving data industry.