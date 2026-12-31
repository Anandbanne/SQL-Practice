/*1. Question: Find the total spending of every customer using CTE.*/
with customer_sales as (
select customer_id,sum(total_amount) as total_spending
from orders group by customer_id
)
select * from customer_sales;

/*2. Find customers whose total spending is greater than ₹5,000.*/
with customer_sales as (
select customer_id,sum(total_amount) as total_spending
from orders group by customer_id
)
select * from customer_sales where total_spending>5000;

/*3. Find customers whose total spending is greater than ₹10,000, but this time apply the condition inside the CTE using HAVING.*/
with customer_sales as (
select customer_id,sum(total_amount) as total_spending
from orders group by customer_id having total_spending>10000
)
select * from customer_sales;

/*4. Display customer names and their total spending.*/
with customer_sales as (
 select customer_id,sum(total_amount) as total_spending 
 from orders group by customer_id 
 )
 select customer_name,total_spending from customers c join customer_sales s on
 c.customer_id=s.customer_id;

 /*5. Find the top 3 customers based on total spending.*/
with customer_sales as (
 select customer_id,sum(total_amount) as total_spending
 from orders group by customer_id 
 ),
 ranked_customers as (
  select customer_id,total_spending,
  dense_rank() over(order by total_spending desc) as dense_rnk 
  from customer_sales
 )
 select * from  ranked_customers where dense_rnk<=3;
