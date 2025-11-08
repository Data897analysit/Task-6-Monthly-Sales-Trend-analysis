create table online_sales(
order_id INT PRIMARY KEY,
order_date DATE,
amount DECIMAL(10,2),
product_id VARCHAR(10)
);

INSERT INTO online_sales(order_id,order_date,amount,product_id)
values (1,'2023-01-10',200.00,'P1'),
(2, '2023-01-15', 300.00, 'P2'),
(3, '2023-02-15', 400.00, 'P1'),
(4, '2023-02-22', 150.00, 'P3'),
(5, '2023-03-05', 500.00, 'P2'),
(6, '2023-03-18', 350.00, 'P4'),
(7, '2023-04-10', 600.00, 'P1'),
(8, '2023-04-25', 450.00, 'P3'),
(9, '2023-05-12', 700.00, 'P2'),
(10, '2023-06-09', 550.00, 'P4'),
(11, '2023-06-25', 300.00, 'P1'),
(12, '2023-07-15', 200.00, 'P3');


select * from online_sales

-- Extract Year and month names from order date
SELECT
Extract (YEAR from order_date) as Year,
TO_CHAR(order_date, 'Month') as month_name
from online_sales;

 -- Total revenue per month
select 
Extract (YEAR from order_date) as Year,
TO_CHAR(order_date, 'Month') as month_name,
SUM(amount) as Total_Revenue
from online_sales
group by Year, month_name
order by Total_Revenue desc;



-- Calaculate Total order count (volume) per month
select TO_CHAR(order_date, 'Month') as month_name,
count(order_id) as Total_order
from online_sales
group by month_name
order by Total_order desc;

-- Get top 3 month by revenue
select TO_CHAR(order_date, 'Month') as month_name,
sum(amount) as revenue
from online_sales
group by month_name
order by revenue desc
limit 3;

 