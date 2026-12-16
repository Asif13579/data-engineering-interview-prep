/*
Problem: Second Highest Salary

Concept:
DENSE_RANK()

Difficulty:
Medium

Time Complexity:
Depends on execution plan and data distribution.

*/

-- 1. Create table
-- 2. Insert sample records
-- 3. Solve problem

-- select * from (select emp_id,emp_name,salary,
-- dense_rank()over(ORDER BY salary DESC) as salary_rank
-- from practice.employees) t where salary_rank=2;

with cte as (select salary,dense_rank()over(order by salary desc) as rn from practice.employees)
select max(salary) as SecondHighestSalary from cte where rn=2;
