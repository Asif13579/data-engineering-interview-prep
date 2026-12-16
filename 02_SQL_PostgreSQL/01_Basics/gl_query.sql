
--🧠 Employees earning more than another employee
-- select * from practice.employees_manager;
select e.emp_id,e.emp_name,e.salary,m.emp_name as manager_name,m.salary as manager_salary from practice.employees_manager e
join practice.employees_manager m on e.manager_id=m.emp_id and e.salary>m.salary;
-- delete from practice.employee_delete_gl where id in (select id from (select id,row_number()over(partition by customer_id order by created_date desc) as rn from practice.employee_delete_gl) t where rn>1);
-- select * from practice.employee_delete_gl;
-- select id,customer_id,customer_name,created_date,row_number()over(PARTITION BY customer_id order by created_date desc) as rn FROM practice.employee_delete_gl;
-- create table practice.employee_delete_GL(id int primary key,customer_id int,customer_name varchar(100),created_date Date);
-- insert into practice.employee_delete_GL(id,customer_id,customer_name,created_date) values
-- (1, 101, 'John', '2024-01-01'),(2, 101, 'John', '2024-04-01'),(3, 101, 'John', '2024-03-01'),(4, 102, 'Sam',  '2024-02-10'),
-- (5, 102, 'Sam',  '2024-05-01'),(6, 103, 'Alice','2024-01-15'),(7, 103, 'Alice','2024-06-20'),(8, 104, 'Bob',  '2024-07-01');
-- CREATE TABLE practice.employees_manager (emp_id INT PRIMARY KEY,emp_name VARCHAR(50),salary DECIMAL(10,2),manager_id INT);
-- INSERT INTO practice.employees_manager (emp_id, emp_name, salary, manager_id)
-- VALUES(1, 'Amit', 90000, NULL),(2, 'Rahul', 60000, 1),(3, 'Priya', 95000, 1),(4, 'Neha', 75000, 2),(5, 'Karan', 50000, 2),(6, 'Sneha', 80000, 3),(7, 'Vikas', 100000, 3);