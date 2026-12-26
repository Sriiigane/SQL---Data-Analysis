use sales_analysis;

create table orders(
order_id int primary key,
customer_name varchar(100),
order_date date,
category varchar(50),
sub_category varchar(50),
product_name varchar(100),
quantity int,
unit_price decimal(10,2),
total_price decimal(10,2),
region varchar(50)
);

select * from orders;

-- Count the total number of orders
select count(*) as total_recors from orders;

select customer_name, sum(total_price) as total_spending from orders
group by customer_name
order by total_spending desc
limit 10; 

select avg(total_price) as average_order_value from orders;

-- Region-wise sales analysis
SELECT
    region,
    SUM(total_price) AS total_sales
FROM orders
GROUP BY region
ORDER BY total_sales DESC;

-- Category-wise sales analysis
SELECT
    category,
    SUM(total_price) AS total_revenue
FROM orders
GROUP BY category
ORDER BY total_revenue DESC;

-- Find orders above 10,000
SELECT *
FROM orders
WHERE total_price > 10000;