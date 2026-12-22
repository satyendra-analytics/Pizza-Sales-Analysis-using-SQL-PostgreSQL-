-- CREATE TABLE

DROP TABLE IF EXISTS order_details ;
CREATE TABLE order_details
(
order_details_id INT PRIMARY KEY,
order_id INT,
pizza_id VARCHAR(15),
quantity INT
 
);

DROP TABLE IF EXISTS pizzas ;
CREATE TABLE pizzas
(
pizza_id VARCHAR(15) PRIMARY KEY,
pizza_type_id VARCHAR(20),
size VARCHAR(2),
price FLOAT(7)
 
);
DROP TABLE IF EXISTS pizza_type ;
CREATE TABLE pizza_type
(
pizza_type_id VARCHAR(12) PRIMARY KEY,
name VARCHAR(45),
category VARCHAR(10),
ingredients VARCHAR(100)
 
);

DROP TABLE IF EXISTS orders ;
CREATE TABLE orders
(
order_id INT PRIMARY KEY,
order_date DATE,
order_time TIME
);

--1. Retrieve the total number of orders placed.

SELECT count(order_id) from orders;

--2.Calculate the total revenue generated from pizza sales.

SELECT ROUND(SUM(pizzas.price * order_details.quantity):: NUMERIC ,2) as total_sales 
FROM pizzas JOIN order_details
on pizzas.pizza_id = order_details.pizza_id;

--3.Identify the highest-priced pizza.

SELECT pizzas.price , pizza_type.name
FROM pizzas JOIN pizza_type 
ON pizza_type.pizza_type_id = pizzas.pizza_type_id
ORDER BY price DESC LIMIT 1;

--4.Identify the most common pizza size ordered.
select pizzas.size , sum(order_details.quantity) as total_qu
from pizzas join order_details
on pizzas.pizza_id = order_details.pizza_id
group by pizzas.size 
order by total_qu desc;

--5.List the top 5 most ordered pizza types along with their quantities

select pizza_type.name , sum(order_details.quantity) as total_quantity
from pizza_type join pizzas
on pizza_type.pizza_type_id = pizzas.pizza_type_id
join order_details
on order_details.pizza_id = pizzas.pizza_id
group by pizza_type.name order by total_quantity desc limit 5;

--6.Join the necessary tables to find the total quantity of each pizza category ordered.

select pizza_type.category , sum(order_details.quantity) as total_quantity
from pizza_type join pizzas
on pizza_type.pizza_type_id = pizzas.pizza_type_id
join order_details
on order_details.pizza_id = pizzas.pizza_id
group by pizza_type.category order by total_quantity desc;

--7.Determine the distribution of orders by hour of the day.

select extract( hour from order_time)  as order_hour,
count(order_id)
from orders group by order_hour order by order_hour ;

--8.Join relevant tables to find the category-wise distribution of pizzas.

select category , count(name) from pizza_type group by category;

--9.Group the orders by date and calculate the average number of pizzas ordered per day

select round(avg(total_quantity):: numeric ,2) as avg_pizzas_per_day from
(select orders.order_date , sum(order_details.quantity) as total_quantity 
from orders 
join order_details 
on orders.order_id  = order_details.order_id
group by orders.order_date order by order_date) as quantity ;

--10.Determine the top 3 most ordered pizza types based on revenue.
select pizza_type.name ,
sum(order_details.quantity* pizzas.price) as revenue 
from order_details 
join pizzas
on order_details.pizza_id = pizzas.pizza_id
join pizza_type
on pizza_type.pizza_type_id = pizzas.pizza_type_id
group by pizza_type.name
order by revenue desc limit 3;

--11.Calculate the percentage contribution of each pizza category to total revenue.

select pizza_type.category , 
round((sum(pizzas.price * order_details.quantity) *100 /sum(sum(pizzas.price * order_details.quantity)) over())::numeric,2)
as revenue_contribution
from pizza_type 
join pizzas 
on pizza_type.pizza_type_id = pizzas.pizza_type_id
join order_details 
on order_details.pizza_id = pizzas.pizza_id
group by pizza_type.category;

--12.Analyze the cumulative revenue generated over time.
select order_date , sum(revenue) over( order by order_date ) as cum_revenue from
(select orders.order_date , sum(pizzas.price * order_details.quantity) as revenue
from orders 
join order_details on order_details.order_id = orders.order_id
join pizzas on pizzas.pizza_id = order_details.pizza_id
group by orders.order_date) as records;

--13.Determine the top 3 most ordered pizza types based on revenue for each pizza category.
select name , category , revenue from
(select name , category , revenue, 
rank() over(partition by category order by revenue desc) as rnk from 
(select pizza_type.name , pizza_type.category,
sum(order_details.quantity*pizzas.price) as revenue 
from pizza_type join pizzas 
on pizza_type.pizza_type_id = pizzas.pizza_type_id
join order_details
on order_details.pizza_id = pizzas.pizza_id
group by pizza_type.name, pizza_type.category
order by pizza_type.category) as a )b
where rnk <= 3;
