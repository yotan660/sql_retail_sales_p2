-- create a database
create database sql_project_p2;

use sql_project_p2;

-- create table
drop table if exists retail_sales;
create	 table retail_sales
			(
				transactions_id INT primary key,
				sale_date date,
				sale_time time,
				customer_id int,
				gender varchar(15),
				age	int,
				category varchar(20),
				quantiy	int,
				price_per_unit float,
				cogs float,
				total_sale float
            );
            
describe retail_sales;
show tables;

select count(*) from org_merged.retail_sales;

select * from org_merged.retail_sales;

-- DATA CLEANING ---

select * from org_merged.retail_sales
where 
	transactions_id is null
    or
    sale_date is null
    or
    sale_time is null
    or
    customer_id is null
    or
    gender is null
    or
    age is null
    or
    category is null
    or
    quantiy is null
    or
    price_per_unit is null
    or
    cogs is null
    or
    total_sale is null;
    
  delete from  org_merged.retail_sales
  where 
	transactions_id is null
    or
    sale_date is null
    or
    sale_time is null
    or
    customer_id is null
    or
    gender is null
    or
    age is null
    or
    category is null
    or
    quantiy is null
    or
    price_per_unit is null
    or
    cogs is null
    or
    total_sale is null;
    
    
    -- DATA EPLORATION ---
    
   -- HOW MANY SALES, customer, catagories, WE HAVE
   
   select count(*) total_sales from org_merged.retail_sales;
    select count(distinct customer_id) from org_merged.retail_sales;
    select count(distinct category) from org_merged.retail_sales;
    
   -- Data Analysis & Business Key problems and answers
   
  -- q1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
  -- q2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022:
  -- q3 Write a SQL query to calculate the total sales (total_sale) for each category.
  -- q4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
  -- q5 Write a SQL query to find all transactions where the total_sale is greater than 1000
  -- q6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category
  -- q7Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
  -- q8 Write a SQL query to find the top 5 customers based on the highest total sales 
  -- q9 Write a SQL query to find the number of unique customers who purchased items from each category
  -- q10 Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17)
   
  -- q1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
  select * from  org_merged.retail_sales
  where sale_date = "2022-11-05";
  
    -- q2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022:
select *
from org_merged.retail_sales
where category = "clothing"
		and
        sale_date >= '2022-11-01'
        and
        sale_date < '2022-12-01'
        and
        quantiy >= 4;
    
	-- q3 Write a SQL query to calculate the total sales (total_sale) for each category.
     select 
		category, 
        sum(total_sale) Total_Sale,
		count(*) as Total_Quantity
	from org_merged.retail_sales
	group by category;
     
   -- q4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.   
   select  round(avg(age)) Average_age, category
   from  org_merged.retail_sales
   where category = 'Beauty';
     
   -- q5 Write a SQL query to find all transactions where the total_sale is greater than 1000    
   select * 
   from  org_merged.retail_sales
   where total_sale > 1000;
	
 -- q6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category    
    select category, gender,
		count(*) as Transaction_Id
	 from  org_merged.retail_sales
     group by category, gender
     order by 1;
     
	 -- q7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
   -- RRR EEE DDD OOO ____
 
select 
		year,
        month,
        avg_sale
from
(
	 select
			extract(year from sale_date) as year,
			extract(month from sale_date) as month,
				-- year(sale_date),
				-- month(sale_date),
			round(avg(total_sale)) as avg_sale,
			rank() over(partition by extract(year from sale_date) order by avg(total_sale)) as rank
	from  org_merged.retail_sales
	group by 1, 2
 )   as ti
 where rank = 1;
    
   -- q8 Write a SQL query to find the top 5 customers based on the highest total sales  
    select * from  org_merged.retail_sales;
  select
		customer_id,
        sum(total_sale) Highest_Sale
        from  org_merged.retail_sales
       group by 1
       order by 2 desc
       limit 5;


-- q9 Write a SQL query to find the number of unique customers who purchased items from each category

select  category,
		count(distinct(customer_id)) as number_of_unique_customer
from  org_merged.retail_sales
group by category;

 -- q10 Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17)
 
 with hourly_sale
 as
 (
 select * ,
	case
		when extract(hour from sale_time) < 12 then 'Morning'
        when extract(hour from sale_time) between 12 and  18 then 'Afternoon'
        else 'Evening'
	end as shift
from  org_merged.retail_sales
)		
select
	shift,
    count(*) as total_orders
from hourly_sale
group by shift;

--- End of Project



















