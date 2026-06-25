CREATE DATABASE IF NOT EXISTS BankDatabase;

USE BankDatabase;

CREATE TABLE IF NOT EXISTS Bank(
    Account_No INT PRIMARY KEY,
    Customer_Name VARCHAR(50),
    Branch VARCHAR(50),
    Account_Type VARCHAR(20),
    Balance DECIMAL(10,2)
);

 
 DELETE FROM Bank;

INSERT INTO Bank VALUES

(1001,'Rahul Sharma', 'Delhi', 'Savings', 50000),
(1002, 'Priya Singh', 'Lucknow', 'Current', 75000),
(1003, 'Aman Verma', 'Kanpur', 'Savings', 32000),
(1004, 'Neha Gupta', 'Jaipur', 'Current', 91000),
(1005, 'Rohit Kumar', 'Agra', 'Savings', 45000),
(1006, 'Anjali Mishra', 'Varansi', 'Savings', 67000),
(1007, 'Vikas Yadav', 'Prayagraj', 'Current', 82000),
(1008, 'Pooja Tiwari', 'Lucknow', 'Savings', 39000);

SELECT * FROM Bank 
WHERE Balance > 50000;

SELECT * FROM Bank
WHERE Account_Type = 'Saving';

SELECT MAX(Balance) FROM Bank;

SELECT MIN(Balance) FROM Bank;

SELECT SUM(Balance) FROM Bank;

SELECT * FROM Bank
WHERE Branch = 'Lucknow';

SELECT * FROM bank
WHERE Balance < 40000;

SELECT * FROM bank
ORDER BY Balance DESC;

SELECT MAX(Balance) AS Max_Balance
FROM Bank;

SELECT MIN(Balance) AS Min_Balance
FROM Bank;

SELECT AVG(Balance) AS Avg_Balance
FROM Bank;

SELECT COUNT(*) AS Total_Customers
FROM Bank;

SELECT SUM(Balance) AS Total_Balance
FROM Bank;

SELECT COUNT(*) AS Lucknow_Customers
FROM Bank 
WHERE Branch = 'Lucknow';

SELECT COUNT(*) AS Current_Customers
FROM Bank
WHERE Account_Type = 'Current';

SELECT * FROM Bank
WHERE Customer_Name LIKE 'A%';

SELECT * FROM Bank
ORDER BY Balance DESC
LIMIT 3;

SELECT Customer_Name
FROM Bank
WHERE Balance = (
    SELECT MAX(BALANCE)
    FROM Bank
);

SELECT Branch, COUNT(*) AS Total_Customers
FROM Bank
GROUP BY Branch;

SELECT Branch, AVG(Balance) AS AVG_Balance
FROM Bank
GROUP BY Branch;

SELECT SUM(Balance) AS
Total_Saving_Balance
FROM Bank
WHERE Account_Type = 'Saving';

SELECT SUM(Balance) AS
Total_Current_Balance
FROM BANK
WHERE Account_Type = 'Current';

UPDATE Bank
SET Balance = 40000
WHERE Account_No = 1003;

DELET FROM Bank
WHERE Account_No = 1008;

SELECT * FROM Bank
WHERE Branch = 'Lucknow'
ORDER BY Balance ASC;

SELECT * FROM Bank
WHERE Balance BETWEEN 30000 AND 70000;

SELECT Branch, MAX(Balance) AS
Highest_Balance
FROM Bank
GROUP BY Branch;

SELECT Branch, MIN(Balance) AS
MIN_Balance
FROM Bank
GROUP BY Branch;

SELECT Account_Type, AVG(Balance) AS
AVG_Balance
FROM Bank
GROUP BY Account_Type;

SELECT * FROM Bank
WHERE Balance > 60000
AND Account_Type = 'Savings';

SELECT * FROM Bank
WHERE Branch IN ('Delhi', 'Lucknow');

SELECT Customer_Name
FROM Bank
ORDER BY Customer_Name;

SELECT * FROM Bank
ORDER BY Balance DESC
LIMIT 5;

SELECT Account_Type, COUNT(*) AS
Total_Customers
FROM Bank
GROUP BY Account_Type;

SELECT * FROM Bank
WHERE Customer_Name LIKE '%a%';

SELECT Branch, SUM(Balance) AS
Total_Balance
FROM Bank
GROUP BY Branch;

SELECT Customer_Name
FROM Bank
WHERE Balance = (
    SELECT MIN(BALANCE)
    FROM Bank
); 

SELECT DISTINCT Balance
FROM Bank
ORDER BY Balance DESC
LIMIT 1 OFFSET 2;

SELECT * FROM Bank
WHERE Balance < (
    SELECT AVG(Balance)
    FROM Bank
);

SELECT Branch, MAX(Balance)
FROM Bank
GROUP BY Branch;

SELECT * FROM Bank
WHERE Balance BETWEEN 40000 AND 80000
AND Account_Type = 'Current';

UPDATE Bank
SET Balance = Balance * 1.10;

SELECT 1;

SELECT DATABASE();
