
#Join the necessary tables to find the total quantity of each pizza category ordered.

SELECT pt.category, SUM(o.quantity) AS total_quantity 

-- Determine the distribution of orders by hour of the day.

 SELECT 
  HOUR(order_time) AS hours, COUNT(order_id) AS count
 FROM
 pizzasalesproject.orders

-- Join relevant tables to find the category-wise distribution of pizzas.

SELECT 
    category, COUNT(name)
FROM
    pizzasalesproject.pizza_types


-- Group the orders by date and calculate the average number of pizzas ordered per day.

SELECT 
    ROUND(AVG(avg_orderd_pizza), 0) AS avg_order_per_day
FROM
    (SELECT 
        o.order_date, SUM(od.quantity) AS avg_orderd_pizza
    FROM
        pizzasalesproject.orders AS o
    JOIN pizzasalesproject.order_details AS od ON o.order_id = od.order_id
    GROUP BY o.order_date) AS ordred_quantity;


-- Determine the top 3 most ordered pizza types based on revenue.
SELECT 
    pd.name,
    ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM
    pizzasalesproject.order_details AS od
        JOIN
    pizzasalesproject.pizzas AS p ON p.pizza_id = od.pizza_id
        JOIN
    pizzasalesproject.pizza_types AS pd ON pd.pizza_type_id = p.pizza_type_id
GROUP BY pd.name
ORDER BY total_revenue DESC
LIMIT 3;


