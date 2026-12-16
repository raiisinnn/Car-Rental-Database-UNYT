CREATE TABLE Users (
                       user_id INT,
                       username VARCHAR(50) NOT NULL,
                       password VARCHAR(255) NOT NULL,
                       full_name VARCHAR(100) NOT NULL,
                       email VARCHAR(100) NOT NULL,

                       CONSTRAINT pk_users PRIMARY KEY (user_id),
                       CONSTRAINT uq_users_username UNIQUE (username),
                       CONSTRAINT uq_users_email UNIQUE (email)
);

CREATE TABLE Managers (
                          user_id INT,
                          hire_date DATE NOT NULL,

                          CONSTRAINT pk_managers PRIMARY KEY (user_id),
                          CONSTRAINT fk_managers_users FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Customers (
                           customer_id INT,
                           full_name VARCHAR(100) NOT NULL,
                           age INT NOT NULL,
                           phone VARCHAR(20) NOT NULL,
                           email VARCHAR(100) NOT NULL,
                           license_number VARCHAR(30) NOT NULL,

                           CONSTRAINT pk_customers PRIMARY KEY (customer_id),
                           CONSTRAINT uq_customers_email UNIQUE (email),
                           CONSTRAINT uq_customers_license UNIQUE (license_number),
                           CONSTRAINT chk_customers_age CHECK (age >= 18)
);

CREATE TABLE Vehicles (
                          vehicle_id INT,
                          license_plate VARCHAR(15) NOT NULL,
                          model VARCHAR(50) NOT NULL,
                          vehicle_type VARCHAR(30) NOT NULL,
                          rental_price DECIMAL(10,2) NOT NULL,
                          availability VARCHAR(15) NOT NULL,
                          maintenance_status VARCHAR(20) NOT NULL,

                          CONSTRAINT pk_vehicles PRIMARY KEY (vehicle_id),
                          CONSTRAINT uq_vehicles_plate UNIQUE (license_plate),
                          CONSTRAINT chk_vehicles_price CHECK (rental_price > 0),
                          CONSTRAINT chk_vehicles_availability CHECK (availability IN ('Available', 'Unavailable')),
                          CONSTRAINT chk_vehicles_maintenance CHECK (maintenance_status IN ('Good', 'Required', 'In Progress')),
                          CONSTRAINT chk_vehicles_status CHECK (maintenance_status = 'Good' OR availability = 'Unavailable')
);

CREATE TABLE Reservations (
                              reservation_id INT,
                              customer_id INT NOT NULL,
                              vehicle_id INT NOT NULL,
                              user_id INT NOT NULL,
                              start_date DATE NOT NULL,
                              end_date DATE NOT NULL,
                              return_date DATE,
                              total_cost DECIMAL(10,2) NOT NULL,
                              status VARCHAR(15) NOT NULL,

                              CONSTRAINT pk_reservations PRIMARY KEY (reservation_id),
                              CONSTRAINT fk_reservations_customers FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
                              CONSTRAINT fk_reservations_vehicles FOREIGN KEY (vehicle_id) REFERENCES Vehicles(vehicle_id),
                              CONSTRAINT fk_reservations_users FOREIGN KEY (user_id) REFERENCES Users(user_id),
                              CONSTRAINT chk_reservations_dates CHECK (end_date > start_date),
                              CONSTRAINT chk_reservations_return CHECK (return_date >= start_date),
                              CONSTRAINT chk_reservations_cost CHECK (total_cost >= 0),
                              CONSTRAINT chk_reservations_status CHECK (status IN ('Active', 'Completed', 'Canceled'))
);

CREATE TABLE Reports (
                         report_id INT,
                         report_name VARCHAR(100) NOT NULL,
                         report_type VARCHAR(30) NOT NULL,
                         description VARCHAR(255),
                         creation_date DATE NOT NULL,

                         CONSTRAINT pk_reports PRIMARY KEY (report_id),
                         CONSTRAINT uq_reports_name UNIQUE (report_name),
                         CONSTRAINT chk_reports_type CHECK (report_type IN ('Rental', 'Maintenance', 'Customer', 'Financial'))
);

CREATE TABLE Report_Views (
                              view_id INT,
                              user_id INT NOT NULL,
                              report_id INT NOT NULL,
                              view_date DATE NOT NULL,

                              CONSTRAINT pk_report_views PRIMARY KEY (view_id),
                              CONSTRAINT fk_report_views_managers FOREIGN KEY (user_id) REFERENCES Managers(user_id),
                              CONSTRAINT fk_report_views_reports FOREIGN KEY (report_id) REFERENCES Reports(report_id)
);
