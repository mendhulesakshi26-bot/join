select * from sales;

select * from product;

select * from customer;

--where condition for sales table

select * from sales where ship_date between '2014-01-01' and '2015-12-30';

select cust_id ,profit from sales where qty<5;

select order_id ,ship_date from sales where profit>50;

select ship_mode,ship_date from sales where qty<>3;

select ship_mode,ship_date, qty from sales where qty>3;

select * from sales where sales>500;

----where condition for customer table

select * from customer;

select * from customer where age>40;

select customer_name ,city from customer where region = 'South';

select age ,segment, customer_name from customer where postal_code>5000;

select * from customer where segment='Consumer' and state='North Carolina';

select * from customer where segment='Home Office' and city='Fort Worth';

select customer_name, segment, region from customer where segment='Corporate' or region = ' West';

select * from customer where  segment in('Corporate','Home Office');

select  region ,customer_name from customer where  segment in('Corporate','Home Office');

select  * from customer where segment <>'Corporate';

--where condition on product table

select * from product;

select * from product where category='Furniture';

select category from product where sub_category='Phones';

select * from product where category='Furniture' or sub_category='Labels';

select product_name from product where category='Office Supplies';

select * from product where sub_category in('Storage','Blinders','Appliances');


