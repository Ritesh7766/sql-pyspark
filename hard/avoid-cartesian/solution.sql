-- Avoid Cartesian Product (Hard) · SQL
-- https://leetdata.ai/problems/avoid-cartesian
-- Accepted on leetdata.ai · 2026-10-23

select dept_id, dept_name, sum(salary) as total_salary,
avg(salary) as avg_salary, budget, budget - total_salary as budget_remaining,
count(emp_id) as headcount
from employees join departments
using (dept_id)
group by dept_id, dept_name, budget;
