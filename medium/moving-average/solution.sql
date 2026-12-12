-- Moving Average (Medium) · SQL
-- https://leetdata.ai/problems/moving-average
-- Accepted on leetdata.ai · 2026-10-18

select sensor_id, timestamp, reading,
avg(reading) over(
  partition by sensor_id
  order by timestamp 
  rows between 2 preceding and current row
) as moving_avg
from sensor_readings
order by sensor_id, timestamp;
