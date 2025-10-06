select * from sales;

select * from product;

SELECT  product_name,category,order_id, cust_id,qty,ship_date  FROM sales AS s
INNER JOIN product AS p 
ON s.product_id = p.product_id
where  qty >5;

SELECT  order_date,ship_date,sales, profit,sub_category FROM sales AS s
left JOIN product AS p 
ON s.product_id = p.product_id
where  profit> 300;

SELECT  order_date,ship_date,sales, profit,sub_category FROM product AS p
right JOIN sales AS s 
ON s.product_id = p.product_id
where  order_date between '2017-01-01' and '2018-01-01'; 


select * from sales;

select * from product;

select sum (s.profit) , p.sub_category from sales as s
inner join product as p
on s.product_id=p.product_id
group by p.sub_category
having sum(profit)>3000;

select   avg(s.profit), p.sub_category  from sales as s
inner join product as p
on s.product_id=p.product_id 
group by p.sub_category
having avg(profit)>10;


select * from customer;


select max(s.qty), c.segment from sales as s
inner join customer as c
on s.cust_id=c.cust_id
group by c.segment
having max(qty)>10;

select min(c.age), s.ship_mode from customer as c
inner join sales as s
on c.cust_id=s.cust_id
group by s.ship_mode
having min(age)>5;

select count(s.qty), c.customer_name from sales as s
inner join customer as c
on s.cust_id=c.cust_id
group by c.customer_name
having count(qty)<20;







