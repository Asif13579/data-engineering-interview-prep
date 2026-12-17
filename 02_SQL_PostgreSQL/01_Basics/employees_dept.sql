-- Q2. Find employees who are not assigned to any department.
SELECT * FROM practice.employees_dept e where not EXISTS(SELECT 1 FROM practice.departments_emp d where d.dept_id=e.dept_id);
-- Q1. Find employees earning more than ₹70,000 using EXISTS.
-- SELECT * FROM practice.employees_dept e where EXISTS(SELECT 1 FROM practice.employees_dept x where x.emp_id=e.emp_id and x.salary>70000);
-- 4. NOT EXISTS – Find departments without employees
-- select d.dept_id,d.dept_name from practice.departments_emp d where not EXISTS(SELECT 1 FROM practice.employees_dept e where e.dept_id=d.dept_id);
-- select * from practice.departments_emp;
-- select * from practice.employees_dept;
-- select d.dept_id,d.dept_name from practice.departments_emp d 
-- where EXISTS (SELECT 1 FROM practice.employees_dept e where e.dept_id=d.dept_id);
-- CREATE TABLE practice.departments_emp (
--     dept_id INT PRIMARY KEY,
--     dept_name VARCHAR(50)
-- );

-- CREATE TABLE practice.employees_dept (
--     emp_id INT PRIMARY KEY,
--     emp_name VARCHAR(50),
--     salary DECIMAL(10,2),
--     dept_id INT REFERENCES practice.departments_emp(dept_id)
-- );

-- INSERT INTO practice.departments_emp VALUES
-- (1, 'IT'),
-- (2, 'HR'),
-- (3, 'Finance'),
-- (4, 'Marketing'),
-- (5, 'Operations');

-- INSERT INTO practice.employees_dept VALUES
-- (101, 'Amit', 80000, 1),
-- (102, 'Rahul', 45000, 2),
-- (103, 'Priya', 95000, 1),
-- (104, 'Neha', 60000, 3),
-- (105, 'Karan', 55000, 2),
-- (106, 'Sneha', 75000, 3),
-- (107, 'Vikas', 90000, 1);