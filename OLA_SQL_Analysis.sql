create database ola;
use ola;

select * from bookings; 

# 1. Retrieve all successful bookings:
Create view Success_Bookings as
select * from bookings where booking_status= "Success";

# 2. Find the average ride distance for each vehicle type:
Create view Ride_distance_Each_Vehicle as
Select Vehicle_Type ,avg(ride_distance) as AVG_Ride from bookings group by vehicle_type;

# 3. Get the total number of cancelled rides by customers:
create view Canceled_Rides_By_customers as
select count(*) as Cancelled_Ride_By_Customer from bookings where booking_Status= "Canceled by Customer";

# 4. List the top 5 customers who booked the highest number of rides:
Create View Top_5_Customer as
select customer_id, count(Booking_id) as Ride_Bookings from bookings group by customer_id order by Ride_bookings desc limit 5;

#5. Get the number of rides cancelled by drivers due to personal and car-related issues:
create view Rides_Canceled_by_drivers_P_C_issues as
Select count(*)   from bookings where Canceled_Rides_by_Driver="Personal & car related issue";

# 6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
Create View Max_Min_Driver_Rating  as
select max(Driver_Ratings) as Max_Ratings,Min(Driver_Ratings) as Min_Ratings from bookings where vehicle_type="Prime Sedan";

# 7. Retrieve all rides where payment was made using UPI:
Create view upi_payment as 
Select * from bookings where payment_method="UPI";

# 8. Find the average customer rating per vehicle type:
create view avg_cus_ratings as
select vehicle_type, avg(customer_rating) as avg_customer_rating from bookings group by vehicle_type;

# 9. Calculate the total booking value of rides completed successfully:
create view Total_sucessful_ride_value as
select sum(booking_value)as Total_sucessful_ride_value from bookings where booking_status="Success";

# 10. List all incomplete rides along with the reason:
Create view incomplete_rides_reason as
Select booking_id,incomplete_rides_reason from bookings where incomplete_rides="Yes";