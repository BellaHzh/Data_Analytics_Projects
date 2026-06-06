# this line is used for testing the push and pulls only
select * from Pizza_Proj.Pizza_sales
limit 10;
# change string to date for date column
update Pizza_Proj.Pizza_sales
set order_date=str_to_date(order_date,'%m/%d/%Y')
alter table Pizza_Proj.Pizza_sales
modify column order_date date
# 1.1. total revenue
select sum(total_price)
from Pizza_Proj.Pizza_sales
# 1.2. average order value
select sum(total_price)/count(distinct order_id)
from Pizza_Proj.Pizza_sales
# 1.3. total pizzas sold
select sum(quantity)
from Pizza_Proj.Pizza_sales
# 1.4. total orders
select count(distinct order_id)
from Pizza_Proj.Pizza_sales
# 1.5. average pizzas per oder
select round(sum(quantity)/count(distinct order_id),2) as avg_pizza_per_oder
from Pizza_Proj.Pizza_sales
# 2.1 hourly trend
create view hourly_trend as
    select hour(order_time) as hr,
           sum(quantity)as hourly_sales
    from Pizza_Proj.Pizza_sales
    group by hr
    order by hr
# 2.2 weekly order trend
create view weekly_trend as
    select week(Pizza_sales.order_date, 1) as week,
           year(order_date) as year,
           count(distinct Pizza_sales.order_id) as weekly_sales
    from Pizza_sales
    group by week,year
    order by week
# 2.3 % sales by pizza category
create or replace view pizza_category as
    select Pizza_sales.pizza_category as category,
           sum(Pizza_sales.total_price) as revenue,
           round(sum(Pizza_sales.total_price)/(select sum(Pizza_sales.total_price) from Pizza_sales),4) as PCT
    from Pizza_sales
    group by category
# 3.1. % sales by pizza size
create or replace view pizza_size as
    select Pizza_sales.pizza_size as size,
           sum(Pizza_sales.total_price) as total_sales,
           round(sum(Pizza_sales.total_price)/(select sum(Pizza_sales.total_price) from Pizza_sales),4) as PCT
    from Pizza_sales
    group by size
    order by size
# 3.2. pizza sold by category
create view sales_by_cat as
    select Pizza_sales.pizza_category as category,
           sum(Pizza_sales.quantity) as pizzas_sold
    from Pizza_sales
    group by category
# 3.3.1. top 5 best sellers by revenue
create view best_sellers_by_rev as
    select Pizza_sales.pizza_name as pizza_type,
           sum(Pizza_sales.total_price) as revenue
    from Pizza_sales
    group by pizza_type
    order by revenue desc
    limit 5
# 3.3.2. top 5 best sellers by quantity
create view best_sellers_by_quantity as
    select Pizza_sales.pizza_name as pizza_type,
           sum(quantity) as quantity
    from Pizza_sales
    group by pizza_type
    order by quantity desc
    limit 5
# 3.3.3. top 5 sellers by orders
create view best_sellers_by_orders as
    select Pizza_sales.pizza_name as pizza_type,
           count(distinct order_id) as orders
    from Pizza_sales
    group by pizza_type
    order by orders desc
    limit 5
# 3.4.1 bottom 5 sellers by revenue
create view worst_sellers_by_rev as
     select Pizza_sales.pizza_name as pizza_type,
            sum(Pizza_sales.total_price) as revenue
     from Pizza_sales
     group by pizza_type
     order by revenue
     limit 5
# 3.4.2. worst 5 sellers by quantity
create view worst_sellers_by_quantity as
    select Pizza_sales.pizza_name as pizza_type,
           sum(quantity) as quantity
    from Pizza_sales
    group by pizza_type
    order by quantity
    limit 5
# 3.4.3. worst 5 sellers by orders
create view worst_sellers_by_orders as
    select Pizza_sales.pizza_name as pizza_type,
           count(distinct order_id) as orders
    from Pizza_sales
    group by pizza_type
    order by orders
    limit 5