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
