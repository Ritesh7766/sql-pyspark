-- Above-Average Earners (Hard) · SQL
-- https://leetdata.ai/problems/correlated-subquery
-- Accepted on leetdata.ai · 2026-10-23

with T as (
  select department, avg(salary) as department_avg
  from employees group by department
)
select emp_id, name, department, salary, department_avg
from employees join T using (department)
where salary > department_avg
order by department, emp_id;
