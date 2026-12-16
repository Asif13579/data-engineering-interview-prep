-- select * from practice.employees where salary BETWEEN 60000 and 90000;

-- select * from practice.employees where emp_name like 'A%';
-- select * from practice.employees where department in ('HR','IT');
-- select count(*) as total_employees from practice.employees;
-- select avg(salary) as average_salary from practice.employees;

-- select max(salary) as maximum_salary from practice.employees;
-- select min(salary) as manimum_salary from practice.employees;
-- select emp_name,count(salary) as employee_count from practice.employees group by 1;
-- select SUBSTRING(emp_name,1,3) from practice.employees;
-- select string_agg(emp_name,', ') as name from practice.employees;
