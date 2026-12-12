-- String Functions (Easy) · SQL
-- https://leetdata.ai/problems/string-functions
-- Accepted on leetdata.ai · 2026-10-30

select user_id, upper(username) as username_upper, lower(email) as email_lower, len(username) as username_length
from users;
