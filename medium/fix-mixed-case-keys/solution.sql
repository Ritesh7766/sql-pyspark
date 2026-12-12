-- Fix Mixed-Case Join Keys (Medium) · SQL
-- https://leetdata.ai/problems/fix-mixed-case-keys
-- Accepted on leetdata.ai · 2026-10-27

select account_id, account_name, sum(amount) as total_invoiced
from accounts join invoices
on lower(trim(account_name)) = lower(trim(company))
group by lower(trim(account_name)), account_id, account_name
order by account_id;
