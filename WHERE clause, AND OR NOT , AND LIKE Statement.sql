-- WHERE Clause

SELECT *
FROM employee_salary
WHERE salary >= 50000
;
 SELECT * 
 FROM employee_demographics
 WHERE gender != 'Female'
;
 SELECT *
 FROM employee_demographics
 WHERE birth_date > '1985l-01-01'
;

-- AND OR NOT -- LOGICAL OPERATORS
SELECT *
FROM employee_demographics
WHERE (first_name = 'Leslie' AND age = 44) OR age > 55
;


-- LIKE Statement--
-- % and _ 
 SELECT *
 FROM employee_demographics
 WHERE first_name LIKE '%er%' -- anything comes before and anything comes after 
 ;
  -- _ Statement--
  
  SELECT * 
  FROM employee_demographics
  WHERE first_name LIKE 'a__%'   -- 2 underscore which mean it have 2 char after it no more and no less --
  -- so with together by doing a presensine '%' combine with this it mean there if 2 char and anything after it 
  -- not only 'first_name' we can do for 'age' and 'birth_date' and all too
  ;
  
  
  
 