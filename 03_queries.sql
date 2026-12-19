/*TO DO ALL THE QUERIES REQUIERD */
-------------------------------------------------------------------------------------------
/*TO DO TILL 2026/12/21 AT LEAST 5 BASIC QUERIES, 3 JOIN AND AGGREGATE QUERIES, AND 2 SUB-QUERIES SELECTED FORM PROJECT REQUIREMENTS*/
-------------------------------------------------------------------------------------------


/*A. BASIC QUERIES*/
-------------------------------------------------------------------------------------------

/*1. Retrieve all the customer names and their license numbers from the Customers table.*/

SELECT full_name, license_number
FROM Customers;

/*2. Display the list of all available vehicles, including their Model, Type, and Rental Price per Day.*/

SELECT model, vehicle_type, rental_price
FROM Vehicles
WHERE availability = 'Available';


/*3. Find all managers' names and their authentication details from the Users table.*/

SELECT u.full_name, u.username, u.password FROM Users u
JOIN Managers m ON u.user_id = m.user_id;


/*4. Fetch the details of reservations made by a specific customer (e.g., "John Doe").*/

SELECT r.* FROM Reservations r
JOIN customers c ON r.customer_id = c.customer_id
WHERE full_name = 'Claire Dubois';


/*5. Retrieve the email addresses of all users who are not managers.*/

SELECT email FROM Users
WHERE user_id NOT IN( SELECT user_id FROM Managers);



/* Join and Aggregation Queries (Section C)*/
-----------------------------------------------------------------------------------------


/* 1. Write a query to fetch a report showing each customer’s name, the vehicles they rented,
and the total cost.

I added start_date and end_date for a better understanding of total_cost in comparison to length of rental
*/


select c.full_name as Customer_name, v.model as Vehicle, v.license_plate,
       r.start_date, r.end_date, r.total_cost
from reservations r
join customers c on r.customer_id = c.customer_id
join vehicles v on r.vehicle_id = v.vehicle_id
where r.status != 'Canceled'
order by c.full_name, r.start_date;


/* 2. Calculate the total revenue generated from vehicle rentals.

   Excludes undergoing rentals, as those aren't a part of current revenue
*/

select sum(reservations.total_cost) as total_revenue
from reservations
where status = 'Completed';

/* 3. Find the vehicle with the highest number of reservations.

   I looked up the way to get only the highest as it didn't occur to me
   fetch first (num) rows with ties does exactly that
 */


select v.vehicle_id, v.model, v.license_plate, count(*) as Total_Reservations
from vehicles v
join reservations r on v.vehicle_id = r.vehicle_id
group by v.vehicle_id
order by count(*) Desc
fetch first 1 row with ties;


/*E. SUBQUERY-BASED QUESTIONS*/
-------------------------------------------------------------------------------------------

/*1. Find all vehicles with a Rental Price per Day higher than the average price of all vehicles.*/

SELECT * FROM Vehicles
WHERE rental_price>(SELECT AVG(rental_price) FROM Vehicles);


/* 2. Retrieve the details of the customer(s) who made the most expensive reservation.

   This one was cool since it needed a double subquery.
*/

select *
from customers
where customer_id in (select customer_id
                      from reservations r
                      where r.total_cost = (select max(total_cost)
                                            from reservations))
;
