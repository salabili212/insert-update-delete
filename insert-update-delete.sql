USE northwind;



/*1. Add a new supplier. */
insert into suppliers(CompanyName,ContactName,ContactTitle,Address,City,Region,PostalCode,Country,Phone,Fax,HomePage)
values('Brooklyn Spice Co.','	Maya Rivera','Owner','42 Willow Lane','Brooklyn','NY',11201,'USA',718-555-0136,718-555-0136,NULL);


/*2. Add a new product provided by that supplier*/
insert into products(ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice, UnitsInStock, UnitsOnOrder, ReorderLevel, Discontinued)
values('Smoked Salmon',30,8,'12 jars per box',8.50,40,0,10,false);


/*3. List all products and their suppliers.*/
select ProductName,suppliers.CompanyName
from products
inner JOIN suppliers
ON products.SupplierID = suppliers.SupplierID;


/*4. Raise the price of your new product by 15%. */
update products
set UnitPrice = (12 * .15 + 12)
where ProductName = 'Smoked Salmon';

select * from products;

/*5. List the products and prices of all products from that supplier.*/
select productName,UnitPrice
from products
inner JOIN suppliers
ON 30 = suppliers.SupplierID;


/*6. Delete the new product.*/
delete from products
where ProductName = 'Smoked Salmon';

/*7. Delete the new supplier. */
delete from suppliers
where CompanyName = 'Brooklyn Spice Co.';


/*8. List all products. */
select * from products;

/*9. List all suppliers. */
select * from suppliers;


