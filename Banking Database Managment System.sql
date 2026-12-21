use bankingdb;

Create table customars (
CustomarID int primary key,
First_Name varchar (50) ,
Last_Name varchar(50),
Email varchar (100),
Phone varchar (15),
AccountCreationDate date
);

CREATE TABLE Accounts(
    AccountID INT PRIMARY KEY,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2)
);
select * from accounts;

create table Transactions (
TransactionID int ,
TransactionDate date,
Amount decimal (10,2),
TransactionType varchar (20)
);

create table Branches (
BranchID int primary key,
BranchName varchar (100),
BranchAddres varchar (200),
BranchPhone varchar(15)
);


create table AccountBranches (
AssignmentDate date
);

create table Loans (
LoanID int primary key ,
LoanAmmount decimal (10,2),
IntrestRate decimal (5,2),
StartDate date,
Enddate date
);

alter table customars
add DateOfBirth DATE;

alter table customars
modify Phone varchar(20);

alter table Accounts
add constraint chk_MinBalance
check (Balance >= 1000);

drop table AccountBranches;

alter table Accounts
add CustomarID int;

alter table Accounts
add constraint FK_Accounts_Customars
foreign key (CustomarID)
references Customars(CustomarID);

alter table customars
modify First_Name varchar(50) not null;

alter table customars
add constraint uq_Email unique (Email);

alter table transactions
add column AccountID int;

alter table transactions
add constraint FK_account_transactions
foreign key (AccountID) references Accounts(AccountID);

alter table accounts
add column BranchID int;

alter table Accounts
add constraint FK_Accounts_branches
foreign key (BranchID)
references branches (BranchID);

alter table loans add column CustomarID int;

alter table loans
add constraint FK_loans_customars
foreign key (CustomarID)
references customars (CustomarID);

use bankingdb;
insert into customars
(CustomarID, First_Name, Last_Name, Email, Phone, DateOfBirth)
VALUES
(101,'Rahul','Sharma','rahul@gmail.com','9876543210','1998-04-15');
select * from customars;

insert into Accounts
(AccountID, CustomarID, AccountType, Balance)
values
(201,101,'Savings',25000);
select * from accounts;

insert into customars
(CustomarID, First_Name, Last_Name, Email, Phone, DateOfBirth)
VALUES 
(102,'Neha','Sharma','Neha@gmail.com','9776343220','1997-03-04'),
(103,'Raghav','Gupta','Raghav1@gmail.com','8776353330','2000-05-15'),
(104,'Pratik','Jadhav','pratik21@gmail.com','9576356538','1999-08-05'),
(105,'kartik','lohare','kartik435@gmail.com','8766356765','1998-08-04');


insert into Accounts
(AccountID, CustomarID, AccountType, Balance)
values
(202, 102, 'Savings', 5000),
(203, 103, 'Current', 12000),
(204, 104, 'Savings', 8500),
(205, 105, 'Current', 15000);

insert into Branches
(BranchID, BranchName, BranchAddres, BranchPhone)
values
(101, 'Pune Main Branch', 'FC Road, Pune', '9876543210'),
(102, 'Mumbai Branch', 'Andheri East, Mumbai', '9876543211'),
(103, 'Aurangabad Branch', 'CIDCO, Aurangabad', '9876543212'),
(104, 'Nashik Branch', 'College Road, Nashik', '9876543213'),
(105, 'Nagpur Branch', 'Dharampeth, Nagpur', '9876543214');

insert into Loans
(LoanID, LoanAmmount, IntrestRate, StartDate, Enddate)
values
(1, 50000.00, 8.50, '2025-01-15', '2030-01-15'),
(2, 100000.00, 9.25, '2025-02-10', '2032-02-10'),
(3, 75000.00, 8.75, '2025-03-05', '2030-03-05'),
(4, 150000.00, 10.00, '2025-04-20', '2035-04-20'),
(5, 250000.00, 9.50, '2025-05-12', '2035-05-12');

select * from loans;
update loans
set  CustomarID = 101
where loanid = 1;
update loans
set  CustomarID = 102
where loanid = 2;
update loans
set  CustomarID = 103
where loanid = 3;
update loans
set  CustomarID = 104
where loanid = 4;
update loans
set  CustomarID = 105
where loanid = 5;

insert into Transactions
(TransactionID, TransactionDate, Amount, TransactionType, AccountID)
values
(1, '2025-06-01', 5000.00, 'Deposit', 201),
(2, '2025-06-03', 2000.00, 'Withdrawal', 202),
(3, '2025-06-05', 7500.00, 'Deposit', 203),
(4, '2025-06-08', 1500.00, 'Withdrawal', 204),
(5, '2025-06-10', 3000.00, 'Deposit', 205);
select * from transactions;


update customars
set Phone='9999999999'
where CustomarID=101;

select * from customars
where CustomarID = 101;

update customars
set Email='rahul.sharma@gmail.com'
where CustomarID=101;

select * from customars
where CustomarID = 101;

update accounts 
set balance = 30000
where AccountID = 201;

select * from accounts;
update accounts
set  branchid = 101
where accountid = 201;
update accounts
set  branchid = 102
where accountid = 202;
update accounts
set  branchid = 103
where accountid= 203;
update accounts
set  branchid = 104
where accountid =204;
update accounts
set  branchid = 105
where accountid = 205;
select * from accounts;
select * from customars;
select * from branches;
select * from loans;
select * from transactions;

set sql_safe_updates = 0;
delete from Transactions
where TransactionID = 3;
select * from Transactions;

delete from Accounts
where AccountID = 203;

select * from customars;
select First_Name, Last_Name, Email, Phone
from Customars;
select accountID, accounttype, balance from accounts;

select * from Accounts
where AccountType = 'Savings';

select * from Accounts
where Balance > 25000;

select * from Transactions
where Amount between 5000 and 20000;

select * from customars
where CustomarID in (101,102,103);

select * from customars
where First_Name like 'R%';

select * from accounts;

select * from accounts 
where accounttype = "current";

select * from accounts 
where balance < 15000;

select * from transactions;
select * from accounts;
select * from transactions where amount between 1000 and 10000;
select * from customars where customarID in (104,105) ;
select * from customars where Last_Name like "s%";

select * from customars
order by First_Name asc;

select * from Accounts
order by Balance DESC;

select distinct accounttype
from Accounts;

select * from Accounts
order by Balance desc
limit 3;

select * from Transactions
limit 5 offset 2;


select * from customars order by Last_Name;
select * from transactions order by Amount desc limit 5;
select distinct transactiontype from transactions;
select * from transactions limit 4 offset 3;


select * from customars
where Phone is null;

select * from customars
where Email is not null;

select * from customars
where Email is null;

select * from accounts
where Balance is not null;

select AccountID,
       Balance,
       case
           when Balance >= 50000 then 'Premium Account'
           when Balance >= 25000 then 'Standard Account'
           else 'Basic Account'
       end as AccountCategory
from Accounts;

select * from transactions;
select transactionID,
       amount,
       case
           when amount >= 4000 then 'high transaction'
           when amount >= 2000 then 'medium transaction'
           else 'Low transaction'
       end as AmountCategory
       from transactions;

select AccountID,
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

select *, rank() over (order by balance desc) from accounts;

select *, sum(balance) over ( order by AccountID) from accounts;

select *, max(amount) over() as max_amount from transactions limit 1;





