DROP TABLE IF EXISTS Bookings;

create table Bookings
(
date date NOT NULL,
"time" time without time zone NOT NULL,
booking_id text NOT NULL,
booking_status text NOT NULL,
customer_id text NOT NULL,
vehicle_type character varying(20) NOT NULL,
pickup_location character varying(30) NOT NULL,
drop_location character varying(30) NOT NULL,
v_tat numeric,
c_tat numeric,
canceled_rides_by_customer text,
canceled_rides_by_driver text,
incomplete_rides character varying(5),
incomplete_rides_reason text,
booking_value numeric NOT NULL,
payment_method text,
ride_distance numeric NOT NULL,
driver_ratings numeric(2,1),
customer_rating numeric(2,1)
);

-- Use this exact command with your correct file path
COPY Bookings
FROM 'C:\Program Files\PostgreSQL\18\Bookings-100000-Rows.csv'
DELIMITER ','
CSV
HEADER
NULL AS 'null';


-- Q1. Retrieve all successful bookings:
-- Q2. Find the average ride distance for each vehicle type:
-- Q3. Get the total number of cancelled rides by customers:
-- Q4. List the top 5 customers who booked the highest number of rides:
-- Q5. Get the number of rides cancelled by drivers due to personal and car-related issues:
-- Q6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
-- Q7. Retrieve all rides where payment was made using UPI:
-- Q8. Find the average customer rating per vehicle type:
-- Q9. Calculate the total booking value of rides completed successfully:
-- Q10. List all incomplete rides along with the reason:



-- Q1. Retrieve all successful bookings?
SELECT * FROM BOOKINGS 
WHERE booking_status = 'Success';


-- Q2. Find the average ride distance for each vehicle type?
select vehicle_type, 
		round(avg(ride_distance), 2) as AVG_Dist
from bookings
group by 1;


-- Q3. Get the total number of cancelled rides by customers?
SELECT * FROM BOOKINGS 
where booking_status = 'Canceled by Customer';


-- Q4. List the top 5 customers who booked the highest number of rides?
SELECT customer_id,
	   count(booking_id) as total_rides
FROM BOOKINGS 
group by 1
order by 2 desc
limit 5;


-- Q5. Get the number of rides cancelled by drivers due to personal and car-related issues?
select * from bookings
where canceled_rides_by_driver = 'Personal & Car related issue';


-- Q6. Find the maximum and minimum driver ratings for Prime Sedan bookings?
SELECT 
    vehicle_type,
    MAX(driver_ratings) AS max_rating,
    MIN(driver_ratings) AS min_rating
FROM bookings
GROUP BY vehicle_type;


-- Q7. Retrieve all rides where payment was made using UPI?
select * from bookings
where payment_method = 'UPI';


-- Q8. Find the average customer rating per vehicle type?
select vehicle_type, round(avg(customer_rating),2) as Cust_Rating
from bookings
group by 1;


-- Q9. Calculate the total booking value of rides completed successfully?
select booking_status, sum(booking_value) as Total_value 
from bookings
where booking_status = 'Success'
group by 1;


-- Q10. List all incomplete rides along with the reason?
select * from bookings
where incomplete_rides = 'Yes'





