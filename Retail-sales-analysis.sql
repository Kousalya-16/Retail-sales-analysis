-- DATABASE AND TABLE SETUP

use superstore;
select * from sales;
describe sales;
select count(*) from sales;
alter table sales 
rename to superstoreproject;
show tables;
select * from superstoreproject;
describe superstoreproject;

-- DATA CLEANING AND VALIDATION

-- CHECK DUPLICATE ORDER IDs

select orderid, count(*) as Duplicates from superstoreproject group by orderid having count(*) > 1;

-- CHECK TOTAL UNIQUE RECORDS

select count(*) as Totalcount from
 (
 select distinct * from superstoreproject) as UniqueData;

-- CHECK COMPLETE DUPLICATE ROWS

SELECT *,
COUNT(*) AS duplicate_count
FROM superstoreproject
GROUP BY
orderid,
orderdate,
shipdate,
shipmode,
customerid,
customername,
segment,
country,
city,
state,
postalcode,
region,
productid,
category,
subcategory,
productname,
sales,
quantity,
discount,
profit
HAVING COUNT(*) > 1;

-- CHECK NULL VALUES

SELECT
SUM(orderid IS NULL) AS orderid_nulls,
SUM(orderdate IS NULL) AS orderdate_nulls,
SUM(shipdate IS NULL) AS shipdate_nulls,
SUM(customerid IS NULL) AS customerid_nulls,
SUM(customername IS NULL) AS customername_nulls,
SUM(category IS NULL) AS category_nulls,
SUM(subcategory IS NULL) AS subcategory_nulls,
SUM(sales IS NULL) AS sales_nulls,
SUM(quantity IS NULL) AS quantity_nulls,
SUM(discount IS NULL) AS discount_nulls,
SUM(profit IS NULL) AS profit_nulls
FROM superstoreproject;

-- CHECK BLANK VALUES

SELECT
SUM(TRIM(orderid) = '') AS orderid_blank,
SUM(TRIM(orderdate) = '') AS orderdate_blank,
SUM(TRIM(shipdate) = '') AS shipdate_blank,
SUM(TRIM(shipmode) = '') AS shipmode_blank,
SUM(TRIM(customerid) = '') AS customerid_blank,
SUM(TRIM(customername) = '') AS customername_blank,
SUM(TRIM(segment) = '') AS segment_blank,
SUM(TRIM(country) = '') AS country_blank,
SUM(TRIM(city) = '') AS city_blank,
SUM(TRIM(state) = '') AS state_blank,
SUM(TRIM(region) = '') AS region_blank,
SUM(TRIM(productid) = '') AS productid_blank,
SUM(TRIM(category) = '') AS category_blank,
SUM(TRIM(subcategory) = '') AS subcategory_blank,
SUM(TRIM(productname) = '') AS productname_blank
FROM superstoreproject;

-- CHECK DATE FORMAT 

select orderdate, shipdate from superstoreproject;
select orderdate from superstoreproject where orderdate like "%/%";
select orderdate from superstoreproject where orderdate like "%-%";
select shipdate from superstoreproject where shipdate like "%/%";
select shipdate from superstoreproject where shipdate like "%-%";

-- CONVERT DATE COLUMNS

alter table superstoreproject
modify column orderdate DATE;
alter table superstoreproject
modify column shipdate DATE;
describe superstoreproject;

-- VALIDATE NUMERIC VALUES

SELECT
MIN(sales) AS MinSales,
MAX(sales) AS MaxSales,
MIN(quantity) AS MinQuantity,
MAX(quantity) AS MaxQuantity,
MIN(discount) AS MinDiscount,
MAX(discount) AS MaxDiscount,
MIN(profit) AS MinProfit,
MAX(profit) AS MaxProfit
FROM superstoreproject;

-- VALIDATE CATEGORICAL COLUMNS

select distinct category from Superstoreproject;
select distinct region from Superstoreproject;
select distinct segment from Superstoreproject;
select distinct subcategory from Superstoreproject;

-- SALES ANALYSIS

select category, sum(sales) as Totalsales from superstoreproject group by category;
select category, sum(Profit) as Totalprofit from superstoreproject group by category;
select category, count(Distinct orderid) as Totalorders from superstoreproject group by category;
select subcategory, sum(sales) as Totalsales from superstoreproject group by subcategory order by totalsales desc;
select Region, Sum(sales) as Totalsales from superstoreproject group by Region;
select State, Sum(sales) as Totalsales from superstoreproject group by State;
select Segment, Sum(sales) as Totalsales from superstoreproject group by Segment;
select subcategory, sum(profit) as Totalprofit from superstoreproject group by subcategory order by totalprofit desc;
select subcategory, count(Distinct orderid) as Totalorders from superstoreproject group by subcategory order by totalorders desc;
select Region, sum(profit) as TotalprofitR from superstoreproject group by region order by TotalprofitR;
select Region, count(distinct orderid) as TotalorderR from superstoreproject group by region order by TotalorderR;
select state, sum(profit) as TotalprofitS from superstoreproject group by state order by TotalprofitS Desc;
select Segment, Sum(profit) as TotalprofitSe from superstoreproject group by Segment order by TotalprofitSe Desc;
select Segment, count(distinct orderid) as TotalorderSe from superstoreproject group by Segment order by TotalorderSe Desc;

-- PRODUCT ANALYSIS

select productname, sum(sales) as Top10Sales from superstoreproject group by Productname order by Top10sales Desc limit 10;
select productname, sum(profit) as Top10profit from superstoreproject group by Productname order by Top10profit Desc limit 10;
select productname, category, sum(profit) as lossmaking from superstoreproject group by Productname, category order by lossmaking limit 10;

-- CUSTOMER ANALYSIS

select customername, sum(sales) as Customersales from superstoreproject group by customername order by Customersales desc limit 10;
select customername, sum(profit) as Customerprofit from superstoreproject group by customername order by Customerprofit desc limit 10;
select customername, count(Distinct orderid) as Totalorders from Superstoreproject group by Customername order by Totalorders desc;

-- SHIPPING ANALYSIS

select shipmode, sum(sales) as Salesbyshipmode from superstoreproject group by shipmode order by Salesbyshipmode desc;
select shipmode, sum(profit) as Profitbyshipmode from superstoreproject group by shipmode order by Profitbyshipmode Desc;
select shipmode, count(Distinct orderid) as ordersbyshipmode from superstoreproject group by shipmode order by ordersbyshipmode Desc;

-- TIME-SERIES ANALYSIS

Select Year(orderdate) as Orderyear, sum(sales) as Totalsales from superstoreproject group by Year(orderdate) order by Orderyear;
Select Year(orderdate) as Orderyear, sum(profit) as Totalprofit from superstoreproject group by Year(orderdate) order by Orderyear;
Select Year(orderdate) as Orderyear, count(Distinct orderid) as Totalorders from superstoreproject group by Year(orderdate) order by Orderyear;
select Monthname(orderdate) as Ordermonth, sum(sales) as Totalsales from superstoreproject group by Ordermonth, Month(orderdate) order by Month(orderdate);
select Monthname(orderdate) as Ordermonth, sum(profit) as Totalprofit from superstoreproject group by Ordermonth, Month(orderdate) order by Month(orderdate);
select Monthname(orderdate) as Ordermonth, count(Distinct Orderid) as Totalorders from superstoreproject group by Ordermonth, Month(orderdate) order by Month(orderdate);

-- DISCOUNT ANALYSIS

select category, avg(discount) as Avgdiscount from Superstoreproject group by category order by Avgdiscount;
select Region, avg(discount) as Avgdiscount from Superstoreproject group by Region order by Avgdiscount;
select discount, sum(sales) as Totalsales, sum(profit) as Totalprofit from superstoreproject group by discount order by discount;
