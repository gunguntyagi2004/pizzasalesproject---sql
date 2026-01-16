-- Calculate the percentage contribution of each pizza type to total revenue.

SELECT 
    pd.category,
    ROUND((SUM(od.quantity * p.price) / (SELECT 
                    ROUND(SUM(o.quantity * p.price), 2) AS total_revenue
                FROM
                    pizzasalesproject.order_details AS o
                        JOIN
                    pizzasalesproject.pizzas AS p ON o.pizza_id = p.pizza_id) * 100),
            2) AS total_revenue
FROM
    pizzasalesproject.order_details AS od
        JOIN
    pizzasalesproject.pizzas AS p ON p.pizza_id = od.pizza_id
        JOIN
    pizzasalesproject.pizza_types AS pd ON pd.pizza_type_id = p.pizza_type_id
GROUP BY pd.category
ORDER BY total_revenue DESC;


-- Analyze the cumulative revenue generated over time. 


SELECT
     order_date,
    SUM(revenue) OVER (ORDER BY order_date) AS cumm_revenue
 FROM (
     SELECT
       o.order_date,
        SUM(od.quantity * p.price) AS revenue
     FROM pizzasalesproject.order_details od
    JOIN pizzasalesproject.pizzas p
         ON od.pizza_id = p.pizza_id
    JOIN pizzasalesproject.orders o
         ON od.order_id = o.order_id
     GROUP BY o.order_date
 ) AS sales
 ORDER BY order_date;


-- Determine the top 3 most ordered pizza types based on revenue for each pizza category.

select name ,revenue from
(select category ,name, revenue ,rank() over (partition by category order by revenue desc ) as rn
from
(select pt.category ,pt.name ,sum(od.quantity*p.price)as revenue from 
pizzasalesproject.order_details as od
join pizzasalesproject.pizzas as p
on p.pizza_id=od.pizza_id
join pizzasalesproject.pizza_types as pt
on p.pizza_type_id=pt.pizza_type_id
group by pt.category , pt.name) as a) as b
where rn <=3;