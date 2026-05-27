
CREATE TABLE em(
id SERIAL PRIMARY KEY,
name VARCHAR(100),
department VARCHAR(50),
salary NUMERIC(10,2),
hire_date DATE
);


--inserting data
INSERT INTO em(name,department,salary,hire_date)
VALUES
  ('Sajin',   'Engineering', 75000, '2022-01-15'),
  ('Arjun',   'Marketing',   55000, '2021-06-10'),
  ('Priya',   'Engineering', 80000, '2020-03-22'),
  ('Meera',   'HR',          48000, '2023-07-01'),
  ('Rahul',   'Marketing',   62000, '2021-11-30'),
  ('Anita',   'Engineering', 90000, '2019-08-05'),
  ('Karan',   'HR',          51000, '2022-09-14'),
  ('Divya',   'Marketing',   70000, '2020-12-01'),
  ('Vikram',  'Engineering', 68000, '2023-03-18'),
  ('Sneha',   'HR',          53000, '2021-04-25');


SELECT * FROM em;

--window frame

SELECT name,hire_date,salary,SUM(salary) OVER(
	ORDER BY hire_date
	ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
) AS running_total_salary FROM em;


SELECT name,department,salary,
SUM(salary) OVER(
	PARTITION BY department
	ORDER BY salary
	ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING 
) AS Sum_salary_WF from em;