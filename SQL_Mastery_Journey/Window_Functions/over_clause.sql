/*1. find the sum of toal amount using window function over()*/
select order_id,customer_id,total_amount,sum(total_amount) over() from orders;

/*2. Display:
- order_id
- customer_id
- total_amount
- Average order amount across all orders.
Use AVG() and OVER().*/
select order_id,customer_id,total_amount, avg(total_amount) over() from orders;
