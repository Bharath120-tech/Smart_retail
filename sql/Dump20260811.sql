-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: smartretails
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin` (
  `admin_id` int NOT NULL AUTO_INCREMENT,
  `admin_name` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone_number` varchar(15) DEFAULT NULL,
  `role` enum('Super Admin','Admin') DEFAULT 'Admin',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`admin_id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES (1,'Ravi Kumar','superadmin','superadmin@smartretails.com','admin123','9876501001','Super Admin','2026-07-18 10:04:18'),(2,'Priya Sharma','admin01','admin01@smartretails.com','admin123','9876501002','Admin','2026-07-18 10:04:18'),(3,'Arun Raj','admin02','admin02@smartretails.com','admin123','9876501003','Admin','2026-07-18 10:04:18');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_address`
--

DROP TABLE IF EXISTS `customer_address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_address` (
  `address_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  `address_line` varchar(255) NOT NULL,
  `city` varchar(50) NOT NULL,
  `state` varchar(50) NOT NULL,
  `pincode` varchar(10) NOT NULL,
  `country` varchar(50) DEFAULT 'India',
  `address_type` enum('Home','Work','Other') DEFAULT 'Home',
  PRIMARY KEY (`address_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `customer_address_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_registration` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_address`
--

LOCK TABLES `customer_address` WRITE;
/*!40000 ALTER TABLE `customer_address` DISABLE KEYS */;
INSERT INTO `customer_address` VALUES (1,1,'Arun Kumar','9876500001','12 Anna Nagar','Chennai','Tamil Nadu','600040','India','Home'),(2,2,'Priya Sharma','9876500002','45 MG Road','Coimbatore','Tamil Nadu','641001','India','Home'),(3,3,'Karthik Raj','9876500003','22 Gandhi Street','Madurai','Tamil Nadu','625001','India','Work'),(4,4,'Divya Lakshmi','9876500004','10 Lake View','Salem','Tamil Nadu','636001','India','Home'),(5,5,'Vignesh Kumar','9876500005','88 Nehru Nagar','Trichy','Tamil Nadu','620001','India','Home'),(6,6,'Meena Rani','9876500006','15 Temple Road','Erode','Tamil Nadu','638001','India','Other'),(7,7,'Surya Prakash','9876500007','32 Park Avenue','Vellore','Tamil Nadu','632001','India','Home'),(8,8,'Anitha Devi','9876500008','76 Main Road','Tirunelveli','Tamil Nadu','627001','India','Home'),(9,9,'Lokesh Babu','9876500009','18 East Street','Thanjavur','Tamil Nadu','613001','India','Work'),(10,10,'Keerthana S','9876500010','40 South Street','Karur','Tamil Nadu','639001','India','Home'),(11,11,'Rahul Kumar','9876500011','55 West Colony','Chennai','Tamil Nadu','600041','India','Home'),(12,12,'Nisha Priya','9876500012','14 River View','Coimbatore','Tamil Nadu','641002','India','Home'),(13,13,'Ajith Kumar','9876500013','67 Gandhi Nagar','Madurai','Tamil Nadu','625002','India','Other'),(14,14,'Harini R','9876500014','29 Bharathi Street','Salem','Tamil Nadu','636002','India','Home'),(15,15,'Sathish Kumar','9876500015','100 VOC Road','Trichy','Tamil Nadu','620002','India','Work'),(16,16,'Pavithra M','9876500016','23 Anna Salai','Erode','Tamil Nadu','638002','India','Home'),(17,17,'Praveen Raj','9876500017','9 Bus Stand Road','Vellore','Tamil Nadu','632002','India','Home'),(18,18,'Sneha K','9876500018','12 Railway Colony','Tirunelveli','Tamil Nadu','627002','India','Other'),(19,19,'Naveen Kumar','9876500019','85 North Street','Thanjavur','Tamil Nadu','613002','India','Home'),(20,20,'Aishwarya S','9876500020','19 Market Road','Karur','Tamil Nadu','639002','India','Home'),(21,21,'Manikandan P','9876500021','77 New Colony','Chennai','Tamil Nadu','600042','India','Work'),(22,22,'Deepika R','9876500022','16 Green Park','Coimbatore','Tamil Nadu','641003','India','Home'),(23,23,'Kishore V','9876500023','50 Vinayagar Street','Madurai','Tamil Nadu','625003','India','Home'),(24,24,'Monisha L','9876500024','44 School Road','Salem','Tamil Nadu','636003','India','Other'),(25,25,'Saravanan M','9876500025','91 College Road','Trichy','Tamil Nadu','620003','India','Home'),(26,26,'Swathi P','9876500026','14 Gandhi Road','Erode','Tamil Nadu','638003','India','Home'),(27,27,'Dinesh Kumar','9876500027','22 Anna Nagar','Vellore','Tamil Nadu','632003','India','Work'),(28,28,'Gayathri N','9876500028','78 Bharathi Nagar','Tirunelveli','Tamil Nadu','627003','India','Home'),(29,29,'Ashwin Raj','9876500029','36 Main Road','Thanjavur','Tamil Nadu','613003','India','Other'),(30,30,'Roshini T','9876500030','51 Park Street','Karur','Tamil Nadu','639003','India','Home'),(31,31,'Madhan Kumar','9876500031','27 Lake View','Chennai','Tamil Nadu','600043','India','Home'),(32,32,'Kavya S','9876500032','18 VOC Street','Coimbatore','Tamil Nadu','641004','India','Work'),(33,33,'Santhosh R','9876500033','64 Gandhi Colony','Madurai','Tamil Nadu','625004','India','Home'),(34,34,'Ramya Devi','9876500034','11 Nehru Street','Salem','Tamil Nadu','636004','India','Home'),(35,35,'Balaji K','9876500035','89 East Car Street','Trichy','Tamil Nadu','620004','India','Other'),(36,36,'Revathi M','9876500036','45 South Avenue','Erode','Tamil Nadu','638004','India','Home'),(37,37,'Vinoth Kumar','9876500037','13 Temple Road','Vellore','Tamil Nadu','632004','India','Home'),(38,38,'Janani R','9876500038','72 Green Park','Tirunelveli','Tamil Nadu','627004','India','Work'),(39,39,'Gokul Krishna','9876500039','20 Market Road','Thanjavur','Tamil Nadu','613004','India','Home'),(40,40,'Preethi S','9876500040','8 Bus Stand Road','Karur','Tamil Nadu','639004','India','Home'),(41,41,'Hari Prasad','9876500041','95 Anna Salai','Chennai','Tamil Nadu','600044','India','Other'),(42,42,'Bhavya L','9876500042','41 River View','Coimbatore','Tamil Nadu','641005','India','Home'),(43,43,'Suresh B','9876500043','62 Railway Colony','Madurai','Tamil Nadu','625005','India','Home'),(44,44,'Mahalakshmi P','9876500044','17 College Road','Salem','Tamil Nadu','636005','India','Work'),(45,45,'Ramesh Kumar','9876500045','28 New Colony','Trichy','Tamil Nadu','620005','India','Home'),(46,46,'Nandhini V','9876500046','56 Vinayagar Street','Erode','Tamil Nadu','638005','India','Home'),(47,47,'Kiran Raj','9876500047','34 School Road','Vellore','Tamil Nadu','632005','India','Other'),(48,48,'Shalini M','9876500048','82 Bharathi Street','Tirunelveli','Tamil Nadu','627005','India','Home'),(49,49,'Mohan Kumar','9876500049','19 North Street','Thanjavur','Tamil Nadu','613005','India','Work'),(50,50,'Lavanya R','9876500050','66 Lake Road','Karur','Tamil Nadu','639005','India','Home');
/*!40000 ALTER TABLE `customer_address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `delivery`
--

DROP TABLE IF EXISTS `delivery`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `delivery` (
  `delivery_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `delivery_address` varchar(255) DEFAULT NULL,
  `delivery_date` date DEFAULT NULL,
  `delivery_status` varchar(20) DEFAULT NULL,
  `delivery_partner` varchar(50) DEFAULT NULL,
  `tracking_id` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`delivery_id`),
  KEY `order_id` (`order_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `delivery_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `delivery_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user_registration` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=74 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `delivery`
--

LOCK TABLES `delivery` WRITE;
/*!40000 ALTER TABLE `delivery` DISABLE KEYS */;
INSERT INTO `delivery` VALUES (1,1,1,'12 Anna Nagar, Chennai','2026-07-04','Delivered','DTDC','TRK100001'),(2,2,2,'45 MG Road, Coimbatore','2026-07-05','Delivered','Blue Dart','TRK100002'),(3,3,3,'22 Gandhi Street, Madurai','2026-07-07','Shipped','Delhivery','TRK100003'),(4,4,4,'10 Lake View, Salem','2026-07-08','Delivered','XpressBees','TRK100004'),(5,5,5,'88 Nehru Nagar, Trichy','2026-07-09','Processing','Ekart','TRK100005'),(6,6,6,'15 Temple Road, Erode','2026-07-10','Delivered','DTDC','TRK100006'),(7,7,7,'32 Park Avenue, Vellore','2026-07-11','Delivered','Blue Dart','TRK100007'),(8,8,8,'76 Main Road, Tirunelveli','2026-07-12','Cancelled','Delhivery','TRK100008'),(9,9,9,'18 East Street, Thanjavur','2026-07-13','Delivered','Ekart','TRK100009'),(10,10,10,'40 South Street, Karur','2026-07-14','Out for Delivery','XpressBees','TRK100010'),(11,11,11,'55 West Colony, Chennai','2026-07-15','Delivered','DTDC','TRK100011'),(12,12,12,'14 River View, Coimbatore','2026-07-16','Delivered','Blue Dart','TRK100012'),(13,13,13,'67 Gandhi Nagar, Madurai','2026-07-17','Processing','Delhivery','TRK100013'),(14,14,14,'29 Bharathi Street, Salem','2026-07-18','Delivered','Ekart','TRK100014'),(15,15,15,'100 VOC Road, Trichy','2026-07-19','Shipped','DTDC','TRK100015'),(16,16,16,'23 Anna Salai, Erode','2026-07-20','Delivered','Blue Dart','TRK100016'),(17,17,17,'9 Bus Stand Road, Vellore','2026-07-21','Delivered','Delhivery','TRK100017'),(18,18,18,'12 Railway Colony, Tirunelveli','2026-07-22','Processing','Ekart','TRK100018'),(19,19,19,'85 North Street, Thanjavur','2026-07-23','Delivered','DTDC','TRK100019'),(20,20,20,'19 Market Road, Karur','2026-07-24','Delivered','Blue Dart','TRK100020'),(21,21,21,'77 New Colony, Chennai','2026-07-25','Shipped','Delhivery','TRK100021'),(22,22,22,'16 Green Park, Coimbatore','2026-07-26','Delivered','Ekart','TRK100022'),(23,23,23,'50 Vinayagar Street, Madurai','2026-07-27','Cancelled','DTDC','TRK100023'),(24,24,24,'44 School Road, Salem','2026-07-28','Delivered','Blue Dart','TRK100024'),(25,25,25,'91 College Road, Trichy','2026-07-29','Delivered','Delhivery','TRK100025'),(26,26,26,'14 Gandhi Road, Erode','2026-07-30','Processing','Ekart','TRK100026'),(27,27,27,'22 Anna Nagar, Vellore','2026-07-31','Delivered','DTDC','TRK100027'),(28,28,28,'78 Bharathi Nagar, Tirunelveli','2026-08-01','Delivered','Blue Dart','TRK100028'),(29,29,29,'36 Main Road, Thanjavur','2026-08-02','Shipped','Delhivery','TRK100029'),(30,30,30,'51 Park Street, Karur','2026-08-03','Delivered','Ekart','TRK100030'),(31,31,31,'27 Lake View, Chennai','2026-08-04','Delivered','DTDC','TRK100031'),(32,32,32,'18 VOC Street, Coimbatore','2026-08-05','Processing','Blue Dart','TRK100032'),(33,33,33,'64 Gandhi Colony, Madurai','2026-08-06','Delivered','Delhivery','TRK100033'),(34,34,34,'11 Nehru Street, Salem','2026-08-07','Delivered','Ekart','TRK100034'),(35,35,35,'89 East Car Street, Trichy','2026-08-08','Shipped','DTDC','TRK100035'),(36,36,36,'45 South Avenue, Erode','2026-08-09','Delivered','Blue Dart','TRK100036'),(37,37,37,'13 Temple Road, Vellore','2026-08-10','Delivered','Delhivery','TRK100037'),(38,38,38,'72 Green Park, Tirunelveli','2026-08-11','Processing','Ekart','TRK100038'),(39,39,39,'20 Market Road, Thanjavur','2026-08-12','Shipped','DTDC','TRK100039'),(40,40,40,'8 Bus Stand Road, Karur','2026-08-13','Delivered','Blue Dart','TRK100040'),(41,41,41,'95 Anna Salai, Chennai','2026-08-14','Delivered','Delhivery','TRK100041'),(42,42,42,'41 River View, Coimbatore','2026-08-15','Delivered','Ekart','TRK100042'),(43,43,43,'62 Railway Colony, Madurai','2026-08-16','Processing','DTDC','TRK100043'),(44,44,44,'17 College Road, Salem','2026-08-17','Delivered','Blue Dart','TRK100044'),(45,45,45,'28 New Colony, Trichy','2026-08-18','Shipped','Delhivery','TRK100045'),(46,46,46,'56 Vinayagar Street, Erode','2026-08-19','Delivered','Ekart','TRK100046'),(47,47,47,'34 School Road, Vellore','2026-08-20','Delivered','DTDC','TRK100047'),(48,48,48,'82 Bharathi Street, Tirunelveli','2026-08-21','Processing','Blue Dart','TRK100048'),(49,49,49,'19 North Street, Thanjavur','2026-08-22','Delivered','Delhivery','TRK100049'),(50,50,50,'66 Lake Road, Karur','2026-08-23','Delivered','Ekart','TRK100050'),(51,51,1,'12 Anna Nagar, Chennai','2026-08-24','Shipped','DTDC','TRK100051'),(52,52,2,'45 MG Road, Coimbatore','2026-08-25','Delivered','Blue Dart','TRK100052'),(53,53,3,'22 Gandhi Street, Madurai','2026-08-26','Delivered','Delhivery','TRK100053'),(54,54,4,'10 Lake View, Salem','2026-08-27','Processing','Ekart','TRK100054'),(55,55,5,'88 Nehru Nagar, Trichy','2026-08-28','Delivered','DTDC','TRK100055'),(56,56,6,'15 Temple Road, Erode','2026-08-29','Delivered','Blue Dart','TRK100056'),(57,57,7,'32 Park Avenue, Vellore','2026-08-30','Delivered','Delhivery','TRK100057'),(58,58,8,'76 Main Road, Tirunelveli','2026-08-31','Shipped','Ekart','TRK100058'),(59,59,9,'18 East Street, Thanjavur','2026-09-01','Delivered','DTDC','TRK100059'),(60,60,10,'40 South Street, Karur','2026-09-02','Processing','Blue Dart','TRK100060'),(61,61,11,'55 West Colony, Chennai','2026-09-03','Delivered','Delhivery','TRK100061'),(62,62,12,'14 River View, Coimbatore','2026-09-04','Delivered','Ekart','TRK100062'),(63,63,13,'67 Gandhi Nagar, Madurai','2026-09-05','Delivered','DTDC','TRK100063'),(64,64,14,'29 Bharathi Street, Salem','2026-09-06','Shipped','Blue Dart','TRK100064'),(65,65,15,'100 VOC Road, Trichy','2026-09-07','Delivered','Delhivery','TRK100065'),(66,66,16,'23 Anna Salai, Erode','2026-09-08','Processing','Ekart','TRK100066'),(67,67,17,'9 Bus Stand Road, Vellore','2026-09-09','Delivered','DTDC','TRK100067'),(68,68,18,'12 Railway Colony, Tirunelveli','2026-09-10','Delivered','Blue Dart','TRK100068'),(69,69,19,'85 North Street, Thanjavur','2026-09-11','Shipped','Delhivery','TRK100069'),(70,70,20,'19 Market Road, Karur','2026-09-12','Delivered','Ekart','TRK100070'),(71,11,11,'55 West Colony   Chennai	Tamil Nadu 600041 India','2026-07-29','Packed','Delivery','0987654321'),(72,156,51,'','2026-08-02','Packed','Delivery',''),(73,158,1,'','2026-08-10','Packed','Delivery','TKC123455');
/*!40000 ALTER TABLE `delivery` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory`
--

DROP TABLE IF EXISTS `inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory` (
  `inventory_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `stock_in` int DEFAULT '0',
  `stock_out` int DEFAULT '0',
  `available_stock` int NOT NULL,
  `last_updated` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`inventory_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `inventory_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `product_list` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory`
--

LOCK TABLES `inventory` WRITE;
/*!40000 ALTER TABLE `inventory` DISABLE KEYS */;
INSERT INTO `inventory` VALUES (1,1,100,20,80,'2026-07-18 11:57:40'),(2,2,90,15,75,'2026-07-18 11:57:40'),(3,3,120,40,80,'2026-07-18 11:57:40'),(4,4,80,10,70,'2026-07-18 11:57:40'),(5,5,100,25,75,'2026-07-18 11:57:40'),(6,6,150,50,100,'2026-07-18 11:57:40'),(7,7,70,15,55,'2026-07-18 11:57:40'),(8,8,60,10,50,'2026-07-18 11:57:40'),(9,9,85,20,65,'2026-07-18 11:57:40'),(10,10,95,25,70,'2026-07-18 11:57:40'),(11,11,110,30,80,'2026-07-18 11:57:40'),(12,12,200,60,140,'2026-07-18 11:57:40'),(13,13,150,40,110,'2026-07-18 11:57:40'),(14,14,180,70,110,'2026-07-18 11:57:40'),(15,15,170,50,120,'2026-07-18 11:57:40'),(16,16,60,15,45,'2026-07-18 11:57:40'),(17,17,75,20,55,'2026-07-18 11:57:40'),(18,18,55,10,45,'2026-07-18 11:57:40'),(19,19,200,80,120,'2026-07-18 11:57:40'),(20,20,180,60,120,'2026-07-18 11:57:40'),(21,21,250,100,150,'2026-07-18 11:57:40'),(22,22,220,90,130,'2026-07-18 11:57:40'),(23,23,100,30,70,'2026-07-18 11:57:40'),(24,24,90,25,65,'2026-07-18 11:57:40'),(25,25,110,40,70,'2026-07-18 11:57:40'),(26,26,160,60,100,'2026-07-18 11:57:40'),(27,27,180,70,110,'2026-07-18 11:57:40'),(28,28,200,80,120,'2026-07-18 11:57:40'),(29,29,120,30,90,'2026-07-18 11:57:40'),(30,30,90,20,70,'2026-07-18 11:57:40'),(31,31,300,120,180,'2026-07-18 11:57:40'),(32,32,250,100,150,'2026-07-18 11:57:40'),(33,33,280,90,190,'2026-07-18 11:57:40'),(34,34,350,150,200,'2026-07-18 11:57:40'),(35,35,320,120,200,'2026-07-18 11:57:40'),(36,36,240,80,160,'2026-07-18 11:57:40'),(37,37,180,60,120,'2026-07-18 11:57:40'),(38,38,260,90,170,'2026-07-18 11:57:40'),(39,39,200,70,130,'2026-07-18 11:57:40'),(40,40,170,50,120,'2026-07-18 11:57:40'),(41,41,220,80,140,'2026-07-18 11:57:40'),(42,42,210,70,140,'2026-07-18 11:57:40'),(43,43,160,50,110,'2026-07-18 11:57:40'),(44,44,190,60,130,'2026-07-18 11:57:40'),(45,45,300,100,200,'2026-07-18 11:57:40'),(46,46,250,90,160,'2026-07-18 11:57:40'),(47,47,400,150,250,'2026-07-18 11:57:40'),(48,48,140,40,100,'2026-07-18 11:57:40'),(49,49,100,30,70,'2026-07-18 11:57:40'),(50,50,180,60,120,'2026-07-18 11:57:40'),(51,51,150,40,110,'2026-07-18 11:57:40'),(52,52,500,200,300,'2026-07-18 11:57:40'),(53,53,600,250,350,'2026-07-18 11:57:40'),(54,54,450,150,300,'2026-07-18 11:57:40'),(55,55,120,30,90,'2026-07-18 11:57:40'),(56,56,80,20,60,'2026-07-18 11:57:40'),(57,57,140,40,100,'2026-07-18 11:57:40'),(58,58,100,25,75,'2026-07-18 11:57:40'),(59,59,110,30,80,'2026-07-18 11:57:40'),(60,60,90,20,70,'2026-07-18 11:57:40');
/*!40000 ALTER TABLE `inventory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `total_price` decimal(10,2) DEFAULT NULL,
  `order_date` date DEFAULT NULL,
  `order_status` varchar(20) DEFAULT NULL,
  `payment_method` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  KEY `user_id` (`user_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_registration` (`user_id`),
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product_list` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=159 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,1,1,1,74999.00,'2026-07-01','Cancelled','UPI'),(2,2,12,2,3998.00,'2026-07-02','Delivered','Card'),(3,3,25,1,4599.00,'2026-07-03','Shipped','Cash on Delivery'),(4,4,7,1,62999.00,'2026-07-04','Delivered','Net Banking'),(5,5,30,2,5598.00,'2026-07-05','Paid','Cash On Delivery'),(6,6,18,1,31999.00,'2026-07-06','Delivered','Card'),(7,7,45,3,84.00,'2026-07-07','Delivered','UPI'),(8,8,10,1,54999.00,'2026-07-08','Paid','Cash On Delivery'),(9,9,5,2,55998.00,'2026-07-09','Delivered','Net Banking'),(10,10,40,1,349.00,'2026-07-10','Shipped','Cash on Delivery'),(11,11,52,5,300.00,'2026-07-11','Packed','Credit Card'),(12,12,16,1,42999.00,'2026-07-12','Delivered','Card'),(13,13,33,2,398.00,'2026-07-13','Pending','UPI'),(14,14,24,1,5499.00,'2026-07-14','Delivered','Card'),(15,15,60,2,4998.00,'2026-07-15','Shipped','Net Banking'),(16,16,8,1,58999.00,'2026-07-16','Delivered','UPI'),(17,17,27,2,3598.00,'2026-07-17','Delivered','Cash on Delivery'),(18,18,43,3,480.00,'2026-07-18','Pending','Card'),(19,19,6,1,16999.00,'2026-07-19','Delivered','UPI'),(20,20,50,2,698.00,'2026-07-20','Delivered','Net Banking'),(21,21,3,1,18999.00,'2026-07-21','Shipped','Card'),(22,22,14,2,6998.00,'2026-07-22','Delivered','UPI'),(23,23,29,1,2299.00,'2026-07-23','Cancelled','Cash on Delivery'),(24,24,54,1,899.00,'2026-07-24','Delivered','Card'),(25,25,11,2,15998.00,'2026-07-25','Delivered','UPI'),(26,26,36,1,249.00,'2026-07-26','Pending','Net Banking'),(27,27,20,2,6998.00,'2026-07-27','Delivered','Card'),(28,28,58,1,1499.00,'2026-07-28','Delivered','UPI'),(29,29,41,3,1620.00,'2026-07-29','Shipped','Cash on Delivery'),(30,30,2,1,79999.00,'2026-07-30','Delivered','Card'),(31,31,48,2,180.00,'2026-07-31','Delivered','UPI'),(32,32,35,1,120.00,'2026-08-01','Paid','Cash On Delivery'),(33,33,22,2,1798.00,'2026-08-02','Delivered','Card'),(34,34,57,1,1699.00,'2026-08-03','Delivered','UPI'),(35,35,9,1,47999.00,'2026-08-04','Shipped','Cash on Delivery'),(36,36,49,2,1240.00,'2026-08-05','Delivered','UPI'),(37,37,4,1,64999.00,'2026-08-06','Delivered','Card'),(38,38,55,1,1999.00,'2026-08-07','Cancelled','Cash on Delivery'),(39,39,13,2,9998.00,'2026-08-08','Shipped','Net Banking'),(40,40,31,3,897.00,'2026-08-09','Delivered','UPI'),(41,41,59,1,1299.00,'2026-08-10','Delivered','Card'),(42,42,17,1,25999.00,'2026-08-11','Delivered','UPI'),(43,43,44,2,390.00,'2026-08-12','Pending','Cash on Delivery'),(44,44,23,1,4999.00,'2026-08-13','Delivered','Card'),(45,45,53,4,112.00,'2026-08-14','Shipped','UPI'),(46,46,15,2,5998.00,'2026-08-15','Delivered','Net Banking'),(47,47,37,1,399.00,'2026-08-16','Delivered','Card'),(48,48,1,1,74999.00,'2026-08-17','Pending','UPI'),(49,49,28,2,1998.00,'2026-08-18','Delivered','Cash on Delivery'),(50,50,46,1,699.00,'2026-08-19','Delivered','Card'),(51,1,19,2,4998.00,'2026-08-20','Shipped','UPI'),(52,2,34,3,360.00,'2026-08-21','Delivered','Net Banking'),(53,3,56,1,3999.00,'2026-08-22','Delivered','Card'),(54,4,21,2,1398.00,'2026-08-23','Pending','UPI'),(55,5,42,1,549.00,'2026-08-24','Delivered','Cash on Delivery'),(56,6,60,2,4998.00,'2026-08-25','Delivered','Card'),(57,7,32,1,349.00,'2026-08-26','Delivered','UPI'),(58,8,18,1,31999.00,'2026-08-27','Shipped','Net Banking'),(59,9,47,5,600.00,'2026-08-28','Delivered','Card'),(60,10,26,2,4998.00,'2026-08-29','Pending','UPI'),(61,11,52,3,180.00,'2026-08-30','Delivered','Cash on Delivery'),(62,12,39,1,200.00,'2026-08-31','Delivered','Card'),(63,13,5,1,27999.00,'2026-09-01','Delivered','UPI'),(64,14,58,2,2998.00,'2026-09-02','Shipped','Net Banking'),(65,15,24,1,5499.00,'2026-09-03','Delivered','Card'),(66,16,43,2,320.00,'2026-09-04','Pending','UPI'),(67,17,10,1,54999.00,'2026-09-05','Delivered','Cash on Delivery'),(68,18,50,3,1047.00,'2026-09-06','Delivered','Card'),(69,19,14,1,3499.00,'2026-09-07','Shipped','UPI'),(70,20,57,2,3398.00,'2026-09-08','Delivered','Net Banking'),(71,1,5,2,NULL,'2026-07-23','Pending',NULL),(72,2,12,1,NULL,'2026-07-23','Pending',NULL),(73,3,8,3,NULL,'2026-07-23','Pending',NULL),(74,4,20,1,NULL,'2026-07-23','Pending',NULL),(75,5,15,2,NULL,'2026-07-23','Pending',NULL),(76,6,30,1,NULL,'2026-07-23','Pending',NULL),(77,7,25,2,NULL,'2026-07-23','Pending',NULL),(78,8,10,1,NULL,'2026-07-23','Pending',NULL),(79,9,18,3,NULL,'2026-07-23','Pending',NULL),(80,10,7,1,NULL,'2026-07-23','Pending',NULL),(81,11,22,2,NULL,'2026-07-23','Pending',NULL),(82,12,14,1,NULL,'2026-07-23','Pending',NULL),(83,13,35,2,NULL,'2026-07-23','Pending',NULL),(84,14,40,1,NULL,'2026-07-23','Pending',NULL),(85,15,28,2,NULL,'2026-07-23','Pending',NULL),(86,16,6,1,NULL,'2026-07-23','Pending',NULL),(87,17,11,3,NULL,'2026-07-23','Pending',NULL),(88,18,45,1,NULL,'2026-07-23','Pending',NULL),(89,19,16,2,NULL,'2026-07-23','Pending',NULL),(90,20,27,1,NULL,'2026-07-23','Pending',NULL),(91,21,50,2,NULL,'2026-07-23','Pending',NULL),(92,22,9,1,NULL,'2026-07-23','Pending',NULL),(93,23,13,2,NULL,'2026-07-23','Pending',NULL),(94,24,33,1,NULL,'2026-07-23','Pending',NULL),(95,25,55,2,NULL,'2026-07-23','Cancelled',NULL),(96,26,2,1,NULL,'2026-07-23','Pending',NULL),(97,27,31,2,NULL,'2026-07-23','Pending',NULL),(98,28,41,1,NULL,'2026-07-23','Pending',NULL),(99,29,17,3,NULL,'2026-07-23','Pending',NULL),(100,30,60,1,NULL,'2026-07-23','Cancelled',NULL),(101,31,24,2,NULL,'2026-07-23','Pending',NULL),(102,32,38,1,NULL,'2026-07-23','Pending',NULL),(103,33,44,2,NULL,'2026-07-23','Pending',NULL),(104,34,19,1,NULL,'2026-07-23','Pending',NULL),(105,35,29,2,NULL,'2026-07-23','Pending',NULL),(106,36,53,1,NULL,'2026-07-23','Cancelled',NULL),(107,37,4,2,NULL,'2026-07-23','Pending',NULL),(108,38,36,1,NULL,'2026-07-23','Pending',NULL),(109,39,47,2,NULL,'2026-07-23','Pending',NULL),(110,40,21,1,NULL,'2026-07-23','Pending',NULL),(111,41,58,2,NULL,'2026-07-23','Pending',NULL),(112,42,3,1,NULL,'2026-07-23','Pending',NULL),(113,43,26,2,NULL,'2026-07-23','Pending',NULL),(114,44,32,1,NULL,'2026-07-23','Pending',NULL),(115,45,48,3,NULL,'2026-07-23','Pending',NULL),(116,46,23,2,NULL,'2026-07-23','Pending',NULL),(117,47,52,1,NULL,'2026-07-23','Pending',NULL),(118,48,39,2,NULL,'2026-07-23','Pending',NULL),(119,49,57,1,NULL,'2026-07-23','Cancelled',NULL),(120,50,34,2,NULL,'2026-07-23','Pending',NULL),(121,1,42,1,NULL,'2026-07-23','Pending',NULL),(122,2,56,2,NULL,'2026-07-23','Cancelled',NULL),(123,3,1,1,NULL,'2026-07-23','Pending',NULL),(124,4,49,2,NULL,'2026-07-23','Pending',NULL),(125,5,37,1,NULL,'2026-07-23','Pending',NULL),(126,6,43,3,NULL,'2026-07-23','Pending',NULL),(127,7,54,2,NULL,'2026-07-23','Cancelled',NULL),(128,8,59,1,NULL,'2026-07-23','Pending',NULL),(129,9,46,2,NULL,'2026-07-23','Pending',NULL),(130,10,51,1,NULL,'2026-07-23','Cancelled',NULL),(131,11,5,2,NULL,'2026-07-23','Pending',NULL),(132,12,18,1,NULL,'2026-07-23','Pending',NULL),(133,13,22,3,NULL,'2026-07-23','Pending',NULL),(134,14,11,2,NULL,'2026-07-23','Pending',NULL),(135,15,30,1,NULL,'2026-07-23','Pending',NULL),(136,16,14,2,NULL,'2026-07-23','Pending',NULL),(137,17,7,1,NULL,'2026-07-23','Pending',NULL),(138,18,60,2,NULL,'2026-07-23','Cancelled',NULL),(139,19,25,1,NULL,'2026-07-23','Pending',NULL),(140,20,8,2,NULL,'2026-07-23','Pending',NULL),(141,21,33,1,NULL,'2026-07-23','Pending',NULL),(142,22,45,2,NULL,'2026-07-23','Pending',NULL),(143,23,20,1,NULL,'2026-07-23','Pending',NULL),(144,24,17,2,NULL,'2026-07-23','Pending',NULL),(145,25,12,1,NULL,'2026-07-23','Pending',NULL),(146,26,40,2,NULL,'2026-07-23','Pending',NULL),(147,27,27,1,NULL,'2026-07-23','Pending',NULL),(148,28,35,2,NULL,'2026-07-23','Pending',NULL),(149,29,50,1,NULL,'2026-07-23','Cancelled',NULL),(150,30,55,2,NULL,'2026-07-23','Cancelled',NULL),(151,1,7,1,NULL,'2026-07-23','Pending',NULL),(152,1,8,1,NULL,'2026-07-23','Pending',NULL),(153,1,1,1,NULL,'2026-08-01','Pending',NULL),(154,1,2,1,NULL,'2026-08-01','Pending',NULL),(155,51,2,1,NULL,'2026-08-02','Pending',NULL),(156,51,3,1,NULL,'2026-08-02','Packed','Cash On Delivery'),(157,1,2,1,NULL,'2026-08-05','Pending',NULL),(158,1,22,1,NULL,'2026-08-10','Packed','Cash On Delivery');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `payment_method` varchar(30) DEFAULT NULL,
  `payment_status` varchar(20) DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  PRIMARY KEY (`payment_id`),
  KEY `order_id` (`order_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `payment_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user_registration` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
INSERT INTO `payment` VALUES (1,1,1,74999.00,'UPI','Success','2026-07-01'),(2,2,2,3998.00,'Card','Success','2026-07-02'),(3,3,3,4599.00,'Cash on Delivery','Pending','2026-07-03'),(4,4,4,62999.00,'Net Banking','Success','2026-07-04'),(5,5,5,5598.00,'UPI','Pending','2026-07-05'),(6,6,6,31999.00,'Card','Success','2026-07-06'),(7,7,7,84.00,'UPI','Success','2026-07-07'),(8,8,8,54999.00,'Card','Failed','2026-07-08'),(9,9,9,55998.00,'Net Banking','Success','2026-07-09'),(10,10,10,349.00,'Cash on Delivery','Pending','2026-07-10'),(11,11,11,300.00,'UPI','Success','2026-07-11'),(12,12,12,42999.00,'Card','Success','2026-07-12'),(13,13,13,398.00,'UPI','Pending','2026-07-13'),(14,14,14,5499.00,'Card','Success','2026-07-14'),(15,15,15,4998.00,'Net Banking','Success','2026-07-15'),(16,16,16,58999.00,'UPI','Success','2026-07-16'),(17,17,17,3598.00,'Cash on Delivery','Pending','2026-07-17'),(18,18,18,480.00,'Card','Success','2026-07-18'),(19,19,19,16999.00,'UPI','Success','2026-07-19'),(20,20,20,698.00,'Net Banking','Success','2026-07-20'),(21,21,21,18999.00,'Card','Success','2026-07-21'),(22,22,22,6998.00,'UPI','Success','2026-07-22'),(23,23,23,2299.00,'Cash on Delivery','Cancelled','2026-07-23'),(24,24,24,899.00,'Card','Success','2026-07-24'),(25,25,25,15998.00,'UPI','Success','2026-07-25'),(26,26,26,249.00,'Net Banking','Pending','2026-07-26'),(27,27,27,6998.00,'Card','Success','2026-07-27'),(28,28,28,1499.00,'UPI','Success','2026-07-28'),(29,29,29,1620.00,'Cash on Delivery','Pending','2026-07-29'),(30,30,30,79999.00,'Card','Success','2026-07-30'),(31,31,31,180.00,'UPI','Success','2026-07-31'),(32,32,32,120.00,'Net Banking','Pending','2026-08-01'),(33,33,33,1798.00,'Card','Success','2026-08-02'),(34,34,34,1699.00,'UPI','Success','2026-08-03'),(35,35,35,47999.00,'Cash on Delivery','Pending','2026-08-04'),(36,36,36,1240.00,'UPI','Success','2026-08-05'),(37,37,37,64999.00,'Card','Success','2026-08-06'),(38,38,38,1999.00,'Cash on Delivery','Pending','2026-08-07'),(39,39,39,9998.00,'Net Banking','Success','2026-08-08'),(40,40,40,897.00,'UPI','Success','2026-08-09'),(41,41,41,1299.00,'Card','Success','2026-08-10'),(42,42,42,25999.00,'UPI','Success','2026-08-11'),(43,43,43,390.00,'Cash on Delivery','Pending','2026-08-12'),(44,44,44,4999.00,'Card','Success','2026-08-13'),(45,45,45,112.00,'UPI','Success','2026-08-14'),(46,46,46,5998.00,'Net Banking','Success','2026-08-15'),(47,47,47,399.00,'Card','Success','2026-08-16'),(48,48,48,74999.00,'UPI','Pending','2026-08-17'),(49,49,49,1998.00,'Cash on Delivery','Success','2026-08-18'),(50,50,50,699.00,'Card','Success','2026-08-19'),(51,51,1,4998.00,'UPI','Success','2026-08-20'),(52,52,2,360.00,'Net Banking','Success','2026-08-21'),(53,53,3,3999.00,'Card','Success','2026-08-22'),(54,54,4,1398.00,'UPI','Pending','2026-08-23'),(55,55,5,549.00,'Cash on Delivery','Success','2026-08-24'),(56,56,6,4998.00,'Card','Success','2026-08-25'),(57,57,7,349.00,'UPI','Success','2026-08-26'),(58,58,8,31999.00,'Net Banking','Success','2026-08-27'),(59,59,9,600.00,'Card','Success','2026-08-28'),(60,60,10,4998.00,'UPI','Pending','2026-08-29'),(61,61,11,180.00,'Cash on Delivery','Success','2026-08-30'),(62,62,12,200.00,'Card','Success','2026-08-31'),(63,63,13,27999.00,'UPI','Success','2026-09-01'),(64,64,14,2998.00,'Net Banking','Success','2026-09-02'),(65,65,15,5499.00,'Card','Success','2026-09-03'),(66,66,16,320.00,'UPI','Pending','2026-09-04'),(67,67,17,54999.00,'Cash on Delivery','Success','2026-09-05'),(68,68,18,1047.00,'Card','Success','2026-09-06'),(69,69,19,3499.00,'UPI','Success','2026-09-07'),(70,70,20,3398.00,'Net Banking','Success','2026-09-08'),(71,5,5,5598.00,'Cash On Delivery','Paid','2026-07-29'),(72,8,8,54999.00,'Cash On Delivery','Paid','2026-07-29'),(73,11,11,300.00,'Credit Card','Paid','2026-07-29'),(74,32,32,120.00,'Cash On Delivery','Paid','2026-07-29'),(75,156,51,NULL,'Cash On Delivery','Paid','2026-08-02'),(76,158,1,NULL,'Cash On Delivery','Paid','2026-08-10');
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_list`
--

DROP TABLE IF EXISTS `product_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_list` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `product_name` varchar(100) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `brand` varchar(50) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `stock_quantity` int DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT NULL,
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=62 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_list`
--

LOCK TABLES `product_list` WRITE;
/*!40000 ALTER TABLE `product_list` DISABLE KEYS */;
INSERT INTO `product_list` VALUES (1,'Samsung Galaxy S24','Electronics','Samsung',74999.00,40,4.8),(2,'iPhone 15','Electronics','Apple',79999.00,35,4.9),(3,'Redmi Note 13','Electronics','Xiaomi',18999.00,60,4.5),(4,'OnePlus 12','Electronics','OnePlus',64999.00,30,4.7),(5,'Vivo V30','Electronics','Vivo',27999.00,45,4.4),(6,'Realme Narzo 70','Electronics','Realme',16999.00,55,4.3),(7,'HP Pavilion Laptop','Electronics','HP',62999.00,20,4.6),(8,'Dell Inspiron 15','Electronics','Dell',58999.00,18,4.5),(9,'Lenovo IdeaPad 3','Electronics','Lenovo',47999.00,25,4.4),(10,'Asus VivoBook','Electronics','Asus',54999.00,22,4.6),(11,'Sony Headphones','Accessories','Sony',7999.00,70,4.7),(12,'Boat Rockerz 450','Accessories','Boat',1999.00,100,4.3),(13,'JBL Bluetooth Speaker','Accessories','JBL',4999.00,60,4.6),(14,'Noise Smart Watch','Accessories','Noise',3499.00,80,4.4),(15,'Fire-Boltt Smart Watch','Accessories','Fire-Boltt',2999.00,90,4.2),(16,'LG Smart TV 43 Inch','Electronics','LG',42999.00,15,4.7),(17,'Samsung Washing Machine','Home Appliances','Samsung',25999.00,12,4.5),(18,'Whirlpool Refrigerator','Home Appliances','Whirlpool',31999.00,10,4.6),(19,'Prestige Pressure Cooker','Kitchen','Prestige',2499.00,75,4.8),(20,'Pigeon Mixer Grinder','Kitchen','Pigeon',3499.00,50,4.4),(21,'Milton Water Bottle','Kitchen','Milton',699.00,120,4.5),(22,'Cello Lunch Box','Kitchen','Cello',899.00,90,4.4),(23,'Nike Running Shoes','Fashion','Nike',4999.00,40,4.7),(24,'Adidas Sneakers','Fashion','Adidas',5499.00,35,4.6),(25,'Puma Sports Shoes','Fashion','Puma',4599.00,45,4.5),(26,'Levis Jeans','Fashion','Levis',2499.00,60,4.4),(27,'Allen Solly Shirt','Fashion','Allen Solly',1799.00,70,4.3),(28,'Peter England T-Shirt','Fashion','Peter England',999.00,80,4.2),(29,'US Polo Hoodie','Fashion','US Polo',2299.00,50,4.5),(30,'Woodland Sandals','Fashion','Woodland',2799.00,30,4.4),(31,'Dove Shampoo','Personal Care','Dove',299.00,120,4.5),(32,'Head & Shoulders Shampoo','Personal Care','P&G',349.00,100,4.4),(33,'Lux Soap Pack','Personal Care','Lux',199.00,150,4.3),(34,'Colgate Toothpaste','Personal Care','Colgate',120.00,200,4.8),(35,'Oral-B Toothbrush','Personal Care','Oral-B',99.00,180,4.6),(36,'Nivea Face Wash','Personal Care','Nivea',249.00,140,4.5),(37,'Mamaearth Face Cream','Personal Care','Mamaearth',399.00,100,4.4),(38,'Dettol Hand Wash','Personal Care','Dettol',180.00,160,4.7),(39,'Surf Excel Detergent','Household','HUL',599.00,90,4.8),(40,'Ariel Detergent','Household','P&G',549.00,95,4.7),(41,'Lizol Floor Cleaner','Household','Lizol',210.00,130,4.6),(42,'Harpic Toilet Cleaner','Household','Harpic',195.00,140,4.7),(43,'Fortune Sunflower Oil 1L','Grocery','Fortune',185.00,100,4.8),(44,'Aashirvaad Atta 5kg','Grocery','Aashirvaad',289.00,80,4.9),(45,'Tata Salt 1kg','Grocery','Tata',28.00,200,4.9),(46,'India Gate Basmati Rice 5kg','Grocery','India Gate',699.00,60,4.8),(47,'Bru Instant Coffee','Beverages','Bru',375.00,90,4.5),(48,'Taj Mahal Tea 1kg','Beverages','Brooke Bond',620.00,70,4.7),(49,'Horlicks 1kg','Health','Horlicks',499.00,75,4.6),(50,'Boost 500g','Health','Boost',349.00,85,4.5),(51,'Classmate Notebook','Stationery','Classmate',80.00,250,4.8),(52,'Apsara Pencil Box','Stationery','Apsara',60.00,300,4.7),(53,'Cello Ball Pen Pack','Stationery','Cello',120.00,220,4.6),(54,'Casio Scientific Calculator','Electronics','Casio',899.00,40,4.9),(55,'Wildcraft Backpack','Bags','Wildcraft',1999.00,45,4.7),(56,'Skybags Trolley Bag','Bags','Skybags',3999.00,20,4.8),(57,'Philips Trimmer','Electronics','Philips',1699.00,55,4.7),(58,'Havells Iron Box','Home Appliances','Havells',1499.00,35,4.6),(59,'Bajaj Electric Kettle','Home Appliances','Bajaj',1299.00,50,4.5),(60,'Crompton Ceiling Fan','Home Appliances','Crompton',2499.00,40,4.7),(61,'iPhone 14','Electronics','Apple',65000.00,10,4.9);
/*!40000 ALTER TABLE `product_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_recommendation`
--

DROP TABLE IF EXISTS `product_recommendation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_recommendation` (
  `recommendation_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `product_id` int NOT NULL,
  `recommended_product_id` int NOT NULL,
  `min_budget` decimal(10,2) DEFAULT NULL,
  `max_budget` decimal(10,2) DEFAULT NULL,
  `recommendation_reason` varchar(100) DEFAULT NULL,
  `recommendation_type` enum('Product Based','Budget Based','Product + Budget') DEFAULT 'Product Based',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`recommendation_id`),
  KEY `user_id` (`user_id`),
  KEY `product_id` (`product_id`),
  KEY `recommended_product_id` (`recommended_product_id`),
  CONSTRAINT `product_recommendation_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_registration` (`user_id`),
  CONSTRAINT `product_recommendation_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product_list` (`product_id`),
  CONSTRAINT `product_recommendation_ibfk_3` FOREIGN KEY (`recommended_product_id`) REFERENCES `product_list` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=86 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_recommendation`
--

LOCK TABLES `product_recommendation` WRITE;
/*!40000 ALTER TABLE `product_recommendation` DISABLE KEYS */;
INSERT INTO `product_recommendation` VALUES (1,1,1,2,70000.00,85000.00,'Similar flagship smartphone','Product Based','2026-07-18 12:50:58'),(2,2,2,4,60000.00,85000.00,'Premium smartphone alternative','Product Based','2026-07-18 12:50:58'),(3,3,3,6,15000.00,25000.00,'Budget smartphone','Budget Based','2026-07-18 12:50:58'),(4,4,4,1,60000.00,80000.00,'High performance mobile','Product Based','2026-07-18 12:50:58'),(5,5,5,3,15000.00,30000.00,'Mid-range mobile','Budget Based','2026-07-18 12:50:58'),(6,6,6,5,15000.00,30000.00,'Similar price mobile','Product Based','2026-07-18 12:50:58'),(7,7,7,8,50000.00,70000.00,'Laptop alternative','Product Based','2026-07-18 12:50:58'),(8,8,8,9,45000.00,65000.00,'Budget laptop','Budget Based','2026-07-18 12:50:58'),(9,9,9,10,45000.00,60000.00,'Similar laptop','Product Based','2026-07-18 12:50:58'),(10,10,10,7,50000.00,70000.00,'Laptop recommendation','Product Based','2026-07-18 12:50:58'),(11,11,11,13,4000.00,9000.00,'Audio accessories','Product Based','2026-07-18 12:50:58'),(12,12,12,11,1000.00,3000.00,'Budget headphone','Budget Based','2026-07-18 12:50:58'),(13,13,13,11,4000.00,9000.00,'Wireless audio','Product Based','2026-07-18 12:50:58'),(14,14,14,15,2000.00,5000.00,'Smart watch','Product Based','2026-07-18 12:50:58'),(15,15,15,14,2000.00,5000.00,'Affordable smartwatch','Budget Based','2026-07-18 12:50:58'),(16,16,16,17,25000.00,50000.00,'Home appliance','Product Based','2026-07-18 12:50:58'),(17,17,17,18,20000.00,40000.00,'Kitchen appliance','Product Based','2026-07-18 12:50:58'),(18,18,18,17,25000.00,40000.00,'Refrigerator alternative','Product Based','2026-07-18 12:50:58'),(19,19,19,20,2000.00,5000.00,'Kitchen essentials','Product Based','2026-07-18 12:50:58'),(20,20,20,19,2000.00,5000.00,'Mixer recommendation','Product Based','2026-07-18 12:50:58'),(21,21,21,22,500.00,1500.00,'Similar kitchen product','Product Based','2026-07-18 12:52:21'),(22,22,22,21,500.00,1500.00,'Budget kitchen item','Budget Based','2026-07-18 12:52:21'),(23,23,23,24,4000.00,7000.00,'Sports shoe alternative','Product Based','2026-07-18 12:52:21'),(24,24,24,25,4000.00,7000.00,'Fashion recommendation','Product Based','2026-07-18 12:52:21'),(25,25,25,23,4000.00,7000.00,'Running shoes option','Product Based','2026-07-18 12:52:21'),(26,26,26,27,1000.00,3000.00,'Casual wear','Budget Based','2026-07-18 12:52:21'),(27,27,27,28,800.00,2500.00,'Shirt recommendation','Product Based','2026-07-18 12:52:21'),(28,28,28,29,1500.00,3000.00,'Winter wear','Product Based','2026-07-18 12:52:21'),(29,29,29,30,2000.00,4000.00,'Footwear suggestion','Product Based','2026-07-18 12:52:21'),(30,30,30,29,2000.00,4000.00,'Similar sandals','Budget Based','2026-07-18 12:52:21'),(31,31,31,32,200.00,500.00,'Hair care products','Product Based','2026-07-18 12:52:21'),(32,32,32,31,200.00,500.00,'Budget shampoo','Budget Based','2026-07-18 12:52:21'),(33,33,33,34,100.00,300.00,'Bath essentials','Product Based','2026-07-18 12:52:21'),(34,34,34,35,50.00,200.00,'Dental care','Product Based','2026-07-18 12:52:21'),(35,35,35,36,50.00,300.00,'Oral care products','Product Based','2026-07-18 12:52:21'),(36,36,36,37,200.00,500.00,'Skin care','Product Based','2026-07-18 12:52:21'),(37,37,37,38,200.00,500.00,'Beauty products','Budget Based','2026-07-18 12:52:21'),(38,38,38,39,100.00,300.00,'Hygiene products','Product Based','2026-07-18 12:52:21'),(39,39,39,40,300.00,700.00,'Cleaning essentials','Product Based','2026-07-18 12:52:21'),(40,40,40,39,300.00,700.00,'Household care','Budget Based','2026-07-18 12:52:21'),(41,41,41,42,150.00,700.00,'Floor cleaning products','Product Based','2026-07-18 13:05:24'),(42,42,42,41,150.00,700.00,'Home cleaning alternative','Budget Based','2026-07-18 13:05:24'),(43,43,43,44,150.00,500.00,'Bathroom cleaning essentials','Product Based','2026-07-18 13:05:24'),(44,44,44,43,150.00,500.00,'Cleaning product recommendation','Product Based','2026-07-18 13:05:24'),(45,45,45,46,150.00,800.00,'Daily grocery products','Product Based','2026-07-18 13:05:24'),(46,46,46,45,200.00,800.00,'Rice recommendation','Product Based','2026-07-18 13:05:24'),(47,47,47,48,200.00,700.00,'Beverage products','Budget Based','2026-07-18 13:05:24'),(48,48,48,47,200.00,700.00,'Tea and coffee alternatives','Product Based','2026-07-18 13:05:24'),(49,49,49,50,300.00,700.00,'Health drink recommendation','Product Based','2026-07-18 13:05:24'),(50,50,50,49,300.00,700.00,'Nutrition products','Budget Based','2026-07-18 13:05:24'),(51,1,51,52,50.00,200.00,'Stationery products','Product Based','2026-07-18 13:05:24'),(52,2,52,53,50.00,200.00,'School essentials','Product Based','2026-07-18 13:05:24'),(53,3,53,54,20.00,100.00,'Daily grocery essentials','Budget Based','2026-07-18 13:05:24'),(54,4,54,55,500.00,1500.00,'Office essentials','Product Based','2026-07-18 13:05:24'),(55,5,55,56,1000.00,3000.00,'Travel accessories','Product Based','2026-07-18 13:05:24'),(56,6,56,55,1000.00,5000.00,'Travel bag recommendation','Budget Based','2026-07-18 13:05:24'),(57,7,57,58,1000.00,2500.00,'Personal grooming','Product Based','2026-07-18 13:05:24'),(58,8,58,59,1000.00,3000.00,'Home appliance recommendation','Product Based','2026-07-18 13:05:24'),(59,9,59,60,1000.00,3000.00,'Kitchen appliance','Product Based','2026-07-18 13:05:24'),(60,10,60,59,1000.00,3000.00,'Ceiling fan alternative','Budget Based','2026-07-18 13:05:24'),(61,11,1,4,60000.00,80000.00,'Premium smartphone alternative','Product Based','2026-07-18 13:05:27'),(62,12,2,5,20000.00,35000.00,'Budget smartphone option','Budget Based','2026-07-18 13:05:27'),(63,13,3,6,15000.00,30000.00,'Similar mobile features','Product + Budget','2026-07-18 13:05:27'),(64,14,7,8,50000.00,70000.00,'Gaming laptop recommendation','Product Based','2026-07-18 13:05:27'),(65,15,8,9,45000.00,65000.00,'Affordable laptop','Budget Based','2026-07-18 13:05:27'),(66,16,9,10,45000.00,70000.00,'Office laptop alternative','Product + Budget','2026-07-18 13:05:27'),(67,17,11,13,3000.00,8000.00,'Wireless audio recommendation','Product Based','2026-07-18 13:05:27'),(68,18,12,15,2000.00,5000.00,'Smart wearable option','Budget Based','2026-07-18 13:05:27'),(69,19,15,14,2000.00,5000.00,'Fitness watch alternative','Product + Budget','2026-07-18 13:05:27'),(70,20,16,17,25000.00,45000.00,'Home appliance recommendation','Product Based','2026-07-18 13:05:27'),(71,21,17,18,25000.00,45000.00,'Large appliance option','Budget Based','2026-07-18 13:05:27'),(72,22,19,20,2000.00,5000.00,'Kitchen appliance combo','Product + Budget','2026-07-18 13:05:27'),(73,23,23,24,4000.00,7000.00,'Sports shoe recommendation','Product Based','2026-07-18 13:05:27'),(74,24,24,25,4000.00,7000.00,'Casual footwear option','Budget Based','2026-07-18 13:05:27'),(75,25,27,28,1000.00,3000.00,'Clothing recommendation','Product + Budget','2026-07-18 13:05:27'),(76,26,31,32,200.00,500.00,'Hair care combo','Product Based','2026-07-18 13:05:27'),(77,27,33,34,100.00,300.00,'Bath essentials','Budget Based','2026-07-18 13:05:27'),(78,28,36,37,200.00,500.00,'Skin care products','Product + Budget','2026-07-18 13:05:27'),(79,29,41,42,200.00,700.00,'Cleaning essentials','Product Based','2026-07-18 13:05:27'),(80,30,59,60,1000.00,3000.00,'Kitchen appliance alternative','Product + Budget','2026-07-18 13:05:27'),(81,1,2,61,55000.00,70000.00,'best price','Budget Based','2026-08-01 18:30:00'),(84,1,1,2,70000.00,85000.00,'best price ','Product Based','2026-08-01 18:30:00'),(85,51,3,11,1000.00,10000.00,'similar','Product Based','2026-08-01 18:30:00');
/*!40000 ALTER TABLE `product_recommendation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ratings_reviews`
--

DROP TABLE IF EXISTS `ratings_reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ratings_reviews` (
  `review_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `rating` int DEFAULT NULL,
  `review` varchar(255) DEFAULT NULL,
  `review_date` date DEFAULT NULL,
  PRIMARY KEY (`review_id`),
  KEY `user_id` (`user_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `ratings_reviews_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_registration` (`user_id`),
  CONSTRAINT `ratings_reviews_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product_list` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ratings_reviews`
--

LOCK TABLES `ratings_reviews` WRITE;
/*!40000 ALTER TABLE `ratings_reviews` DISABLE KEYS */;
INSERT INTO `ratings_reviews` VALUES (1,1,1,5,'Excellent product','2026-07-05'),(2,2,12,4,'Good quality','2026-07-06'),(3,3,25,5,'Worth the money','2026-07-07'),(4,4,7,5,'Very satisfied','2026-07-08'),(5,5,30,4,'Nice product','2026-07-09'),(6,6,18,5,'Highly recommended','2026-07-10'),(7,7,45,4,'Good value','2026-07-11'),(8,8,10,2,'Not satisfied','2026-07-12'),(9,9,5,5,'Excellent performance','2026-07-13'),(10,10,40,4,'Works well','2026-07-14'),(11,11,52,5,'Very useful','2026-07-15'),(12,12,16,5,'Awesome quality','2026-07-16'),(13,13,33,3,'Average product','2026-07-17'),(14,14,24,5,'Loved it','2026-07-18'),(15,15,60,4,'Good purchase','2026-07-19'),(16,16,8,5,'Excellent laptop','2026-07-20'),(17,17,27,4,'Nice shirt','2026-07-21'),(18,18,43,4,'Good cleaning product','2026-07-22'),(19,19,6,5,'Best mobile','2026-07-23'),(20,20,50,4,'Good taste','2026-07-24'),(21,21,3,5,'Fast performance','2026-07-25'),(22,22,14,4,'Value for money','2026-07-26'),(23,23,29,3,'Can be better','2026-07-27'),(24,24,54,5,'Very accurate','2026-07-28'),(25,25,11,5,'Excellent sound quality','2026-07-29'),(26,26,36,4,'Good face wash','2026-07-30'),(27,27,20,5,'Excellent mixer grinder','2026-07-31'),(28,28,58,4,'Iron works perfectly','2026-08-01'),(29,29,41,5,'Very effective cleaner','2026-08-02'),(30,30,2,5,'Amazing iPhone','2026-08-03'),(31,31,48,4,'Good quality detergent','2026-08-04'),(32,32,35,4,'Nice toothbrush','2026-08-05'),(33,33,22,5,'Lunch box is durable','2026-08-06'),(34,34,57,5,'Best trimmer','2026-08-07'),(35,35,9,4,'Laptop performance is good','2026-08-08'),(36,36,49,5,'Excellent grocery product','2026-08-09'),(37,37,4,5,'OnePlus is super fast','2026-08-10'),(38,38,55,4,'Useful backpack','2026-08-11'),(39,39,13,5,'Speaker sound is clear','2026-08-12'),(40,40,31,4,'Shampoo is effective','2026-08-13'),(41,41,59,5,'Kettle heats quickly','2026-08-14'),(42,42,17,5,'Washing machine is excellent','2026-08-15'),(43,43,44,4,'Cleaner works well','2026-08-16'),(44,44,23,5,'Shoes are comfortable','2026-08-17'),(45,45,53,5,'Salt quality is good','2026-08-18'),(46,46,15,4,'Smart watch is nice','2026-08-19'),(47,47,37,4,'Face cream is good','2026-08-20'),(48,48,1,5,'Best smartphone purchase','2026-08-21'),(49,49,28,4,'T-shirt quality is good','2026-08-22'),(50,50,46,5,'Rice quality is excellent','2026-08-23');
/*!40000 ALTER TABLE `ratings_reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shopping_cart`
--

DROP TABLE IF EXISTS `shopping_cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shopping_cart` (
  `cart_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `added_date` date DEFAULT NULL,
  PRIMARY KEY (`cart_id`),
  KEY `user_id` (`user_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `shopping_cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_registration` (`user_id`),
  CONSTRAINT `shopping_cart_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product_list` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=92 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shopping_cart`
--

LOCK TABLES `shopping_cart` WRITE;
/*!40000 ALTER TABLE `shopping_cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `shopping_cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_login`
--

DROP TABLE IF EXISTS `user_login`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_login` (
  `login_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `last_login` timestamp NULL DEFAULT NULL,
  `login_status` enum('Active','Inactive') DEFAULT 'Inactive',
  PRIMARY KEY (`login_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `user_login_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_registration` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_login`
--

LOCK TABLES `user_login` WRITE;
/*!40000 ALTER TABLE `user_login` DISABLE KEYS */;
INSERT INTO `user_login` VALUES (1,1,'user01','pass123','2026-07-01 03:45:00','Active'),(2,2,'user02','pass123','2026-07-02 04:50:00','Active'),(3,3,'user03','pass123','2026-07-03 05:40:00','Inactive'),(4,4,'user04','pass123','2026-07-04 03:15:00','Active'),(5,5,'user05','pass123','2026-07-05 02:00:00','Inactive'),(6,6,'user06','pass123','2026-07-06 03:30:00','Active'),(7,7,'user07','pass123','2026-07-07 06:45:00','Active'),(8,8,'user08','pass123','2026-07-07 22:10:00','Inactive'),(9,9,'user09','pass123','2026-07-08 23:50:00','Active'),(10,10,'user10','pass123','2026-07-10 00:40:00','Active'),(11,11,'user11','pass123','2026-07-11 02:55:00','Inactive'),(12,12,'user12','pass123','2026-07-12 04:15:00','Active'),(13,13,'user13','pass123','2026-07-13 05:30:00','Active'),(14,14,'user14','pass123','2026-07-13 21:05:00','Inactive'),(15,15,'user15','pass123','2026-07-14 23:20:00','Active'),(16,16,'user16','pass123','2026-07-15 19:50:00','Active'),(17,17,'user17','pass123','2026-07-17 02:10:00','Inactive'),(18,18,'user18','pass123','2026-07-18 04:45:00','Active'),(19,19,'user19','pass123','2026-07-19 03:35:00','Active'),(20,20,'user20','pass123','2026-07-20 03:25:00','Inactive'),(21,21,'user21','pass123','2026-07-21 01:00:00','Active'),(22,22,'user22','pass123','2026-07-22 05:55:00','Active'),(23,23,'user23','pass123','2026-07-23 07:10:00','Inactive'),(24,24,'user24','pass123','2026-07-23 21:45:00','Active'),(25,25,'user25','pass123','2026-07-24 22:40:00','Active'),(26,26,'user26','pass123','2026-07-26 04:00:00','Inactive'),(27,27,'user27','pass123','2026-07-27 04:35:00','Active'),(28,28,'user28','pass123','2026-07-28 02:50:00','Active'),(29,29,'user29','pass123','2026-07-29 01:45:00','Inactive'),(30,30,'user30','pass123','2026-07-30 01:10:00','Active'),(31,31,'user31','pass123','2026-07-31 03:40:00','Active'),(32,32,'user32','pass123','2026-08-01 05:05:00','Inactive'),(33,33,'user33','pass123','2026-08-02 05:50:00','Active'),(34,34,'user34','pass123','2026-08-03 07:20:00','Active'),(35,35,'user35','pass123','2026-08-03 20:40:00','Inactive'),(36,36,'user36','pass123','2026-08-04 23:00:00','Active'),(37,37,'user37','pass123','2026-08-06 00:10:00','Active'),(38,38,'user38','pass123','2026-08-07 02:25:00','Inactive'),(39,39,'user39','pass123','2026-08-08 03:15:00','Active'),(40,40,'user40','pass123','2026-08-09 03:55:00','Active'),(41,41,'user41','pass123','2026-08-10 04:45:00','Inactive'),(42,42,'user42','pass123','2026-08-11 06:05:00','Active'),(43,43,'user43','pass123','2026-08-11 19:40:00','Active'),(44,44,'user44','pass123','2026-08-12 22:15:00','Inactive'),(45,45,'user45','pass123','2026-08-13 23:55:00','Active'),(46,46,'user46','pass123','2026-08-15 01:20:00','Active'),(47,47,'user47','pass123','2026-08-16 02:45:00','Inactive'),(48,48,'user48','pass123','2026-08-17 04:10:00','Active'),(49,49,'user49','pass123','2026-08-18 05:25:00','Active'),(50,50,'user50','pass123','2026-08-19 06:00:00','Inactive'),(51,1,'bharath','12345',NULL,'Active'),(52,51,'rithesh','1234',NULL,'Inactive');
/*!40000 ALTER TABLE `user_login` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_registration`
--

DROP TABLE IF EXISTS `user_registration`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_registration` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(15) DEFAULT NULL,
  `full_name` varchar(30) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone_number` varchar(15) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  `gender` enum('Male','Female') DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_registration`
--

LOCK TABLES `user_registration` WRITE;
/*!40000 ALTER TABLE `user_registration` DISABLE KEYS */;
INSERT INTO `user_registration` VALUES (1,'user01','Arun Kumar','user01@gmail.com','9876500001','pass123','Male','2000-01-15','2026-07-18 10:00:49'),(2,'user02','Priya Sharma','user02@gmail.com','9876500002','pass123','Female','2001-02-10','2026-07-18 10:00:49'),(3,'user03','Karthik Raj','user03@gmail.com','9876500003','pass123','Male','1999-03-22','2026-07-18 10:00:49'),(4,'user04','Divya Lakshmi','user04@gmail.com','9876500004','pass123','Female','2002-04-18','2026-07-18 10:00:49'),(5,'user05','Vignesh Kumar','user05@gmail.com','9876500005','pass123','Male','2000-05-30','2026-07-18 10:00:49'),(6,'user06','Meena Rani','user06@gmail.com','9876500006','pass123','Female','2001-06-12','2026-07-18 10:00:49'),(7,'user07','Surya Prakash','user07@gmail.com','9876500007','pass123','Male','1998-07-25','2026-07-18 10:00:49'),(8,'user08','Anitha Devi','user08@gmail.com','9876500008','pass123','Female','2002-08-14','2026-07-18 10:00:49'),(9,'user09','Lokesh Babu','user09@gmail.com','9876500009','pass123','Male','1999-09-09','2026-07-18 10:00:49'),(10,'user10','Keerthana S','user10@gmail.com','9876500010','pass123','Female','2001-10-21','2026-07-18 10:00:49'),(11,'user11','Rahul Kumar','user11@gmail.com','9876500011','pass123','Male','2000-11-11','2026-07-18 10:00:49'),(12,'user12','Nisha Priya','user12@gmail.com','9876500012','pass123','Female','1999-12-15','2026-07-18 10:00:49'),(13,'user13','Ajith Kumar','user13@gmail.com','9876500013','pass123','Male','2002-01-08','2026-07-18 10:00:49'),(14,'user14','Harini R','user14@gmail.com','9876500014','pass123','Female','2001-02-17','2026-07-18 10:00:49'),(15,'user15','Sathish Kumar','user15@gmail.com','9876500015','pass123','Male','1998-03-28','2026-07-18 10:00:49'),(16,'user16','Pavithra M','user16@gmail.com','9876500016','pass123','Female','2000-04-19','2026-07-18 10:00:49'),(17,'user17','Praveen Raj','user17@gmail.com','9876500017','pass123','Male','2001-05-05','2026-07-18 10:00:49'),(18,'user18','Sneha K','user18@gmail.com','9876500018','pass123','Female','1999-06-27','2026-07-18 10:00:49'),(19,'user19','Naveen Kumar','user19@gmail.com','9876500019','pass123','Male','2002-07-13','2026-07-18 10:00:49'),(20,'user20','Aishwarya S','user20@gmail.com','9876500020','pass123','Female','2000-08-22','2026-07-18 10:00:49'),(21,'user21','Manikandan P','user21@gmail.com','9876500021','pass123','Male','1998-09-18','2026-07-18 10:00:49'),(22,'user22','Deepika R','user22@gmail.com','9876500022','pass123','Female','2001-10-29','2026-07-18 10:00:49'),(23,'user23','Kishore V','user23@gmail.com','9876500023','pass123','Male','2000-11-14','2026-07-18 10:00:49'),(24,'user24','Monisha L','user24@gmail.com','9876500024','pass123','Female','2002-12-03','2026-07-18 10:00:49'),(25,'user25','Saravanan M','user25@gmail.com','9876500025','pass123','Male','1999-01-26','2026-07-18 10:00:49'),(26,'user26','Swathi P','user26@gmail.com','9876500026','pass123','Female','2001-02-11','2026-07-18 10:00:49'),(27,'user27','Dinesh Kumar','user27@gmail.com','9876500027','pass123','Male','2000-03-07','2026-07-18 10:00:49'),(28,'user28','Gayathri N','user28@gmail.com','9876500028','pass123','Female','1998-04-24','2026-07-18 10:00:49'),(29,'user29','Ashwin Raj','user29@gmail.com','9876500029','pass123','Male','2002-05-20','2026-07-18 10:00:49'),(30,'user30','Roshini T','user30@gmail.com','9876500030','pass123','Female','2001-06-16','2026-07-18 10:00:49'),(31,'user31','Madhan Kumar','user31@gmail.com','9876500031','pass123','Male','1999-07-08','2026-07-18 10:00:49'),(32,'user32','Kavya S','user32@gmail.com','9876500032','pass123','Female','2000-08-12','2026-07-18 10:00:49'),(33,'user33','Santhosh R','user33@gmail.com','9876500033','pass123','Male','2001-09-19','2026-07-18 10:00:49'),(34,'user34','Ramya Devi','user34@gmail.com','9876500034','pass123','Female','1998-10-30','2026-07-18 10:00:49'),(35,'user35','Balaji K','user35@gmail.com','9876500035','pass123','Male','2002-11-25','2026-07-18 10:00:49'),(36,'user36','Revathi M','user36@gmail.com','9876500036','pass123','Female','2000-12-10','2026-07-18 10:00:49'),(37,'user37','Vinoth Kumar','user37@gmail.com','9876500037','pass123','Male','1999-01-15','2026-07-18 10:00:49'),(38,'user38','Janani R','user38@gmail.com','9876500038','pass123','Female','2001-02-28','2026-07-18 10:00:49'),(39,'user39','Gokul Krishna','user39@gmail.com','9876500039','pass123','Male','2000-03-18','2026-07-18 10:00:49'),(40,'user40','Preethi S','user40@gmail.com','9876500040','pass123','Female','1998-04-07','2026-07-18 10:00:49'),(41,'user41','Hari Prasad','user41@gmail.com','9876500041','pass123','Male','2002-05-26','2026-07-18 10:00:49'),(42,'user42','Bhavya L','user42@gmail.com','9876500042','pass123','Female','2001-06-14','2026-07-18 10:00:49'),(43,'user43','Suresh B','user43@gmail.com','9876500043','pass123','Male','1999-07-23','2026-07-18 10:00:49'),(44,'user44','Mahalakshmi P','user44@gmail.com','9876500044','pass123','Female','2000-08-09','2026-07-18 10:00:49'),(45,'user45','Ramesh Kumar','user45@gmail.com','9876500045','pass123','Male','1998-09-01','2026-07-18 10:00:49'),(46,'user46','Nandhini V','user46@gmail.com','9876500046','pass123','Female','2002-10-18','2026-07-18 10:00:49'),(47,'user47','Kiran Raj','user47@gmail.com','9876500047','pass123','Male','2001-11-06','2026-07-18 10:00:49'),(48,'user48','Shalini M','user48@gmail.com','9876500048','pass123','Female','1999-12-20','2026-07-18 10:00:49'),(49,'user49','Mohan Kumar','user49@gmail.com','9876500049','pass123','Male','2000-01-29','2026-07-18 10:00:49'),(50,'user50','Lavanya R','user50@gmail.com','9876500050','pass123','Female','2002-02-14','2026-07-18 10:00:49'),(51,'rithesh','rithesh kumar','rithesh1@gmail.com','9876543210','1234','Male','2005-12-12','2026-07-23 04:39:52');
/*!40000 ALTER TABLE `user_registration` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wishlist`
--

DROP TABLE IF EXISTS `wishlist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wishlist` (
  `wishlist_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `added_date` date DEFAULT NULL,
  PRIMARY KEY (`wishlist_id`),
  KEY `user_id` (`user_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `wishlist_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_registration` (`user_id`),
  CONSTRAINT `wishlist_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product_list` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=84 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wishlist`
--

LOCK TABLES `wishlist` WRITE;
/*!40000 ALTER TABLE `wishlist` DISABLE KEYS */;
INSERT INTO `wishlist` VALUES (1,1,10,'2026-07-05'),(2,2,15,'2026-07-06'),(3,3,22,'2026-07-07'),(4,4,8,'2026-07-08'),(5,5,30,'2026-07-09'),(6,6,14,'2026-07-10'),(7,7,40,'2026-07-11'),(8,8,18,'2026-07-12'),(9,9,25,'2026-07-13'),(10,10,5,'2026-07-14'),(11,11,12,'2026-07-15'),(12,12,45,'2026-07-16'),(13,13,28,'2026-07-17'),(14,14,35,'2026-07-18'),(15,15,50,'2026-07-19'),(16,16,6,'2026-07-20'),(17,17,19,'2026-07-21'),(18,18,55,'2026-07-22'),(19,19,24,'2026-07-23'),(20,20,9,'2026-07-24'),(21,21,33,'2026-07-25'),(22,22,60,'2026-07-26'),(23,23,17,'2026-07-27'),(24,24,41,'2026-07-28'),(25,25,26,'2026-07-29'),(26,26,3,'2026-07-30'),(27,27,38,'2026-07-31'),(28,28,47,'2026-08-01'),(29,29,20,'2026-08-02'),(30,30,13,'2026-08-03'),(31,31,52,'2026-08-04'),(32,32,7,'2026-08-05'),(33,33,31,'2026-08-06'),(34,34,44,'2026-08-07'),(35,35,58,'2026-08-08'),(36,36,21,'2026-08-09'),(37,37,16,'2026-08-10'),(38,38,49,'2026-08-11'),(39,39,36,'2026-08-12'),(40,40,11,'2026-08-13'),(41,41,54,'2026-08-14'),(42,42,27,'2026-08-15'),(43,43,2,'2026-08-16'),(44,44,39,'2026-08-17'),(45,45,46,'2026-08-18'),(46,46,23,'2026-08-19'),(47,47,57,'2026-08-20'),(48,48,34,'2026-08-21'),(49,49,43,'2026-08-22'),(50,50,29,'2026-08-23'),(51,1,51,'2026-08-24'),(52,2,4,'2026-08-25'),(53,3,56,'2026-08-26'),(54,4,32,'2026-08-27'),(55,5,48,'2026-08-28'),(56,6,1,'2026-08-29'),(57,7,37,'2026-08-30'),(58,8,53,'2026-08-31'),(59,9,42,'2026-09-01'),(60,10,59,'2026-09-02'),(61,11,18,'2026-09-03'),(62,12,24,'2026-09-04'),(63,13,6,'2026-09-05'),(64,14,50,'2026-09-06'),(65,15,35,'2026-09-07'),(66,16,15,'2026-09-08'),(67,17,40,'2026-09-09'),(68,18,28,'2026-09-10'),(69,19,8,'2026-09-11'),(70,20,45,'2026-09-12'),(71,21,12,'2026-09-13'),(72,22,55,'2026-09-14'),(73,23,31,'2026-09-15'),(74,24,20,'2026-09-16'),(75,25,60,'2026-09-17'),(76,26,17,'2026-09-18'),(77,27,44,'2026-09-19'),(78,28,9,'2026-09-20'),(79,29,52,'2026-09-21'),(80,30,26,'2026-09-22'),(81,1,1,'2026-08-01'),(82,51,5,'2026-08-01'),(83,51,9,'2026-08-01');
/*!40000 ALTER TABLE `wishlist` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-08-11 12:56:33
