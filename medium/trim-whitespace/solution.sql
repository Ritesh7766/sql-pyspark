-- Trim Whitespace (Medium) · SQL
-- https://leetdata.ai/problems/trim-whitespace
-- Accepted on leetdata.ai · 2026-11-02

select contact_id,
trim(first_name) as first_name, trim(last_name) as last_name,
trim(email) as email, trim(phone) as phone
from contacts
order by contact_id;
