-- Date Extraction (Easy) · SQL
-- https://leetdata.ai/problems/date-extraction
-- Accepted on leetdata.ai · 2026-10-30

select event_name,
extract(year from event_date) as event_year,
extract(month from event_date) as event_month
from events;
