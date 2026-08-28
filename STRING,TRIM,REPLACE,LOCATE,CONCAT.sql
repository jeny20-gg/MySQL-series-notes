-- STRING FUNCTION 
-- They are built in function inside the mysql 

-- 1. LENGTH 
SELECT LENGTH('skyfall');
SELECT first_name, LENGTH(first_name)
FROM employee_demographics
ORDER BY 2
;

-- UPPER gives all the char in upper letter 
SELECT UPPER('sky');
SELECT LOWER('SKY');
SELECT first_name, UPPER(first_name)
FROM employee_demographics
;

-- TRIM -LEFT TRIM and RIGHT TRIM 
-- it's gonna take the white space on the front (leading) or the end (trailing) and gonna get rid of it .
SELECT TRIM('             SKY                 ');
SELECT LTRIM('       SKY          ');
SELECT RTRIM('       SKY          ');
SELECT first_name, 
LEFT(first_name, 4),
RIGHT(first_name,4)
FROM employee_demographics;


-- SUBSTRING 
SELECT first_name,
SUBSTRING(first_name,3,2)
FROM employee_demographics;

SELECT birth_date,
SUBSTRING(birth_date,6,2) AS birth_month
FROM employee_demographics
;

-- REPLACE - it replace a specific char with the char we want 
SELECT first_name, REPLACE(first_name,'a','z')
FROM employee_demographics;

SELECT LOCATE('x','Alexander')
;
SELECT first_name, LOCATE('An',first_name)
FROM employee_demographics
;

-- CONCAT - to combine the columb (really helpful 

SELECT first_name, last_name,
CONCAT(first_name,' ',last_name) AS full_name
FROM employee_demographics