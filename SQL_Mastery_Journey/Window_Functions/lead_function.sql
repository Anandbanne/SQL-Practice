/*Write a query to display each customer's:
1. order_id
2. customer_id
3. total_amount
4. next_order_amount*/
select order_id,customer_id,total_amount,
 lead(total_amount) over(partition by customer_id order by order_date) as nxt_amnt_amnt
 from orders;
