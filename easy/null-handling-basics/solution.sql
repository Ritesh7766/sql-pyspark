-- Null Handling Basics (Easy) · SQL
-- https://leetdata.ai/problems/null-handling-basics
-- Accepted on leetdata.ai · 2026-10-30

select name, 
coalesce(email, 'no-email@placeholder.com') as email, phone
from contacts where phone is not null;
