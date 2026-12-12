-- Top Earners per Department (Medium) · SQL
-- https://leetdata.ai/problems/top-earners-per-department
-- Accepted on leetdata.ai · 2026-10-17

select
  name, department, salary,
  row_number() over(partition by department order by salary desc) as rank
from employees
qualify rank >= 1 and rank <= 2
order by department, rank;
