-- Pivot Average Order Size (Medium) · SQL
-- https://leetdata.ai/problems/pivot-average-order-size
-- Accepted on leetdata.ai · 2026-10-21

select region,
avg(amount) filter (where quarter = 'Q1') as q1_avg,
avg(amount) filter (where quarter = 'Q2') as q2_avg,
avg(amount) filter (where quarter = 'Q3') as q3_avg,
avg(amount) filter (where quarter = 'Q4') as q4_avg
from orders group by region order by region;
