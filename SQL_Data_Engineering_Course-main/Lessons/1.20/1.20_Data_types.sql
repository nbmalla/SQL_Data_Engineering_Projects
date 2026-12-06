-- Connect to the course database (requires MOTHERDUCK_TOKEN in your environment)
ATTACH IF NOT EXISTS 'md:_share/data_jobs/87603155-cdc7-4c80-85ad-3a6b0d760d93' AS data_jobs;
USE data_jobs;

SELECT
    table_name,
    column_name,
    data_type
from information_schema.columns
where table_name = 'job_postings_fact';

DESCRIBE job_postings_fact;


select
    job_id,
    job_work_from_home,
    job_posted_date,
    salary_year_avg
from job_postings_fact
limit 10;

select
    job_id,
    Cast(job_work_from_home as INTEGER) as job_work_from_home,
    CAST(job_posted_date as DATE) as job_posted_date,
    CAST(salary_year_avg as DECIMAL(10, 0)) as salary_year_avg
from job_postings_fact
where salary_year_avg is not null
limit 10;