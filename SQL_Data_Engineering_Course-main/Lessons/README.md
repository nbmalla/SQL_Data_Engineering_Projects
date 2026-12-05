# HEADING 1
## HEADING 2
### HEADING 3

Normal Text

**Bold text**

*itatics Text*

This is code

- Bullet 1
- Bullet 2
- Bullet 3

1. number 1
2. number 2

[Link Text](https://google.com)
![Project1 Overview](../Resources/images/1_1_Project1_EDA.png)


```sql
SELECT 
    sd.skills,
    COUNT(jpf.*) AS demand_count
FROM job_postings_fact jpf
INNER JOIN skills_job_dim sjd ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim sd ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer' 
    AND jpf.job_work_from_home = True 
GROUP BY
    sd.skills
ORDER BY 
    demand_count DESC
LIMIT 10;
```


