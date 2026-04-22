/*1. Print total loan amount, average total payment, and average interest rate by 
 issue month name, address state, and grade, 
 filter data for first 6 calendar months, where home ownership is Mortgage, and sort by month name.*/

 select * from LoansUK;
 select sum(loan_amount) as TotalLoanAmount
        ,avg(total_payment) as TotalPayment
		,avg(int_rate) as AvgInterestRate
		, datename(month , issue_date) as IssueMonthName
		,home_ownership as HomeOwnership
		,Address_State as AddressState
		,grade as Grade from LoansUK
		where home_ownership = 'Mortgage'
		and MONTH(issue_date) between 1 and 6
		group by  datename(month , issue_date),MONTH(issue_date) ,home_ownership, Address_State , grade
		order by MONTH(issue_date);

/*2. print total loan amount, average total payment, total int rate by Issue month name, 
     purpose, emp title, verification status, and 
	 filter data only for first 6 calendar months, and 
	 verification status is verified, and 
	 puurpose is car, medical, debi consolidation, and sort the data based on month name.*/
	
	 select sum(loan_amount) as TotalLoanAmount
	        ,avg(total_payment) as AvgTotalPayment
		    ,sum(int_rate) as TotalInterestRate
			,datename(month , issue_date) as IssueMonthName
			,purpose as Purpose
			,emp_title as EmpTitle
			,verification_status as VerificationStatus from LoansUK
			where MONTH(issue_date) between 1 and 6
			  and verification_status = 'Verified'
			  and purpose in ('car','medical',' Debt consolidation')
		group by  datename(month , issue_date),MONTH(issue_date),purpose,emp_title,verification_status
		order by MONTH(issue_date);

/*3. print  total loan amount and total payment by emp_title and verification_status,
for loans issued in 2021,
where annual income > 40,000, and order by total loan amount descending.*/

select emp_title as EmpTitle
       ,sum(loan_amount) as TotalLoanAmount
	   ,sum(total_payment) as TotalPayment
	   ,verification_status as VerificationStatus 
	   ,issue_date as IssueYear
	   ,annual_income as AnnualIncome from LoansUK
	   where Datepart(year, issue_date) = 2021
	         and annual_income > 40000
       group by emp_title,verification_status,annual_income,issue_date
	   order by sum(loan_amount) desc;

/*4. print average loan amount, average interest rate, and count of customers 
by address_state and issue year,
filter only verified applications, and include only states having more than 500 loans.*/

select Address_State as AddressState
       ,count(CustId) as NoOfCustomers
       ,avg(loan_amount) as AvgLoanAmount
	   ,avg(int_rate) as AvgInterestRate
	   ,Datepart(year,issue_date) as IssueYear from LoansUK
	   where verification_status = 'Verified'
	   group by Address_State , YEAR(issue_date)
	   having count(*) > 500
       order by Address_State;
	   
/*5. print total loan amount and loan count by address_state and grade, 
where address_state IN ('Greater London','Manchester','Liverpool'),
grade IN ('A','B','C'), and term IN ('36 months','60 months'),
ordered by total loan amount descending.*/

select Address_State as AddressState
       ,grade as Grade
       ,sum(loan_amount) as TotalLoanAmount
       ,count(*) as Loan_Count from LoansUK
 where Address_State in ('Greater London', 'Manchester', 'Liverpool')
    and grade IN ('A', 'B', 'C')
    and term IN ('36 months', '60 months')
group by Address_State,grade
order by sum(loan_amount) DESC;

/*6. Print average interest rate and average installment by emp_length and verification_status,
where emp_length IN ('< 1 year','1 year','2 years','3 years'), 
verification_status IN ('Verified','Not Verified'),
and loan_amount BETWEEN 2000 AND 15000, sorted by average interest rate. ?*/

select emp_length as EmpLength
       ,verification_status as VerificationStatus
	   ,loan_amount as LoanAmount
       ,avg(int_rate) as AvgInterestRate
       ,avg(installment) as AvgInstallment from LoansUK
where emp_length in ('< 1 year', '1 year', '2 years', '3 years')
    and verification_status IN ('Verified', 'Not Verified')
    and loan_amount BETWEEN 2000 AND 15000
group by  emp_length, verification_status,loan_amount
order by avg(int_rate) DESC ;

	-- select distinct(verification_status) from LoansUK;

/*7. Print total payment and maximum loan amount by issue year and home_ownership,
where home_ownership IN ('Mortgage','Rent'), application_type IN ('INDIVIDUAL','JOINT'),
and annual_income BETWEEN 30000 AND 80000,
ordered by issue year.*/

select home_ownership 
       ,datepart(year , issue_date) as Issue_year
       ,sum(total_payment) as Total_Payment
       ,max(loan_amount) as MaxLoanAmount from LoansUK
where  home_ownership IN ('Mortgage', 'Rent')
    and application_type IN ('INDIVIDUAL', 'JOINT')
    and annual_income between 30000 and 80000
group by   issue_date, home_ownership
order by  issue_date ;


/*8. print count of loans and total loan amount by purpose and verification_status,
where purpose IN ('car','credit card','medical'), verification_status IN ('Verified','Source Verified'), 
and dti BETWEEN 0.1 AND 0.4, ordered by loan count descending.*/

select  purpose
    ,verification_status
    ,count(*) as LoanCount
	,dti as DTI
    ,SUM(loan_amount) AS Total_LoanAmount from LoansUK
where purpose in ('car', 'credit card', 'medical')
    and verification_status IN ('Verified', 'Source Verified')
    and dti between 0.1 and 0.4
group by
    purpose,dti,
    verification_status
order by
    count(*)  DESC;

/*9. print average annual income and total loan amount by emp_title and address_state,
where emp_title IN ('Manager','Accountant','Teacher'), 
address_state IN ('London','Manchester','Birmingham'), 
and loan_amount > 5000, having average annual income > 45000. ?*/

select emp_title
       ,Address_State
       ,avg(annual_income) as AvgAnnualIncome
       ,sum(loan_amount) as Total_LoanAmount from LoansUK
where  emp_title in ('Manager', 'Accountant', 'Teacher')
    and Address_State in ('London', 'Manchester', 'Birmingham')
    and loan_amount > 5000
group by emp_title,Address_State
having avg(annual_income) > 45000;

/*10. print total loan amount and average installment by term and grade,
where term IN ('36 months','60 months'),
grade IN ('A','B','C','D'), and int_rate BETWEEN 0.08 AND 0.20, sorted by grade. ?*/

select term, grade,
    sum(loan_amount) as Total_LoanAmount,
    avg(installment) as AvgInstallment
	,int_rate as InterestRate from LoansUK
where
    term in ('36 months', '60 months')
    and grade in ('A', 'B', 'C', 'D')
    and int_rate between 0.08 and 0.20
group by  int_rate,term  , grade
order by    grade;

/*11. Display total payment and loan count by issue month name and address_state,
filter months January–June,where address_state IN ('Greater London','Manchester','Leeds'), 
and home_ownership IN ('Mortgage'),ordered by month name.*/

select Address_State as Address_State
       ,home_ownership as Home_Ownership
       ,sum(total_payment) as Total_Payment
       ,count(*) as LoanCount
	   ,Datename(month , issue_date) as IssueMonth from LoansUk
where month(issue_date) between 1 and 6
      and Address_State in ('Greater London','Manchester','Leeds')
	  and home_ownership in ('Mortgage')
group by Address_State,home_ownership,datename(month , issue_date),MONTH(issue_date)
order by month(issue_date)

/*12. print  average loan amount and average interest rate by verification_status and emp_length, 
where verification_status is 'Source Verified'
emp_length IN ('5 years','6 years','7 years','10+ years'),
and annual_income > 40000,sorted by average loan amount descending.*/

select emp_length as EmpLength
       ,verification_status as Verification_Status
	   ,annual_income as AnnualIncome
	   ,avg(loan_amount) as AvgLoanAmount
	   ,avg(int_rate) as AvgInterestRate from LoansUK
where verification_status = 'Source Verified'
      and emp_length IN ('5 years','6 years','7 years','10+ years')
     and annual_income > 40000
group by emp_length,verification_status,annual_income
--having annual_income > 40000
order by avg(loan_amount)  Desc;

/*13. Print total loan amount, min loan amount, and max loan amount bypurpose and issue year,
where purpose IN ('small business','house','car'),issue year IN (2020,2021),
and loan_amount BETWEEN 3000 AND 20000,ordered by issue year.*/

select purpose as Purpose
       ,loan_amount as LoanAmount
       ,sum(loan_amount) as Total_LoanAmount
	   ,min(loan_amount) as MinLoanAmount
	   ,max(loan_amount) as MaxLoanAmount
	   ,datename(year,issue_date) as IssueYear from LoansUK
where purpose IN ('small business','house','car')
      and datename(year,issue_date) IN (2020,2021)
	  and loan_amount BETWEEN 3000 AND 20000
group by purpose,loan_amount,issue_date
order by issue_date;

/*14. print average DTI and total loan amount by address_state and verification_status,
where address_state IN ('London','Manchester','Bristol'),
verification_status IN ('Verified','Not Verified'),and total_acc BETWEEN 5 AND 30,
having average DTI < 0.3.*/

select avg(dti) as AvgDti
       ,sum(loan_amount) as Total_LoanAmount
	  , Address_State as Address_State
	  ,total_acc as TotalAcct
       ,verification_status as VerificationStatus from LoansUK
where Address_State IN ('London', 'Manchester', 'Bristol')
    AND verification_status IN ('Verified', 'Not Verified')
    AND total_acc BETWEEN 5 AND 30
group by address_state, verification_status,total_acc
having avg(dti) < 0.3;

/*15. print count of loans, total payment, and average installment by grade and sub_grade,
where grade IN ('A','B','C'),sub_grade IN ('A1','A2','B1','B2','C1'),and term IN ('36 months'),
ordered by grade.*/

select  grade as Grade,
     sub_grade as SubGrade,
     COUNT(*) AS LoanCount,
     SUM(total_payment) AS TotalPayment ,
     AVG(installment) AS AvgInstallment from LoansUK
where grade IN ('A', 'B', 'C')
    AND sub_grade IN ('A1', 'A2', 'B1', 'B2', 'C1')
    AND term = '36 months'
group by grade, sub_grade
order by  grade;

/*16. Print total loan amount and average interest rate by issue month name and emp_title,
filter first 6 months, where emp_title IN ('Engineer','Manager','Analyst'),
and verification_status is 'Verified'ordered by month name.*/

select datename(month , issue_date) as IssueMonthName
       ,emp_title as EmpTitle
	   ,verification_status as VerificationStatus
       ,sum(loan_amount) as Total_LoanAmount
       ,avg(int_rate) as AvgInterestRate from LoansUK
where emp_title IN ('Engineer', 'Manager', 'Analyst')
      and verification_status = 'Verified'
      and month(issue_date) between 1 and 6
group by  datename(month , issue_date),MONTH(issue_date) ,emp_title,verification_status
order by MONTH(issue_date);










