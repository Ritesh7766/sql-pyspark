-- Type Casting (Medium) · SQL
-- https://leetdata.ai/problems/type-casting
-- Accepted on leetdata.ai · 2026-11-02

-- The 'raw_sales' table is pre-loaded.
-- Cast string columns to proper types and compute total.

SELECT
  record_id,
  CAST(amount_str AS double) AS amount,
  CAST(quantity_str AS double) AS quantity,
  CAST(rating_str AS double) AS rating,
  amount * quantity AS total
FROM raw_sales;
