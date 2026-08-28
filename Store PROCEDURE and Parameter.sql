-- Stored Procedures
-- stored and safer secured code we can reuse over and over again , helpful for storing complex query

SELECT *
FROM employee_salary
WHERE salary >= 50000;


CREATE PROCEDURE large_salaries()
SELECT *
FROM employee_salary
WHERE salary >= 50000;

CALL large_salaries();

DELIMITER $$
CREATE PROCEDURE large_salaries2()
BEGIN
	SELECT *
	FROM employee_salary
	WHERE salary >= 50000;
	SELECT *
	FROM employee_salary
	WHERE salary >= 10000;
END $$
DELIMITER ;


CALL large_salaries2();



 -- Parameter
DELIMITER $$
CREATE PROCEDURE large_salaries3(starkheart INT)
BEGIN
	SELECT salary
	FROM employee_salary
    WHERE employee_id = starkheart
    ;
END $$
DELIMITER ;

CALL large_salaries3(1)
;