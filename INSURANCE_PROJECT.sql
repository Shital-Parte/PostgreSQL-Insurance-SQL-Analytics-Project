DROP TABLE IF EXISTS INSURANCE;

CREATE TABLE IF NOT EXISTS INSURANCE (
PolicyID VARCHAR(50),
CustomerID VARCHAR(20),
CustomerName VARCHAR(50),
DOB DATE,
Gender VARCHAR(15),
Mobile VARCHAR(15),
Email VARCHAR(100),
PAN VARCHAR(20),
Occupation VARCHAR(50),
AnnualIncome INT,
City VARCHAR(100),
State VARCHAR(100),
PINCode VARCHAR(20),
Product VARCHAR(50),
PolicyDate DATE,
PremiumAmount INT,
PaymentMode VARCHAR(100),
Branch VARCHAR(20),
Agent VARCHAR(50),
PolicyStatus VARCHAR(50)
);

COPY INSURANCE(PolicyID,CustomerID,CustomerName,DOB,Gender,Mobile,Email,PAN,Occupation,AnnualIncome,City,State,PINCode,Product,PolicyDate,PremiumAmount,PaymentMode,Branch,Agent,PolicyStatus)
FROM 'D:\Data Analytics\My Projets\SQL\Insurance_project\ShieldSecure_Insurance_Data_50000.csv'
DELIMITER ','
CSV HEADER;

SELECT * FROM INSURANCE;

--1. Display only the following columns(CustomerName, Product, PremiumAmount):

SELECT CUSTOMERNAME, PRODUCT, PREMIUMAMOUNT 
FROM INSURANCE;

--2. Find all customers who purchased Motor Insurance.
SELECT POLICYID, CUSTOMERNAME, PRODUCT
FROM INSURANCE
WHERE PRODUCT = 'Motor';

--3. Display all Active policies.
SELECT * FROM INSURANCE
WHERE POLICYSTATUS = 'Active';

--4. Find customers from Maharashtra.
SELECT * FROM INSURANCE
WHERE STATE = 'Maharashtra';

--5. Display policies where the Premium Amount is greater than ₹25,000.
SELECT * FROM INSURANCE
WHERE PREMIUMAMOUNT > 25000;

--6. Find all customers who paid using UPI.
SELECT * FROM INSURANCE
WHERE PAYMENTMODE = 'UPI';

--7. Display policies issued during 2024.
SELECT * FROM INSURANCE
WHERE POLICYDATE BETWEEN '2024-01-01' AND '2024-12-31';

--8. Find all female customers.
SELECT * FROM INSURANCE
WHERE GENDER = 'Female';

--9. Display customers whose Annual Income is greater than ₹10,00,000.
SELECT * FROM INSURANCE
WHERE ANNUALINCOME >1000000;

--10. Find the total premium collected.
SELECT SUM(PREMIUMAMOUNT) AS TOTAL_PREMIUM
FROM INSURANCE;

--11. Find the average premium amount.
SELECT AVG(PREMIUMAMOUNT) AS AVG_PREMIUM
FROM INSURANCE;

--12. Find the highest premium amount.
SELECT MAX(PREMIUMAMOUNT) AS HIGHEST_PREMIUM
FROM INSURANCE;

--13. Find the lowest premium amount.
SELECT MIN(PREMIUMAMOUNT) AS LOWEST_PREMIUM
FROM INSURANCE;

--14. Count the total number of policies.
SELECT COUNT(POLICYID) TOTAL_NO_OF_POLICIES
FROM INSURANCE;

--15. Count the number of Active Policies.
SELECT COUNT(*) AS ACTIVE_COUNT
FROM INSURANCE
WHERE POLICYSTATUS = 'Active';

--16. Count the number of customers in each State.
SELECT STATE, COUNT(DISTINCT CUSTOMERID) AS NO_OF_CUSTOMER
FROM INSURANCE
GROUP BY STATE;

--17. Find the total premium collected for each Product.
SELECT PRODUCT, SUM(PREMIUMAMOUNT) AS pRODUCT_WISE_PREMIUM
FROM INSURANCE
GROUP BY PRODUCT;


--18.Find the average premium collected by Payment Mode.
SELECT PAYMENTMODE, AVG(PREMIUMAMOUNT) AS AVG_PREMIUM
FROM INSURANCE
GROUP BY PAYMENTMODE;

--19. Find the highest premium collected in each State.
SELECT I.STATE, I.CUSTOMERID, I.CUSTOMERNAME, I.PREMIUMAMOUNT
FROM INSURANCE I
WHERE I.PREMIUMAMOUNT = (SELECT MAX(PREMIUMAMOUNT) FROM INSURANCE WHERE STATE = I.STATE)
ORDER BY I.STATE;

--20. Display States where the total premium collected is greater than ₹50 lakh.
SELECT STATE, SUM(PREMIUMAMOUNT) AS TOTAL_PREMIUM FROM INSURANCE
GROUP BY STATE
HAVING SUM(PREMIUMAMOUNT)> 5000000;

--21. Find Products having more than 5,000 policies.
SELECT PRODUCT, COUNT(*) AS PRODUCT_COUNT
FROM INSURANCE
GROUP BY PRODUCT
HAVING COUNT(*) >5000;

--22. Find Payment Modes that have more than 1,000 transactions.
SELECT PAYMENTMODE, COUNT(*) AS PAYMENTMODE_COUNT
FROM INSURANCE
GROUP BY PAYMENTMODE
HAVING COUNT(*) > 1000;

--23. Find Cities where the average premium is greater than ₹30,000.
SELECT CITY, ROUND(AVG(PREMIUMAMOUNT),2) AS AVG_PREMIUM_BY_CITY
FROM INSURANCE
GROUP BY CITY
HAVING AVG(PREMIUMAMOUNT) >30000;

--24. Find Occupations where the average annual income is greater than ₹12 lakh.
SELECT OCCUPATION, ROUND(AVG(ANNUALINCOME),2) AS AVG_ANNUALINCOME_BY_OCCUPATION
FROM INSURANCE
GROUP BY OCCUPATION
HAVING AVG(ANNUALINCOME) > 1200000;

--25. Classify Premium Amount into - Low (< ₹10,000), Medium (₹10,000–₹40,000) AND High (> ₹40,000):
SELECT PREMIUMAMOUNT,
CASE
WHEN PREMIUMAMOUNT > 40000 THEN 'HIGH PREMIUM'
WHEN PREMIUMAMOUNT BETWEEN 10000 AND 40000 THEN 'MEDIUM PREMIUM'
ELSE 'LOW PREMIUM'
END AS REMARK
FROM INSURANCE;

--26. Display Customer Category - Platinum → Annual Income > ₹20 lakh, Gold → ₹10–20 lakh AND Silver → Below ₹10 lakh
SELECT CUSTOMERNAME, ANNUALINCOME,
CASE
WHEN ANNUALINCOME > 2000000 THEN 'PLATINUM'
WHEN ANNUALINCOME BETWEEN 1000000 AND 2000000 THEN 'GOLD'
ELSE 'SILVER'
END AS CUSTOMER_CATEGORY
FROM INSURANCE;

--27. Find the Top 10 customers with the highest Premium Amount.
SELECT *,
RANK () OVER (ORDER BY PREMIUMAMOUNT DESC) AS RANK
FROM INSURANCE
LIMIT 10;

--28. Display the Top 3 premium-paying customers in each State using ROW_NUMBER().
SELECT * FROM
(SELECT*,
ROW_NUMBER () OVER (PARTITION BY STATE ORDER BY PREMIUMAMOUNT DESC) AS ROW_NUM
FROM INSURANCE) T
WHERE ROW_NUM BETWEEN 1 AND 3;

--29. Find the second highest Premium Amount using DENSE_RANK().
SELECT PREMIUMAMOUNT FROM
(SELECT PREMIUMAMOUNT,
DENSE_RANK() OVER(ORDER BY PREMIUMAMOUNT DESC) AS RNK
FROM INSURANCE) AS T
WHERE RNK = 2 LIMIT 1;

--30. Find duplicate PAN numbers.
SELECT PAN, COUNT(*) AS DUPLICATE_COUNT
FROM INSURANCE
GROUP BY PAN
HAVING COUNT(*) >1


SELECT * FROM INSURANCE;


