show databases; -- showcases all databases from your server

-- creating databases of banking
create database banking_db;

use banking_db;

-- creating table
create table Customer (
CustomerID int primary key,
FirstName varchar(50),
LastName varchar(50),
Email varchar(100),
Phone varchar(10),
AccountCreationDate date
);

show tables;

select * from Customer;


use banking_db;

create table Accounts (
    AccountID int ,
    AccountType varchar(20),
    Balance decimal(10,2)
);

create table Transactions (
    TransactionID int,
    TransactionDate date,
    Amount decimal(10,2),
    TransactionType varchar(20)
);

create table Branches (
	BranchId int,
    BranchName varchar(50),
    BranchAddress varchar(100),
    BranchPhone varchar(15)
);

create table AccountBranches (
	AssignmentDate date
);

create table Loans(
	LoanId int,
    LoanAmount decimal(10,2),
    InterestRate decimal(5,2),
    StartDate date,
    EndDate date
);

show tables;

-- adds column in existing table
alter table Customer add column DOB date;

alter table Customer change column DOB DateOfBirth date;

alter table Customer modify column Phone varchar(20) not null;
describe Customer;

drop table AccountBranches; -- deletes the table

alter table Accounts
add constraint chk_MinBalance
check (Balance >= 1000);

alter table Accounts add primary key (AccountID);
describe Accounts;
alter table Accounts add column CustomerID int;
alter table Accounts add constraint foreign key (CustomerID) references Customer (CustomerID);

insert into Customer 
(CustomerId, Firstname, Lastname, Email, Phone, AccountCreationDate)
values (101, "Rahul", "Sharma", "rahul@gmail.com", "9876543210", "2015-10-10");

insert into Accounts
(AccountID, CustomerID, AccountType, Balance)
values (201, 101, "Savings", 20000);

select * from Customer;
select * from Accounts;

-- lets update the value that we forgot to add in the table
update Customer
set DateOfBirth = "1999-09-08"
where CustomerID = 101;

alter table Customer
drop column AccountCreationDate;

