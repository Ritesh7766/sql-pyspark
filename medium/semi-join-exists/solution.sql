-- Semi Join Exists (Medium) · SQL
-- https://leetdata.ai/problems/semi-join-exists
-- Accepted on leetdata.ai · 2026-10-27

select distinct suppliers.supplier_id, suppliers.supplier_name, country
from suppliers right join shipments
using (supplier_id)
order by supplier_id;
