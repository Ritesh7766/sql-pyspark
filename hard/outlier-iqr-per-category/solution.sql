-- IQR Outliers Within Each Category (Hard) · SQL
-- https://leetdata.ai/problems/outlier-iqr-per-category
-- Accepted on leetdata.ai · 2026-10-23

with T as (
    select category,
    percentile_cont(0.25) within group (order by amount) as q1,
    percentile_cont(0.75) within group (order by amount) as q3,
    q3 - q1 as IQR,
    q1 - 1.5 * IQR as lower,
    q3 + 1.5 * IQR as upper
    from transactions
    group by category
)
select txn_id, category, amount, amount < lower or amount > upper as is_outlier
from transactions join T using (category)
order by txn_id;
