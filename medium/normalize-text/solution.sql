-- Normalize Text (Medium) · SQL
-- https://leetdata.ai/problems/normalize-text
-- Accepted on leetdata.ai · 2026-11-02

select user_id, concat(upper(left(first_name, 1)), lower(substring(first_name, 2))) as first_name,
concat(upper(left(last_name, 1)), lower(substring(last_name, 2))) as last_name,
concat(upper(left(city, 1)), lower(substring(city, 2))) as city,
email
from user_profiles
order by user_id;
