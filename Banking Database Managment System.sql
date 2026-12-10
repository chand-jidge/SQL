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


















