select * from sales;

select count(*) as Total_rows from sales;

select order_ID,count(*) from sales
group by order_ID
having count(*) >1;

select order_date, count(*) as unique_dates from sales
group by order_date
having unique_dates >1;

select distinct(customer_name) from sales;

select customer_name,sum(sales) as sales from sales
group by customer_name
union 
select "Total",sum(sales) from sales;

select sum(sales) as Total_sales from sales
where customer_name = "meera";

select customer_name,sum(sales) as Total_sales from sales
where Customer_Name = "meera"
group by Customer_Name;

select customer_name,sum(sales) as Total_sales from sales
group by Customer_Name
order by sum(sales) desc;

select product, sum(quantity) as Total_units,sum(sales) as Total_sales,sum(profit) as Total_profit
from sales
group by product
order by Total_sales desc;

select max(sales) from sales;

select distinct(sales) from sales
order by sales desc;

select customer_name,sales,profit from sales
where sales < (select max(sales) from sales) 
order by sales desc;

select quantity from sales 
order by quantity desc;

select * ,
case
when Quantity <1 then "No sales"
when Quantity <2 then "Started sales"
when Quantity <3 then "Medium sales"
else "Good sales"
end as sales_status
from sales;



select * from sales;

select payment_mode,count(*) as Total_payments,sum(sales) as Total_sales from sales
group by Payment_Mode
order by Total_sales desc;

select product,count(*) as Total,max(sales) as maximun_sale from sales
group by product;

select customer_id,customer_name,product, max(sales) over(partition by sales) as maximum_value 
from sales;






