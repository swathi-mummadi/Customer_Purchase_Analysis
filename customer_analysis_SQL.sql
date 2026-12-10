SELECT * FROM customer_behavior.customer;

select gender, sum(purchase_amount) as revenue from customer
group by gender;

select customer_id,purchase_amount from customer
where discount_applied='yes'
and purchase_amount>=(select avg(purchase_amount) from customer);

select item_purchased,avg(review_rating) from customer
group by item_purchased
order by avg(review_rating) desc
limit 5;

select shipping_type,avg(purchase_amount) from customer
where shipping_type in ('Standard', 'Express')
group by shipping_type;

select subscription_status,sum(purchase_amount) as Total_Revenue,count(customer_id) as Customer_Count,avg(purchase_amount)
from customer
group by subscription_status;

select item_purchased,
round(
	100*sum(case when discount_applied='Yes' then 1
		else 0 end )/count(*),2 )
        as discount_rate from customer
        group by item_purchased
        order by discount_rate desc
        limit 5;

with customer_type as (
	select customer_id,previous_purchases,
    case when previous_purchases=1 then 'New'
         when previous_purchases between 2 and 10 then 'Returning'
	else 'Loyal' end 
    as customer_segment
    from customer
    )
select customer_segment,
count(*) as Number_of_customer from customer_type
group by customer_segment;

with item_counts as (
	select item_purchased, category, count(customer_id ) as total_orders,
    row_number() over (partition by category order by count(customer_id) desc) as item_rank
    from customer
    group by category,item_purchased
)
select item_rank,item_purchased,category,total_orders from item_counts
where item_rank<=3;

select subscription_status,count(customer_id) as repeated_buyers from customer
where previous_purchases>5
group by subscription_status;

select age_group,sum(purchase_amount) as total_revenue from customer
group by age_group;



