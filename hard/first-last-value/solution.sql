-- First & Last Value (Hard) · SQL
-- https://leetdata.ai/problems/first-last-value
-- Accepted on leetdata.ai · 2026-10-18

select customer_id, transaction_date, amount,
first_value(amount) over(partition by customer_id order by transaction_date) as first_amount,
last_value(amount) over(partition by customer_id order by transaction_date 
rows between unbounded preceding and unbounded following) as last_amount
from transactions order by customer_id, transaction_date;
