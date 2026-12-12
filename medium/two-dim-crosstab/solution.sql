-- Two-Dimensional Crosstab (Medium) · SQL
-- https://leetdata.ai/problems/two-dim-crosstab
-- Accepted on leetdata.ai · 2026-10-22

select plan,
count(subscription_id) filter (where billing_period = 'monthly') as monthly_count,
count(subscription_id) filter (where billing_period = 'annual') as annual_count,
monthly_count + annual_count as total
from subscriptions
group by plan
order by plan;
