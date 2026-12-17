-- with ranked_employees as (select emp_id,emp_name,designation,department,salary,
-- row_number()over(PARTITION BY department order by salary) as rn from practice.employees_salary)
-- select * from ranked_employees WHERE rn=1;
-- Problem 3: Find minimum salary by department
-- select * from practice.employees_salary;
-- select department,min(salary) as minimum_salary from practice.employees_working GROUP BY 1;
-- CREATE TABLE practice.employees_salary (
--     emp_id INT PRIMARY KEY,
--     emp_name VARCHAR(50),
--     designation VARCHAR(50),
--     department VARCHAR(50),
--     salary DECIMAL(10,2)
-- );

-- INSERT INTO practice.employees_salary
-- (emp_id, emp_name, designation, department, salary)
-- VALUES
-- (1, 'Amit', 'Data Engineer', 'IT', 80000),
-- (2, 'Rahul', 'Data Analyst', 'IT', 60000),
-- (3, 'Priya', 'Data Engineer', 'IT', 90000),
-- (4, 'Neha', 'Software Engineer', 'Development', 75000),
-- (5, 'Karan', 'Data Analyst', 'IT', 65000),
-- (6, 'Sneha', 'Software Engineer', 'Development', 85000),
-- (7, 'Vikas', 'Tester', 'QA', 45000),
-- (8, 'Rohit', 'Tester', 'QA', 50000),
-- (9, 'Pooja', 'Developer', 'Development', 55000);

-- 🧠 Employees earning above average salary
-- select avg(salary) as average_salary from practice.employees_salary;
-- select emp_id,emp_name,department,salary from practice.employees_salary where salary>(select avg(salary) from practice.employees_salary);
-- SELECT * FROM(SELECT emp_id,emp_name,department,salary,avg(salary)over()as avg_salary from practice.employees_salary) t where salary>avg_salary;
select * from (select emp_id,emp_name,department,salary,avg(salary)over(PARTITION BY department) as dept_avg_salary from practice.employees_salary) t
where salary>dept_avg_salary;
