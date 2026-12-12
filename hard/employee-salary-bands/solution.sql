-- Employee Salary Bands (Hard) · SQL
-- https://leetdata.ai/problems/employee-salary-bands
-- Accepted on leetdata.ai · 2026-10-23

with T as (
  select emp_id, name, department, salary,
  case
    when salary < 80000 then 'Low'
    when salary >= 80000 and salary <= 120000 then 'Mid'
    else 'High'
  end as band
  from employees
)
select band as salary_band, count(emp_id) as count, avg(salary) as avg_salary,
min(salary) as min_salary, max(salary) as max_salary
from T group by band order by band;
