
select * from olist_customers_dataset ocd ;
select * from olist_orders_dataset ood ;
-- Khách hàng với đơn hàng 
SELECT
    c.customer_id,
    o.order_id
FROM olist_customers_dataset c
INNER JOIN olist_orders_dataset o
ON c.customer_id = o.customer_id;

--Đơn hàng với vật phẩm đơn hàng

select 
	ood.order_id,
	ooid.order_item_id
from olist_orders_dataset ood 
inner join olist_order_items_dataset ooid 
on ood.order_id = ooid.order_id; 

--bill với đơn hàng
select 
	ood.order_id,
	oopd.order_id
from olist_orders_dataset ood 
inner join olist_order_payments_dataset oopd 
on ood.order_id = oopd.order_id ;
--Sản phẩm với vật phẩm trong đơn hàng
select 
	ooid.product_id ,
	opd.product_id
from olist_order_items_dataset ooid 
inner join olist_products_dataset opd 
on ooid.product_id  = opd.product_id ;