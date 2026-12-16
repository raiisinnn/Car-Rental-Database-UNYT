INSERT INTO Users (user_id, username, password, full_name, email)
VALUES
    (1, 'rbrooks', 'DemoOnly01', 'Rachel Brooks', 'rachel.brooks@example.com'),
    (2, 'dtremblay', 'DemoOnly02', 'Daniel Tremblay', 'daniel.tremblay@example.com'),
    (3, 'emiller', 'DemoOnly03', 'Ethan Miller', 'ethan.miller@example.com'),
    (4, 'cmartin', 'DemoOnly04', 'Chloe Martin', 'chloe.martin@example.com'),
    (5, 'mjohnson', 'DemoOnly05', 'Marcus Johnson', 'marcus.johnson@example.com'),
    (6, 'ochen', 'DemoOnly06', 'Olivia Chen', 'olivia.chen@example.com');

INSERT INTO Managers (user_id, hire_date)
VALUES
    (1, DATE '2020-05-12'),
    (2, DATE '2022-09-06');

INSERT INTO Customers (customer_id, full_name, age, phone, email, license_number)
VALUES
    (1, 'John Doe', 33, '+1-416-555-0101', 'john.doe@example.com', 'DL240101'),
    (2, 'Amelia Parker', 28, '+1-416-555-0102', 'amelia.parker@example.com', 'DL240102'),
    (3, 'Noah Wilson', 46, '+1-416-555-0103', 'noah.wilson@example.com', 'DL240103'),
    (4, 'Sofia Garcia', 35, '+1-416-555-0104', 'sofia.garcia@example.com', 'DL240104'),
    (5, 'Liam Brown', 25, '+1-416-555-0105', 'liam.brown@example.com', 'DL240105'),
    (6, 'Grace Kim', 52, '+1-416-555-0106', 'grace.kim@example.com', 'DL240106'),
    (7, 'Lucas Roy', 38, '+1-416-555-0107', 'lucas.roy@example.com', 'DL240107'),
    (8, 'Ava Thompson', 23, '+1-416-555-0108', 'ava.thompson@example.com', 'DL240108'),
    (9, 'Caleb Davis', 41, '+1-416-555-0109', 'caleb.davis@example.com', 'DL240109'),
    (10, 'Maya Patel', 32, '+1-416-555-0110', 'maya.patel@example.com', 'DL240110'),
    (11, 'Jack Anderson', 27, '+1-416-555-0111', 'jack.anderson@example.com', 'DL240111'),
    (12, 'Isabella Rossi', 54, '+1-416-555-0112', 'isabella.rossi@example.com', 'DL240112'),
    (13, 'Owen Taylor', 29, '+1-416-555-0113', 'owen.taylor@example.com', 'DL240113'),
    (14, 'Leah Nguyen', 31, '+1-416-555-0114', 'leah.nguyen@example.com', 'DL240114'),
    (15, 'Henry Cooper', 49, '+1-416-555-0115', 'henry.cooper@example.com', 'DL240115'),
    (16, 'Claire Dubois', 44, '+1-416-555-0116', 'claire.dubois@example.com', 'DL240116'),
    (17, 'Adam Scott', 26, '+1-416-555-0117', 'adam.scott@example.com', 'DL240117'),
    (18, 'Nora Bennett', 37, '+1-416-555-0118', 'nora.bennett@example.com', 'DL240118'),
    (19, 'Julian Flores', 58, '+1-416-555-0119', 'julian.flores@example.com', 'DL240119'),
    (20, 'Sarah White', 30, '+1-416-555-0120', 'sarah.white@example.com', 'DL240120');

INSERT INTO Vehicles (vehicle_id, license_plate, model, vehicle_type, rental_price, availability, maintenance_status)
VALUES
    (1, 'KTR-5821', 'Toyota Corolla', 'Sedan', 45.00, 'Available', 'Good'),
    (2, 'BMX-7394', 'Honda CR-V', 'SUV', 79.00, 'Unavailable', 'Good'),
    (3, 'JPL-2846', 'Ford Mustang', 'Coupe', 125.00, 'Unavailable', 'Required'),
    (4, 'NWD-9163', 'Toyota Sienna', 'Minivan', 95.00, 'Available', 'Good'),
    (5, 'FRC-4728', 'BMW X5', 'SUV', 165.00, 'Available', 'Good'),
    (6, 'HTS-3057', 'Honda Civic', 'Sedan', 49.50, 'Available', 'Good'),
    (7, 'VKL-8612', 'Ford F-150', 'Pickup', 115.00, 'Unavailable', 'In Progress'),
    (8, 'DPN-6295', 'Mazda CX-5', 'SUV', 82.00, 'Available', 'Good'),
    (9, 'RWB-1438', 'Kia Rio', 'Hatchback', 39.00, 'Available', 'Good'),
    (10, 'MGT-9572', 'Audi A4', 'Sedan', 119.00, 'Available', 'Good'),
    (11, 'XLC-3841', 'Toyota RAV4', 'SUV', 85.00, 'Unavailable', 'Good'),
    (12, 'PHS-7264', 'Chevrolet Malibu', 'Sedan', 58.00, 'Available', 'Good'),
    (13, 'ZRK-5189', 'Jeep Wrangler', 'SUV', 110.00, 'Available', 'Good'),
    (14, 'GNV-2637', 'Chrysler Pacifica', 'Minivan', 99.00, 'Available', 'Good'),
    (15, 'TBD-8046', 'Hyundai Elantra', 'Sedan', 48.00, 'Available', 'Good'),
    (16, 'LXF-3975', 'Tesla Model 3', 'Sedan', 105.00, 'Unavailable', 'Good'),
    (17, 'QMP-6419', 'Subaru Outback', 'Wagon', 87.00, 'Available', 'Good'),
    (18, 'CKR-5826', 'Ford Explorer', 'SUV', 104.00, 'Available', 'Good'),
    (19, 'WHT-1934', 'Toyota Corolla', 'Sedan', 45.00, 'Available', 'Good'),
    (20, 'JDS-8751', 'Honda Civic', 'Sedan', 49.50, 'Available', 'Good'),
    (21, 'BVL-4263', 'Nissan Sentra', 'Sedan', 46.00, 'Available', 'Good'),
    (22, 'RKM-7092', 'Volkswagen Golf', 'Hatchback', 55.00, 'Available', 'Good'),
    (23, 'NFX-3518', 'Mazda MX-5', 'Convertible', 118.00, 'Unavailable', 'Required'),
    (24, 'HJP-9647', 'Kia Sportage', 'SUV', 76.00, 'Available', 'Good'),
    (25, 'YTC-2475', 'Ford Transit', 'Van', 120.00, 'Available', 'Good'),
    (26, 'DRL-6139', 'Toyota Tacoma', 'Pickup', 98.00, 'Available', 'Good'),
    (27, 'KWS-4821', 'Chevrolet Tahoe', 'SUV', 145.00, 'Available', 'Good'),
    (28, 'FNM-8376', 'BMW 330i', 'Sedan', 130.00, 'Available', 'Good'),
    (29, 'XPT-1592', 'Hyundai Tucson', 'SUV', 74.00, 'Available', 'Good'),
    (30, 'MLB-6943', 'Honda Odyssey', 'Minivan', 97.00, 'Available', 'Good'),
    (31, 'VRS-3278', 'Nissan Rogue', 'SUV', 78.00, 'Unavailable', 'In Progress'),
    (32, 'GKD-9516', 'Lexus RX', 'SUV', 149.00, 'Available', 'Good'),
    (33, 'PWC-2684', 'Toyota Camry', 'Sedan', 62.00, 'Available', 'Good'),
    (34, 'TSN-7439', 'Ford Escape', 'SUV', 72.00, 'Available', 'Good'),
    (35, 'ZHM-5162', 'Dodge Charger', 'Sedan', 108.00, 'Available', 'Good');

INSERT INTO Reservations (reservation_id, customer_id, vehicle_id, user_id, start_date, end_date, return_date, total_cost, status)
VALUES
    (1, 1, 1, 3, DATE '2026-01-10', DATE '2026-01-15', DATE '2026-01-15', 225.00, 'Completed'),
    (2, 2, 2, 4, DATE '2026-02-14', DATE '2026-02-26', DATE '2026-02-26', 948.00, 'Completed'),
    (3, 3, 3, 5, DATE '2026-03-08', DATE '2026-03-12', DATE '2026-03-12', 500.00, 'Completed'),
    (4, 1, 4, 6, DATE '2026-04-02', DATE '2026-04-09', DATE '2026-04-09', 665.00, 'Completed'),
    (5, 4, 5, 1, DATE '2026-05-12', DATE '2026-05-26', DATE '2026-05-26', 2310.00, 'Completed'),
    (6, 5, 6, 3, DATE '2026-06-11', DATE '2026-06-14', DATE '2026-06-14', 148.50, 'Completed'),
    (7, 2, 1, 4, DATE '2026-07-01', DATE '2026-07-07', DATE '2026-07-07', 270.00, 'Completed'),
    (8, 6, 7, 5, DATE '2026-07-19', DATE '2026-07-24', DATE '2026-07-25', 575.00, 'Completed'),
    (9, 7, 8, 2, DATE '2026-08-10', DATE '2026-08-18', DATE '2026-08-18', 656.00, 'Completed'),
    (10, 1, 3, 6, DATE '2026-09-09', DATE '2026-09-12', DATE '2026-09-12', 375.00, 'Completed'),
    (11, 8, 9, 3, DATE '2026-10-03', DATE '2026-10-12', DATE '2026-10-12', 351.00, 'Completed'),
    (12, 3, 10, 4, DATE '2026-10-14', DATE '2026-10-20', DATE '2026-10-20', 714.00, 'Completed'),
    (13, 9, 11, 5, DATE '2026-11-02', DATE '2026-11-14', DATE '2026-11-14', 1020.00, 'Completed'),
    (14, 10, 12, 6, DATE '2026-11-08', DATE '2026-11-12', DATE '2026-11-12', 232.00, 'Completed'),
    (15, 2, 13, 3, DATE '2026-11-15', DATE '2026-11-22', DATE '2026-11-22', 770.00, 'Completed'),
    (16, 1, 2, 4, DATE '2026-11-21', DATE '2026-11-26', DATE '2026-11-28', 395.00, 'Completed'),
    (17, 11, 1, 5, DATE '2026-12-01', DATE '2026-12-05', DATE '2026-12-05', 180.00, 'Completed'),
    (18, 12, 14, 6, DATE '2026-12-05', DATE '2026-12-08', NULL, 0.00, 'Canceled'),
    (19, 13, 15, 3, DATE '2026-12-07', DATE '2026-12-11', NULL, 0.00, 'Canceled'),
    (20, 14, 2, 4, DATE '2026-12-12', DATE '2026-12-24', NULL, 948.00, 'Active'),
    (21, 15, 11, 5, DATE '2026-12-14', DATE '2026-12-24', NULL, 850.00, 'Active'),
    (22, 16, 16, 6, DATE '2026-12-18', DATE '2026-12-27', NULL, 945.00, 'Active');

INSERT INTO Reports (report_id, report_name, report_type, description, creation_date)
VALUES
    (1, 'Rental Summary', 'Rental', 'Reservations by month', DATE '2026-01-01'),
    (2, 'Active Rentals', 'Rental', 'Vehicles currently on rent', DATE '2026-01-02'),
    (3, 'Maintenance Queue', 'Maintenance', 'Vehicles awaiting service', DATE '2026-01-03'),
    (4, 'Service Progress', 'Maintenance', 'Vehicles currently in service', DATE '2026-01-04'),
    (5, 'Frequent Customers', 'Customer', 'Customers ranked by rental count', DATE '2026-01-05'),
    (6, 'Customer History', 'Customer', 'Rental history for each customer', DATE '2026-01-06'),
    (7, 'Monthly Revenue', 'Financial', 'Completed rentals by month', DATE '2026-01-07'),
    (8, 'Revenue by Vehicle', 'Financial', 'Rental revenue for each vehicle', DATE '2026-01-08');

INSERT INTO Report_Views (view_id, user_id, report_id, view_date)
VALUES
    (1, 1, 1, DATE '2026-12-01'),
    (2, 2, 7, DATE '2026-12-01'),
    (3, 1, 3, DATE '2026-12-03'),
    (4, 2, 4, DATE '2026-12-05'),
    (5, 1, 5, DATE '2026-12-06'),
    (6, 1, 6, DATE '2026-12-08'),
    (7, 2, 8, DATE '2026-12-09'),
    (8, 1, 7, DATE '2026-12-11'),
    (9, 2, 3, DATE '2026-12-12'),
    (10, 1, 2, DATE '2026-12-15'),
    (11, 2, 1, DATE '2026-12-17'),
    (12, 1, 2, DATE '2026-12-20');
