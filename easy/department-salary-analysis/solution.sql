-- Department Salary Analysis (Easy) · SQL
-- https://leetdata.ai/problems/department-salary-analysis
-- Accepted on leetdata.ai · 2026-10-21

select department,
count(emp_id) as headcount,
round(avg(salary), 2) as avg_salary,
max(salary) as max_salary
from employees group by department
order by department;
