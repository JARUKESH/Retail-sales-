create database jaru;
use jaru;
select * from brands;
alter table brands change ï»¿Brand_Id Brand_Id int;
alter table categories change ï»¿Category_Id Category_Id int;
alter table customers change ï»¿Customer_Id Customer_Id int;
alter table order_items change ï»¿Order_Id Order_Id int;
alter table products change ï»¿Product_Id Product_Id  int;
alter table staffs change ï»¿Staff_Id Staff_Id int ;
alter table stocks change ï»¿Store_Id Store_Id int;
alter table stores change ï»¿Store_Id Store_Id  int ;
alter table orders change ï»¿Order_Id Order_Id int ;


# 3.Inner Join for Order Details
#Join orders, order_items, and products to display detailed line items.

select  o.Customer_Id,o.Order_Id,o.Order_Date,oi.Item_Id,p.Product_Name,oi.Quantity,oi.List_price,oi.Total_Price as linetotal
from orders as o
join Order_items as oi 
on o.Order_Id=oi.Order_Id
join Products as p 
on oi.Product_Id=p.Product_Id
ORDER BY o.Order_Id, oi.Item_Id;

# 4.Total Sales by Store
#Write a query to group sales (total_price) by each store_id.
SELECT o.store_id,sum(oi.Total_Price) as totalsales
FROM orders as o
JOIN order_items as oi 
ON o.order_id = oi.order_id
GROUP BY o.store_id;



#5.alter
#Use ORDER BY and LIMIT to get the top 5 most sold products by quantity.
SELECT p.product_id, p.product_name,sum(oi.quantity) AS totalquantitysold
FROM order_items oi
JOIN products p 
ON oi.product_id = p.product_id
GROUP BY p.product_name,p.product_id
ORDER BY totalquantitysold DESC
LIMIT 5;



#7.alter

SELECT c.customer_id,c.first_name,c.last_name,oi.Total_Price AS totalprice,
CASE
WHEN  oi.Total_Price < 1000 THEN "Low"
WHEN   oi.Total_Price BETWEEN 1000 AND 5000 THEN "Medium"
ELSE "High"
END AS spending_bracket
FROM customers as c
JOIN orders as o 
ON c.customer_id = o.customer_id
JOIN order_items as oi 
ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name,Total_Price
ORDER BY totalprice DESC;

#8.alter

SELECT s.Staff_Id,s.First_Name,s.Last_Name,Total_Price AS total_revenue
FROM orders as  o
JOIN staffs as  s 
ON o.Staff_Id = s.Staff_Id
JOIN order_items  as oi 
ON o.Order_Id = oi.Order_Id
GROUP BY s.Staff_Id, s.First_Name, s.Last_Name,Total_Price
ORDER BY total_revenue DESC;

#9.
#Write a query to list products where stock quantity < 10 in any store.
SELECT p.product_id,p.product_name,str.store_id,str.store_name,stk.quantity
FROM stocks stk
JOIN products p 
ON stk.product_id = p.product_id
JOIN stores str
ON str.store_id = stk.store_id
WHERE stk.quantity < 10
ORDER BY stk.quantity ASC;
select * from order_items;