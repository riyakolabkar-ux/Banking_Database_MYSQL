CREATE database bankingDB;
show databases;
use BankingDB;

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
(101, 'Rahul', 'Sharma', 'Rahul.sharma@gmail.com', '987643210', '2025-04-15', '1998-07-12');
INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, AccountCreationDate, DateOfBirth)
VALUES
(102, 'Priya', 'Patil', 'priya@gmail.com', '9988776655', '2025-05-03', '2000-09-20');
INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(201, 101, 'Savings', 25000);
INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(202, 102, 'Current', 40000);
INSERT INTO Transactions
(TransactionID, AccountID, TransactionDate, Amount, TransactionType)
Value
(301,201, '2025-06-01', 5000, 'credit'),
(302,201, '2025-06-02', 2000, 'Debit');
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
INSERT INTO Loans
(LoanID, CustomerID, LoanAmount, InterestRate, StartDate, EndDate)
Value
(501,101, 500000, 8.5, '2025-01-01', '2030-01-01'),
(502,102, 300000, 9.0, '2025-02-01', '2030-02-01');
SELECT * FROM Customers;
select * from Accounts;
select * from Transactions;
select *from Branches;
select * from Loans;
select * from AccountBrnches;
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
SELECT *
FROM Customers
WHERE Phone IS NULL;
SELECT *
FROM Customers
WHERE Email IS NOT NULL;
SELECT AccountID,
       Balance,
       CASE
           WHEN Balance >= 50000 THEN 'Premium Account'
           WHEN Balance >= 25000 THEN 'Standard Account'
           ELSE 'Basic Account'
       END AS AccountCategory
FROM Accounts;

SELECT AccountID,
       Balance,
       RANK() OVER (ORDER BY Balance DESC) AS BalanceRank
FROM Accounts;

SELECT TransactionID,
       Amount,
       SUM(Amount) OVER (ORDER BY TransactionDate) AS RunningTotal
FROM Transactions;

Select TransactionID,
       Amount,
       AVG(Amount) OVER () AS AverageTransaction
FROM Transactions;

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


