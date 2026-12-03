# Write your MySQL query statement below
with neighborlogs as (
    select num,
    lag(num,1) over(order by id) as prev_1,
    lag(num,2) over(order by id) as prev_2

    from logs
 )

 select distinct num as COnsecutiveNums

 from neighborlogs
 where num = prev_1 and num = prev_2
