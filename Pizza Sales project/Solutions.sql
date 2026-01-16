-- Retrieve the total number of orders placed.

use pizzasalesproject ;
select count(o.order_id)  as total_orders from pizzasalesproject.orders as o

-- Calculate the total revenue generated from pizza sales.

select 
round(
sum(o.quantity * p.price),
2
) as total_revenue
 from pizzasalesproject.order_details as o
 join pizzasalesproject.pizzas as p
 on o.pizza_id=p.pizza_id;


-- Identify the highest-priced pizza. 

select pt.name , p.price 
from pizzasalesproject.pizzas as p
join pizzasalesproject.pizza_types as pt
on pt.pizza_type_id=p.pizza_type_id
order by p.price desc 
limit 1;

Identify the most common pizza size ordered.
select p.size ,count(o.order_id) as count_of_order
from pizzasalesproject.order_details as o
join pizzasalesproject.pizzas as p
on p.pizza_id=o.pizza_id
group by size 
order by count_of_order desc
limit 1;


-- List the top 5 most ordered pizza types along with their quantities.

select pt.name ,sum(o.quantity) as quantity
from pizzasalesproject.order_details  as o
join pizzasalesproject.pizzas as p
on o.pizza_id = p.pizza_id 
join pizzasalesproject.pizza_types as pt
on pt.pizza_type_id = p.pizza_type_id
group by pt.name
order by quantity desc 
limit 5;


