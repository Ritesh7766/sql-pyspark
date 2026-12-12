-- Join with Aggregation (Medium) · SQL
-- https://leetdata.ai/problems/join-with-aggregation
-- Accepted on leetdata.ai · 2026-10-21

select dept_name,
count(emp_id) as employee_count,
sum(salary) as total_salary,
avg(salary) as avg_salary
from departments join employees
using (dept_id)
group by dept_id, dept_name
order by total_salary;
