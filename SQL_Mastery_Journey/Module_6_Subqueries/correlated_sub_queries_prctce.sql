/*1. Find customers whose total spending is greater than the average customer spending in their own city.*/
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    (
        SELECT SUM(o.total_amount)
        FROM orders o
        WHERE o.customer_id = c.customer_id
    ) AS total_spending
FROM customers c WHERE
(
    SELECT SUM(o.total_amount)
    FROM orders o
    WHERE o.customer_id = c.customer_id
) > ( SELECT AVG(city_spending) FROM (
        SELECT c2.customer_id, SUM(o2.total_amount) AS city_spending
        FROM customers c2 INNER JOIN orders o2 ON c2.customer_id = o2.customer_id
        WHERE c2.city = c.city GROUP BY c2.customer_id
    ) AS city_avg );
    
/*2. Find customers whose total spending is greater than the overall average customer spending (not city-wise).*/
select c.customer_id,c.customer_name from customers c where 
( select sum(o.total_amount) from orders o where c.customer_id=o.order_id) >(
   select avg(custmr_spnding) from 
      (select 
        sum(total_amount) as custmr_spnding from orders 
        group by customer_id) as avg_spending);
        
/*3. Find customers who have placed more orders than the average number of orders placed by all customers.*/
select c.customer_id,c.customer_name from customers c where 
(select count(o.order_id) from orders o where c.customer_id=o.customer_id ) >
(select avg(no_of_orders) from
(select count(order_id) as no_of_orders from orders group by customer_id) as avg_ordr);

/*4. Find products whose total sales quantity is greater than the average sales quantity of all products.*/
select p.product_id,p.product_name from products p where 
(select sum(o.quantity) from orders o where p.product_id=o.product_id) >(
select avg(each_prdts_sum) from 
	(select sum(quantity) as each_prdts_sum from orders group by product_id)as avg_sum);

/*5. Find customers whose average order amount is greater than the overall average order amount of all orders and display the avrage amount.*/
select c.customer_id,customer_name,
				(select avg(o.total_amount) from orders o where c.customer_id=o.customer_id) as average_amount 
					from customers c where (select avg(o.total_amount) from orders o where c.customer_id=o.customer_id) >
						(select avg(total_amount) from orders o);

/*6. Find customers whose average order amount is greater than the overall average order amount of all orders.*/
select c.customer_id,customer_name 
					from customers c where (select avg(o.total_amount) from orders o where c.customer_id=o.customer_id) >
						(select avg(total_amount) from orders o);
