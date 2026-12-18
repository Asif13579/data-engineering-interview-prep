-- 🧠 Employees working in the same designation
-- select * from practice.employees_working;

-- SELECT e1.emp_name,e1.designation,e2.emp_name as colleage_name from practice.employees_working e1 
-- join practice.employees_working e2 on e1.designation=e2.designation and e1.emp_id<e2.emp_id;

-- CREATE TABLE practice.employees_working (
--     emp_id INT PRIMARY KEY,
--     emp_name VARCHAR(50),
--     designation VARCHAR(50),
--     salary DECIMAL(10,2),
--     department VARCHAR(50)
-- );

-- INSERT INTO practice.employees_working
-- (emp_id, emp_name, designation, salary, department)
-- VALUES
-- (1, 'Amit', 'Data Engineer', 80000, 'IT'),
-- (2, 'Rahul', 'Data Analyst', 60000, 'IT'),
-- (3, 'Priya', 'Data Engineer', 90000, 'IT'),
-- (4, 'Neha', 'Software Engineer', 75000, 'Development'),
-- (5, 'Karan', 'Data Analyst', 65000, 'IT'),
-- (6, 'Sneha', 'Software Engineer', 85000, 'Development'),
-- (7, 'Vikas', 'Data Engineer', 95000, 'IT'),
-- (8, 'Rohit', 'Tester', 50000, 'QA');

-- 4. Solution 2: GROUP BY + HAVING
-- Find designations having more than one employee.
-- select designation,count(*) as employee_count from practice.employees_working GROUP BY 1 having count(*)>1;

-- 5. Solution 3: Find all employees sharing a designation
-- select * from practice.employees_working where designation in (select designation from practice.employees_working GROUP BY 1 having count(*)>1)
-- ORDER BY designation,emp_name;

