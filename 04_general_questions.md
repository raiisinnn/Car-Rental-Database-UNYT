###  **Section C Questions**


* These questions are related to the ER (Entity Relations) diagram of the Database



> Question 1:
> 
> * How are 'Users' and 'Managers' related in the schema? What does "Is A" represent?
>
> 
> The table users and the table managers are connected via their user_id.
> In the users table the user_id is the primary key, while in the managers table it is
> both a foreign and primary key.
> 
> Each record from table Managers must already be a user, which means every manager is a user, but the user does not have to be a manager.
> 
> The relationship is of a One-to-One connection, where we use "Is A" to signify Inheritance. The managers inherit all the fields of the users they are based on and adds specific info only applicable to them.
> 
> 

> Question 2:
> 
> * What is the purpose of the "Rent" and "Return" relationships
> 
> Rent (Done through the reservations table) records all important information about the process of the rental. It keeps the customer who took the vehicle (as a foreign key), that vehicles information, including its price (as a foreign key), the initialization date and the date the rent is due to end.
> 
> Return (Also in the reservations table) tracks whether the vehicle returned on time, the total cost of the rental and its status (If the status is active or cancelled, the return date is kept as NULL)
> 
> Comparing the actual return date with the rental end date will allow you to see which customer had a late return and 
> determine any applicable sanctions in due.
> 
> 

> Question 3: 
> * Explain the significance of the Vehicle ID and Maintenance Status attributes in the
> 'Vehicles' table.
> 
> The vehicle ID is the unique value assigned to each individual vehicle, which can be used as its identifier both during
> data analysis and query creation/utilization. It basically makes accessing a specific vehicles information much more 
> convenient and quicker.
> 
> maintenance_status can be used as a identifier for the vehicles general state. You can use it to view if a certain 
> vehicle needs to be sidelined for repairs (via Check constraint, they are automatically sidelined), or to view vehicles currently undergoing it, or even to see which vehicles
> are operating normally.
> 
> 

> Question 4:
> 
> * Describe the relationship between 'Customers' and 'Reservations' in the system.
> 
> The relationship is of a One-to-Many type. A customers can have as many reservations as they wish, but each reservation belongs only to a single customer.
> 

> Question 5:
> * What reports can be generated, and how are they useful to the manager?
> 
> In the reports table, all reports that can be made are found.
> 
> You can make Rental reports: This allows the manager to see demand and how many vehicles are out (being used).
>
> You can make Maintenance Reports: These allow for the scheduling of repairs of various vehicles.
> 
> Customer Reports: Allows viewing of all customer related data. Viewing most loyal customers, viewing past rentals for each customer.
> 
> Financial Reports: Allows for tracking general income and information, viewing which vehicles were the most profitable, and making financial decisions based on the data.