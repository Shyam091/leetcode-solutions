# Write your MySQL query statement below
-- customer_id, product_key

select customer_id
from
customer
group by customer_id
having count(distinct product_key) = 
(
    select count(*)
    from
    product
)
