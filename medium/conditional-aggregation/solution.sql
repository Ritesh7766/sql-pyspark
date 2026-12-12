-- Conditional Aggregation (Medium) · SQL
-- https://leetdata.ai/problems/conditional-aggregation
-- Accepted on leetdata.ai · 2026-10-21

select account_id,
sum(amount) filter (where txn_type = 'credit') as total_credits,
sum(amount) filter (where txn_type = 'debit') as total_debits
from transactions
group by account_id order by account_id;
