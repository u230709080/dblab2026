use company
#1) Shows the customer locations.
create view view_customer_locations as
select CustomerName, Country from Customers;
select * from view_customer_locations;



#2) Total quantity ordered for each product.
CREATE OR REPLACE VIEW view_product_sales AS
SELECT p.ProductName, SUM(od.Quantity) AS TotalQuantity
FROM orderdetails od
JOIN products p ON od.ProductID = p.ProductID
GROUP BY p.ProductName;

SELECT * FROM view_product_sales
WHERE TotalQuantity < 159; 




#3) Countries With the Most Customers.
CREATE OR REPLACE VIEW view_country_customers AS
SELECT Country, COUNT(*) AS TotalCustomers
FROM customers
GROUP BY Country;-
SELECT * FROM view_country_customers
ORDER BY TotalCustomers DESC;


#4) Orders with Shipper Information.
create view view_order_shipper as
select
	O.OrderID,
    O.OrderDate,
    C.CustomerName,
	S.ShipperName
From Orders O
join Customers C on O.CustomerId = C.CustomerID
join Shippers S on O.ShipperId = S.ShipperId;

SELECT * FROM view_order_shipper;
from view_order_shipper
group by ShipperName
order by OrderCount DESC;