-- Join and Dedup (Medium) · SQL
-- https://leetdata.ai/problems/join-and-dedup
-- Accepted on leetdata.ai · 2026-10-27

with T as (
    select user_id, username, email, ip_address, login_time,
    rank() over (partition by user_id order by login_time desc) as rank
    from users join logins
    using (user_id)
)
select user_id, username, email, ip_address, login_time as last_login_time, ip_address
from T where rank = 1 order by user_id;
