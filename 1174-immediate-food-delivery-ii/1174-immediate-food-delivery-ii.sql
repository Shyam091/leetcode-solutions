# Write your MySQL query statement below
-- delivery id, customer_id, order_date, 
-- order date == pref - imm, schedule

-- % of immediate order in first order

select round
(
    avg(
        case
        when d2.order_date = d2.customer_pref_delivery_date
        then 1
        else 0
        end
    ) * 100, 2
)
as immediate_percentage
from
(
select  customer_id, min(order_date) as first_order
from delivery
group by customer_id
)
as d1 
left join
delivery as d2
 
on
d1.customer_id = d2.customer_id
and 
 d1.first_order = d2.order_date








