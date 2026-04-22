select top 2 * from ActiveCustomer;
select top 2 * from Bank_Churn;
select top 2 * from CreditCard;
select top 2 * from CustomerInfo;
select top 2 * from ExitCustomer;
select top 2 * from Gender;
select top 2 * from Geography;
--Req 1: Find active male customers and their total balance?
select B.CustomerId,A.ActiveCategory as ActiveCustomer,G.GenderCategory as Gender,sum(B.Balance) as TotalBalance
       from Bank_Churn as B join Gender as G on G.GenderID = 1
	   join ActiveCustomer as A on  A.ActiveID = 1 
	   group by B.CustomerId,G.GenderCategory,A.ActiveCategory;
/*Req 2: List customers from the Geography table who have exited the bank with total balance
         above the average balance of their region?*/
select B.CustomerId,G.GeographyLocation,E.ExitCategory,sum(B.Balance) as TotalBalance from Bank_Churn as B
        join ExitCustomer as E on E.ExitID = 1 join Geography as G on G.GeographyID = B.GeographyID
	   group by B.CustomerId,G.GeographyLocation,E.ExitCategory;
/*Req 3: Create a view of customers with credit card limits above 50,000 and 
        join with CustomerInfo to show their age and location?*/
select * from Customers;
/*Req 4: Print customers by estimated salary within each geography, and 
     assign a rank to every customer based on estimated salary within each geography?*/




      


