-- Cohort Revenue (30-Day LTV) (Medium) · SQL
-- https://leetdata.ai/problems/cohort-revenue-ltv
-- Accepted on leetdata.ai · 2026-10-21

select date_trunc('month', signup_time) as cohort_month,
sum(amount) filter 
(where order_time >= signup_time and order_time < signup_time + interval 30 day)
as revenue_30d,
count(distinct customer_id) as customers
from customers left join orders
using (customer_id)
group by cohort_month
order by cohort_month;
