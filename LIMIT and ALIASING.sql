-- Limit & Aliasing 

SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 2,1;
-- LIMIT just controls how many rows you get back in your result


-- Aliasing



SELECT gender, AVG(age) AS avg_age
-- Aliasing is basically just giving something a temporary nickname in your query
FROM employee_demographics
GROUP BY gender 
HAVING avg_age > 40;