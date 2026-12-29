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
