-- 1. What is the product name(s) of the most expensive products? HINT: Find the
-- max price in a subquery and then use that value to find products whose price
-- equals that value 
SELECT
productname, UnitPrice
From 
products
Where UnitPrice = 
(Select
max(UnitPrice)
from 
products);

-- 2. What is the order id, shipping name and shipping address of all orders shipped via "Federal Shipping"? HINT: Find the shipper id of "Federal Shipping"
--  in a subquery and then use that value to find the orders that used that shipper.
SELECT
orderid, shipname, shipaddress
FROM
orders
where
shipvia = (
select shipperid
from 
shippers
where companyname = 'Federal Shipping');

/*3. What are the order ids of the orders that ordered "Sasquatch Ale"? HINT: Find the product id of "Sasquatch Ale" in a subquery and then use that value to find the matching orders from the order details table. Because the order details table has a space in its name,
 you will need to surround it with back ticks in the FROM clause. */
 SELECT 
 orderid 
 FROM
      `order details`
 where 
 productid = (
 select
 productid
 from 
 products
 where 
 productname = "Sasquatch Ale"
 );
 
 -- as a join 
 SELECT 
 orderid 
 FROM
 `order details` od
 join products p in (od.productid = od.productid)

 where
 productname = "Sasquatch Ale"
 
 
 /*4. What is the name of the employee that sold order 10266?
 */
 Select
employeeid,
 firstname,
 lastname
from
 employees
 where
  employeeid = (
 select
 employeeid
 from
 orders
 where 
 orderid = 10266
 );
 /* 5. what is the name of the customer that bought order 10266?
 */
 Select
 customerid,
 companyname
 from
 customers
 where  customerid = (
 select
 customerid
 from 
 orders
 where
 orderid = 10266
 );
 
 -- as a join ????
 Select
 c.customerid,
 c.contactname
 from
 northwind.customers c 
 join
 orders o on o.customerid = c.customerid
 where
 orderid = 10266;
 
 
 
 
 








