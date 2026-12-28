/*For every customer, display their order amount and their first order amount (based on order date).*/
select order_id,customer_id,total_amount,
first_value(total_amount) over(partition by customer_id order by order_date
rows between unbounded preceding and unbounded following
) as first_amount
from orders;
