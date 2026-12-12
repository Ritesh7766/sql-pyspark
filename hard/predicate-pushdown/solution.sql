-- Predicate Pushdown (Hard) · SQL
-- https://leetdata.ai/problems/predicate-pushdown
-- Accepted on leetdata.ai · 2026-10-23

select 
  store_id, store_name, product_id, product_name,
  sum(quantity * unit_price) as total_revenue,
  sum(quantity) as units_sold
from sales join stores using (store_id)
join products using (product_id)
where country = 'US' and department = 'Electronics'
group by store_id, store_name, product_id, product_name
order by store_name, total_revenue desc;
