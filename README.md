# 🍕 Pizza Sales Analysis using SQL (PostgreSQL)

## Objective
Analyse pizza sales data to understand revenue, order patterns and best-selling pizzas.

## Dataset

| Table | Columns |
|---|---|
| `orders` | order_id, order_date, order_time |
| `order_details` | order_details_id, order_id, pizza_id, quantity |
| `pizzas` | pizza_id, pizza_type_id, size, price |
| `pizza_type` | pizza_type_id, name, category, ingredients |

**Relationships**
- `orders.order_id` = `order_details.order_id`
- `order_details.pizza_id` = `pizzas.pizza_id`
- `pizzas.pizza_type_id` = `pizza_type.pizza_type_id`

## Tools
PostgreSQL, pgAdmin

## SQL Concepts Used
Joins, GROUP BY, aggregate functions, subqueries, window functions (`SUM() OVER`, `RANK()`)

## Business Questions
1. Retrieve the total number of orders placed.
2. Calculate the total revenue generated from pizza sales.
3. Identify the highest-priced pizza.
4. Identify the most common pizza size ordered.
5. List the top 5 most ordered pizza types with their quantities.
6. Find the total quantity ordered in each pizza category.
7. Determine the distribution of orders by hour of the day.
8. Find the category-wise distribution of pizzas.
9. Calculate the average number of pizzas ordered per day.
10. Determine the top 3 pizza types based on revenue.
11. Calculate the percentage contribution of each pizza category to total revenue.
12. Analyse the cumulative revenue generated over time.
13. Determine the top 3 pizza types by revenue in each category.
## Key Insights
- **Revenue:** Total sales were 817,860.05.
- **Size:** Large is the most ordered size (18,956 pizzas, about 38%), while XL and XXL sell very little.
- **Peak hours:** Orders peak at 12–1 PM (2,520), followed by 1–2 PM (2,455), with another rise around 5 PM (2,336).
- **Daily demand:** About 138 pizzas are ordered per day on average.
- **Category:** Classic leads with 26.91% of revenue, followed by Supreme (25.46%), Chicken (23.96%) and Veggie (23.68%).
- **Best seller by revenue:** The Thai Chicken Pizza (43,434.25).

## Recommendations
- Schedule more staff for the lunch and early evening rush.
- Keep Large pizza ingredients well stocked.
- Review whether XL and XXL sizes are worth keeping.

> Note: the table creation statements use `DROP TABLE`, so don't run them again after importing the data.
