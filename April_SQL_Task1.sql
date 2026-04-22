
--Task-1
create database Retail;
use Retail;
--Task-2
create  table ProductsMaster (ProdID Integer,
ProdName varchar,
Price float );
--Task-3
create table CustomerMaster(
Customer_ID int,
Customer_name varchar,
City varchar,
DOB date );
--Task-4
create table SupplierMaster(
Supplier_ID int,
Supplier_name varchar,
region varchar, 
city varchar);
--task-5
create table Sales_fact(
Transaction_ID int,
Product_id int,
Customer_ID int,
Supplier_ID int,
quantity int,
discount float);
select * from Sales_fact;
select * from ProductsMaster;
select * from CustomerMaster;
select * from SupplierMaster;
