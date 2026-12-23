/*2. each customer's total spending displayed against every order.*/
select order_id,customer_id,total_amount, sum(total_amount)  
    over(
          partition by customer_id
        )
        as customer_total 
  from orders;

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
