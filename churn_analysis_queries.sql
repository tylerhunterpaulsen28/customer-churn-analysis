--========================================================--
--Customer Churn Analysis
--by Tyler Paulsen
--========================================================--
--1. Churn % in relation to tenure timeframe

select 
case
when cast( tenure as integer) <=6 then '0-6 months'
when cast (tenure as integer) <=12 then '7-12 months'
else '12+months'
end as tenure_timeframe,
round(100.0*sum(case when Churn ='Yes' then 1 else 0 end)/count(*),2) as churn_percentage,
sum(case when churn ='Yes' then 1 else 0 end) as customers_churned
 from telco_churn
 group by tenure_timeframe
 order by churn_percentage desc
 
--2. Churn related to contract type and timeframe

select 
case
when cast( tenure as integer) <=6 then '0-6 months'
when cast (tenure as integer) <=12 then '7-12 months'
else '12+months'
end as tenure_timeframe,
round(100.0*sum(case when Churn ='Yes' then 1 else 0 end)/count(*),2) as churn_percentage,
sum(case when churn ='Yes' then 1 else 0 end) as customers_churned, Contract
 from telco_churn
 
group by tenure_timeframe, Contract
order by churn_percentage desc




--3. Churn based on timeframe and price bracket

select 
case
when cast( tenure as integer) <=6 then '0-6 months'
when cast (tenure as integer) <=12 then '7-12 months'
else '12+months'
end as tenure_timeframe,
round(100.0*sum(case when Churn ='Yes' then 1 else 0 end)/count(*),2) as churn_percentage,
sum(case when churn ='Yes' then 1 else 0 end) as customers_churned, Contract, count(*) as total_customers,
case
when cast(MonthlyCharges as real) <36 then 'low price'
when cast(MonthlyCharges as real) <90 then 'mid price'
else 'high price'
end as price_bracket
 from telco_churn
 
group by tenure_timeframe, Contract, price_bracket
order by churn_percentage desc