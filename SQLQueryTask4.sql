select * from completedloan;

SELECT
    purpose,
    YEAR(paydate) AS pay_year,
    MONTH(paydate) AS pay_month,
    SUM(amount) AS total_loan_amount
FROM completedloan
WHERE purpose IN ('home', 'car', 'business')
  AND YEAR(paydate) IN (2024, 2025)
  AND MONTH(paydate) BETWEEN 1 AND 6
GROUP BY
    purpose,
    YEAR(paydate),
    MONTH(paydate)
ORDER BY
    purpose,
    pay_year,
    pay_month;
--------------------------------
SELECT
    purpose,
    duration,
    YEAR(paydate) AS pay_year,
    DATEPART(QUARTER, paydate) AS pay_quarter,
    SUM(amount) AS total_loan_amount
FROM completedloan
WHERE purpose IN ('home', 'car')
  AND status = 'C'
  AND duration IN (12, 24, 36)
  AND paydate >= '2025-01-01'
  AND paydate <  '2026-07-01'  -- end of Q2 2026
GROUP BY
    purpose,
    duration,
    YEAR(paydate),
    DATEPART(QUARTER, paydate)
HAVING DATEPART(QUARTER, paydate) IN (1, 2)
ORDER BY
    purpose,
    duration,
    pay_year,
    pay_quarter;
--------------------------------
SELECT
    location,
    duration,
    YEAR(paydate) AS pay_year,
    AVG(amount) AS avg_loan_amount
FROM completedloan
WHERE location IN (1, 2, 3, 4)
  AND status = 'C'
  AND duration IN (36, 48)
  AND paydate >= '2023-07-01'  -- start of Q3 2023
  AND paydate <  '2025-01-01'  -- end of Q4 2024
GROUP BY
    location,
    duration,
    YEAR(paydate)
HAVING DATEPART(QUARTER, paydate) IN (3, 4)
ORDER BY
    location,
    duration,
    pay_year;

--------------------------------------
SELECT
    purpose,
    duration,
    DATEPART(QUARTER, paydate) AS pay_quarter,
    SUM(amount) AS total_payments
FROM completedloan
WHERE purpose IN ('debt_consolidation', 'home')
  AND status = 'C'
  AND duration IN (24, 36)
  AND YEAR(paydate) = 2025
  AND DATEPART(QUARTER, paydate) IN (1, 2)
GROUP BY
    purpose,
    duration,
    DATEPART(QUARTER, paydate)
ORDER BY
    purpose,
    duration,
    pay_quarter;
-----------------------------------------------
SELECT
    location,
    duration,
    YEAR(paydate) AS pay_year,
    MAX(amount) AS max_loan_amount
FROM completedloan
WHERE location IN (5, 6, 7)
  AND status = 'C'
  AND duration IN (24, 48)
  AND YEAR(paydate) IN (2024, 2025)
  AND DATEPART(QUARTER, paydate) IN (2, 3)
GROUP BY
    location,
    duration,
    YEAR(paydate)
ORDER BY
    location,
    duration,
    pay_year;
-----------------------------------
SELECT
    purpose,
    duration,
    MONTH(paydate) AS pay_month,
    MIN(amount) AS min_loan_amount
FROM completedloan
WHERE purpose IN ('home', 'car')
  AND status = 'C'
  AND duration IN (12, 24)
  AND YEAR(paydate) = 2023
  AND MONTH(paydate) BETWEEN 3 AND 8  -- March to August
GROUP BY
    purpose,
    duration,
    MONTH(paydate)
ORDER BY
    purpose,
    duration,
    pay_month;
-------------------------------------
SELECT
    purpose,
    duration,
    YEAR(paydate) AS pay_year,
    SUM(amount) AS total_loan_amount,
    SUM(amount) AS total_payments
FROM completedloan
WHERE purpose IN ('business', 'education')
  AND status = 'C'
  AND duration IN (36, 60)
  AND YEAR(paydate) IN (2024, 2025)
  AND DATEPART(QUARTER, paydate) IN (1, 4)
GROUP BY
    purpose,
    duration,
    YEAR(paydate)
ORDER BY
    purpose,
    duration,
    pay_year;
----------------------------------------------
SELECT
    location,
    duration,
    DATEPART(QUARTER, paydate) AS pay_quarter,
    AVG(amount) AS avg_payments
FROM completedloan
WHERE location IN (2, 4, 6, 8)
  AND status = 'C'
  AND duration IN (24, 36, 48)
  AND YEAR(paydate) = 2025
  AND DATEPART(QUARTER, paydate) IN (2, 3)
GROUP BY
    location,
    duration,
    DATEPART(QUARTER, paydate)
ORDER BY
    location,
    duration,
    pay_quarter;
------------------------------------
SELECT
    purpose,
    duration,
    YEAR(paydate) AS pay_year,
    COUNT(*) AS total_loans,
    SUM(amount) AS total_loan_amount
FROM completedloan
WHERE purpose IN ('home', 'debt_consolidation', 'car')
  AND status = 'C'
  AND duration IN (12, 24, 36)
  AND YEAR(paydate) IN (2023, 2024)
  AND MONTH(paydate) BETWEEN 4 AND 9  -- April to September
GROUP BY
    purpose,
    duration,
    YEAR(paydate)
ORDER BY
    purpose,
    duration,
    pay_year;
------------------------------------------
SELECT
    location,
    duration,
    YEAR(paydate) AS pay_year,
    MONTH(paydate) AS pay_month,
    SUM(amount) AS total_payments
FROM completedloan
WHERE location IN (1, 3, 5)
  AND status = 'C'
  AND duration IN (24, 48)
  AND YEAR(paydate) = 2024
  AND MONTH(paydate) BETWEEN 10 AND 12  -- Oct to Dec
GROUP BY
    location,
    duration,
    YEAR(paydate),
    MONTH(paydate)
ORDER BY
    location,
    duration,
    pay_year,
    pay_month;
--------------------------------------------------
SELECT
    location,
    duration,
    YEAR(paydate) AS pay_year,
    MONTH(paydate) AS pay_month,
    SUM(amount) AS total_payments
FROM completedloan
WHERE location IN (1, 3, 5)
  AND status = 'C'
  AND duration IN (24, 48)
  AND YEAR(paydate) = 2024
  AND MONTH(paydate) BETWEEN 10 AND 12  -- October to December
GROUP BY
    location,
    duration,
    YEAR(paydate),
    MONTH(paydate)
ORDER BY
    location,
    duration,
    pay_year,
    pay_month;
--------------------------------------
SELECT
    purpose,
    duration,
    DATEPART(QUARTER, paydate) AS pay_quarter,
    AVG(amount) AS avg_loan_amount
FROM completedloan
WHERE purpose IN ('business', 'car')
  AND status = 'C'
  AND duration IN (36, 60)
  AND YEAR(paydate) IN (2022, 2023)
  AND DATEPART(QUARTER, paydate) IN (3, 4)
GROUP BY
    purpose,
    duration,
    DATEPART(QUARTER, paydate)
ORDER BY
    purpose,
    duration,
    pay_quarter;
------------------------------------------------------
SELECT
    location,
    duration,
    YEAR(paydate) AS pay_year,
    SUM(amount) AS total_loan_amount
FROM completedloan
WHERE location IN (7, 8, 9)
  AND status = 'C'
  AND duration IN (12, 24)
  AND YEAR(paydate) IN (2025, 2026)
  AND DATEPART(QUARTER, paydate) IN (1, 2)
GROUP BY
    location,
    duration,
    YEAR(paydate)
ORDER BY
    location,
    duration,
    pay_year;
----------------------------------------------------------
SELECT
    purpose,
    duration,
    MONTH(paydate) AS pay_month,
    COUNT(*) AS loan_count,
    AVG(amount) AS avg_payments
FROM completedloan
WHERE purpose IN ('home', 'education')
  AND status = 'C'
  AND duration IN (24, 36)
  AND YEAR(paydate) = 2024
  AND MONTH(paydate) BETWEEN 1 AND 3  -- January to March
GROUP BY
    purpose,
    duration,
    MONTH(paydate)
ORDER BY
    purpose,
    duration,
    pay_month;
-----------------------------------------------------
SELECT
    location,
    duration,
    DATEPART(QUARTER, paydate) AS pay_quarter,
    MAX(amount) AS max_loan_amount,
    MIN(amount) AS min_loan_amount
FROM completedloan
WHERE location IN (3, 6, 9)
  AND status = 'C'
  AND duration IN (36, 48, 60)
  AND YEAR(paydate) IN (2023, 2025)
  AND DATEPART(QUARTER, paydate) IN (2, 4)
GROUP BY
    location,
    duration,
    DATEPART(QUARTER, paydate)
ORDER BY
    location,
    duration,
    pay_quarter;
----------------------------------------------
SELECT
    purpose,
    duration,
    YEAR(paydate) AS pay_year,
    DATEPART(QUARTER, paydate) AS pay_quarter,
    SUM(amount) AS total_payments
FROM completedloan
WHERE purpose IN ('car', 'business', 'home')
  AND status = 'C'
  AND duration IN (12, 24, 36, 48)
  AND YEAR(paydate) IN (2024, 2025)
  AND DATEPART(QUARTER, paydate) IN (1, 2, 3)
GROUP BY
    purpose,
    duration,
    YEAR(paydate),
    DATEPART(QUARTER, paydate)
ORDER BY
    purpose,
    duration,
    pay_year,
    pay_quarter;