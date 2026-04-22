select distinct(purpose) from LoansUK
select distinct(issue_date) from LoansUK
select loan_amount,issue_date
		 , DATEPART(quarter , issue_date) as Quarter , datename(month , issue_date) as MonthName from LoansUK
		where DATEPART(quarter , issue_date) in (1,2)
		group by loan_amount , issue_date
--------------------------------------------------------------------
TASK:4
=============================================================================================

--1. print total installment, total payment, loan amount by issue year, quarter, month name?

 select sum(installment) as TotalInstallment
        ,sum(total_payment) as TotalPayment
		,loan_amount as LoanAmount
		 , year(issue_date) as IssueYear 
		 , DATEPART(quarter , issue_date) as Quarter 
		 , datename(month , issue_date) as MonthName from LoansUK
		group by loan_amount , issue_date

/*2:print total installment, total payment, loan amount by issue year, home ownership, purpose 
   and print / filter the data for Rent Home Owner ship and Debt consolidation and wedding purpose?*/

select sum(installment) as TotalInstallment
       ,sum(total_payment) as TotalPayment
	   ,loan_amount
	   ,purpose
	   ,home_ownership
	   , year(issue_date) as IssueYear from LoansUK
	   where home_ownership in ('Rent')  and purpose in ('Debt consolidation' , 'wedding') 
	   group by loan_amount,purpose,home_ownership,issue_date,home_ownership,purpose

/*  3. print total installment, Avg payment, max loan amount by emp_length, emp title, home ownership,
and filter the data only for whose emp length is more than 5 years, home ownership is Mortgage*/

select sum(installment) as TotalInstallment
       ,avg(total_payment) as AvgPayment
	   ,max(loan_amount) as MaxLoanAmount
	   ,emp_length as EmpLength
	   , emp_title as EmpTitle
	   , home_ownership as HomeOwnership from LoansUK
	   where emp_length > '5 years' and home_ownership in ('Mortgage')
	   group by emp_length,emp_title,home_ownership,emp_length

/*4. print avg loan amount, total payment by term, Verification status, purpose 
and print only first 2 quarter data from every loan issue year?*/

select avg(loan_amount) as AvgLoanAmount
       ,sum(total_payment) as TotalPayment
	   ,term as Term
	   ,verification_status as VerificationStatus
	   ,purpose as Purpose
	   ,year(issue_date) as IssueYear 
	   ,DATEPART(quarter , issue_date) as Quarter from LoansUK
	   where DATEPART(quarter , issue_date) in (1,2) 
	   group by term,verification_status,purpose,issue_date
             
/*5. Max loan amount, min interest rate, avg total payment by issue month name,
and weekday name, and print only weekend days data?*/

select max(loan_amount) as MaxLoanAmount
       ,min(int_rate) as MinInterest
	   ,avg(total_payment) as AvgTotalPayment
	   ,datename(month , issue_date) as MonthName
	   ,datename(weekday , issue_date) as Dayname from LoansUK
	   where datename(weekday , issue_date) in ('Saturday' , 'Sunday')
	   group by issue_date
	   