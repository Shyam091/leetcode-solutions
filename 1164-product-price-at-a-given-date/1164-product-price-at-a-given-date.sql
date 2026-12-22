# Write your MySQL query statement below

-- product id, new price, change_date

-- 10

-- select product_id, 

select
p1.product_id,
coalesce(p2.new_price, 10)
as price 
from
(
    select distinct product_id from products
)

as p1
left join
 (
    select 
    product_id,
    new_price
    from 
    products
    where (product_id, change_date) in

    (
select
product_id,
max(change_date) as n_date
from
products
where change_Date <= '2019-08-16'
group by product_id
 )

 )
 as p2
 on  p1.product_id = p2.product_id 


