-- Full Outer Join (Medium) · SQL
-- https://leetdata.ai/problems/full-outer-join
-- Accepted on leetdata.ai · 2026-10-27

select department, quarter, coalesce(budget_amount, 0) as budget_amount,
coalesce(actual_amount, 0) as actual_amount, 
coalesce(actual_amount, 0) - coalesce(budget_amount, 0) as difference
from budget full outer join actuals
using (department, quarter)
order by department, quarter;
