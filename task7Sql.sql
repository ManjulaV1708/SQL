select top 2 *  from ActiveCustomer;
select top 2 * from Bank_Churn;
select top 2 * from CreditCard;
select top 2 * from CustomerInfo;
select top 2 * from ExitCustomer;
select top 2 * from Gender;
select top 3 * from Geography;

--Req 1: Find active male customers and their total balance?
select B.CustomerId as Customers,
       G.GenderCategory,AC.ActiveCategory,
       sum(B.Balance) as TotalBalance from Bank_Churn as B
	   join  Gender as G on  G.GenderId = 1 
	   join ActiveCustomer as AC on
	   AC.ActiveID = 1 
	 group by B.Balance,B.CustomerId,AC.ActiveCategory,G.GenderId, G.GenderCategory
	 Order by B.Balance Desc;

	/*Req 2: List customers from the Geography table who have exited the bank with
	total balance above the average balance of their region?*/
	select B.CustomerID ,
	avg(B.balance) as AvgBalance, 
	E.ExitCategory,G.GeographyLocation,
	SUM(B.balance) as TotalBalance 
	from Bank_Churn as B
	join ExitCustomer as E on  E.ExitID = 1
	join Geography as G on G.GeographyID = B.GeographyID
	group by B.CustomerID,E.ExitCategory,G.GeographyLocation,B.Balance
	having SUM(B.balance) >= avg(B.balance);
/*Req 3: Create a view of customers with credit card limits 
	above 50,000 and join with CustomerInfo to show their age and location?*/
	CREATE VIEW Customers as
	   select B.CustomerID,B.Age,CI.Surname,G.GeographyLocation,B.HasCrCard,B.Balance
	from Bank_Churn as B join CustomerInfo as CI on CI.CustomerId = B.CustomerId
	join Geography as G on G.GeographyID=B.GeographyID
	where B.Balance > 50000 and
	B.HasCrCard = 1
	group by B.CustomerID,B.Age,CI.Surname,G.GeographyLocation,B.HasCrCard,B.Balance;

	select * from Customers;
/*	Req 4: Print customers by estimated salary within each geography, and 
assign a rank to every customer based on estimated salary within each geography?*/







