Create database project;
use project;

drop table if exists restaurants;

Create table restaurants(
Restaurant_ID INT,
Restaurant_Name VARCHAR(255),
Country_Code INT,
Restaurant_City VARCHAR(100),
Restaurant_Address text,
Restaurant_Area varchar(255),
Locality_Verbose varchar(255),
Longitude decimal(10,6),
Latitude decimal(10,6),
Food_categories varchar(255),
Average_Meal_Cost int,
Currency varchar(100),
Table_booking_Status varchar(20),
Online_delivery_availability varchar(20),
Delivering_Status varchar(20),
Switch_to_order_menu varchar(20),
Price_range int,
Customer_rating decimal(3,2),
Rating_color varchar(20),
Rating_text varchar(20),
Number_of_customer_votes int 
);

-- 1. Display all restaurants
select * from restaurants;

-- 2.Display restaurant names and cities
select restaurant_name,restaurant_city from restaurants;

-- 3.Find restaurants in New Delhi
select * from restaurants
where restaurant_city = 'New Delhi';

-- 4.Find restaurants with ratings greater than 4
select restaurant_name,customer_rating from restaurants
where customer_rating > 4;

-- 5.Find restaurants offering online delivery
SELECT Restaurant_name,Restaurant_city
FROM restaurants
WHERE Online_delivery_availability = 'Yes';

-- 6.the top 10 highest-rated restaurants.
select Restaurant_name,Restaurant_city,Customer_rating
FROM restaurants
order by customer_rating desc
limit 10;

-- 7.Find the average Resturant name city wise restaurant rating.
select Restaurant_name,Restaurant_city, avg(customer_rating) as Average_Rating
from restaurants
group by Restaurant_name,Restaurant_city;

-- 8.Find the average restaurant rating.
select avg(customer_rating) as Average_Rating
from restaurants;

-- 9.Find the total restaurants in each city
select restaurant_city,count(*) as total_restaurant
from restaurants
group by restaurant_city;

-- 10.Find the average meal cost in each city
select restaurant_city, avg(average_meal_cost) as Average_cost
from restaurants
group by restaurant_city;

-- 11.Find cities having more than 50 restaurants
select restaurant_city,count(*) as total_restaurant
from restaurants
group by restaurant_city
having total_restaurant >50;

-- 12.Find the second-highest restaurant rating.
select max(customer_rating) as 2nd_Highest_rating
from restaurants
Where customer_rating < ( select max(customer_rating) from restaurants);

-- 13.Find the top 3 highest-rated restaurants in each city.
select * 
From (select restaurant_name,
			 restaurant_city,
             customer_rating,
             dense_rank() over(
				partition by restaurant_city 
			    order by customer_rating desc
                ) as ranking
       from restaurants
) as ranked
where ranking <=3;

-- 14.Find duplicate restaurant IDs.
select Restaurant_ID, count(*) as duplicate_count
from restaurants
group by Restaurant_ID
having duplicate_count >1;

-- 15.Find restaurants with missing ratings.
SELECT restaurant_name, restaurant_city, customer_rating
FROM restaurants
WHERE customer_rating IS NULL;

-- 16.Find cities with the highest average ratings.
SELECT restaurant_city,
       AVG(customer_rating) AS avg_rating
FROM restaurants
GROUP BY restaurant_city
ORDER BY avg_rating DESC
LIMIT 5;

-- 17.Compare online delivery and table booking availability.
SELECT Online_delivery_availability,
       Table_booking_Status,
       COUNT(*) AS total_restaurants
FROM restaurants
GROUP BY Online_delivery_availability, Table_booking_Status
ORDER BY total_restaurants DESC;