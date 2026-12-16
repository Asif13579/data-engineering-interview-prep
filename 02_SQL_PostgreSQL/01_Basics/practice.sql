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
-- select department,count(*) as employee_count from practice.employees GROUP BY 1 HAVING count(*)>2;
-- select salary from (select salary,dense_rank()over(order by salary desc) as salary_rank from practice.employees) as rankded where salary_rank=3;
-- select * from practice.employees e where salary=(select max(e2.salary) from practice.employees e2 where e2.department=e.department);

--27. Find employees earning more than the average company salary
-- SELECT * from practice.employees where salary>(select avg(salary) from practice.employees);

--28. Find employees earning more than their department's average salary
-- select * from practice.employees e where salary>(select avg(e2.salary) from practice.employees e2 where e2.department=e.department);

-- 29. Find duplicate salaries
-- select salary,count(*) as duplicate_count from practice.employees GROUP BY salary HAVING count(*)>1;

-- 30. Find employees who joined in the same year
-- select extract(year from joining_date) as joining_year,count(*) as employee_count from practice.employees GROUP BY extract(year from joining_date) having count(*)>1;

-- select * from practice.employees WHERE EXTRACT(YEAR from joining_date) in (select extract(year from joining_date) from practice.employees group by extract(year from joining_date) HAVING count(*)>1);


-- create table practice.logs (id integer,num varchar);
-- insert into practice.logs (id,num) values(1,1),(2,1),(3,1),(4,2),(5,1),(6,2),(7,2);

-- select * from practice.logs;
-- select a.num as ConsecutiveNums from practice.logs a JOIN practice.logs b on a.num=b.num and a.id=b.id+1 join practice.logs c on a.num=c.num and a.id=c.id+2;

