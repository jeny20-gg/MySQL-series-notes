-- Group By
 
 
 
 SELECT *
 FROM employee_demographics;
 
 
  SELECT gender
 FROM employee_demographics
 GROUP BY gender -- it give the gender -male and female but like 'SELECT DISTINCT gender would also give that too  but here is a difference 
 ;
 
  SELECT first_name
 FROM employee_demographics
 GROUP BY gender -- this one doesn't work because i'm selecting the first_name but i'm grouping by the gender it's non agregated columb
 ;
 
  SELECT gender, AVG(age)
  FROM employee_demographics
 GROUP BY gender -- AVG(age) is agregate funct and no need to go group by ,, thus we can see ave age of female is lower than male 
 ;
 
  SELECT occupation, salary
 FROM employee_salary
 GROUP BY occupation, salary
 ;
 
  SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(age)
 FROM employee_demographics
 GROUP BY gender
 -- COUNT is gonna count the actual row like how many value in this columb 
 ;
 
 
 
 
 
 -- ORDER BY --( it is gonna sort the result set in ascending or decending order)
 
 
 
 
  SELECT *
 FROM employee_demographics
 ORDER BY gender, age;   -- order started by gender is better if we start by age it doesn't matter which gender come first at all 
 
 
 SELECT *
 FROM employee_demographics
 ORDER BY 5, 4
 -- instead of the gender and age we can use the number of columb as well like 5, and 4.
 -- it works on the 1 base indexing btw
 ;