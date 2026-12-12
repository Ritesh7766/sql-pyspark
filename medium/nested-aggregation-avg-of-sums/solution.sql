-- Average Customer Lifetime Spend (Medium) · SQL
-- https://leetdata.ai/problems/nested-aggregation-avg-of-sums
-- Accepted on leetdata.ai · 2026-10-22

with lifetime_spends as (
  select customer_id, sum(amount) as lifetime_spend
  from customers join orders
  using (customer_id)
  group by customer_id
)
select signup_channel, avg(lifetime_spend) as avg_lifetime_spend
from customers join lifetime_spends
using (customer_id)
group by signup_channel
order by signup_channel;
