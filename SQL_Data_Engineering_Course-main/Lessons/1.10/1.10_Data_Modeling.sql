Select *
from information_schema.columns
where table_catalog = 'data_jobs';

pragma show_tables_expanded;
describe job_postings_fact;