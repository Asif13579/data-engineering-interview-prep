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

select * from (select emp_id,emp_name,salary,
dense_rank()over(ORDER BY salary DESC) as salary_rank
from practice.employees) t where salary_rank=2;