-- Join Multiple Conditions (Medium) · SQL
-- https://leetdata.ai/problems/join-multiple-conditions
-- Accepted on leetdata.ai · 2026-10-27

select name, task_name, department, skill_level, min_skill_level
from employees join tasks
using (department)
where skill_level >= min_skill_level
order by name, task_name;
