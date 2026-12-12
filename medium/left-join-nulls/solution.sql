-- Left Join Nulls (Medium) · SQL
-- https://leetdata.ai/problems/left-join-nulls
-- Accepted on leetdata.ai · 2026-10-25

select emp_id, name, department
from employees left join projects
using (emp_id)
where project_id is null
order by emp_id;
