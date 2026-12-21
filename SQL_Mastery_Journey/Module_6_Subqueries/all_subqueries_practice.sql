 /*1. ind the second-highest spending customer using SQL*/
 select c.customer_name,sum(o.total_amount) as total_amount from  customers c inner join orders o on c.customer_id=o.customer_id
 group by c.customer_id,c.customer_name order by  total_amount desc limit 1 offset 1 ;

 /*2. Find the second-highest product price from the Products table without using LIMIT or OFFSET.*/
select max(price) from products where price <(select max(price) from products);

/*3. Find the third-highest distinct product price without using LIMIT or OFFSET*/
select max(price) from products where price < 
(select max(price) from products where price <
(select max(price) from products) );

/*4. Find the fourth-highest distinct product price without using LIMIT, OFFSET, or window functions.*/
select max(price) from products where price <(select max(price) from products where price < 
(select max(price) from products where price <
(select max(price) from products) ));

/*5. Find the second-highest distinct product price and the product name(s) having that price.*/
select product_name,price from products where price =
(select max(price) from products where price <(select max(price) from products))  ;

/*6. Find the customer name and total spending of the second-highest spending customer, including ties.*/
select c.customer_id,
		c.customer_name,
         sum(o.total_amount) as spending from customers c inner join orders o on c.customer_id=o.customer_id 
			group by c.customer_id,c.customer_name having sum(o.total_amount)= ( select max(cstmr_total) from 
				(select sum(total_amount) as cstmr_total from orders group by customer_id) as spending where cstmr_total <
 (select max(cstmr_total) from (select sum(total_amount) as cstmr_total from orders group by customer_id) as all_spending));

/*7. Find the customer ID, customer name, and total spending of the customer with the highest total spending.*/
select c.customer_id,c.customer_name,sum(o.total_amount) from customers c inner join orders o on c.customer_id=o.customer_id 
group by c.customer_id,c.customer_name having sum(o.total_amount)=(
select max(cstmr_total) from (select sum(total_amount) as cstmr_total from orders group by customer_id) as cstmr_mx_spnd);

/*8. Find products whose price is greater than the average product price.*/
select product_name,price from products where price>(select avg(price) from products);

/*9. Find customers who have placed at least one order.*/
select customer_id,customer_name from customers where customer_id in 
	(select c.customer_id from customers c inner join orders o on c.customer_id=o.customer_id)

/*10. Find products having the same brand and category as products priced above ₹5,000*/
select product_id,product_name from products where (brand,category) in (select brand,category from products where price>5000);

/*11. Find customers whose total spending is greater than ₹5,000 using a correlated subquery.*/
select c.customer_id,c.customer_name,sum(o.total_amount) from customers c where 
(select sum(o.total_amount) from customers c inner join orders o on c.customer_id=o.customer_id )>5000;

/*12.Find customers who have placed more than 2 orders using a correlated subquery.*/
select c.customer_id,c.customer_name from customers c where
(select count(o.order_id) from orders o where c.customer_id=o.customer_id)>2;

/*dec-20*/
/*13.Find customers who have purchased products from more than 2 different categories.*/
select c.customer_id,c.customer_name from customers c where (select count(distinct p.category) 
from orders o  inner join products p on o.product_id=p.product_id  
where c.customer_id=o.customer_id)>2;

/*14. Find customers whose total spending is greater than the second-highest customer's total spending.*/
select c.customer_id,c.customer_name from customers c inner join orders o 
	on  c.customer_id=o.customer_id group by c.customer_id having sum(total_amount) >(
		select max(total_spending) from (select sum(total_amount) as total_spending from orders 
			group by customer_id) as spending  where total_spending <(
				select max(total_spending) from (select sum(total_amount) as total_spending from orders 
					group by customer_id) as max_spending));
                    
/*15. Find customers whose total spending is greater than the average total spending of customers belonging to the same country.*/
select  c.customer_id,c.customer_name from customers c where (select sum(o.total_amount)  from orders o where c.customer_id=o.customer_id)
				> (select avg(total_spending) from (select c1.customer_id,sum(o1.total_amount)  as total_spending from 
					customers c1 inner join orders o1 on c1.customer_id=o1.customer_id 
						where c1.country=c.country group by c1.customer_id) as avg_spending);
                        
/*16. Find customers who have purchased every product category available in the Products table.*/
select c.customer_id,c.customer_name from customers c where (
	select count(distinct category) from products ) =
		( select count(distinct p.category) from orders o inner join products p 
			on p.product_id=o.product_id where c.customer_id=o.customer_id);

/*17. Find customers who have purchased at least one product from every category available in the Products table, 
but have never purchased products from the Electronics category.*/
select c.customer_id,c.customer_name from customers c where  
	(select count(distinct p.category) from orders o inner join products p 
		on o.product_id=o.product_id where c.customer_id=o.customer_id ) = ((
			select count(distinct category) from products ) and not exists 
				( select 1 from orders o inner join products p 
					on p.product_id=o.product_id where c.customer_id=o.customer_id  and p.category="Electricals"));
