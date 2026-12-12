-- Cumulative Distribution (Hard) · SQL
-- https://leetdata.ai/problems/cumulative-distribution
-- Accepted on leetdata.ai · 2026-10-19

select name, department, salary,
round(cume_dist() over(
  partition by department order by salary
), 2) as cume_dist
from salaries
order by department, salary, name;
