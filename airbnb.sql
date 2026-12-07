set search_path to airbnb

create table airbnb.airbnb_listings
(
id BIGINT,
listing_url TEXT,
name TEXT,
description TEXT,
host_id BIGINT,
host_name TEXT,
host_since TEXT,
host_location TEXT,
host_response_time TEXT,
host_response_rate TEXT,
host_acceptance_rate TEXT,
host_is_superhost TEXT,
host_listings_count INTEGER,
host_total_listings_count INTEGER,
host_verifications TEXT,
property_type TEXT,
room_type TEXT,
accommodates INTEGER,
bathrooms NUMERIC,
bathrooms_text TEXT,
bedrooms NUMERIC,
beds NUMERIC,
number_of_reviews INTEGER,
review_scores_rating NUMERIC
)

ALTER TABLE airbnb_listings
add column host_since_date DATE;

update airbnb_listings
SET host_since_date = to_date(host_since::TEXT,'DD/MM/YY');

create table airbnb_calendar
(
listing_id BIGINT,
date TEXT,
available TEXT,
price TEXT,
minimum_nights INTEGER,
maximum_nights INTEGER
)


alter table airbnb_calendar
alter column price TYPE NUMERIC(10,2)
using replace(replace(price,'$',''),',','') ::NUMERIC;


alter table airbnb_calendar
add column stay_date DATE;

update airbnb_calendar
SET  stay_date   = to_date(date,'yy-mm-dd');


create table airbnb_reviews
(
listing_id BIGINT,
id BIGINT,
date TEXT,
reviewer_id BIGINT,
reviewer_name TEXT,
comments TEXT
)


alter table airbnb_reviews
add column review_date DATE;


update airbnb_reviews
SET review_date = to_date(date,'yy-mm-dd');

-- Q.1.Calculate the total number of unique listings and unique property types.

select 
	count(distinct id) as listings,
	count(distinct property_type) as properties
from
(
select 
	id,
	property_type
from 
	airbnb_listings
group by 1,2
) a 

--Q.2. Identify the top 5 most common property types (wrt unique listings) and their respective counts.

select 
	property_type,
	count(distinct id) as listings
from 
	airbnb_listings
group by 1
order by 2 desc
limit 5

-- Question 2: Guest Ratings

--1. Calculate the average review score across all listings.

select 
	id,
	round(avg(review_scores_rating),2) as avg_rating
from 
	airbnb_listings
group by 1;

-- Question 3: Host Engagement

-- 1. Identify hosts managing more than 3 listings.

Select host_id, host_name,
	count(distinct id) as listings 
		from airbnb_listings
			group by 1, 2 
				having count(distinct id) > 3;

-- 2. Calculate the average review score for each host across their listings.

select host_id, 
	host_name,
		round(sum(number_of_reviews*review_scores_rating)/sum(number_of_reviews),2) as wt_avg_rating
		from airbnb_listings
		group by 1,2

--3.List hosts with at least 2 listings and an average review score below 4.0.

select host_id, 
	host_name,
		count(distinct id) as listings,
		round(sum(number_of_reviews*review_scores_rating)/sum(number_of_reviews),2) as wt_avg_rating
		from airbnb_listings
		group by host_id, 
	host_name
		having count(distinct id) >= 2
		and round(sum(number_of_reviews*review_scores_rating)/sum(number_of_reviews),2) < 4

-- Question 4: Booking Trends

-- 3. List all listings that were not booked at all in January 2024.

select listing_id
	from airbnb_calendar
		where stay_date between '2024-01-01' and '2024-01-31'
		group by listing_id
			having sum(case when available = 'f' then 1 else 0 end) = 0

-- Question 5: Pricing Patterns Across Property Types.

-- 1. Calculate the average price per night for each property type





-- 2. Identify the top 5 listings with the highest average price per night and their property type.

	select a.id as listing_id,
	a.property_type,
	round(avg(b.price),1) as avg_price
	from airbnb_listings a 
	join airbnb_calendar b 
	on a.id = b.listing_id
	group by 1, 2
	order by 3 desc
	limit 5

-- 3. Find property types with an average price below $150 per night.

	select 
		a.property_type,
			round(avg(b.price),1) as avg_price
			from airbnb_listings a 
				join airbnb_calendar b 
			on a.id = b.listing_id
				group by 1
			having avg(b.price) < 150


-- Question 6: Guest Review Insights

-- 1. Identify the top 10 reviewers by the total number of reviews submitted.

	select reviewer_id,
			reviewer_name,
				count(distinct id) as count_of_reviews
					from airbnb_reviews
					group by 1, 2
						order by count(distinct id) desc
							limit 10
-- 2.Calculate the average number of reviews per listing.

 select listing_id,
 count (id) as count_reviews
 from airbnb_reviews
 group by 1


 Select count(id) as reviews,
 count (distinct listing_id) as listings,
 count(id)/count (distinct listing_id) as avg_no_of_reviews
 from airbnb_reviews


-- 3. Identify all listings with no reviews in 2023.


select distinct a.id as listing_id
from airbnb_listings a 
left join 
(select listing_id from airbnb_reviews
where review_date between '2023-01-01' and '2023-12-31'
group by 1) b
on a.id = b.listing_id
where b.listing_id is NULL


-- Q. Rank all reviews submitted between '2015-01-01' and '2015-06-30' by their submission date. 


select listing_id,
review_date,
reviewer_name,
row_number() over (order by review_date desc) as rnk
from airbnb_reviews
where review_date between '2015-01-01' and '2015-06-30'

--Q. Calculate the total number of reviews received by each host across all their listings. 
-- Rank the hosts based on the total number of reviews. 


Select b.host_id,
	b.host_name,
	count(a.id) as reviews,
	dense_rank() over (order by count(a.id) desc) as rnk
	from airbnb_reviews a 
	join airbnb_listings b
	on a.listing_id = b.id
	group by 1,2



--Q. Calculate the total revenue for each listing by summing up the price for all available days.
-- Use a window function to rank the listings based on their total revenue in descending order. 

Select 
	listing_id,
		sum(price) as revenue,
		dense_rank() over (order by sum(price) desc) as drnk
		from airbnb_calendar
		where available = 't'
		group by listing_id


-- Q. Calculate the total summer revenue (June, July, and August) for each property type. 
-- Determine its percentile rank among all property types based on their revenue.

Select
	a.property_type,
	sum(price) as revenue,
	1- percent_rank() over (order by sum(price) desc) as rsum 
	from 
	airbnb_listings a
	join
	airbnb_calendar b 
	on a.id = b.listing_id
	where extract(month from b.stay_date) in (6,7,8)
	group by 1

-- For each listing, calculate the total revenue per year and determine its YoY growth as a percentage.
-- Use window functions to retrieve the previous year's revenue for each listing
-- and calculate the YoY growth. 
-- Finally, rank listings based on their YoY growth percentage to identify top-performing listings. 

with cte as (
	select listing_id,
	extract (year from stay_date) as yr,
	sum(price) as revenue,
	lag(sum(price)) over (partition by listing_id order by extract(year from stay_date) asc) as prev_rev
	from airbnb_calendar a
	group by 1,2)

select *, (revenue/prev_rev-1) as yoy_revenue,
dense_rank () over (order by round((revenue/prev_rev-1),2) desc) as drnk1 
from cte
where prev_rev is Not Null
and prev_rev > 0






