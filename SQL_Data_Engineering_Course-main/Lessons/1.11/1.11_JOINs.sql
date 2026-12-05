-- Select
--     jpf.*,
--     cd.*
-- From 
--   job_postings_fact AS jpf
-- left join company_dim AS cd
--   on jpf.company_id = cd.company_id

-- Limit 10;

-- Select
--     job_id,
--     job_title_short,
--     name as company_name,
--     job_location
-- from
--   job_postings_fact AS jpf
-- left join company_dim AS cd
--   on jpf.company_id = cd.company_id 
-- Limit 10;

-- Select
--     jpf.job_id,
--     jpf.job_title_short,
--     cd.name as company_name,
--     jpf.job_location
-- from
--   job_postings_fact AS jpf
-- right join company_dim AS cd
--   on jpf.company_id = cd.company_id;

-- Select
--     jpf.job_id,
--     jpf.job_title_short,
--     cd.name as company_name,
--     jpf.job_location
-- from
--   job_postings_fact AS jpf
-- inner join company_dim AS cd
--   on jpf.company_id = cd.company_id;

Select
    jpf.job_id,
    jpf.job_title_short,
    cd.name as company_name,
    jpf.job_location
from
  job_postings_fact AS jpf
full outer join company_dim AS cd
  on jpf.company_id = cd.company_id;

Select
    count(*)
from
  job_postings_fact AS jpf;

Select 
    jpf.job_id,
    jpf.job_title_short,
    cd.company_id,
    cd.name as company_name,
    jpf.job_location
From
  job_postings_fact AS jpf
left join company_dim AS cd
  on jpf.company_id = cd.company_id;

Select *
From skills_job_dim
Limit 10;

Select *
From skills_dim
Limit 10;

Select
    jpf.job_id,
    jpf.job_title_short,
    sjd.skill_id,
    --sd.skills
From
  job_postings_fact AS jpf
  Left join skills_job_dim AS sjd
    on jpf.job_id = sjd.job_id
Order by
  jpf.job_id
Limit 10;
Select
    jpf.job_id,
    jpf.job_title_short,
    sjd.skill_id,
    sd.skills
From
  job_postings_fact AS jpf
  Left join skills_job_dim AS sjd
    on jpf.job_id = sjd.job_id
  Left join skills_dim AS sd
    on sjd.skill_id = sd.skill_id
