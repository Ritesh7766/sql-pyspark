-- Validate Data Quality (Medium) · SQL
-- https://leetdata.ai/problems/validate-data-quality
-- Accepted on leetdata.ai · 2026-11-02

select
transaction_id, product_name, price, quantity, transaction_date,
case
  when price > 0 and quantity > 0
  and cast(transaction_date as date) <= date '2024-12-31'
  and product_name is not null
  and trim(product_name) <> ''
  then true
  else false
end is_valid
from transactions
order by transaction_id;
