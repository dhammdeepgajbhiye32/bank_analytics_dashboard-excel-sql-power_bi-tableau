use bank_analysis;

create table if not exists debit_and_credit_db
(
	Customer_ID varchar(50) primary key,
    Customer_name varchar(100),
    account_number bigint,
	transaction_date date,
    transaction_type varchar(20),
    amount decimal(15,2),
    balance decimal(15,2),
    description varchar(255),
    branch varchar(100),
    transaction_method varchar(50),
    currency varchar(50),
    bank_name varchar(100)
);

LOAD DATA LOCAL INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Debit_and_Credit_Dataset.csv'
INTO TABLE debit_and_credit_db
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
customer_id,
customer_name,
account_number,
@transaction_date,
transaction_type,
amount,
balance,
description,
branch,
transaction_method,
currency,
bank_name
)

SET transaction_date = STR_TO_DATE(@transaction_date, '%d-%m-%Y');

select * from debit_and_credit_db;

# Analysis Queries

# Question 1: Total Credit Amount:

select concat(round(sum(amount)/1000000,2),"M") as Total_Credit_Amount
from debit_and_credit_db
where transaction_type = "Credit";

# Question 2: Total Debit Amount:

select concat(round(sum(amount)/1000000,2),"M") as Total_Credit_Amount
from debit_and_credit_db
where transaction_type = "Debit";

# Question 3: Credit to Debit Ratio:

select 
	concat(round(sum(amount)/1000000,2),"M") as Total_Credit_Amount,
	concat(round(sum(amount)/1000000,2),"M") as Total_Debit_Amount,
    round(
		sum(case when transaction_type = "Credit" then amount else 0 end) 
        / 
        sum(case when transaction_type = "Debit" then amount else 0 end),4) 
        as Credit_To_Debit_Ratio
from debit_and_credit_db;

# Question 4: Net Transaction Amount:

select
	concat(
		round(
			(sum(case when transaction_type = "Credit" then amount else 0 end) 
			- 
			sum(case when transaction_type = "Debit" then amount else 0 end))/1000
            ,2)
            ,"K")
    as Net_Transaction_Amount
from debit_and_credit_db;

# Question 5: Account Activity Ratio:

select
	count(transaction_date) as Total_transaction,
    concat(round(sum(amount)/1000000,2),"M") as Total_amount,
    concat(count(transaction_date)
    /
    sum(amount),"%") as Account_Activity_Ratio
from debit_and_credit_db;

# Question 6: Transactions per Day/Week/Month:

select
	month(transaction_date) as month_number,
	monthname(transaction_date) as month_name,
	count(transaction_date) as total_number_of_transactions
from debit_and_credit_db
group by month_number, month_name
order by month_number asc;

# Question 7: Total Transaction amount by Branch:

select
	branch,
    concat(round(sum(amount)/1000000,2),"M") as Total_amount
from debit_and_credit_db
group by branch
order by Total_amount desc;

# Question 8: Total Transaction by Bank:

select
	bank_name,
    concat(round(sum(amount)/1000000,2),"M") as Total_amount
from debit_and_credit_db
group by bank_name
order by Total_amount desc;

# Question 9: Transaction Method Distribution:

select 
	transaction_method,
    concat(round(sum(amount)/1000000,2),"M") as Total_amount
from debit_and_credit_db
group by transaction_method
order by total_amount desc;

# Question 10: Branch Transaction Growth 

with monthly_transaction as
	(
		select
			branch,
            month(transaction_date) as month,
            date_format(transaction_date,'%Y-%M') as format_month,
            concat(round(sum(amount)/1000000,3),"M") as Current_amount
		from debit_and_credit_db
        group by branch, Month, format_month
	),
    growth as
    (
		select
			branch,
            Month,
            format_month,
            current_amount,
            concat(round(lag(Current_amount) over ( partition by branch order by Month),3),"M") as Previous_month_amount
		from monthly_transaction
	)
    select
		branch,
        Month,
        format_month,
        current_amount,
        Previous_month_amount,
        concat(round((current_amount - Previous_month_amount) / Previous_month_amount * 100,2),"%") as "%_Growth"
	from growth
    group by branch, month, format_month;
    
# Question 11: High-Risk Transaction Flag:

SELECT
    customer_id,
    branch,
    transaction_date,
    transaction_type,
    amount,
    CASE
        WHEN amount > 4000 THEN 'High Risk'
        when amount > 2000 then "Low Risk"
        ELSE 'Normal'
    END AS risk_flag
FROM debit_and_credit_db;

# Question 12: Suspicious Transaction Frequency:

SELECT
    customer_id,
    amount,
    CASE
        WHEN amount > 3000 THEN 'High Risk'
        ELSE 'Normal'
    END AS risk_flag
FROM debit_and_credit_db; 
