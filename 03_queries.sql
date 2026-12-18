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

MY CODE
SELECT email FROM Users
WHERE user_id NOT IN( SELECT user_id FROM Managers);






/*E. SUBQUERY-BASED QUESTIONS*/
-------------------------------------------------------------------------------------------

/*1. Find all vehicles with a Rental Price per Day higher than the average price of all vehicles.*/

SELECT * FROM Vehicles
WHERE rental_price>(SELECT AVG(rental_price) FROM Vehicles);
