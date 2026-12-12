-- Self Join Managers (Medium) · SQL
-- https://leetdata.ai/problems/self-join-managers
-- Accepted on leetdata.ai · 2026-10-27

select
e1.emp_id as emp_id, e1.name as employee_name, e2.name as manager_name
from employees e1 left join employees e2
on e1.manager_id = e2.emp_id
order by e1.emp_id;
