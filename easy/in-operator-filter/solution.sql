-- In Operator Filter (Easy) · SQL
-- https://leetdata.ai/problems/in-operator-filter
-- Accepted on leetdata.ai · 2026-10-30

select name, department, salary
from employees 
where department in (
  'Engineering',
  'Marketing',
  'Finance'
)
order by name;
