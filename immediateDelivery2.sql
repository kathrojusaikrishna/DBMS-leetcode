# Write your MySQL query statement below

select 
    round(count(case when o.order_date=o.customer_pref_delivery_date then 1 end)*100/count(*),2) as immediate_percentage
from Delivery o
left join Delivery d on
o.customer_id=d.customer_id and 
d.order_date < o.order_date
where d.delivery_id is null;