-- Replace Values (Medium) · SQL
-- https://leetdata.ai/problems/replace-values
-- Accepted on leetdata.ai · 2026-11-02

select contact_id, name,
regexp_replace(phone, '[^0-9]', '', 'g') as phone,
replace(email, 'mailto:', '') as email
from contact_list
order by contact_id;
