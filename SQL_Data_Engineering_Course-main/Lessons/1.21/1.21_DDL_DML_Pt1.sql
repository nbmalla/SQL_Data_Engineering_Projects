--.read SQL_Data_Engineering_Course-main/Lessons/1.21/1.21_DDL_DML_Pt1.sql
USE data_jobs;

DROP DATABASE IF EXISTS jobs_mart;
CREATE DATABASE IF NOT EXISTS jobs_mart;

SHOW DATABASES;
SELECT * FROM information_schema.schemata;

USE jobs_mart;

CREATE SCHEMA IF NOT EXISTS staging;

CREATE TABLE IF NOT EXISTS staging.preferred_role (
    role_id   INT PRIMARY KEY,
    role_name VARCHAR(50)
);

SELECT * FROM information_schema.tables WHERE table_catalog = 'jobs_mart';
DROP TABLE IF EXISTS main.preferred_role;

SELECT * 
FROM information_schema.tables 
WHERE table_catalog = 'jobs_mart';
INSERT INTO staging.preferred_role (role_id, role_name) VALUES
(1, 'Data Engineer'),
(2, 'Senior Data Engineer'),
(3, 'Software Engineer');


SELECT * 
FROM staging.preferred_role;

Alter TABLE staging.preferred_role
ADD COLUMN preferred_role boolean;
--Alter TABLE staging.preferred_role
--DROP COLUMN preferred_role;

UPDATE staging.preferred_role
SET preferred_role = True
WHERE role_id = 1 or role_id = 2 ;

UPDATE staging.preferred_role
SET preferred_role = False
WHERE role_id = 3;

ALTER TABLE staging.preferred_role
RENAME TO priority_role;



ALTER TABLE staging.priority_role
RENAME COLUMN preferred_role TO priority_lvl;

AlTER TABLE staging.priority_role
AlTER COLUMN priority_lvl type Integer;

UPDATE staging.priority_role
SET priority_lvl = 3
WHERE role_id = 3;


SELECT * 
FROM staging.priority_role;