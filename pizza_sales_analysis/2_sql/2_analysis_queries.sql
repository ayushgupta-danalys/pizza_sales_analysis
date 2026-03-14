-- revenue by pizza name
select pizza_name,sum(Revenue) as total_revenue
from pizza_cleaned
group by pizza_name
order by total_revenue desc;


-- category wise revenue
select pizza_category,sum(Revenue) as total_revenue
from pizza_cleaned
group by pizza_category
order by total_revenue desc;


-- city wise order and revenue
select city,count(order_id) as total_orders,sum(Revenue) as total_revenue
from pizza_cleaned
group by city
order by total_revenue desc,total_orders desc;

-- peak hour analysis
select hour(order_time)as order_hour,count(*) as order_count
from pizza_cleaned
group by order_hour
order by order_count desc ;

-- highest selling pizza size
select size,sum(quantity) as total_quantity_sold
from pizza_cleaned
group by size
order by total_quantity_sold desc;

-- discount affect on sales
select
case when discount_pct=0 then 'no' else 'yes'
end as discount_applied,
count(order_id)as total_order,
sum(Revenue)as total_revenue
from pizza_cleaned
group by discount_applied
order by discount_applied desc;

-- monthly revenue trend
select
date_format(order_date, '%Y-%m') as month,
sum(revenue)as monthly_revenue
from pizza_cleaned
group by month
order by month;

-- AOV
select
date_format(order_date, '%Y-%m') as month,
sum(revenue)/count(order_id) as avg_order_value
from pizza_cleaned
group by month
order by month;

-- total discount loss
select
sum(unit_price*quantity*discount_pct/100) as total_discount_loss
from pizza_cleaned;