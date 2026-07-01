Create database Healthcare_Claims; 
Use Healthcare_Claims;
Create table Insurance_Claims(
age int, 
sex varchar(50), 
bmi decimal (10.2), 
children varchar(50), 
smoker varchar(50), 
region varchar(50),
charges decimal (10,2),
Age_Group varchar(50),
BMI_Category varchar(50),
Claim_Category varchar(50)
);
Use Healthcare_Claims;
select * from Insurance_Claims
limit 10;

select count(*) AS Total_Records from Insurance_Claims;

select avg(charges) AS Average_Claim_Cost from Insurance_Claims; 

Select sum(charges) AS Total_Claim_Cost From Insurance_Claims; 

-- smoker VS nonsmokers

select smoker, count(*) as customer_count, avg(charges) as average_claim
from Insurance_Claims
group by smoker;

-- Averge  claim by region 
select region, avg(charges) as average_claim from Insurance_Claims
group by region
order by average_claim desc; 

-- Average claim by age group 
select Age_Group, avg(charges) as average_claim from Insurance_Claims
group by Age_Group; 

-- average claim by bmi category

select BMI_Category, avg(charges) from Insurance_Claims
group by BMI_Category;

-- How many patients are there that have high cost insurance claims

select count(*) as High_Cost_Claims from Insurance_Claims 
where Claim_Category = "High";

-- Top 10 Most Expensive Claims
select age, sex, bmi, charges from insurance_claims
order by charges desc
limit 10; 

-- Senior analysis 
select age, sex, smoker, bmi, charges from insurace_claims
where Age_Group = 'Senior' and smoker = 'yes' 
order by charges desc; 

select age, sex, bmi, charges from insurance_claims
order by charges desc
limit 10;

-- Regional distribution 
select region, count(*) as customer_per_region
from insurance_claims
group by region;

-- Fraud Indicator
select age,sex, smoker, bmi, charges from insurance_claims
where charges > 30000
order by charges desc;

-- min, max, avg claim cost 
select min(charges) as min_cost, max(charges) as max_cost, avg(charges) as avg_cost 
from insurance_claims; 

-- Total cost 
select sex, count(*) from insurance_claims
group by sex;

-- Avg claim by sex
select sex, avg(charges) from insurance_claims
group by sex; 

-- Avg bmi by smoking status 
select smoker, avg(bmi) from insurance_claims
group by smoker; 

-- count per each bmi category
select BMI_Category, count(*) from insurance_claims
group by BMI_Category; 

-- Count of customers in each claim category 
select Claim_Category, count(*) from insurance_claims
group by Claim_Category;  

-- Top five youngest customers with highest claims
select * from insurance_claims
order by charges desc, age asc 
limit 5;  

-- smokers with obese bmi
select * from insurance_claims
where smoker = 'yes' and BMI_Category = 'obese'; 

-- Region with the highest total claim amount
select region, sum(charges) from insurance_claims
group by region 
order by sum(charges) desc; 

-- Customers  above all average claims 
select * from insurance_claims 
where charges > (
select avg(charges) from insurance_claims
);

-- Highest claim in each region
select region, max(charges) as highest_claims from insurance_claims
group by region; 

-- % of customers who smoke 
select round(
100* sum(case when smoker = 'yes' then 1 else 0 end) / count(*),2 
) as percentage_smokers from insurance_claims; 

-- customers older than 50 with above average claims
select * from insurance_claims
where age > 50 and charges > (select avg(charges) from insurance_claims); 

-- creat risk lables based on charges 
select age, charges, 
case 
when charges < 5000 then 'Low risk'
when charges < 15000 then 'Medium risk' 
else 'High risk' 
end as risk_level 
from insurance_claims; 

-- Summary dashboard query 
select count(*) as total_customers,
avg(charges) as avg_claims,
max(charges) as highest_claim,
min(charges) as lowest_claim,
sum(charges) as total_claim
from insurance_claims; 