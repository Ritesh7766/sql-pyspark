-- Selective Columns (Hard) · SQL
-- https://leetdata.ai/problems/selective-columns
-- Accepted on leetdata.ai · 2026-10-23

select category,
sum(amount) as total_amount,
avg(amount) as avg_amount,
count(txn_id) as txn_count
from transactions
group by category
order by total_amount;
