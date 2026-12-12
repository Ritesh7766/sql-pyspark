-- Feature Adoption Rate (Medium) · SQL
-- https://leetdata.ai/problems/feature-adoption-rate
-- Accepted on leetdata.ai · 2026-10-27

select feature, count(distinct user_id) as adopters,
adopters * 100.0 / (select count(*) from active_users) as adoption_pct
from features left join (active_users join feature_usage
using (user_id)) using (feature)
group by feature;
