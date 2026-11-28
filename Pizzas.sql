
-- Q1 Retrieve the total number of orders placed. 
SELECT 
    COUNT(order_id) AS `Total_Order`
FROM
    orders;

-- Q2 Calculate the total revenue generated from pizza sales.

SELECT 
    ROUND(SUM(pizzas.price * order_details.quantity),
            2) AS Total_revenue
FROM
    order_details
        JOIN
    orders ON order_details.order_id = orders.order_id
        JOIN
    pizzas ON pizzas.pizza_id = order_details.pizza_id;


-- Q3 Identify the highest-priced pizza
SELECT pizza_types.name , max(pizzas.price) as Highest_price
 from pizza_types
join pizzas on
pizza_types.pizza_type_id = pizzas.pizza_type_id
GROUP BY pizza_types.name ORDER BY Highest_price DESC LIMIT 1;


-- Q4 Identify the most common pizza size ordered

SELECT pizzas.size , count(order_details.order_id) as Order_Count
from order_details
join pizzas 
on pizzas.pizza_id = order_details.pizza_id
GROUP BY pizzas.size ORDER BY Order_Count DESC;

-- Q5 List the top 5 most ordered pizza types along with their quantities.

SELECT pizza_types.name , Sum(order_details.quantity) Total_Qyt
from pizzas
JOIN order_details
on pizzas.pizza_id = order_details.pizza_id
join pizza_types on 
pizzas.pizza_type_id = pizza_types.pizza_type_id
GROUP BY pizza_types.name ORDER BY total_qyt desc LIMIT 5;


# Q6 Join the necessary tables to find the total quantity of each pizza category ordered.

SELECT 
    pizza_types.category, SUM(order_details.quantity) Total_Qyt
FROM
    pizzas
        JOIN
    order_details ON pizzas.pizza_id = order_details.pizza_id
        JOIN
    pizza_types ON pizzas.pizza_type_id = pizza_types.pizza_type_id
GROUP BY pizza_types.category
ORDER BY total_qyt DESC;


# Q7 Determine the distribution of orders by hour of the day.
SELECT 
    HOUR(time) AS Hours, COUNT(order_id) AS Order_placed
FROM
    orders
GROUP BY HOUR(time)
ORDER BY order_placed DESC;



# Q8 Join relevant tables to find the category-wise distribution of pizzas.

SELECT 
    category, COUNT(name) Number_of_Pizzas
FROM
    pizza_types
GROUP BY category;
# Q9 Group the orders by date and calculate the average number of pizzas ordered per day.

SELECT 
    ROUND(AVG(daily_pizza), 2) avg_pizzas_per_day
FROM
    (SELECT 
        orders.date, SUM(order_details.quantity) AS daily_pizza
    FROM
        orders
    JOIN order_details ON orders.order_id = order_details.order_id
    GROUP BY orders.date) AS p;

# Q10 Determine the top 3 most ordered pizza types based on revenue.

SELECT 
    pizza_types.name,
    SUM(pizzas.price * order_details.quantity) AS Revenue
FROM
    pizzas
        JOIN
    order_details ON order_details.pizza_id = pizzas.pizza_id
        JOIN
    pizza_types ON pizza_types.pizza_type_id = pizzas.pizza_type_id
GROUP BY pizza_types.name
ORDER BY revenue DESC
LIMIT 3;


# Q11 Calculate the percentage contribution of each pizza type to total revenue.

SELECT 
    pizza_types.category,
    ROUND(SUM((pizzas.price * order_details.quantity) / (SELECT 
                    SUM(pizzas.price * order_details.quantity) AS Revenue
                FROM
                    pizzas
                        JOIN
                    order_details ON order_details.pizza_id = pizzas.pizza_id)) * 100,
            2) AS revenue
FROM
    pizzas
        JOIN
    order_details ON order_details.pizza_id = pizzas.pizza_id
        JOIN
    pizza_types ON pizza_types.pizza_type_id = pizzas.pizza_type_id
GROUP BY pizza_types.category
ORDER BY revenue DESC;

# Q12 Analyze the cumulative revenue generated over time
SELECT date , sum(revenue)over(order BY date) as cum_revenue
from
(SELECT orders.date , sum(pizzas.price*order_details.quantity) as Revenue
FROM order_details
JOIN pizzas on
pizzas.pizza_id = order_details.pizza_id
JOIN orders
on orders.order_id = order_details.order_id
GROUP BY orders.date ) as Sales;




# Q13 Determine the top 3 most ordered pizza types based on revenue for each pizza category.
SELECT category , name , revenue from
(SELECT category , name, revenue,
rank() OVER(PARTITION BY category ORDER BY revenue DESC) as Rnk from
(SELECT pizza_types.category ,pizza_types.name,  sum(pizzas.price*order_details.quantity) as Revenue
from pizzas
JOIN pizza_types
on pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN order_details
on order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.category , pizza_types.name) as Revenue_by_category) as Revenue_By_category_rnk
where rnk <=3;

# Q14 Identify the bottom 3 lowest revenue-generating pizzas in each category so the operations team can consider removing them from the menu.
SELECT category , name , revenue from
(SELECT category , name, revenue,
rank() OVER(PARTITION BY category ORDER BY revenue) as Rnk from
(SELECT pizza_types.category ,pizza_types.name,  sum(pizzas.price*order_details.quantity) as Revenue
from pizzas
JOIN pizza_types
on pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN order_details
on order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.category , pizza_types.name) as Revenue_by_category) as Revenue_By_category_rnk
where rnk <=3;





