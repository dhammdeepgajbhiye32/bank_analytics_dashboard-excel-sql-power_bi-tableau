use bank_analysis;

create table if not exists bank_db
(
    state_abbr VARCHAR(10),
    account_id VARCHAR(50),
    age INT,
    bh_name VARCHAR(100),
    bank_name VARCHAR(100),
    branch_name VARCHAR(100),
    caste VARCHAR(50),
    center_id VARCHAR(50),
    city VARCHAR(100),
    client_id VARCHAR(50),
    client_name VARCHAR(100),
    close_client VARCHAR(20),
    closed_date DATE,
    credif_officer_name VARCHAR(100),
    dateof_birth DATE,
    disb_by VARCHAR(100),
    disbursement_date DATE,
    gender_id VARCHAR(20),
    home_ownership VARCHAR(50),
    loan_status VARCHAR(50),
    nextmeetingdate DATE,
    product_code VARCHAR(50),
    grade VARCHAR(10),
    sub_grade VARCHAR(10),
    product_id VARCHAR(50),
    purpose_category VARCHAR(100),
    region_name VARCHAR(100),
    religion VARCHAR(50),
    verification_status VARCHAR(50),
    state_name VARCHAR(100),
    tranfer_logic VARCHAR(50),
    is_delinquent_loan VARCHAR(10),
    is_default_loan VARCHAR(10),
    delinq_2_yrs INT,
    application_type VARCHAR(50),
    loan_amount DECIMAL(15,2),
    funded_amount DECIMAL(15,2),
    funded_amount_inv DECIMAL(15,2),
    term VARCHAR(30),
    int_rate DECIMAL(5,2),
    total_pymnt DECIMAL(15,2),
    total_pymnt_inv DECIMAL(15,2),
    total_rec_prncp DECIMAL(15,2),
    total_fees DECIMAL(15,2),
    total_rrec_int DECIMAL(15,2),
    total_rec_late_fee DECIMAL(15,2),
    recoveries DECIMAL(15,2),
    collection_recovery_fee DECIMAL(15,2)
);

load data local infile 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Bank_Analytics.csv'
into table bank_db
character set latin1
fields terminated by ','
optionally enclosed by '"'
lines terminated by '\r\n'
ignore 1 rows
(
state_abbr,
account_id,
age,
bh_name,
bank_name,
branch_name,
caste,
center_id,
city,
client_id,
client_name,
close_client,
closed_date,
credif_officer_name,
dateof_birth,
disb_by,
disbursement_date,
gender_id,
home_ownership,
loan_status,
nextmeetingdate,
product_code,
grade,
sub_grade,
product_id,
purpose_category,
region_name,
religion,
verification_status,
state_name,
tranfer_logic,
is_delinquent_loan,
is_default_loan,
delinq_2_yrs,
application_type,
loan_amount,
funded_amount,
funded_amount_inv,
term,
int_rate,
total_pymnt,
total_pymnt_inv,
total_rec_prncp,
total_fees,
total_rrec_int,
total_rec_late_fee,
recoveries,
collection_recovery_fee
);

select * from bank_db;

# Analysis Queries

# Question 1: Total Loan Amount?

select
	concat(round(sum(loan_amount)/1000000,2),"M") as Total_Approved_Amount
from bank_db;

# Question 2: Total Loan Funded Amount?

select 
	concat(round(sum(funded_amount)/1000000,2),"M") as Total_loan_funded
from bank_db;

# Question 3: Total Number of Loans?

select
	concat(round(count(account_id)/1000,2),"K") as Total_Number_Loans
from bank_db;

# Question 4: Total Collection Amount?

select
	concat(round(sum(total_pymnt)/1000000,2),"M") as Total_Collection_Amount
from bank_db;

# Question 5: Total Interest Amount?

select
	concat(round(sum(total_rrec_int)/1000000,2),"M") as Total_Interest_Amount
from bank_db;

# Question 6: Branch wise Interest, Fees, and Total Revenue

select
distinct branch_name,
    round(avg( int_rate),2) as Avg_Branch_Interest,
    round(avg( total_fees),2) as Avg_Branch_Fees,
    concat(round(sum( total_pymnt_inv)/1000000,3),"M") as Total_Revenue
from bank_db
group by branch_name
order by sum(total_pymnt_inv) desc;

# Question 7: State Wise Loan?

select
	state_name,
    count(account_id) as total_number_of_Loans
from bank_db
group by state_name
order by total_number_of_loans desc;

# Question 8: Religion wise loan?

select
	religion,
    count(account_id) as Religion_wise_loan
from bank_db
group by religion
order by religion_wise_loan;

# Question 9: Product Group Wise Loan

select
	product_id,
    purpose_category,
    count(account_id) as Product_group_wise_loan
from bank_db
group by product_id, purpose_category
order by count(account_id) desc;

# Question 10: Disbursement Trend

with monthly_disbursement as
(
	select
		year(disbursement_date) as year,
        month(disbursement_date) as month_number,
        monthname(disbursement_date) as month_name,
        sum(loan_amount) as current_amount
	from bank_db
    group by year, month_number, month_name
    order by year, month_number, month_name
)
select
	year,
    month_number,
    month_name,
    current_amount,
    lead(current_amount) over(order by year, month_number, month_name) as next_month_amount,
    concat(round((lead(current_amount) over(order by year, month_number, month_name) - current_amount)/current_amount*100,2),"%") as difference
from monthly_disbursement;

# Question 11: Grade Wise Loan?

select
	grade,
    count(account_id) as Total_Loans
from bank_db
group by grade;

# Question 12: Count of Default Loans?

select
	is_default_loan,
	count(account_id) as Total_Loans
from bank_db
group by is_default_loan;

# Question 13: Count of Delinquent Client?

select
	is_delinquent_loan, 
	count(account_id) as Total_delinquent_clinet
from bank_db
group by is_delinquent_loan
order by count(account_id) desc;

# Question 14: Delinquent Loans Rate?

select
	count(account_id) as Total_loans,
    concat(round(sum(case when is_delinquent_loan = "Y" then 1 else 0 end)/count(account_id)*100,2),"%") as Percent_delinquecy_rate,
	concat(round(sum(case when is_delinquent_loan = "N" then 1 else 0 end)/count(account_id)*100,2),"%") as Percent_Not_delinquecy_rate
from bank_db;

# Question 15: Default Loans Rate?

select
	count(account_id) as Total_loans,
    concat(round(sum(case when is_default_loan = "Y" then 1 else 0 end)/count(account_id)*100,2),"%") as Percent_default_rate,
	concat(round(sum(case when is_default_loan = "N" then 1 else 0 end)/count(account_id)*100,2),"%") as Percent_Not_default_rate
from bank_db;

# Question 16: Status Wise Loan?

select
	loan_status,
    count(account_id) as Total_loans
from bank_db
group by loan_status
order by total_loans desc;

# Question 17: Age-Group Wise Loan?

select
	sum(case when age < 20 then 1 else 0 end) as between_0_20,
    sum(case when age < 30 and age >= 20 then 1 else 0 end) as between_21_30,
    sum(case when age < 40 and age >= 30 then 1 else 0 end) as between_31_40,
    sum(case when age >= 40 then 1 else 0 end) as more_than_41
from bank_db;

# Question 18: No Verified Loans?

select
	verification_status,
    count(account_id) as Total_loans
from bank_db
where verification_status = "Not Verified"
group by verification_status
order by total_loans desc;