create database covid;
show databases;
use covid;
show tables;
select * from country_wise_latest;
-- total confirmed, deaths, recovered globally
select
sum(confirmed) as Total_Confirmed,
sum(Deaths) as Total_deaths,
sum(Recovered) as Total_recover,
sum(Active) as Total_actives
from country_wise_latest;

-- top 10 Countries by cases
SELECT `Country/Region`, Confirmed
FROM country_wise_latest
ORDER BY Confirmed DESC
LIMIT 10;

-- top 10 countries by Deaths
select `Country/Region`, Deaths
from country_wise_latest
order by Deaths desc
limit 10;

-- Recovery & Death Rate by Country
select `Country/Region`,
round((Recovered/confirmed) * 100, 2) as Recovery_Rate,
round((Deaths/Confirmed) * 100, 2) as Death_Rate
from country_wise_latest
order by Recovery_Rate desc;

--  Countries with Highest 1 week Growth
SELECT `Country/Region`, `1 week change`, `1 week % increase`
FROM country_wise_latest
ORDER BY `1 week change` DESC
LIMIT 10;
