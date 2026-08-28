-- WINDOW functions somewhat similar to GROUP BY 

SELECT gender, AVG(salary) AS avg_salary
FROM employee_demographics dem 
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender 
-- here we are breaking it up by gender doing the avg salary 
-- here if we but the dem.first_name,dem.last_name,gender in SELECT and GROUP BY it doesn't give the avg we want 
-- so it does not work independently 
;



-- but here we don't break up by the gender instead the avg given is looking at the avg sal for everybody 
-- we can do partition within OVER()
-- it's the same value as GROUP BY but here the value is given in it's own individual row 
SELECT dem.first_name,dem.last_name, AVG(salary) OVER(PARTITION BY gender) AS avg_sal
FROM employee_demographics dem 
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
    
-- while if we use dem.first_name,dem.last_name,gender in SELECT then it doesn't affect the avg_sal it works independently
-- we do window function 
;



SELECT dem.first_name,dem.last_name, gender,
SUM(salary) OVER(PARTITION BY gender) AS avg_sal
FROM employee_demographics dem 
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
;


-- Rolling total -- start at specific value and add all value from subsequent row base of the partition
SELECT dem.first_name,dem.last_name,gender, salary,
SUM(salary) OVER(PARTITION BY gender ORDER BY dem.employee_id) AS Rolling_Total
FROM employee_demographics dem 
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
;


SELECT dem.employee_id,dem.first_name,dem.last_name,gender, salary,
ROW_NUMBER() OVER(PARTITION BY gender ORDER BY salary DESC) AS row_num,
-- row have no repeatition it will give the series of number 
RANK()OVER(PARTITION BY gender ORDER BY salary DESC) rank_num,
-- rank might have repeatition depending on the data like if the adjacent data is similar it will give the same rank 
-- gonna give the next number positionally not numerically ex: Tom and Jerry have the same rank 5 5 and Andy have 7 not 6 
DENSE_RANK()OVER(PARTITION BY gender ORDER BY salary DESC) dense_rank_num
-- while in dense rank it gives the same rank to same data but the next rank got rank numerically like Andy got 6 rank now
FROM employee_demographics dem 
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
;



