create database projects;
use projects;
show tables;
select * from Retail_Sales;
alter table Retail_Sales change ï»¿transactions_id transactions_id int primary key;
select * from Retail_Sales 
where 
		transactions_id is NULL or 
        sale_date is null or 
        sale_time is null or 
        price_per_unit is null or 
        cogs is null or 
        total_sale is null;
-- data exploration

-- how many customers we have?
select count(customer_id) from Retail_Sales;
-- total distinct customers?
select count(distinct customer_id) from Retail_Sales;


-- How Many transactions we have?
select count(distinct transactions_id) as count from Retail_Sales;

-- how many sales we have?
select count(*) as total_sales from Retail_Sales;

-- total distinct categories
select distinct category from Retail_Sales;

-- Business key problems
-- 1.write a query to retrieve all columns for sales made on '2022-11-05'
select * from Retail_Sales where sale_date='2022-11-05';
-- 2.write query to retrieve all transactions where the category is clothing and the quantity sold is more than 10 in month nov-2022
select * from Retail_Sales where category='clothing' and date_format(sale_date,'%Y-%m')='2022-11' and quantiy>=4;
-- 3.Write query to calculate total sales for each category
select category,sum(total_sale) as net_sale,count(*) as total_orders from Retail_Sales group by category;
-- 4.Write query to find the average age of customers who purchased items from the beauty category
select round(avg(age),2) as average_age from Retail_Sales where category='beauty';
-- 5. Write query to find all transactions where the total_sale is greater than 1000
select * from Retail_Sales where total_sale>1000;
-- 6.write query to find the total number of transactions made by each gender in each category
select category,gender,count(transactions_id) as total_transactions from Retail_Sales group by category,gender;
-- 7.Write a query to calculate average sale for each month. find out best selling month in each year

SELECT *
FROM (
    SELECT
        EXTRACT(YEAR FROM sale_date) AS year,
        EXTRACT(MONTH FROM sale_date) AS month,
        AVG(total_sale) AS avg_sale,
        rank() OVER (
            PARTITION BY EXTRACT(YEAR FROM sale_date)
            ORDER BY AVG(total_sale) DESC
        ) AS sales_rank
    FROM Retail_Sales
    GROUP BY
        EXTRACT(YEAR FROM sale_date),
        EXTRACT(MONTH FROM sale_date)
) AS t1
WHERE sales_rank = 1;

-- 8.write query to find the top 5 customers based on the highest total sales
select customer_id,sum(total_sale) as total from Retail_Sales group by customer_id order by total desc limit 5 ;

-- 9.write query to find the number of unique customers who purchased items from each category
select category,count(distinct customer_id) as unique_customers from Retail_Sales group by 1;

-- 10.write a query to create each shift and number of orders(example morning<=12 afternoon between 12&17,evening>17)
with hourly_sale 
as
(
select *,
	case
    when extract(hour from sale_time)<12 then 'morning'
    when  extract(hour from sale_time) between 12 and 17 then 'afternoon'
    else 'evening'
    end as shift
from Retail_Sales
)
select shift,count(*) from hourly_sale group by shift;