-- Handle Missing Data (Medium) · SQL
-- https://leetdata.ai/problems/handle-missing-data
-- Accepted on leetdata.ai · 2026-11-01

select emp_id, name,
coalesce(department, 'Unassigned') as department,
coalesce(salary, 0) as salary,
hire_date, coalesce(performance_rating, 3) as performance_rating
from employee_records
where hire_date is not null;
