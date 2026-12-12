-- Keep the Latest Record (Medium) · SQL
-- https://leetdata.ai/problems/keep-latest-record
-- Accepted on leetdata.ai · 2026-10-17

select user_id, email, city, updated_at
from profile_updates
qualify row_number() 
over(partition by user_id order by updated_at desc) == 1
order by user_id
