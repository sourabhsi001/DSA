with new_tab as (
                select 
                    id,
                    num,
                    lag(num,1) over (order by id) as p,
                    lag(num,2)over (order by id) as p2
                from logs

)
select  distinct num as consecutiveNums
from new_tab
where num=p and p=p2;