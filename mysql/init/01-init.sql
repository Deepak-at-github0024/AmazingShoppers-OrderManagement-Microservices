CREATE DATABASE IF NOT EXISTS user_db;
CREATE DATABASE IF NOT EXISTS product_db;
CREATE DATABASE IF NOT EXISTS order_db;

CREATE USER IF NOT EXISTS 'user_app'@'%' IDENTIFIED BY 'User@2001';
CREATE USER IF NOT EXISTS 'product_app'@'%' IDENTIFIED BY 'Product@2001';
CREATE USER IF NOT EXISTS 'order_app'@'%' IDENTIFIED BY 'Order@2001';

GRANT ALL PRIVILEGES ON user_db.* TO 'user_app'@'%';
GRANT ALL PRIVILEGES ON product_db.* TO 'product_app'@'%';
GRANT ALL PRIVILEGES ON order_db.* TO 'order_app'@'%';

USE `user_db`;

CREATE TABLE `t_usr_user` (
                              `id` bigint NOT NULL AUTO_INCREMENT,
                              `created_at` datetime(6) NOT NULL,
                              `email` varchar(255) NOT NULL,
                              `first_name` varchar(255) NOT NULL,
                              `last_name` varchar(255) NOT NULL,
                              `password` varchar(255) NOT NULL,
                              `phone_number` varchar(255) NOT NULL,
                              `status` enum('ACTIVE','DEACTIVATED','PENDING','SUSPENDED') NOT NULL,
                              `updated_at` datetime(6) NOT NULL,
                              PRIMARY KEY (`id`),
                              UNIQUE KEY `UK1r9wkkcr8uwktb49b9p93apm7` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


INSERT INTO t_usr_user
(id, created_at, email, first_name, last_name, password, phone_number, status, updated_at)
VALUES
    (1,'2026-08-17 08:37:17.860160','deepak.kumar@example.com','Deepak','Kumar','Test@12345','9876543210','ACTIVE','2026-08-17 08:37:17.860160'),
    (2,'2026-08-17 08:40:15.686700','ertan.edger@example.com','Ertan','Edger','Dev@12345','9876543677','ACTIVE','2026-08-17 08:40:15.686700'),
    (3,'2026-08-17 08:41:54.019347','rahul.sharma@example.com','Rahul','Sharma','Test@12345','9876543210','ACTIVE','2026-09-02 23:31:03.863998'),
    (6,'2026-09-13 17:59:59.542944','Vinay.Kumar@fun.com','Vinay','Kumar','Vinay@2345','98464783293','ACTIVE','2026-09-13 22:40:13.076545');




USE `product_db`;
CREATE TABLE `t_prd_products` (
                                  `id` bigint NOT NULL AUTO_INCREMENT,
                                  `category` varchar(255) NOT NULL,
                                  `created_at` datetime(6) NOT NULL,
                                  `description` varchar(1000) DEFAULT NULL,
                                  `name` varchar(255) NOT NULL,
                                  `price` decimal(38,2) NOT NULL,
                                  `quantity` int NOT NULL,
                                  `updated_at` datetime(6) NOT NULL,
                                  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO t_prd_products
(id, category, created_at, description, name, price, quantity, updated_at)
VALUES
    (3,'bike','2026-07-12 01:17:59.207246','Electric Bycycle','Hero Honda',95000.00,20,'2026-10-03 23:16:06.310306'),
    (4,'Train Toy','2026-07-12 01:37:43.482497','Toy Ev Train','Ev Train',75000.00,20,'2026-10-03 23:18:08.111200'),
    (5,'Electronics','2026-09-13 17:49:43.051769','Latest Samsung smartphone with advanced camera and AI features','Samsung Galaxy S25',74999.99,25,'2026-09-13 17:49:43.051769'),
    (6,'Bike Toy','2026-09-13 17:51:00.975844','new Bike Cycle with battery','Cycle',74999.99,25,'2026-10-03 23:24:13.259158'),
    (7,'Electronics','2026-10-03 22:32:21.325201','Ergonomic wireless mouse with USB receiver','Wireless Mouse',799.99,50,'2026-10-03 22:32:21.325201'),
    (8,'Electronics','2026-10-03 22:33:20.097953','Ergonomic wireless mouse','Mouse with no wire',200.00,50,'2026-10-03 22:33:20.097953'),
    (9,'Electronics','2026-10-03 22:33:54.491186','LED Television','Television',500.00,50,'2026-10-03 22:33:54.491186');




USE `order_db`;
CREATE TABLE `t_ord_orders` (
                                `id` bigint NOT NULL AUTO_INCREMENT,
                                `created_at` datetime(6) NOT NULL,
                                `product_id` bigint NOT NULL,
                                `quantity` int NOT NULL,
                                `status` enum('CANCELLED','COMPLETED','CONFIRMED','CREATED') NOT NULL,
                                `total_amount` decimal(10,2) NOT NULL,
                                `updated_at` datetime(6) NOT NULL,
                                `user_id` bigint NOT NULL,
                                PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=69 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



INSERT INTO t_ord_orders
(id, created_at, product_id, quantity, status, total_amount, updated_at, user_id)
VALUES
    (1,'2026-08-11 23:18:14.728144',501,5,'CREATED',1999.98,'2026-08-11 23:18:14.728144',101),
    (61,'2026-10-02 17:08:38.018393',6,4,'CREATED',299999.96,'2026-10-02 17:08:38.018393',6),
    (62,'2026-10-03 15:40:21.191732',6,4,'CREATED',299999.96,'2026-10-03 15:40:21.191732',6),
    (63,'2026-10-03 15:51:21.876845',3,4,'CREATED',380000.00,'2026-10-03 15:51:21.876845',6),
    (65,'2026-10-03 22:35:24.320983',3,4,'CREATED',380000.00,'2026-10-03 22:35:24.320983',3),
    (68,'2026-10-03 22:36:43.809956',9,4,'CREATED',2000.00,'2026-10-03 22:36:43.809956',3);

FLUSH PRIVILEGES;