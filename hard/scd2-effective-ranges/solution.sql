-- SCD2: Build Effective Ranges (Hard) · SQL
-- https://leetdata.ai/problems/scd2-effective-ranges
-- Accepted on leetdata.ai · 2026-10-19

select customer_id, plan, changed_at as effective_from,
coalesce(cast(lead(changed_at) over(
  partition by customer_id order by changed_at
)as varchar), 'nat') as effective_to
from plan_changes
order by customer_id, effective_from;
