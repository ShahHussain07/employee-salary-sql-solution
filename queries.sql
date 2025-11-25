-- 1. View all employees with their department
SELECT e.emp_id,
       e.emp_name,
       e.designation,
       d.dept_name,
       e.base_salary,
       e.bonus
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id;

-- 2. Calculate total salary (base + bonus) for each employee
SELECT emp_id,
       emp_name,
       (base_salary + bonus) AS total_salary
FROM employees;

-- 3. Average salary per department
SELECT d.dept_name,
       AVG(e.base_salary + e.bonus) AS avg_total_salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name;

-- 4. Employees hired in the last 1 year
SELECT emp_id,
       emp_name,
       hire_date
FROM employees
WHERE hire_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

-- 5. Highest paid employee in the company
SELECT emp_id,
       emp_name,
       (base_salary + bonus) AS total_salary
FROM employees
ORDER BY total_salary DESC
LIMIT 1;
