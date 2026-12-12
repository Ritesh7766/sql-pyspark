-- Hierarchical Join (Medium) · SQL
-- https://leetdata.ai/problems/hierarchical-join
-- Accepted on leetdata.ai · 2026-10-27

select C.category_id as category_id, C.category_name as category_name, P.category_name as parent_name
from categories as C left join categories as P on C.parent_id = P.category_id
order by category_id;
