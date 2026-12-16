/*1. Display customer_name and order_date for all customers who have placed orders.*/
select c.customer_name,o.order_date from customers c inner join orders o on c.customer_id=o.customer_id;

/*2. Display all customers and their order amounts, including customers who have never placed an order.*/
select c.customer_name,o.total_amount from customers c left join orders o on c.customer_id=o.customer_id;

/*3. Find customers who have never placed any orders.*/
select c.customer_name from customers c left join orders o on c.customer_id=o.customer_id where o.order_id is null;

/*4. Display each customer name and their total number of orders.*/
select c.customer_name, count(o.order_id) as total_orders from customers c left join orders o on c.customer_id = o.customer_id 
group by c.customer_id,c.customer_name;

/*Q5. Find customers whose total order amount is greater than 5000.*/
select c.customer_name,sum(o.total_amount) as total_amount from customers c inner join orders o on c.customer_id=o.customer_id 
group by c.customer_id,c.customer_name having sum(o.total_amount)>5000;

/*Q6. Display all customers who have not placed any orders. Return customer_id and customer_name.*/
select c.customer_id,c.customer_name from  customers c left join orders o on c.customer_id=o.customer_id where o.order_id is null;

/*7. Display each customer's name and number of completed orders. Include customers with zero completed orders.*/
select c.customer_name,count(o.order_id) as total_orders from customers c left join orders o on c.customer_id=o.customer_id 
group by c.customer_name;

/*8. Find customers whose average order amount is greater than 2000*/
select c.customer_id,c.customer_name,avg(o.total_amount) from customers c inner join orders o on c.customer_id=o.order_id 
group by c.customer_id,c.customer_name having avg(o.total_amount)>2000; 

/*9. Display customer_name and total completed order amount for every customer. Include customers with zero completed sales.*/
select c.customer_id,c.customer_name,coalesce(sum(o.total_amount),0) from customers c left join orders o 
on c.customer_id=o.customer_id and status="delivered" group by c.customer_id,c.customer_name;
 
 /*10. Find the customer who has placed the highest number of orders.*/
select c.customer_name,count(o.order_id) as total_orders from customers c left join orders o on c.customer_id=o.customer_id 
group by c.customer_id,c.customer_name order by total_orders limit 1;

/*11. Find the top 3 customers based on their total order amount.*/
select c.customer_name,sum(o.total_amount) as total_amount from  customers c inner join orders o on c.customer_id=o.customer_id
 group by c.customer_id,c.customer_name order by  total_amount desc limit 3;
