/*
Find the top10 companies for posting jobs
They must have >3000 postings
Limit this to only US jobs
*/  

Explain
Select 
    cd.name as company_name,
    count(jpf.*) as posting_count
from job_postings_fact as jpf
left join company_dim as cd
    on jpf.company_id = cd.company_id
WHERE jpf.job_country='United States'
group by cd.name
HAVING count(jpf.job_id)>3000
ORDER BY posting_count desc
;
