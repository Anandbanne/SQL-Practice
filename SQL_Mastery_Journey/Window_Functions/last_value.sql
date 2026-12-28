/*Calculate the average of the current order and its previous two orders for each customer.*/
select order_id,customer_id,total_amount,
avg(total_amount) over (partition by customer_id order by order_date,order_id 
rows between 2 preceding and current row) as two_orders
from orders;
