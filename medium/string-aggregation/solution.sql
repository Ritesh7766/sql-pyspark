-- String Aggregation (Medium) · SQL
-- https://leetdata.ai/problems/string-aggregation
-- Accepted on leetdata.ai · 2026-10-22

select department,
string_agg(employee_name, ', ' order by employee_name) as employee_names
from employees
group by department
order by department;
