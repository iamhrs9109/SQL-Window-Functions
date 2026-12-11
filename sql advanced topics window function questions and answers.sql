-- Part 5: Window Functions in MySQL
-- What is a Window Function?
-- A Window Function performs a calculation across a set of rows related to the current row — without collapsing the result into a single row like GROUP BY does.

-- Q1. Assign a unique row number to each employee based on salary
SELECT *,
	ROW_NUMBER() OVER(ORDER BY salary DESC) AS rn
FROM employees;

-- Q2. Rank employees based on salary using RANK()
SELECT *,
	RANK() OVER(ORDER BY salary DESC) AS rn
FROM employees;

-- Q3. Rank employees based on salary using DENSE_RANK()
SELECT *,
	DENSE_RANK() OVER(ORDER BY salary DESC) AS rn
FROM employees;

-- Q4. Compare ROW_NUMBER vs RANK vs DENSE_RANK side by side
SELECT *,
	ROW_NUMBER() OVER(ORDER BY salary DESC) AS rn,
    RANK() OVER(ORDER BY salary DESC) AS rnk,
    DENSE_RANK() OVER(ORDER BY salary DESC) AS drnk
FROM employees;


-- Q5. Find the employee with the 2nd highest salary
SELECT * FROM (
SELECT *,
	RANK() OVER(ORDER BY salary DESC) AS rnk
FROM employees
)t
WHERE rnk = 2;

-- Display each employee's rank within their department based on salary
SELECT *,
	DENSE_RANK() OVER(PARTITION BY department ORDER BY salary DESC) AS drnk
FROM employees
WHERE department IS NOT NULL;

-- Find the highest-paid employee from each department
SELECT employee_name, department, salary FROM (
SELECT *,
RANK() OVER(PARTITION BY department ORDER BY salary DESC) AS drnk
FROM employees
WHERE department IS NOT NULL
)t
WHERE drnk = 1;

-- Q8. Find employees earning more than the previous employee
SELECT * FROM (
SELECT employee_id, employee_name, COALESCE(salary, 0) AS salary,
	LAG(salary) OVER(ORDER BY employee_id ASC) AS previous_salary
FROM employees
)t
WHERE salary > previous_salary;

-- Q9. Find employees earning less than the next employee
SELECT * FROM (
SELECT employee_id, employee_name, COALESCE(salary, 0) AS salary,
	LEAD(salary) OVER(ORDER BY employee_id ASC) AS next_emp_salary
FROM employees
)t
WHERE salary < next_emp_salary;

-- Q10. Display the salary difference between each employee and the previous employee
SELECT employee_id, employee_name, COALESCE(salary, 0) AS salary,
	LAG(salary) OVER(ORDER BY employee_id) AS prevous_salary,
    salary - LAG(salary) OVER(ORDER BY employee_id) AS salary_diff
FROM employees;


