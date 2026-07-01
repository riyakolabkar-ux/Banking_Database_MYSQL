CREATE DATABASE BankingDB;
USE BankingDB;
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    AccountCreationDate DATE
);
CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    CustomerID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID) );
    CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY,
    AccountID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2), 
    TransactionType VARCHAR(20),
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID) );
CREATE TABLE Branches (
	BranchID INT PRIMARY KEY,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(15)
);
CREATE TABLE AccountBranches (
    AccountID INT,
    BranchID INT,
    AssignmentDate DATE,
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID),
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
);
CREATE TABLE Loans (
    LoanID INT PRIMARY KEY,
    CustomerID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
DESCRIBE Loans;
ALTER TABLE Customers 
ADD DteofBirth Date;
DESCRIBE Cutomers;
Use bankingdb;
DESCRIBE Customers;
ALTER TABLE Customers
ADD DateOfBirth DATE;
ALTER TABLE Customers
MODIFY Phone VARCHAR(20);
ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);
DROP TABLE AccountBranches;
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50)
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50)
INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, AccountCreationDate, DateOfBirth)
VALUES
(101, 'Rahul','Sharma', 'rahulsharma@gmail.com', '987643210', '2025-05-03', '2000-09-20');
INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, AccountCreationDate, DateOfBirth)
VALUES
(102, 'Priya', 'Patil', 'priya@gmail.com', '9988776655', '2025-05-03', '2000-09-20');
INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, AccountCreationDate, DateOfBirth)
VALUES
(101, 'Rahul', 'Sharma', 'rahulsharma@gmail.com', '987643210', '2025-05-03', '2000-09-20');
INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(201, 101, 'Savings', 25000);
INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(202, 102, 'Current', 40000);
INSERT INTO Transactions
(TransactionId, AccountsID, TransactionDate, Amount,TransactionType)
value
(301,201, '2025-05-01', '5000', 'credit'),
(302,201, '2025-05-02', 2000, 'Debit');
INSERT INTO Branches
(BranchId, BranchName,BranchAddress,BranchPhone)
value
(401,'Andheri Branch', 'Mumbai Andheri East', '9871111111'),
(402,'Borivali Branch', 'Mumbai Borivali West', '9872222222');
Insert INTO Accountbranches
(AccountID,BranchID,AssignmentDate)
value
(201,401, '2025-05-01'),
(202,402,'2025-05-02');
INSERT INTO Loans
(LoanID,CustomerID,LoanAmount,InterestRate,StartDate,EndDate)
valueS
(501,101,500000,8.5,'225-1-1', '2030-01-01'),
(502,102,300000,9.0, '2025-02-01', '2030-02-01');
SELECT * FROM Customers;
select * from Accounts;
select * from Transactions;
select *from Branches;
select * from Loans;
select * from AccountBrnches;
Use bankingdb;
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    AccountCreationDate DATE
);

CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    CustomerID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID) );
    
CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY,
    AccountID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(20),
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID) );
    
CREATE TABLE Branches (
	BranchID INT PRIMARY KEY,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(15)
);

CREATE TABLE AccountBranches (
    AccountID INT,
    BranchID INT,
    AssignmentDate DATE,
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID),
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
);

CREATE TABLE Loans (
    LoanID INT PRIMARY KEY,
    CustomerID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

ALTER TABLE Customers
ADD DateOfBirth DATE;

ALTER TABLE Customers
MODIFY Phone VARCHAR(20);

ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);

DROP TABLE AccountBranches;

INSERT INTO Customers 
(CustomerID, FirstName, LastName, Email, Phone, AccountCreationDate, DateOfBirth)
VALUES
(101, 'Rahul', 'Sharma', 'rahul@gmail.com', '9999999999', '2025-05-01', '2001-04-15'),

(102, 'Priya', 'Patil', 'priya.patil@gmail.com', '9988776655', '2025-05-03', '2000-09-20'),

(103, 'Amit', 'Kulkarni', 'amit.k@gmail.com', '9876543210', '2025-05-05', '1999-12-11'),

(104, 'Sneha', 'More', 'sneha.more@gmail.com', '9898989899', '2025-05-07', '2002-02-14'),

(105, 'Rohan', 'Pawar', 'rohanp@gmail.com', '9765432109', '2025-05-08', '2001-11-05'),

(106, 'Sakshi', 'Mhatre', 'sakshi@yahoo.com', '9123456789', '2025-05-09', '2003-06-25'),

(107, 'Aniket', 'Sawant', 'aniket@gmail.com', '9012345678', '2025-05-10', '1998-08-19'),

(108, 'Meera', 'Patkar', 'meera@gmail.com', '9876501234', '2025-05-11', '2000-03-30');

INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(201, 101, 'Savings', 25000.00),

(202, 102, 'Current', 40000.00),

(203, 103, 'Salary', 30000.00),

(204, 104, 'Savings', 15000.00),

(205, 105, 'Current', 55000.00),

(206, 106, 'Salary', 22000.00),

(207, 107, 'Savings', 80000.00),

(208, 108, 'Current', 12000.00);

INSERT INTO Transactions
(TransactionID, AccountID, TransactionDate, Amount, TransactionType)
VALUES
(301, 201, '2025-05-01', 5000.00, 'Deposit'),

(302, 201, '2025-05-02', 2000.00, 'Withdrawal'),

(303, 202, '2025-05-03', 8000.00, 'Deposit'),

(304, 202, '2025-05-04', 3000.00, 'Transfer'),

(305, 201, '2025-05-05', 7000.00, 'Deposit'),

(306, 206, '2025-05-16', 4000.00, 'Payment'),

(307, 207, '2025-05-17', 30000.00, 'Deposit'),

(308, 208, '2025-05-18', 9000.00, 'Withdrawal'),

(309, 201, '2025-05-19', 6000.00, 'Deposit'),

(310, 202, '2025-05-20', 11000.00, 'Payment');

UPDATE Customers
SET Phone = '9999999999'
WHERE CustomerID = 101;

UPDATE Customers
SET Phone = '9999999999'
WHERE CustomerID = 101;

UPDATE Customers
SET Phone = '9999999999'
WHERE CustomerID = 101;

SELECT * FROM Customers
WHERE CustomerID = 102;

DELETE FROM Transactions
WHERE TransactionID = 302;

SELECT * FROM Transactions;

DELETE FROM Accounts
WHERE AccountID = 202;

SELECT * FROM Accounts;

CREATE DATABASE MY_PRACTICE;
USE MY_PRACTICE;

SELECT * FROM Customers;
SELECT * FROM Accounts;
SELECT * FROM Transactions;
SELECT * FROM Branches;
SELECT * FROM Accountbranches;

INSERT INTO Branches
(BranchID, BranchName, BranchAddress, BranchPhone)
Value
(401, 'Andheri Branch', 'Mumbai Andheri East', '9871111111'),
(402, 'Borivali Branch', 'Mumbai Borivali West', '9872222222');
INSERT INTO Accountbranches
(AccountID, BranchID, AssignmentDate)
Value
(201,401, '2025-05-01'),
(201,402, '2025-05-02');


SELECT FirstName, LastName, Email, Phone
FROM Customers;
SELECT *
FROM Accounts
WHERE AccountType = 'Savings';
SELECT *
FROM Accounts
WHERE Balance > 25000;
SELECT *
FROM Transactions
WHERE Amount BETWEEN 5000 AND 20000;
SELECT *
FROM Customers
WHERE CustomerID IN (101,102,103);
SELECT *
FROM Customers
WHERE FirstName LIKE 'R%';
SELECT *
FROM Customers
ORDER BY FirstName ASC;
SELECT *
FROM Accounts
ORDER BY Balance DESC;
SELECT DISTINCT AccountType
FROM Accounts;
SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 3;
SELECT *
FROM Transactions
LIMIT 5 OFFSET 2;

Use Bankingdb;

Select * From Customers 
 Where FirstName Like 'A%'

Select * First Customers
 Where Email Like '%gmail%',

Select * From Customers 
Where Lastname Like '%Kar';

Select * From Accounts 
where AccountType In ('Savings' , 'Current');

Select * from Transactions 
Where TransactionType IN ('Deposit' , 'Withdrawal');

Select * From Customers 
Where CustomerId In (101,102,105);

Select * From Customers 
Order by LastName ASC;

Select *from Accounts 
Order By Balance DESC;

Select * From Transactions 
Order By TransactionDate DESC;

SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 5;

SELECT *
FROM Customers
LIMIT 3;

SELECT *
FROM Transactions
LIMIT 5 OFFSET 3;

SELECT *
FROM Accounts
WHERE AccountType = 'Savings'
ORDER BY Balance DESC;

SELECT *
FROM Customers
WHERE FirstName LIKE 'S%'
LIMIT 5;

SELECT *
FROM Transactions
WHERE TransactionType IN ('Deposit','Withdrawal')
ORDER BY TransactionDate DESC;

#-----
Select * from Customers;

SELECT *
FROM Customers
WHERE Phone IS NULL;
Select Accountid
Balance,
Case 
When BALANCE >= 50000 tHEN 'Premium Account"
When Balance >= 25000 then Standard Account'
ElSE 'Basic Account'
End as AccountCategory
from Accounts;
SELECT AccountID,
       Balance,
       RANK() OVER (ORDER BY Balance DESC) AS BalanceRank
FROM Accounts;
SELECT TransactionID,
       Amount,
       SUM(Amount) OVER (ORDER BY TransactionDate) AS RunningTotal
FROM Transactions;
SELECT TransactionID,
       Amount,
       AVG(Amount) OVER () AS AverageTransaction
FROM Transactions;
Select * from Transactions Order By TransactiondATE: 

FROM Transactionsid,
Amount,
Avg (Account) order by 

use bankingdb;
Select Sum(Balance) as Total_Balance
from aCCOUNTS;
Where AccountsType="Savings";
Select Avg(Balance) as Avg_Balance
from Accounts
where AccountType="Savings";

Select max(Balance) as Max_Balance
from Accounts;
select Min(Balance) as lowest_balance
from Accounts;

Select accountType,sum(Balance) as Total_Balance
from Accounts
group by AccountType;

select Count(*) from Customers;
Select AccountType, sum(Balance) as Total_Balance
From Accounts
Group by AccountType having sum(Balance)>20000;
use Bankingdb;
Create table
Loan_Application(
Application_Id Int Primary Key,
Customer_Name varchar(50),
Loan_Type varchar(50),
Loan_Amount int,
Annual_Income Int,
Credit_Score int,
risk_score int);

Insert Into Loan_Application
Values
(1001,"Amit Sharma","personal Loan",500000,600000,680,82),
(1002,"Priya Patel","Home Loan",3500000,1200000,750,45),
(1003,"Rahul Verma","Auto Loan",800000,700000,690,70),
(1004,"Sneha Joshi","Personal Loan",300000,400000,620,90),
(1005,"Nitin jaim","Business Loan",1500000,1800000,710,55),
(1006,"Kavita Meha","Education Loan",600000,500000,665,78),
(1007,"Arjun Desai","Home Loan",4200000,1500000,76, 40);

Select Loan_Type, sum(Loan_Amount) as Total_Loan
from Loan_Application
Group By Loan_Type;

SELECT application_id,
       customer_name,
       risk_score,
       RANK() OVER (ORDER BY risk_score DESC) AS risk_rank
FROM loan_application;
use bankingdb;
SELECT application_id,
       customer_name,
       loan_amount,
       risk_score,
       SUM(loan_amount) OVER (
           ORDER BY risk_score DESC
       ) AS running_total
FROM loan_applications;

SELECT application_id,
       customer_name,
       risk_score,
       LAG(risk_score) OVER 
       (ORDER BY risk_score DESC) 
       AS previous_risk_score
FROM loan_applications;

Use Bankingdb;
SELECT
    TransactionID,
    CustomerID,
    TransactionType,
    Amount
FROM Transactions
WHERE Amount > (
    SELECT AVG(Amount)
    FROM Transactions
);

SELECT
    t.TransactionID,
    t.CustomerID,
    (
        SELECT CONCAT(c.FirstName, ' ', c.LastName)
        FROM Customers c
        WHERE c.CustomerID = t.CustomerID
    ) AS CustomerName,
    (
        SELECT c.BranchName
        FROM Customers c
        WHERE c.CustomerID = t.CustomerID
    ) AS BranchName,
    t.TransactionType,
    t.Amount
FROM Transactions t
ORDER BY BranchName, t.CustomerID;




















