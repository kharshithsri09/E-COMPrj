-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: ecom2728db
-- ------------------------------------------------------
-- Server version	8.0.45

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminid` binary(16) NOT NULL,
  `admin_username` varchar(50) NOT NULL,
  `admin_useremail` varchar(50) NOT NULL,
  `admin_password` varbinary(255) NOT NULL,
  `admin_address` tinytext NOT NULL,
  `admin_phoneno` varchar(10) NOT NULL,
  `admin_agree` enum('on','off') DEFAULT NULL,
  `admin_filename` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`adminid`),
  UNIQUE KEY `admin_useremail` (`admin_useremail`),
  UNIQUE KEY `admin_filename` (`admin_filename`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES (_binary '’™\Ã\«]ä\Ò©æpît¥D','harshith sai','komarthiharshith@gmail.com',_binary '$2b$12$EHAHTrtlUB6aNQxWboTQLOWgxnau.DYhgrb2gTz9iJCkIr5QI7E6a','vijayawada','9638527410','on','M5iK9n.png');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `cartid` binary(16) NOT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  `quantity` int unsigned DEFAULT NULL,
  PRIMARY KEY (`cartid`),
  KEY `itemid` (`itemid`),
  KEY `userid` (`userid`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
INSERT INTO `cart` VALUES (_binary '÷©πk¥\Ò©æpît¥D',_binary '\rOÆùg\Ò©æpît¥D',_binary 'ÿò˘c\Ò©æpît¥D',1);
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `item_name` longtext,
  `item_description` longtext,
  `item_about` longtext,
  `price` decimal(20,4) NOT NULL,
  `quantity` bigint DEFAULT NULL,
  `category` enum('home_appliences','Grocery','Fashion','Electronics','Sports','toys') DEFAULT NULL,
  `item_filename` varchar(20) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `added_by` binary(16) DEFAULT NULL,
  PRIMARY KEY (`itemid`),
  UNIQUE KEY `time_filename` (`item_filename`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary '\Ì\‚\◊f\\Ò©æpît¥D','Go Boult Wtch','Watch','Smart Watch',1999.0000,17,'Electronics','D8tG1h.jpg','2026-06-13 11:50:51',_binary '’™\Ã\«]ä\Ò©æpît¥D'),(_binary '\rOÆùg\Ò©æpît¥D','T-Shirt','T-shirt_desc','Summer ware',699.0000,73,'Fashion','N9cD8n.jpg','2026-06-13 16:23:03',_binary '’™\Ã\«]ä\Ò©æpît¥D'),(_binary '22M°g\Ò©æpît¥D','Air Fryer','home_desc','fryer',2899.0000,49,'home_appliences','Z1hB7h.jpg','2026-06-13 16:24:05',_binary '’™\Ã\«]ä\Ò©æpît¥D'),(_binary '3c9T`¨\Ò©æpît¥D','Super_car','car_desc','car_about',58998.0000,200,'toys','T3iH3j.png','2026-06-05 12:30:13',_binary '’™\Ã\«]ä\Ò©æpît¥D'),(_binary '…ò\·kg\Ò©æpît¥D','Basketball','sports_desc','sports ball',1099.0000,21,'Sports','D9aF8g.jpg','2026-06-13 16:21:09',_binary '’™\Ã\«]ä\Ò©æpît¥D'),(_binary '\…˙†\Ãj\Â\Ò©æpît¥D','car','car_desc','car_about',16789.0000,20,'Sports','R5jR7h.jpg','2026-06-18 12:47:39',_binary '’™\Ã\«]ä\Ò©æpît¥D'),(_binary 'ÿ¥—∑g;\Ò©æpît¥D','Renee Sunscreen','Renee Pink Therapy','SPF 50++',499.0000,49,'Fashion','F8mZ6r.jpg','2026-06-13 20:53:36',_binary '’™\Ã\«]ä\Ò©æpît¥D'),(_binary '\Ê/\Írg\Ò©æpît¥D','Chocos','food_desc','Food with milk',186.0000,98,'Grocery','L2hG0a.jpg','2026-06-13 16:21:57',_binary '’™\Ã\«]ä\Ò©æpît¥D');
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `order_detailsid` int unsigned NOT NULL AUTO_INCREMENT,
  `orderid` int unsigned DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `item_name` longtext,
  `item_price` decimal(10,2) DEFAULT NULL,
  `item_quantity` int unsigned DEFAULT NULL,
  `subtotal` decimal(20,4) DEFAULT NULL,
  `item_category` enum('home_appliences','Grocery','Fashion','Electronics','sports','toys') DEFAULT NULL,
  `item_filename` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`order_detailsid`),
  KEY `itemid` (`itemid`),
  KEY `orderid` (`orderid`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`orderid`) REFERENCES `orders` (`orderid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,3,_binary '\Ì\‚\◊f\\Ò©æpît¥D','Go Boult Wtch',1999.00,1,1999.0000,'Electronics','D8tG1h.jpg'),(2,4,_binary '\rOÆùg\Ò©æpît¥D','T-Shirt',699.00,1,699.0000,'Fashion','N9cD8n.jpg'),(3,4,_binary '\Ê/\Írg\Ò©æpît¥D','Chocos',186.00,1,186.0000,'Grocery','L2hG0a.jpg'),(4,4,_binary '…ò\·kg\Ò©æpît¥D','Basketball',1099.00,1,1099.0000,'sports','D9aF8g.jpg'),(5,5,_binary '22M°g\Ò©æpît¥D','Air Fryer',2899.00,1,2899.0000,'home_appliences','Z1hB7h.jpg'),(6,5,_binary '\Ê/\Írg\Ò©æpît¥D','Chocos',186.00,1,186.0000,'Grocery','L2hG0a.jpg'),(7,5,_binary '\Ì\‚\◊f\\Ò©æpît¥D','Go Boult Wtch',1999.00,1,1999.0000,'Electronics','D8tG1h.jpg'),(8,6,_binary 'ÿ¥—∑g;\Ò©æpît¥D','Renee Sunscreen',499.00,1,499.0000,'Fashion','F8mZ6r.jpg'),(9,7,_binary '\rOÆùg\Ò©æpît¥D','T-Shirt',699.00,1,699.0000,'Fashion','N9cD8n.jpg'),(10,7,_binary '…ò\·kg\Ò©æpît¥D','Basketball',1099.00,1,1099.0000,'sports','D9aF8g.jpg'),(11,7,_binary '\Ì\‚\◊f\\Ò©æpît¥D','Go Boult Wtch',1999.00,1,1999.0000,'Electronics','D8tG1h.jpg');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `orderid` int unsigned NOT NULL AUTO_INCREMENT,
  `razorpay_ordid` varchar(255) DEFAULT NULL,
  `razorpay_payment` varchar(100) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  `total_amount` decimal(20,4) DEFAULT NULL,
  `delivery` int unsigned DEFAULT '40',
  `tax` decimal(10,2) DEFAULT NULL,
  `grand_total` decimal(20,4) DEFAULT NULL,
  `status` varchar(30) DEFAULT 'paid',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`orderid`),
  KEY `idx_orders_userid` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (3,'order_T15GDEeA26Mg5w','pay_T15GPUetpNBS8n',_binary 'ÿò˘c\Ò©æpît¥D',1999.0000,40,99.95,2138.9500,'paid','2026-06-13 16:03:30'),(4,'order_T15dU0m7IisQ5E','pay_T15dgLPDVcXO1I',_binary 'ÿò˘c\Ò©æpît¥D',1984.0000,40,99.20,2123.2000,'paid','2026-06-13 16:25:31'),(5,'order_T1A3qxI140ur7N','pay_T1A4zcyAXmv5lN',_binary 'l¯£\‹g:\Ò©æpît¥D',5084.0000,40,254.20,5378.2000,'paid','2026-06-13 20:46:13'),(6,'order_T1AFQ0VUpbHM8O','pay_T1AFaujmjhYlmz',_binary 'ÿò˘c\Ò©æpît¥D',499.0000,40,24.95,563.9500,'paid','2026-06-13 20:56:13'),(7,'order_T3PHkfMxM8E1jF','pay_T3PIVjKTKFrAjm',_binary 'ÿò˘c\Ò©æpît¥D',3797.0000,40,189.85,4026.8500,'paid','2026-06-19 12:57:38');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `r_id` binary(16) NOT NULL,
  `r_text` longtext,
  `rating` enum('1','2','3','4','5') DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  PRIMARY KEY (`r_id`),
  KEY `itemid` (`itemid`),
  KEY `userid` (`userid`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (_binary '-\\Jˇj\Î\Ò©æpît¥D','good','3',_binary '\Ì\‚\◊f\\Ò©æpît¥D',_binary 'ÿò˘c\Ò©æpît¥D');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdata`
--

DROP TABLE IF EXISTS `userdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdata` (
  `userid` binary(16) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `useremail` varchar(50) NOT NULL,
  `userpassword` varbinary(255) DEFAULT NULL,
  `useraddress` text,
  `usergender` enum('male','female','others') DEFAULT NULL,
  `userphone` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `useremail` (`useremail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdata`
--

LOCK TABLES `userdata` WRITE;
/*!40000 ALTER TABLE `userdata` DISABLE KEYS */;
INSERT INTO `userdata` VALUES (_binary 'ÿò˘c\Ò©æpît¥D','Sai','harshith4122@gmail.com',_binary '$2b$12$GIvng1ZR.MN5lpbyoudqAeTkYdpVSkxjpIofNkmC89s3RikIVQx/O','LB Nagar','male','9573819575'),(_binary 'l¯£\‹g:\Ò©æpît¥D','R Suguna','ryalisuguna28@gmail.com',_binary '$2b$12$BITSh1VX1vL0lNo7wdbG5.PA.NceGlkwA33Oe.aWqEPJNb1yETWs6','Vizag','female','8919713322');
/*!40000 ALTER TABLE `userdata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-20 11:45:28
