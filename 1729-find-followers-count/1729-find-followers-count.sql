# Write your MySQL query statement below
with new_tab as (
                select user_id,count(follower_id)as followers_count
                from followers
                group by user_id
                order by user_id

)
select *
from new_tab;