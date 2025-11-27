use pizza_sql_project;

-- KPI's
--full data view
select * from pizza_sales;

-- total price
select SUM(total_price) as Total_Revenue
from pizza_sales;

--avg order value
select SUM(total_price) / COUNT(distinct order_id) as Avg_Order_Value from pizza_sales;

--alter table pizza_sales
--alter column quantity float;

-- total quantity sold
select SUM(quantity) as Total_Sales from pizza_sales;

-- total orders placed
select COUNT(distinct order_id) as Total_Orders from pizza_sales;

-- avg pizza per order
select CAST(CAST(SUM(quantity) AS DECIMAL(10, 2)) / 
CAST(COUNT(distinct order_id) AS DECIMAL(10, 2)) AS DECIMAL(10, 2))as Avg_Pizza_Per_Order from pizza_sales;

-- CHARTs

select * from pizza_sales;

-- daily trends for total orders
select DATENAME(DW, order_date) as Week_name, count(distinct order_id) as Total_Orders 
from pizza_sales
group by DATENAME(DW, order_date);


-- monthly trends for total orders
select DATENAME(MONTH, order_date) as Month_name, count(distinct order_id) as Total_Orders 
from pizza_sales
group by DATENAME(MONTH, order_date)
order by Total_Orders desc;


--  % of sales by pizza category
select pizza_category, SUM(total_price) as Total_Sales, sum(total_price) * 100 / (select sum(total_price) from pizza_sales) as PCT from pizza_sales
group by pizza_category
order by PCT desc; 

--  % of sales by pizza size
select pizza_size, SUM(total_price) as Total_Sales, cast(sum(total_price) * 100 / (select sum(total_price) from pizza_sales)as  decimal(10, 2)) as PCT from pizza_sales
where datepart(quarter, order_date) = 1
group by pizza_size
order by PCT desc; 
 
 -- total pizza sold by pizza category
select pizza_category, SUM(quantity) as Total_Sales from pizza_sales
group by pizza_category
order by Total_Sales;

-- bottom 5 best seller by revenue
select top 5 pizza_name,sum(total_price) as total_revenue,SUM(quantity) as total_quantity,count(distinct order_id) as total_orders from pizza_sales
group by pizza_name
order by total_revenue asc;

-- top 5 best seller by quantity
select top 5 pizza_name,SUM(quantity) as total_quantity from pizza_sales
group by pizza_name
order by total_quantity desc;

-- bottom 5 best seller by quantity
select top 5 pizza_name,SUM(quantity) as total_quantity from pizza_sales
group by pizza_name
order by total_quantity asc;

-- top 5 best seller by total orders
select top 5 pizza_name,count(distinct order_id) as total_orders from pizza_sales
group by pizza_name
order by total_orders desc;

-- bottom 5 by total orders
select top 5 pizza_name,count(distinct order_id) as total_orders from pizza_sales
group by pizza_name
order by total_orders asc;