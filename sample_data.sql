-- Insert sample departments
INSERT INTO departments (dept_name) VALUES
('Engineering'),
('HR'),
('Finance'),
('Sales');

-- Insert sample employees
INSERT INTO employees (emp_name, designation, dept_id, base_salary, bonus, hire_date) VALUES
('Aarav Sharma', 'Software Engineer', 1, 650000, 50000, '2022-06-15'),
('Priya Verma', 'Senior Software Engineer', 1, 950000, 120000, '2020-03-10'),
('Rohan Gupta', 'HR Executive', 2, 450000, 30000, '2023-01-05'),
('Neha Singh', 'Finance Analyst', 3, 550000, 40000, '2021-11-20'),
('Karan Mehta', 'Sales Executive', 4, 400000, 60000, '2022-09-01'),
('Isha Rao', 'Sales Manager', 4, 800000, 150000, '2019-07-12');
