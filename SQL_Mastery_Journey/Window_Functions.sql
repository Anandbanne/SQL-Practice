/*exmple: find the sum of toal amount using window function over()*/
select order_id,customer_id,total_amount,sum(total_amount) over() from orders;

/*exmple: each customer's total spending displayed against every order.*/
select order_id,customer_id,total_amount, sum(total_amount)  over(partition by customer_id) as customer_total from orders;

/*1. Display:
- order_id
- customer_id
- total_amount
- Average order amount across all orders.
Use AVG() and OVER().*/
select order_id,customer_id,total_amount, avg(total_amount) over() from orders;

/*2. Display:
- order_id
- customer_id
- total_amount
- Average order amount for each customer.
Use AVG() and PARTITION BY.*/
select order_id,customer_id,total_amount, 
	avg(total_amount) over(
		partition by customer_id
        ) 
    from orders;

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
