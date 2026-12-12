-- Conversion Rate by Channel (Easy) · SQL
-- https://leetdata.ai/problems/conversion-rate-by-channel
-- Accepted on leetdata.ai · 2026-10-25

select channel, visits, coalesce(signups, 0) as signups, 
coalesce(signups * 100.0 / visits, 0) as conversion_pct from
(select channel, count(visit_id) as visits
from visits group by channel)
full outer join
(select channel, count(S.signup_id) as signups
from signups as S group by channel)
using (channel) order by channel;
