-- Having Vs Where 

SELECT gender, AVG(age)
 FROM employee_demographics
 GROUP BY gender
 HAVING AVG(age)>40;  -- it comes after GROUP BY 
 
 SELECT occupation, AVG(salary)
 FROM employee_salary
 WHERE occupation LIKE '%manager%'
 GROUP BY occupation
 HAVING AVG(salary)>75000;
 -- WHERE filter rows before grouping happens and 
 -- It works on individual rows straight from the table, so you can't use aggregate functions like AVG(), COUNT(), SUM() in it.
 -- ON The other hand 
 -- HAVING filters groups after GROUP BY has done its work. 
 -- It works on the aggregated result, so it's the only place you can filter using AVG(), COUNT(), etc.
 
 