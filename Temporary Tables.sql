-- Temporary Tables
-- it is only visible to the session they are created at and once you exit it's over 
-- helps in storing intermidiate result for complex query somewhat like CTEs or to manipulate date before insertiong into permt table

CREATE TABLE temp_table -- this will create a permt one under parks_and_recreation
;
CREATE TEMPORARY TABLE temp_table
(first_name varchar(50),
last_name varchar(50),
favorite_movie varchar(100)
);
SELECT *
FROM temp_table;

INSERT INTO temp_table
VALUES('Alex','Freberg','Lord of the Rings: The Two Towers');
SELECT *
FROM temp_table;


SELECT *
FROM employee_salary;

CREATE TEMPORARY TABLE salary_over_50k
SELECT *
FROM employee_salary
WHERE salary >= 50000;

SELECT *
FROM salary_over_50k;





