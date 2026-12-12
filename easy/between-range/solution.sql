-- Between Range (Easy) · SQL
-- https://leetdata.ai/problems/between-range
-- Accepted on leetdata.ai · 2026-10-30

select customer, amount, category
from transactions
where amount between 100 and 300
order by amount;
