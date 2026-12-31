/*3. Write a query to display:
- order_id
- customer_id
- total_amount
- ROW_NUMBER() based on total_amount in descending order.*/
select order_id,customer_id,total_amount,
	row_number() over(order by total_amount desc) as row_num 
    from orders;
/*4. Display each order's ID, customer ID, total amount and rank based on total amount (highest amount gets rank 1*/
select order_id,customer_id,total_amount,
	rank() over(order by total_amount desc) as rnk
    from orders;

/*5. Display each order's ID, customer ID, total amount, and dense rank in descending order of total amount.*/
select order_id,customer_id,total_amount,
	dense_rank() over(order by total_amount desc) as dense_rnk
    from orders;

/*6. For every customer, rank their orders based on total_amount from highest to lowest.
Display:
1. order_id
2. customer_id
3. total_amount
4. customer_rank*/
select order_id,customer_id,total_amount,
	
	rank() over(partition by customer_id order by total_amount desc ) as customer_rank
    from orders;

/*7. Second Highest Order Amount (using DENSE_RANK)*/
with ranked_orders as (
		select order_id,customer_id,total_amount,
			dense_rank() over(order by total_amount desc) as dense_rnk
		from orders )
select * from ranked_orders where dense_rnk=2;

/*8. Find the top 3 customers based on total spending.*/
with customer_sales as (
 select customer_id,sum(total_amount) as total_spending
 from orders group by customer_id 
 ),
 ranked_customers as (
  select customer_id,total_spending,
  dense_rank() over(order by total_spending desc) as dense_rnk 
