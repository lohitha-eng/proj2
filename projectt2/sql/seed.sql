USE food_delivery_db;

INSERT INTO customers (full_name, email, phone, address, city) VALUES
('Aarav Sharma','aarav@example.com','9000000001','12 MG Road','Bengaluru'),
('Diya Reddy','diya@example.com','9000000002','24 Indiranagar','Bengaluru'),
('Ishaan Rao','ishaan@example.com','9000000003','8 Jayanagar','Bengaluru'),
('Meera Nair','meera@example.com','9000000004','19 Koramangala','Bengaluru'),
('Kabir Patel','kabir@example.com','9000000005','3 Whitefield','Bengaluru'),
('Ananya Das','ananya@example.com','9000000006','7 HSR Layout','Bengaluru'),
('Rohan Gupta','rohan@example.com','9000000007','44 Malleshwaram','Bengaluru'),
('Sara Khan','sara@example.com','9000000008','16 BTM Layout','Bengaluru');

INSERT INTO restaurants (restaurant_name, cuisine_type, address, city) VALUES
('Spice Route','North Indian','100 Residency Road','Bengaluru'),
('Dosa Corner','South Indian','22 100 Feet Road','Bengaluru'),
('Pasta House','Italian','15 Koramangala 5th Block','Bengaluru'),
('Green Bowl','Healthy','9 HSR Sector 2','Bengaluru'),
('Burger Junction','Fast Food','31 Indiranagar 2nd Stage','Bengaluru');

INSERT INTO menu_items (restaurant_id, item_name, description, price) VALUES
(1,'Paneer Butter Masala','Paneer in tomato gravy',240.00),
(1,'Veg Biryani','Aromatic rice with vegetables',190.00),
(2,'Masala Dosa','Crispy dosa with potato filling',90.00),
(2,'Idli Vada Combo','Idli and vada with sambar',80.00),
(3,'Alfredo Pasta','Creamy white sauce pasta',260.00),
(3,'Margherita Pizza','Classic cheese pizza',280.00),
(4,'Quinoa Bowl','Quinoa with vegetables',220.00),
(4,'Fruit Salad','Seasonal fruit bowl',130.00),
(5,'Classic Burger','Vegetable patty burger',150.00),
(5,'French Fries','Crispy potato fries',100.00);

INSERT INTO delivery_partners (partner_name, phone, vehicle_type) VALUES
('Vikram Singh','9110000001','Bike'),
('Nisha Kumar','9110000002','Scooter'),
('Arjun Menon','9110000003','Bike'),
('Pooja Verma','9110000004','Scooter');

INSERT INTO orders
(customer_id, restaurant_id, order_datetime, order_status, delivery_address) VALUES
(1,1,'2026-12-01 09:15:00','Delivered','12 MG Road, Bengaluru'),
(2,2,'2026-12-01 12:30:00','Delivered','24 Indiranagar, Bengaluru'),
(3,3,'2026-12-01 13:10:00','Delivered','8 Jayanagar, Bengaluru'),
(4,1,'2026-12-02 19:20:00','Delivered','19 Koramangala, Bengaluru'),
(5,5,'2026-12-02 20:05:00','Delivered','3 Whitefield, Bengaluru'),
(6,4,'2026-12-03 08:45:00','Delivered','7 HSR Layout, Bengaluru'),
(7,2,'2026-12-03 13:25:00','Delivered','44 Malleshwaram, Bengaluru'),
(8,1,'2026-12-04 19:45:00','Delivered','16 BTM Layout, Bengaluru'),
(1,3,'2026-12-04 20:10:00','Delivered','12 MG Road, Bengaluru'),
(2,5,'2026-12-05 14:00:00','Preparing','24 Indiranagar, Bengaluru'),
(3,4,'2026-12-05 18:30:00','Picked Up','8 Jayanagar, Bengaluru'),
(4,2,'2026-12-06 12:05:00','Accepted','19 Koramangala, Bengaluru');

INSERT INTO order_items (order_id, menu_item_id, quantity, unit_price) VALUES
(1,1,1,240.00),(1,2,1,190.00),
(2,3,2,90.00),(2,4,1,80.00),
(3,5,1,260.00),(3,6,1,280.00),
(4,1,2,240.00),
(5,9,2,150.00),(5,10,1,100.00),
(6,7,1,220.00),(6,8,1,130.00),
(7,3,3,90.00),
(8,2,2,190.00),(8,1,1,240.00),
(9,6,2,280.00),
(10,9,1,150.00),(10,10,2,100.00),
(11,7,2,220.00),
(12,3,1,90.00),(12,4,2,80.00);

INSERT INTO payments (order_id, payment_method, payment_status, amount, payment_datetime) VALUES
(1,'UPI','Paid',430.00,'2026-12-01 09:17:00'),
(2,'Card','Paid',260.00,'2026-12-01 12:32:00'),
(3,'UPI','Paid',540.00,'2026-12-01 13:12:00'),
(4,'Cash','Paid',480.00,'2026-12-02 19:22:00'),
(5,'UPI','Paid',400.00,'2026-12-02 20:07:00'),
(6,'Card','Paid',350.00,'2026-12-03 08:47:00'),
(7,'UPI','Paid',270.00,'2026-12-03 13:27:00'),
(8,'UPI','Paid',620.00,'2026-12-04 19:47:00'),
(9,'Card','Paid',560.00,'2026-12-04 20:12:00'),
(10,'UPI','Pending',350.00,'2026-12-05 14:02:00'),
(11,'Cash','Pending',440.00,'2026-12-05 18:32:00'),
(12,'UPI','Pending',250.00,'2026-12-06 12:07:00');

INSERT INTO deliveries
(order_id, partner_id, pickup_datetime, delivered_datetime, delivery_status) VALUES
(1,1,'2026-12-01 09:30:00','2026-12-01 09:55:00','Delivered'),
(2,2,'2026-12-01 12:45:00','2026-12-01 13:20:00','Delivered'),
(3,3,'2026-12-01 13:25:00','2026-12-01 14:05:00','Delivered'),
(4,1,'2026-12-02 19:40:00','2026-12-02 20:20:00','Delivered'),
(5,4,'2026-12-02 20:25:00','2026-12-02 21:00:00','Delivered'),
(6,2,'2026-12-03 09:00:00','2026-12-03 09:35:00','Delivered'),
(7,3,'2026-12-03 13:40:00','2026-12-03 14:15:00','Delivered'),
(8,1,'2026-12-04 20:00:00','2026-12-04 20:40:00','Delivered'),
(9,4,'2026-12-04 20:25:00','2026-12-04 21:05:00','Delivered'),
(10,2,'2026-12-05 14:20:00',NULL,'Picked Up'),
(11,3,'2026-12-05 18:50:00',NULL,'Picked Up'),
(12,NULL,NULL,NULL,'Assigned');
