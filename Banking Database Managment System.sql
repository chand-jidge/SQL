show databases;
create database BankingDB;
use bankingdb;
Create table customars (
CustomarID int primary key,
First_Name varchar (50) ,
Last_Name varchar(50),
Email varchar (100),
Phone varchar (15),
AccountCreationDate date
);

create table Accounts(
AccountID int,
AccountType varchar (20),
Balance decimal (10,2)
);

create table Transactions (
TransactionID int ,
TransactionDate date,
Amount decimal (10,2),
TransactionType varchar (20)
);

create table Branches (
BranchID int,
BranchName varchar (100),
BranchAddres varchar (200),
BranchPhone varchar(15)
);


create table AccountBranches (
AssignmentDate date
);

create table Loans (
LoanID int,
LoanAmmount decimal (10,2),
IntrestRate decimal (5,2),
StartDate date,
Enddate date
);


















