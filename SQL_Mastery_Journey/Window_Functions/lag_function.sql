/*Write a query to display:
1. order_id
2. customer_id
3. order_date
4. total_amount
5. previous_order_amount
6. amount_difference
Condition: Compare each customer's current order amount with their immediately previous order amount.
Hint: Use LAG() and subtract the previous amount from the current amount*/
select order_id,customer_id,order_date,total_amount,
lag(total_amount) over(partition by customer_id order by order_date,order_id) as previous_ordr_amnt,
total_amount-lag(total_amount) over(partition by customer_id order by order_date asc) as amount_difference
from orders;
