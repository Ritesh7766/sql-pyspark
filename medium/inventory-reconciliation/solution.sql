-- Inventory Reconciliation (Medium) · SQL
-- https://leetdata.ai/problems/inventory-reconciliation
-- Accepted on leetdata.ai · 2026-10-21

with T as (
  select product_id, coalesce(opening_qty, 0) as opening_qty, 
  coalesce(sum(qty_change), 0) as overall_change,
  coalesce(opening_qty, 0) + overall_change as expected_closing
  from opening_stock full outer join movements 
  using(product_id)
  group by product_id, opening_qty
)
select product_id, expected_closing, closing_qty,
closing_qty - expected_closing as discrepancy
from T join closing_stock
using (product_id) 
where discrepancy <> 0
order by product_id;
