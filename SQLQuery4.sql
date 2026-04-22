create table CustDim(CustomerID Int, 
CustomerName Varchar(100),
DOB date, 
Phone Integer);
select * from CustDim;
create table PolicyDim(Policy_ID Integer, 
Policy_Type VarChar, 
Policy_Name Varchar);
create table PolicySales(TransID Integer,
Policy_ID Integer,
Customer_ID Integer,
Term nvarchar ,
PremiumPaidDate date,
Price Integer);

select * from CustDim;

insert into CustDim(CustomerID,CustomerName ,DOB , Phone ) values
(201,'James Anderson',	'1985-04-12',	1234),
(202,'Emily Johnson','1990-09-23',	5678),
(203,'Michael Brown',	'1978-01-15',	4321),
(204,'Olivia Williams',	'1995-07-30',	8765),
(205,'Daniel Taylor',	'1982-11-08',	3456),
(206,'Sophia Martinez',	'1993-03-19',	7890),
(207,'Matthew Davis',	'1988-12-05',	2468),
(208,'Isabella Wilson',	'1997-06-17',	1357),
(209,'Christopher Moore',	'1975-10-21',	9087),
(210,'Charlotte Thompson',	'1992-02-14',	6543);
