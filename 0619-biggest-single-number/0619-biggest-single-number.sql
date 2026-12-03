# Write your MySQL query statement below
with new_tab as(
                select num
                from mynumbers
                group by num
                having count(num)=1
)
select max(num) as num
from new_tab;