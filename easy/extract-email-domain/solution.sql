-- Extract Email Domain (Easy) · SQL
-- https://leetdata.ai/problems/extract-email-domain
-- Accepted on leetdata.ai · 2026-10-21

select split_part(email, '@', 2) as domain,
count(user_id) as user_count
from users group by domain 
order by user_count, domain
