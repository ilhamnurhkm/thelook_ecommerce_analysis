--No 1
select
name, category, department, brand, retail_price
from `bigquery-public-data.thelook_ecommerce.products`

limit 20
;

--No 2
select
name, category, brand, retail_price
from `bigquery-public-data.thelook_ecommerce.products`

where retail_price >100
order by retail_price desc
;

--No3
select
category,
count(*) as Total_Product
from `bigquery-public-data.thelook_ecommerce.products`
group by category
order by Total_Product desc
;

--No4
select
  o.order_id, 
  o.status,
  o.created_at,
  u.first_name,
  u.last_name,
from `bigquery-public-data.thelook_ecommerce.orders` o
inner join `bigquery-public-data.thelook_ecommerce.users` u

on o.user_id = u.id

;

--No5


select
   p.category,
  sum(o.sale_price) as Total_Penjualan


from `bigquery-public-data.thelook_ecommerce.order_items` o
  inner join `bigquery-public-data.thelook_ecommerce.products` p
on o.product_id = p.id
where o.status in ('Complete','Shipped')
group by p.category
order by Total_Penjualan desc
;