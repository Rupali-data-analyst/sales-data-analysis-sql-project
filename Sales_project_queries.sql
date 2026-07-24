create database sales_analytics;

create table sales(Order_ID INT,
Order_Date VARCHAR(20) ,
Region VARCHAR(20), 
City VARCHAR(20),
Category VARCHAR(50),
Product VARCHAR(50), 
Unit_Price INT,	
Quantity INT,
Discount_Product INT,
Channel VARCHAR(50),	
Payment_Mode VARCHAR(50),	
Customer_Segment VARCHAR(30),	
Sales_Representative VARCHAR(50),	
Rating INT,
Gross_Sale DECIMAL(10,2),
Discount_Amount DECIMAL(10,2),	
Net_Sale DECIMAL(10,2)

);

SELECT * FROM sales;

---1)Find the total sales.

 SELECT sum(Net_Sale)As
Total_Sale
From Sales;
 
---2) Find the total number of orders.
select count(Order_id) As
Total_Orders
from Sales;

---3) Find the total quantity sold.

select sum(Quantity) As
Total_Quantity_sold
from Sales;

---4) Find the Average customer Rating

select avg(Rating) AS
Average_Rating
from Sales;

---5) Find total sales by Region.
select region, 
sum (net_sale)AS total_sales 
from Sales
group by region;

---6)Find the total sales by each category.

select category,
sum (net_sale) As Category_sales
from Sales
Group by category
order by Category_sales desc ;

---7) Find the total number of orders in each city.

Select city,
count (Quantity) As Total_order
from Sales
group by city 
order by Total_order desc; 

---8) Find the highest net sale
Select max(net_sale) As highest_sale
from sales;

---9) find loweest net sale
select min (net_sale) As lowest_sale
from sales;

---10) Find average net sale

Select avg(net_sale) As Average_sale
from sales;

---11) Find  the total sales by payment mode
select payment_mode,
sum(net_sale) As Total_sale_by_payment
from sales
Group by payment_mode;

---12)Find  the total sales by customer segment
select customer_segment,
sum(net_sale) As Total_sale
from sales
Group by customer_segment ;

---13)Find the top 5 highest sales.

select order_id,product,
net_sale
from sales
order by net_sale desc
limit 5;

---14) find the top 5 product of all product category
select product,
sum (net_sale)as total_sales 
from sales
group by product 
order by total_sales  desc
limit 5;

---15) Find all orders where rating is 5
select * from sales 
where rating = 5;

---16)Find the total sales by sales representative 
 select sales_representative,
 sum(net_sale)as total_sales
 from sales
 group by sales_representative
 order by total_sales desc;

 ---17) Find average rating for each category.
  select category,
 avg(rating)as average_rating
 from sales
 group by category
 order by average_rating desc;

---18) Find the total quantity sold by each region.
select region,
sum (quantity) As total_quantity
from sales
group by region 
order by total_quantity desc;

---19)find total discount amount by catagory
select category,
sum(discount_amount)as total_discount
from sales
group by category 
order by total_discount desc;

---20) Find the total quantity sold in each region
select region ,
sum(quantity)as total_quantity
from sales
group by region
order by total_quantity desc;

---21)find the products with net sale greater than $10000
select product,
net_sale
from sales
where net_sale>10000;

---22)Find all orders where payment mode is UPI
select * from sales 
where payment_mode = 'UPI';

---23) Find all orders from north region
select * from sales 
where region = 'North';

---24)find orders where rating is greater than or equal to 4
select * from sales 
where rating >= 4;

---25)find the total sales for each city 
select city,
sum(net_sale)as total_sales
from sales
group by city
order by total_sales asc;

---26)find top 5 cities with highest sales
select city,
sum(net_sale) as total_sales
from sales
group by city 
order by total_sales desc
limit 5;

---27)find the total number of orders by customer segment
SELECT 
    customer_segment,
    COUNT(order_id) AS total_orders
FROM sales
GROUP BY customer_segment
ORDER BY total_orders DESC;

---28) find height unit price
select max(unit_price) from sales;

---29)find the lowest unit price
select min (unit_price)as min_price
from sales;

---30)find top 3  sales representative by total sale
select sales_representative,
sum(net_sale) as total_sales
from sales
group by sales_representative
order by total_sales desc
limit 3;

---31)Find all orders where the net sale is between 5000 and 10,000.
select * from sales 
where net_sale between 5000 and 10000;

---32) find all ordes where the payment mode is UPI or Credit card.
select * from sales 
where payment_mode in ('UPI','Credit card');

---33) Find all products whose  name starts with 's'.
select *from sales 
where product like 'S%';


---34)find all cities whose name ends with 'i'
select*from sales
where city like '%i';

---35)find all product those name contain phone
select*from sales
where product like '%phone%';

---36)find the total sales of regions where total sales are greater than 3000000.
select region, 
sum(net_sale) as total_sales 
from sales
group by region
having sum(net_sale)>3000000;

---37) Find categories having more than 200 orders.
select category,
count(order_id) as Total_order
from sales
group by category
having count(order_id) > 200;

---38) Find all unique payment modes.
select distinct payment_mode 
from sales;

---39)Find all unique customer segment.
select distinct customer_segment
from sales;

---40) find the city with the highest total sales.
select city,
sum(net_sale) as total_sale
from sales
group by city
order by total_sale desc
limit 1;

---41) find the top 5 sales representatives based on total sales.
select sales_representative,
sum (net_sale) as total_sale
from sales
group by sales_representative
order by total_sale desc
limit 5;

---42)Find the average discount given for each category 
select category,
avg(discount_product) As discount
from sales
group by category 
order by discount desc;

---43) find the number of orders placed in each city.
select city,
count(order_id)As order_numbers
from sales 
group by city;

---44) find the product with an average rating greater than 4.
select product,
avg (rating) as avg_rating
from sales 
group by product
having avg (rating) > 4;

---45) Find the highest net sale in each category.
select category,
max (net_sale) As max_sale
from sales
group by category;

--- 46) Find the total quantity sold through each channel.
select channel,
sum(quantity)as total_quantity
from sales 
group by channel;

---47)Find the customer segment that generated the hightest sales.
select customer_segment,
sum (net_sale) as highest_sale
from sales
group by customer_segment
order by highest_sale desc
limit 1;

-- 48) Find the top 5 products based on highest individual net sale
SELECT 
    product,
    MAX(net_sale) AS highest_sale
FROM sales
GROUP BY product
ORDER BY highest_sale DESC
LIMIT 5;

--- 49) Find the product with the second-highest individual net sale
select product,
max(net_sale) as heighest_sale
from sales
group by product
order by heighest_sale desc
limit 1 offset 1;

---50)Show products where quantity sold is greater than the average quantity 
select product, quantity
from sales 
where quantity > (select avg (quantity) from sales );

----51) find the cities where total sales are more than 500000
select city,
sum (net_sale)as total_sale
from sales 
group by city 
having sum (net_sale)>500000;

---52) display the total sales and average rating for each category.
select category,
sum (net_sale) as total_sale,
avg(rating) as avg_rating 
from sales
group by category;

---53) find the customer segment with the highest total sales
select customer_segment,
sum(net_sale)as total_sale
from sales 
group by customer_segment
order by  total_sale desc
limit 1;

---54)display top 3 sales representative based on total sales.
select sales_representative,
sum(net_sale)as total_sale
from sales
group by sales_representative
order by total_sale desc
limit 3;

--- 55) find products sold more than 20 quantities
select product ,
sum (quantity)as total_quantity
from sales
group by product 
having sum (quantity)>20;

---56) find the percentage contribution of each category to total sales
select category,
round(
sum (net_sale)*100.0/(select sum (net_sale) from sales),
2
)as sales_percentage
from sales
group by category;

--- 57) rank all product base on total net sales
select product,
sum (net_sale)as total_net_sale,
rank() over 
(order by sum (net_sale) desc) as product_rank 
from sales
group by product ;

---58) Find the top 5 cities by total sales.
select city,
sum(net_sale) As total_sale
from sales
group by city
order by sum(net_sale) desc
limit 5;

--- 59) Find the category with the highest average rating
select category,
round( avg (rating),2)as avg_rating
from sales
group by category 
order by avg_rating desc
limit 1;

--- 60) Find the total sales and total quantity sold by each payment mode.
select payment_mode,
sum(net_sale) as total_sale,
sum (quantity) astotal_quantity
from sales 
group by payment_mode;

---61) Find all products where the discount percentage is greater than 15%.
select product,
discount_product
from sales
where discount_product >15;

---62) Find the average unit price for each category.
select category,
 ROUND (avg(unit_price),2) AS unit_price
from sales
group by category ;

---63)Find the average net sale for each payment mode.
select payment_mode,
round (avg(net_sale),2) As avg_net
from sales
group by payment_mode;

---64) Find the region with the highest individual net sale
select region,
max(net_sale) As max_sale
from sales
group by region
order by max_sale  desc;

--- 65)count the number of orders for each payment mode.
select payment_mode,
count (order_id) 
from sales
group by payment_mode;

---66) Find the average discount amount for each product category.
select category,
round(avg(discount_amout),2) As avg_discount
from sales
group by category;

---67) Find the all products whose total sales are greater than the average total sales of all product.
select product,
sum(net_sale)as total_sales
from sales 
group by product
having sum(net_sale)>
(select avg(total_sale)from (
select sum(net_sale)as total_sale
from sales 
group by product
) as avg_sales);

---68)Find producs that have never received a discount.
select distinct product
from sales
where discount_product = 0;

---69)find the total sales and avrage rating of each sales representative.
select sales_representative,
sum(net_sale)As  total_sales,
 round(avg(rating),2)As avg_rating
from sales
group by sales_representative;

---70)find all orders where the net sale is higher than the avrage net sale.
select order_id,
product,
net_sale
from sales
where net_sale >
(select avg(net_sale)
from sales); 

--- 71)find the cities that has the maximum number of orders.
select city,
count(order_id) as total_orders
from sales 
group by city 
order by total_orders desc
limit 1;

---72)find the payment mode with the highest revenue.
select payment_mode,
sum(net_sale) As total_revenue 
from sales
group by payment_mode
order by total_revenue desc
limit 1;

---73) find the top 5 customer segments based on average net sale.
select customer_segment,
 round (avg(net_sale),2) As avg_sale
from sales
group by customer_segment
order by avg_sale desc
limit 5;

---74)find all orders with a discount greater than the avgrage discount.
select order_id,
product,
discount_product
from sales
where discount_product >
( select avg(discount_product) from sales);

---75)find the persentage of orders by each payment mode.
select payment_mode,
count (order_id)as total_orders,
round( count (order_id)*100.0/
(select count (order_id ) from sales),2) AS persentage 
from sales 
group by payment_mode; 

----76) find the average quantity sold by customer segment
select customer_segment,
 round (avg(quantity),2) AS avg_quantity
from sales 
group by customer_segment;


create table customers
(customer_id INT,customer_name VARCHAR(30), city VARCHAR(20) ,customer_segmrnt VARCHAR(30))
;

SELECT* FROM customers;


create table products(product_id INT, product VARCHAR(50),category VARCHAR(50),unit_price INT );

SELECT* FROM products;

insert into customers(customer_id ,customer_name, city, customer_segmrnt) values
(1,'Amit Sharma','Mumbai','Consumer'),
(2,'Priya Patel','Pune','corporate'),
(3, 'Rahul Verma','Delhi','Home Office'),
(4, 'Sehna Joshi','Nashik','Consumer'),
(5,'Neha Singh','Jaipur','Corporate'),
(6, 'Karan Shah','Surat','Consumer'),
(7,'Pooja Mehta','Nagpur','Home Office'),
(8, 'Vivek Kumar', 'Indore','Consumer'),
(9,'Anjali Gupta', 'Bhopal','Corparate'),
(10, 'Rohan Desai','Ahmedabad','Consumer');


insert into products(product_id, product, category, unit_price  ) values
(101,'Laptop','Electronics',50000),
(102,'Mobile','Electronics',25000),
(103,'TV','Electronics',40000),
(104,'Shoes','Fashion',3500),
(105,'Rice','Grocery', 800),
(106, 'oil','Grocery',220),
(107, 'Shirt','Fashion',1500),
(108,'Mixer','Home Appliances',3200),
(109,'Fan','Home Appliances',2800),
(110,'Sofa','Furniture',18000);

Alter table Sales
Add column Customer_id int;

Alter table sales
Add column Product_id int;

update sales 
set customer_id = floor (random()*10+1);

UPDATE sales
SET product_id = FLOOR(RANDOM() * 10 + 101);

select order_id,
customer_id ,
product_id  
from sales
limit 20;


UPDATE sales
SET customer_id = 1,
    product_id = 102
WHERE order_id = 1001;

ALTER TABLE customers
RENAME COLUMN customer_segmrnt TO customer_segment; 


---77)Sales with Customer Details
SELECT 
    s.order_id,
    s.order_date,
    c.customer_name,
    c.city,
    c.customer_segment,
    s.net_sale
FROM sales s
JOIN customers c
ON s.customer_id = c.customer_id;


---78) Sales with Product Details
SELECT 
    s.order_id,
    p.product,
    p.category,
    p.unit_price,
    s.quantity,
    s.net_sale
FROM sales s
JOIN products p
ON s.product_id = p.product_id;

---79)Total Sales by Customer
SELECT 
    c.customer_name,
    SUM(s.net_sale) AS total_sales
FROM sales s
JOIN customers c
ON s.customer_id = c.customer_id
GROUP BY c.customer_name
ORDER BY total_sales DESC;

---80)Total Sales by Product
SELECT 
    p.product,
    p.category,
    SUM(s.net_sale) AS total_sales
FROM sales s
JOIN products p
ON s.product_id = p.product_id
GROUP BY p.product, p.category
ORDER BY total_sales DESC;

---81)Sales by Customer City
SELECT 
    c.city,
    SUM(s.net_sale) AS total_sales
FROM sales s
JOIN customers c
ON s.customer_id = c.customer_id
GROUP BY c.city
ORDER BY total_sales DESC;

---82)Sales by Customer Segment
SELECT 
    c.customer_segment,
    SUM(s.net_sale) AS total_sales
FROM sales s
JOIN customers c
ON s.customer_id = c.customer_id
GROUP BY c.customer_segment
ORDER BY total_sales DESC;

---83)Top 5 Customers
SELECT 
    c.customer_name,
    SUM(s.net_sale) AS total_sales
FROM sales s
JOIN customers c
ON s.customer_id = c.customer_id
GROUP BY c.customer_name
ORDER BY total_sales DESC
LIMIT 5;

---84)Product Category Performance
SELECT 
    p.category,
    SUM(s.net_sale) AS total_sales,
    SUM(s.quantity) AS total_quantity
FROM sales s
JOIN products p
ON s.product_id = p.product_id
GROUP BY p.category
ORDER BY total_sales DESC;

---85)Customer and Product Sales Analysis
SELECT 
    c.customer_name,
    p.product,
    p.category,
    SUM(s.quantity) AS total_quantity,
    SUM(s.net_sale) AS total_sales
FROM sales s
JOIN customers c
ON s.customer_id = c.customer_id
JOIN products p
ON s.product_id = p.product_id
GROUP BY c.customer_name, p.product, p.category
ORDER BY total_sales DESC;

ALTER TABLE customers
ADD CONSTRAINT pk_customers
PRIMARY KEY (customer_id);

ALTER TABLE products
ADD CONSTRAINT pk_products
PRIMARY KEY (product_id);


---*foferion key use*
ALTER TABLE sales
ADD CONSTRAINT fk_product
FOREIGN KEY (product_id)
REFERENCES products(product_id);

ALTER TABLE sales
ADD CONSTRAINT fk_customer
FOREIGN KEY (customer_id)
REFERENCES customers(customer_id);


---86) Customer-wise total sales
SELECT 
    c.customer_id,
    c.customer_name,
    c.city,
    SUM(s.net_sale) AS total_sales
FROM sales s
JOIN customers c
    ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_sales DESC;

---87)Product-wise total sales
SELECT 
    p.product_id,
    p.product,
    p.category,
    SUM(s.net_sale) AS total_sales
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
GROUP BY p.product_id, p.product, p.category
ORDER BY total_sales DESC;

---88)Top 5 Customers
SELECT 
    c.customer_name,
    SUM(s.net_sale) AS total_sales
FROM sales s
JOIN customers c
    ON s.customer_id = c.customer_id
GROUP BY c.customer_name
ORDER BY total_sales DESC
LIMIT 5;

---89)Top 5 Products
SELECT 
    p.product,
    p.category,
    SUM(s.net_sale) AS total_sales
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
GROUP BY p.product, p.category
ORDER BY total_sales DESC
LIMIT 5;

---90)Customer Segment Sales
SELECT 
    c.customer_segment,
    SUM(s.net_sale) AS total_sales,
    COUNT(DISTINCT s.order_id) AS total_orders
FROM sales s
JOIN customers c
    ON s.customer_id = c.customer_id
GROUP BY c.customer_segment
ORDER BY total_sales DESC;


---91)Product Category Performance
SELECT 
    p.category,
    SUM(s.net_sale) AS total_sales,
    SUM(s.quantity) AS total_quantity
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
GROUP BY p.category
ORDER BY total_sales DESC;

---92) Top Customer in Each City
WITH customer_sales AS (
    SELECT
        c.city,
        c.customer_name,
        SUM(s.net_sale) AS total_sales,
        RANK() OVER (
            PARTITION BY c.city
            ORDER BY SUM(s.net_sale) DESC
        ) AS rank_no
    FROM sales s
    JOIN customers c
        ON s.customer_id = c.customer_id
    GROUP BY c.city, c.customer_name
)
SELECT
    city,
    customer_name,
    total_sales
FROM customer_sales
WHERE rank_no = 1;

---93) Rank Products by Sales
SELECT
    p.product,
    p.category,
    SUM(s.net_sale) AS total_sales,
    RANK() OVER (
        ORDER BY SUM(s.net_sale) DESC
    ) AS sales_rank
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
GROUP BY p.product, p.category;

---94)Rank Products Within Each Category
SELECT
    p.category,
    p.product,
    SUM(s.net_sale) AS total_sales,
    RANK() OVER (
        PARTITION BY p.category
        ORDER BY SUM(s.net_sale) DESC
    ) AS category_rank
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
GROUP BY p.category, p.product;

---95)Top Product from Each Category
WITH product_ranking AS (
    SELECT
        p.category,
        p.product,
        SUM(s.net_sale) AS total_sales,
        RANK() OVER (
            PARTITION BY p.category
            ORDER BY SUM(s.net_sale) DESC
        ) AS rank_no
    FROM sales s
    JOIN products p
        ON s.product_id = p.product_id
    GROUP BY p.category, p.product
)
SELECT
    category,
    product,
    total_sales
FROM product_ranking
WHERE rank_no = 1;

---96)Customer Sales Compared with Average Customer Sales
WITH customer_sales AS (
    SELECT
        c.customer_name,
        SUM(s.net_sale) AS total_sales
    FROM sales s
    JOIN customers c
        ON s.customer_id = c.customer_id
    GROUP BY c.customer_name
)
SELECT
    customer_name,
    total_sales,
    ROUND(AVG(total_sales) OVER (), 2) AS average_customer_sales,
    CASE
        WHEN total_sales > AVG(total_sales) OVER ()
        THEN 'Above Average'
        ELSE 'Below Average'
    END AS performance
FROM customer_sales
ORDER BY total_sales DESC;

---97)Running Total of Monthly Sales
WITH monthly_sales AS (
    SELECT
        DATE_TRUNC(
            'month',
            TO_DATE(order_date, 'DD-MM-YY')
        ) AS sales_month,
        SUM(net_sale) AS total_sales
    FROM sales
    GROUP BY DATE_TRUNC(
        'month',
        TO_DATE(order_date, 'DD-MM-YY')
    )
)
SELECT
    sales_month,
    total_sales,
    SUM(total_sales) OVER (
        ORDER BY sales_month
    ) AS running_total_sales
FROM monthly_sales
ORDER BY sales_month;

---98)Month-over-Month Sales Comparison
WITH monthly_sales AS (
    SELECT
        DATE_TRUNC(
            'month',
            TO_DATE(order_date, 'DD-MM-YY')
        ) AS sales_month,
        SUM(net_sale) AS total_sales
    FROM sales
    GROUP BY DATE_TRUNC(
        'month',
        TO_DATE(order_date, 'DD-MM-YY')
    )
)
SELECT
    sales_month,
    total_sales,
    LAG(total_sales) OVER (
        ORDER BY sales_month
    ) AS previous_month_sales,
    total_sales - LAG(total_sales) OVER (
        ORDER BY sales_month
    ) AS sales_difference
FROM monthly_sales
ORDER BY sales_month;

---99)Sales Contribution by Category
SELECT
    p.category,
    SUM(s.net_sale) AS total_sales,
    ROUND(
        SUM(s.net_sale) * 100.0 /
        SUM(SUM(s.net_sale)) OVER (),
        2
    ) AS sales_contribution_percentage
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
GROUP BY p.category
ORDER BY total_sales DESC;

---100)Complete Business Performance Summary 
WITH sales_summary AS (
    SELECT
        COUNT(DISTINCT order_id) AS total_orders,
        SUM(quantity) AS total_quantity,
        SUM(net_sale) AS total_sales,
        AVG(rating) AS average_rating,
        SUM(discount_amount) AS total_discount
    FROM sales
)
SELECT
    total_orders,
    total_quantity,
    ROUND(total_sales::NUMERIC, 2) AS total_sales,
    ROUND(average_rating::NUMERIC, 2) AS average_rating,
    ROUND(total_discount::NUMERIC, 2) AS total_discount,
    ROUND(
        total_sales::NUMERIC / NULLIF(total_orders, 0),
        2
    ) AS average_order_value
FROM sales_summary;

UPDATE customers
SET customer_segment = 'Corporate'
WHERE LOWER(customer_segment) IN ('corporate', 'corparate');


SELECT DISTINCT customer_segment
FROM customers;






 
 
 
 