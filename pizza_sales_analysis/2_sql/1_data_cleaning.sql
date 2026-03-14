create database store;
use store;
create table raw_pizza(
order_id varchar(20),
order_date varchar(15),
order_time varchar(10),
outlet_id varchar(15),
city varchar(20),
pizza_name	varchar(40),
pizza_category varchar(10),
size varchar(5),
quantity varchar(10),
unit_price varchar(10),
discount_pct   varchar(5),
delivery_type  varchar(15),
payment_method  varchar(10),
customer_rating varchar(5),
preparation_time_min varchar(5),
delivery_time_min varchar(5)
);

select*from raw_pizza
where delivery_type='Delivery' and delivery_time_min='' ;

select order_id from raw_pizza
group by order_id
having count(*)>1;

select*from raw_pizza
where order_date not between '01-01-2024' and '31-12-2024'  ;

select*from raw_pizza
where order_time not between '10:30' and '23:30';

select*from raw_pizza
where quantity<0 or quantity>10;

select*from raw_pizza
where preparation_time_min  between 8 and 40;

-- fill null delivery time by avg delivery time by city
update raw_pizza p
 join(
 select city,avg(delivery_time_min) as avg_d
from raw_pizza
where delivery_type='Delivery' and delivery_time_min is not null
group by city)a
on p.city=a.city
set p.delivery_time_min=a.avg_d
where p.delivery_type='Delivery'
and p.delivery_time_min='';


create table pizza_clean
select 
order_id,
order_date,
case  when order_date between '01-01-2024' and '31-12-2024' then 0 else null end as date_flag,
order_time,
case when order_time between '10:00' and '23:30' then 0 else null end as time_flag,
outlet_id,
concat(
upper(left(trim(city),1)),
lower(substring(trim(city),2))
 ) as city,
 concat(
upper(left(trim(pizza_name),1)),
lower(substring(trim(pizza_name),2))
 ) as pizza_name,
 pizza_category,
 case when size not in ('S','M','L','XL') then null else size end as size,
 case when quantity >0 and quantity<10 then quantity else null end as quantity,
 unit_price,
 case when pizza_category='Classic' and unit_price between 120 and 300 then 0 
 when  pizza_category='Veg' and unit_price between 180 and 400 then 0
 when pizza_category='Non-Veg' and unit_price between 250 and 600 then 0
 when pizza_category='Premium' and unit_price between 350 and 800 then 0
 else 1 end as invalid_price,
 case when discount_pct>0.60 then 0.60 else discount_pct end as discount_pct,
 delivery_type,
 payment_method,
 case when customer_rating='' then null
 when customer_rating>5 then null else customer_rating end as customer_rating,
 preparation_time_min,
 case when preparation_time_min <5 then 1 
 when preparation_time_min>60 then 1
 else 0 end as preparation_time_min_flag,
 case when delivery_time_min is not null  and delivery_type='Delivery' then delivery_time_min
 else null end as delivery_time_min
 from raw_pizza;
 
 select*from pizza_clean;
 
 alter table pizza_clean
 add column order_date_new date;
 
 update pizza_clean
 set order_date_new=str_to_date(order_date, '%d-%m-%Y');
 
 alter table pizza_clean
 drop column order_date;
 
 alter table pizza_clean
 change column order_date_new order_date date;
 
 
 create table pizza_cleaned
 select
 order_id,
 order_date,
 order_time,
 outlet_id,
 city,
 pizza_name,
 pizza_category,
 size,
 quantity,
 unit_price,
 discount_pct,
 delivery_type,
 payment_method,
 customer_rating,
 preparation_time_min,
 delivery_time_min
 from pizza_clean
 where
 date_flag=0 and
 time_flag=0 and
 invalid_price=0 and
 preparation_time_min_flag=0 ;
 
 select*from pizza_cleaned;
 
 
alter table pizza_cleaned
add column Revenue decimal(10,2);

update pizza_cleaned
set Revenue= quantity*unit_price*(1-discount_pct);

alter table pizza_cleaned
add column order_value decimal(10,2);

update pizza_cleaned
set order_value= quantity*unit_price;

alter table pizza_cleaned
add column discount_amt decimal(10,2);

update pizza_cleaned
set discount_amt= quantity*unit_price*discount_pct;

update pizza_cleaned
set delivery_time_min=round(delivery_time_min);

 alter table pizza_cleaned
 modify order_time time,
 modify quantity int,
 modify unit_price decimal(10,2),
 modify discount_pct decimal(10,2),
 modify customer_rating decimal(10,1),
 modify preparation_time_min int,
 modify delivery_time_min int;
 
select *from pizza_cleaned; 