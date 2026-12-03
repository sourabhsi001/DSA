with new_tab as (
                select
                    person_name,
                    sum(weight) over  (order by turn) as tw
                from queue
                
                
                

)
select person_name
from new_tab
where tw <=1000
order by tw desc
limit 1;