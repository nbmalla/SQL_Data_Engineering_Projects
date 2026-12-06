
-- .read SQL_Data_Engineering_Course-main/Lessons/1.22/1.22_DDL_DML_Pt2.sql
CREATE OR REPLACE Table staging.job_postings_flat AS
Select
    jpf.job_id,
    jpf.job_title, 
    jpf.job_title_short,
    jpf.job_location,
    jpf.job_via,
    jpf.job_schedule_type,
    jpf.job_work_from_home,  
    jpf.search_location,
    jpf.job_posted_date,
    jpf.job_no_degree_mention,
    jpf.job_health_insurance,
    jpf.job_country,
    jpf.salary_rate,
    jpf.salary_year_avg,
    jpf.salary_hour_avg,
    cd.name as company_name,
From data_jobs.job_postings_fact as jpf
LEFT JOIN data_jobs.company_dim as cd
    on jpf.company_id = cd.company_id;

SELECT * FROM staging.job_postings_flat
Limit 10;

SELECT COUNT(*) 
FROM staging.job_postings_flat;

SELECT * FROM staging.job_postings_flat AS jpf
JOIN staging.priority_role AS r
    ON jpf.job_title_short = r.role_name;


SELECT
    jpf.*
FROM staging.job_postings_flat AS jpf
JOIN staging.priority_role AS r
    ON jpf.job_title_short = r.role_name
Where r.priority_lvl = 1;
Create OR REPLACE view staging.priority_jobs_flat_view AS
SELECT
    jpf.*
FROM staging.job_postings_flat AS jpf
JOIN staging.priority_role AS r
    ON jpf.job_title_short = r.role_name
Where r.priority_lvl = 1 ;

Select
    job_title_short,
    COUNT(*) as job_count
FROM staging.priority_jobs_flat_view
GROUP BY job_title_short   
Order by job_count DESC;


Create TEMPORARY TABLE senior_jobs_flat_temp AS
Select *
   FROM staging.priority_jobs_flat_view
   Where job_title_short = 'Senior Data Engineer';

Select
    job_title_short,
    COUNT(*) as job_count
FROM staging.priority_jobs_flat_view
GROUP BY job_title_short   
Order by job_count DESC;




SELECT count(*) FROM staging.job_postings_flat;
Select count(*) FROM staging.priority_jobs_flat_view;
SELECT COUNT(*) FROM senior_jobs_flat_temp;

DELETE FROM senior_jobs_flat_temp
Where job_posted_date = '2024-01-01';

SELECT count(*) FROM staging.job_postings_flat;
Select count(*) FROM staging.priority_jobs_flat_view;
SELECT COUNT(*) FROM senior_jobs_flat_temp;



SELECT * FROM staging.job_postings_flat;

truncate table staging.job_postings_flat;

Insert into staging.job_postings_flat
Select
    jpf.job_id,
    jpf.job_title, 
    jpf.job_title_short,
    jpf.job_location,
    jpf.job_via,
    jpf.job_schedule_type,
    jpf.job_work_from_home,  
    jpf.search_location,
    jpf.job_posted_date,
    jpf.job_no_degree_mention,
    jpf.job_health_insurance,
    jpf.job_country,
    jpf.salary_rate,
    jpf.salary_year_avg,
    jpf.salary_hour_avg,
    cd.name as company_name,
From data_jobs.job_postings_fact as jpf
LEFT JOIN data_jobs.company_dim as cd
    on jpf.company_id = cd.company_id
Where job_posted_date >= '2024-01-01';
SELECT count(*) FROM staging.job_postings_flat;
Select count(*) FROM staging.priority_jobs_flat_view;
SELECT COUNT(*) FROM senior_jobs_flat_temp;