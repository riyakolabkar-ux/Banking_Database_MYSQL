create database Joint_Demo;
Use Joint_Demo;
CREATE TABLE Customers (
    CustomerID INT NOT NULL PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50),
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(20),
    AccountCreationDate DATE,
    DateOfBirth DATE
);

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, AccountCreationDate, DateOfBirth)
VALUES
(101, 'Rahul',  'Sharma',  'rahul@gmail.com',        '9999999999', '2025-05-01', '2001-04-15'),
(102, 'Priya',  'Patil',   'priya.patil@gmail.com',  '9988776655', '2025-05-03', '2000-09-20'),
(103, 'Amit',   'Kulkarni','amit.k@gmail.com',       '9876543210', '2025-05-05', '1999-12-11'),
(104, 'Sneha',  'More',    'sneha.more@gmail.com',   '9898989899', '2025-05-07', '2002-02-14'),
(105, 'Rohan',  'Pawar',   'rohanp@gmail.com',       '9765432109', '2025-05-08', '2001-11-05'),
(106, 'Sakshi', 'Mhatre',  'sakshi@yahoo.com',       '9123456789', '2025-05-09', '2003-06-25'),
(107, 'Aniket', 'Sawant',  'aniket@gmail.com',       '9012345678', '2025-05-10', '1998-08-19'),
(108, 'Meera',  'Patkar',  'meera@gmail.com',        '9876501234', '2025-05-11', '2000-03-30');

CREATE TABLE Transactions (
    TransactionID INT NOT NULL PRIMARY KEY,
    AccountID INT,
    CustomerID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
INSERT INTO Transactions
(TransactionID, AccountID, CustomerID, TransactionDate, Amount, TransactionType)
VALUES
(301, 201, 101, '2025-05-01',  5000.00, 'Deposit'),
(302, 201, 101, '2025-05-02',  2000.00, 'Withdrawal'),
(303, 202, 102, '2025-05-03',  8000.00, 'Deposit'),
(304, 202, 102, '2025-05-04',  3000.00, 'Transfer'),
(305, 201, 101, '2025-05-05',  7000.00, 'Deposit'),
(306, 206, 106, '2025-05-16',  4000.00, 'Payment'),
(307, 207, 107, '2025-05-17', 30000.00, 'Deposit'),
(308, 208, 108, '2025-05-18',  9000.00, 'Withdrawal'),
(309, 201, 101, '2025-05-19',  6000.00, 'Deposit'),
(310, 202, 102, '2025-05-20', 11000.00, 'Payment');

#Insert Into Transactions value (311,230,121,'2025-04-11',30000,'Deposite');
Insert Into Customers value(121,"Riya" ,"Kolabkar","riyakolabkar@gmail.com", "9833202227","2025-04-12","2002-03-22");
Select * from customers;
Select * from Transactions;
SELECT 
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    t.TransactionID,
    t.TransactionType,
    t.Amount
FROM Customers c
LEFT JOIN Transactions t
    ON c.CustomerID = t.CustomerID;
   SELECT 
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    t.TransactionID,
    t.TransactionType,
    t.Amount
FROM Customers c
INNER JOIN Transactions t
    ON c.CustomerID = t.CustomerID
WHERE t.Amount > (
    SELECT AVG(Amount)
    FROM Transactions
)
ORDER BY t.Amount DESC;
sELECT * FROM transactions;
   use Joint_Demo; 
   SELECT 
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    t.TransactionID,
    t.TransactionType,
    t.Amount
FROM Customers c
INNER JOIN Transactions t
    ON c.CustomerID = t.CustomerID
WHERE t.Amount > (
    SELECT AVG(Amount)
    FROM Transactions
)
ORDER BY t.Amount DESC;

UPDATE Transactions
SET Amount = 75000.00
WHERE TransactionID = 301;

UPDATE Transactions
SET Amount = 62000.00
WHERE TransactionID = 307;

UPDATE Transactions
SET Amount = 85000.00
WHERE TransactionID = 309;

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
ORDER BY t.TransactionType, T.Customerid;

Alter table Customers
Add BranchName varchar(50);
Select * from Customers;
Insert Into customers
Values (109,'shubhra','Kolabkar','shubhrakolabkar','9870184642','2003-04-15','1994-12-28','Dadar');
Select * from Transactions;

Insert Into Transactions
value (311,'209','109','2003-04-15','85000','eposit');
Select * from Transactions;

Update Customers
Set BranchName=Case CustomerId
when 101 Then 'Mumbai'
when 102 then 'Mumbai'
when 103 then 'Pune'
when 104 then 'Dadar'
when 105 then 'Boriwali'
when 106 then 'Andheri'
when 107 then 'Dadar'
when 108 then 'Pune'
WHEN 109 then 'Mumbai'
Else BranchName
End
Where CustomerID IN (101,102,103,104,105,106,107,108,109);
select * from Customers;


Update Customers
Set BranchName=Case CustomerId
when 121 Then 'Mumbai'
Else BranchName
End
Where CustomerID IN (121);
Use Joint_Demo;
CREATE VIEW High_Balance_Accounts AS
SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID
FROM Accounts
WHERE Balance > 30000;

SELECT *
FROM High_Balance_Accounts;

SELECT AccountId,cUSTOMERID,tRANSACTIONId
from High_Balance_Accounts;

CREATE OR REPLACE VIEW High_Balance_Accounts AS
SELECT
    a.AccountID, a.AccountType, a.Balance, a.CustomerID,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
FROM Accounts a
INNER JOIN Transactions t
ON a.AccountID = t.AccountID
WHERE a.Balance > 30000;

SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID,
    TransactionID,
    TransactionDate,
    TransactionType,
    Amount
FROM High_Balance_Accounts
ORDER BY Balance DESC;

CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    CustomerID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID) );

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

Select * from Accounts;

Select *from Accounts;
Insert Into Accounts
value(209,103,'Savings','40000');

Select * from High_Balance_Accounts;

delete from Accounts
where AccountId=209;



