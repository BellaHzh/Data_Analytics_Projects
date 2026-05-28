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