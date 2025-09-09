-- MySQL dump 10.13  Distrib 8.0.42, for Linux (x86_64)
--
-- Host: localhost    Database: hotelchain
-- ------------------------------------------------------
-- Server version	8.0.42-0ubuntu0.24.04.1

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
-- Table structure for table `address_master`
--

DROP TABLE IF EXISTS `address_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `address_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `city` varchar(45) NOT NULL,
  `country` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address_master`
--

LOCK TABLES `address_master` WRITE;
/*!40000 ALTER TABLE `address_master` DISABLE KEYS */;
INSERT INTO `address_master` VALUES (1,'Mumbai','India'),(2,'Delhi','India'),(3,'Bengaluru','India'),(4,'Hyderabad','India'),(5,'Ahmedabad','India'),(6,'Chennai','India'),(7,'Kolkata','India'),(8,'Pune','India'),(9,'Jaipur','India'),(10,'Surat','India'),(11,'Lucknow','India'),(12,'Bhopal','India'),(13,'Chandigarh','India'),(14,'Nagpur','India'),(15,'Coimbatore','India'),(16,'New York','United States'),(17,'London','United Kingdom'),(18,'Tokyo','Japan'),(19,'Paris','France'),(20,'Berlin','Germany'),(21,'Toronto','Canada'),(22,'Sydney','Australia'),(23,'Beijing','China'),(24,'Dubai','United Arab Emirates'),(25,'Moscow','Russia'),(26,'Singapore','Singapore'),(27,'Bangkok','Thailand'),(28,'Madrid','Spain'),(29,'Rome','Italy'),(30,'Seoul','South Korea');
/*!40000 ALTER TABLE `address_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `booking`
--

DROP TABLE IF EXISTS `booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking` (
  `id` int NOT NULL,
  `booking_date` timestamp NOT NULL,
  `checkin_date` date NOT NULL,
  `checkout_date` date NOT NULL,
  `remarks` varchar(45) DEFAULT NULL,
  `customer_id` int DEFAULT NULL,
  `promotion_id` int NOT NULL,
  PRIMARY KEY (`id`,`promotion_id`),
  KEY `fk_booking_customer1_idx` (`customer_id`),
  KEY `fk_booking_promotion1_idx` (`promotion_id`),
  CONSTRAINT `fk_booking_customer1` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`id`),
  CONSTRAINT `fk_booking_promotion1` FOREIGN KEY (`promotion_id`) REFERENCES `promotion` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking`
--

LOCK TABLES `booking` WRITE;
/*!40000 ALTER TABLE `booking` DISABLE KEYS */;
/*!40000 ALTER TABLE `booking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `booking_has_room`
--

DROP TABLE IF EXISTS `booking_has_room`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking_has_room` (
  `booking_id` int NOT NULL AUTO_INCREMENT,
  `room_id` int NOT NULL,
  `room_hotel_id` int NOT NULL,
  `room_room_type_id` int NOT NULL,
  PRIMARY KEY (`booking_id`,`room_id`,`room_hotel_id`,`room_room_type_id`),
  KEY `fk_booking_has_room_room1_idx` (`room_id`,`room_hotel_id`,`room_room_type_id`),
  KEY `fk_booking_has_room_booking1_idx` (`booking_id`),
  CONSTRAINT `fk_booking_has_room_booking1` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`id`),
  CONSTRAINT `fk_booking_has_room_room1` FOREIGN KEY (`room_id`, `room_hotel_id`, `room_room_type_id`) REFERENCES `room` (`id`, `hotel_id`, `room_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking_has_room`
--

LOCK TABLES `booking_has_room` WRITE;
/*!40000 ALTER TABLE `booking_has_room` DISABLE KEYS */;
/*!40000 ALTER TABLE `booking_has_room` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chain`
--

DROP TABLE IF EXISTS `chain`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chain` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chain`
--

LOCK TABLES `chain` WRITE;
/*!40000 ALTER TABLE `chain` DISABLE KEYS */;
INSERT INTO `chain` VALUES (1,'Taj Hotels'),(2,'Oberoi Hotels & Resorts'),(3,'ITC Hotels'),(4,'Lemon Tree Hotels'),(5,'The Leela Palaces'),(6,'Marriott International'),(7,'Hilton Hotels & Resorts'),(8,'Hyatt Hotels Corporation'),(9,'InterContinental Hotels Group'),(10,'AccorHotels');
/*!40000 ALTER TABLE `chain` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `id` int NOT NULL,
  `name` varchar(45) NOT NULL,
  `address` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback`
--

DROP TABLE IF EXISTS `feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback` (
  `id` int NOT NULL,
  `feedback` varchar(45) DEFAULT NULL,
  `guest_register_id` int NOT NULL,
  `guest_register_booking_id` int NOT NULL,
  `feedbackcol` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_feedback_guest_register1_idx` (`guest_register_id`,`guest_register_booking_id`),
  CONSTRAINT `fk_feedback_guest_register1` FOREIGN KEY (`guest_register_id`, `guest_register_booking_id`) REFERENCES `guest_register` (`id`, `booking_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback`
--

LOCK TABLES `feedback` WRITE;
/*!40000 ALTER TABLE `feedback` DISABLE KEYS */;
/*!40000 ALTER TABLE `feedback` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guest_register`
--

DROP TABLE IF EXISTS `guest_register`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `guest_register` (
  `id` int NOT NULL,
  `name` varchar(45) NOT NULL,
  `verified` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `booking_id` int NOT NULL,
  PRIMARY KEY (`id`,`booking_id`),
  KEY `fk_guest_register_booking1_idx` (`booking_id`),
  CONSTRAINT `fk_guest_register_booking1` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guest_register`
--

LOCK TABLES `guest_register` WRITE;
/*!40000 ALTER TABLE `guest_register` DISABLE KEYS */;
/*!40000 ALTER TABLE `guest_register` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hotel`
--

DROP TABLE IF EXISTS `hotel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) DEFAULT NULL,
  `address` varchar(45) DEFAULT NULL,
  `chain_id` int NOT NULL,
  `city_id` int NOT NULL,
  PRIMARY KEY (`id`,`chain_id`,`city_id`),
  KEY `fk_hotel_Chain1_idx` (`chain_id`),
  KEY `fk_hotel_address_master1_idx` (`city_id`),
  CONSTRAINT `fk_hotel_address_master1` FOREIGN KEY (`city_id`) REFERENCES `address_master` (`id`),
  CONSTRAINT `fk_hotel_Chain` FOREIGN KEY (`chain_id`) REFERENCES `chain` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hotel`
--

LOCK TABLES `hotel` WRITE;
/*!40000 ALTER TABLE `hotel` DISABLE KEYS */;
INSERT INTO `hotel` VALUES (1,'Taj Palace Delhi','Sardar Patel Marg, Delhi',1,2),(2,'Taj Mahal Palace Mumbai','Apollo Bunder, Mumbai',1,1),(3,'Taj Bengal Kolkata','Alipore, Kolkata',1,7),(4,'Taj Krishna Hyderabad','Banjara Hills, Hyderabad',1,4),(5,'Taj Chandigarh','Sector 17, Chandigarh',1,13),(6,'Taj Udaipur','Pichola Lake, Udaipur',1,5),(7,'Taj Jaipur','Amer Road, Jaipur',1,9),(8,'Taj Pune','Bund Garden Road, Pune',1,8),(9,'Taj Chennai','Mount Road, Chennai',1,6),(10,'Taj Lucknow','Gomti Nagar, Lucknow',1,11),(11,'Oberoi New Delhi','Zakir Hussain Marg, Delhi',2,2),(12,'Oberoi Mumbai','Nariman Point, Mumbai',2,1),(13,'Oberoi Grand Kolkata','Jawaharlal Nehru Rd, Kolkata',2,7),(14,'Oberoi Udaipur','Lake Pichola, Udaipur',2,5),(15,'Oberoi Bengaluru','MG Road, Bengaluru',2,3),(16,'Oberoi Jaipur','Hawa Mahal Road, Jaipur',2,9),(17,'Oberoi Chennai','Anna Salai, Chennai',2,6),(18,'Oberoi Pune','Koregaon Park, Pune',2,8),(19,'Oberoi Lucknow','Hazratganj, Lucknow',2,11),(20,'Oberoi Hyderabad','Gachibowli, Hyderabad',2,4),(21,'ITC Maurya','Chanakyapuri, Delhi',3,2),(22,'ITC Maratha','Andheri, Mumbai',3,1),(23,'ITC Royal Bengal','EM Bypass, Kolkata',3,7),(24,'ITC Rajputana','Palace Road, Jaipur',3,9),(25,'ITC Gardenia','Residency Road, Bengaluru',3,3),(26,'ITC Kakatiya','Begumpet, Hyderabad',3,4),(27,'ITC Windsor','Vasanth Nagar, Bengaluru',3,3),(28,'ITC Grand Chola','Guindy, Chennai',3,6),(29,'ITC Fortune Pune','Kalyani Nagar, Pune',3,8),(30,'ITC Mughal','Fatehabad Road, Agra',3,3),(31,'Lemon Tree Delhi','Aerocity, Delhi',4,2),(32,'Lemon Tree Mumbai','Kurla, Mumbai',4,1),(33,'Lemon Tree Kolkata','Salt Lake, Kolkata',4,7),(34,'Lemon Tree Hyderabad','Madhapur, Hyderabad',4,4),(35,'Lemon Tree Jaipur','MI Road, Jaipur',4,9),(36,'Lemon Tree Chennai','Teynampet, Chennai',4,6),(37,'Lemon Tree Lucknow','Hazratganj, Lucknow',4,11),(38,'Lemon Tree Pune','Hinjewadi, Pune',4,8),(39,'Lemon Tree Chandigarh','Phase 1, Chandigarh',4,13),(40,'Lemon Tree Udaipur','Lake City, Udaipur',4,5),(41,'Leela Palace Delhi','Chanakyapuri, Delhi',5,2),(42,'Leela Mumbai','Sahar, Mumbai',5,1),(43,'Leela Palace Udaipur','Lake Pichola, Udaipur',5,5),(44,'Leela Palace Bengaluru','Kodihalli, Bengaluru',5,3),(45,'Leela Goa','Cavelossim, Goa',5,7),(46,'Leela Jaipur','Civil Lines, Jaipur',5,9),(47,'Leela Lucknow','Hazratganj, Lucknow',5,11),(48,'Leela Pune','Wakad, Pune',5,8),(49,'Leela Hyderabad','Jubilee Hills, Hyderabad',5,4),(50,'Leela Kolkata','New Town, Kolkata',5,7),(51,'Marriott Delhi Aerocity','Asset Area 4, Delhi',6,2),(52,'JW Marriott Mumbai','Juhu, Mumbai',6,1),(53,'Marriott Hyderabad','Hitech City, Hyderabad',6,4),(54,'Marriott Jaipur','Ashok Nagar, Jaipur',6,9),(55,'Marriott Chennai','OMR, Chennai',6,6),(56,'Marriott Pune','Senapati Bapat Rd, Pune',6,8),(57,'Marriott Kolkata','Rajarhat, Kolkata',6,7),(58,'Marriott Bengaluru','Whitefield, Bengaluru',6,3),(59,'Marriott Udaipur','Fatehsagar, Udaipur',6,5),(60,'Marriott Lucknow','Gomti Nagar, Lucknow',6,11),(61,'Hilton Garden Inn Delhi','Saket, Delhi',7,2),(62,'Hilton Mumbai','International Airport, Mumbai',7,1),(63,'Hilton Hyderabad','Begumpet, Hyderabad',7,4),(64,'Hilton Jaipur','Bani Park, Jaipur',7,9),(65,'Hilton Chennai','Guindy, Chennai',7,6),(66,'Hilton Pune','Baner, Pune',7,8),(67,'Hilton Kolkata','EM Bypass, Kolkata',7,7),(68,'Hilton Bengaluru','Hebbal, Bengaluru',7,3),(69,'Hilton Lucknow','Vibhuti Khand, Lucknow',7,11),(70,'Hilton Udaipur','Lake Road, Udaipur',7,5),(71,'Hyatt Regency Delhi','Bhikaji Cama Place, Delhi',8,2),(72,'Hyatt Andheri','Western Express, Mumbai',8,1),(73,'Hyatt Hyderabad','Gachibowli, Hyderabad',8,4),(74,'Hyatt Jaipur','Ajmer Road, Jaipur',8,9),(75,'Hyatt Chennai','Velachery, Chennai',8,6),(76,'Hyatt Pune','Magarpatta, Pune',8,8),(77,'Hyatt Kolkata','Salt Lake Sector V, Kolkata',8,7),(78,'Hyatt Bengaluru','MG Road, Bengaluru',8,3),(79,'Hyatt Lucknow','Aliganj, Lucknow',8,11),(80,'Hyatt Udaipur','City Palace Road, Udaipur',8,5),(81,'InterContinental Delhi','Janpath, Delhi',9,2),(82,'InterContinental Mumbai','Marine Drive, Mumbai',9,1),(83,'InterContinental Hyderabad','Banjara Hills, Hyderabad',9,4),(84,'InterContinental Chennai','OMR, Chennai',9,6),(85,'InterContinental Jaipur','MI Road, Jaipur',9,9),(86,'InterContinental Pune','Koregaon Park, Pune',9,8),(87,'InterContinental Bengaluru','Indiranagar, Bengaluru',9,3),(88,'InterContinental Kolkata','New Town, Kolkata',9,7),(89,'InterContinental Udaipur','Fateh Sagar Lake, Udaipur',9,5),(90,'InterContinental Lucknow','Charbagh, Lucknow',9,11),(91,'Novotel Delhi','Aerocity, Delhi',10,2),(92,'Novotel Mumbai','Juhu Beach, Mumbai',10,1),(93,'Novotel Hyderabad','Hitech City, Hyderabad',10,4),(94,'Novotel Kolkata','Rajarat, Kolkata',10,7),(95,'Novotel Chennai','Mount Road, Chennai',10,6),(96,'Novotel Jaipur','Bapu Nagar, Jaipur',10,9),(97,'Novotel Bengaluru','Outer Ring Rd, Bengaluru',10,3),(98,'Novotel Pune','Yerwada, Pune',10,8),(99,'Novotel Udaipur','Lake Fateh Sagar, Udaipur',10,5),(100,'Novotel Lucknow','Gomti Nagar Extension, Lucknow',10,11);
/*!40000 ALTER TABLE `hotel` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory`
--

DROP TABLE IF EXISTS `inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  `room_id` int NOT NULL,
  `room_hotel_id` int NOT NULL,
  `room_room_type_id` int NOT NULL,
  PRIMARY KEY (`id`,`room_id`,`room_hotel_id`,`room_room_type_id`),
  KEY `fk_inventory_room1_idx` (`room_id`,`room_hotel_id`,`room_room_type_id`),
  CONSTRAINT `fk_inventory_room1` FOREIGN KEY (`room_id`, `room_hotel_id`, `room_room_type_id`) REFERENCES `room` (`id`, `hotel_id`, `room_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory`
--

LOCK TABLES `inventory` WRITE;
/*!40000 ALTER TABLE `inventory` DISABLE KEYS */;
/*!40000 ALTER TABLE `inventory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loyality_program`
--

DROP TABLE IF EXISTS `loyality_program`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loyality_program` (
  `id` int NOT NULL,
  `loyality_code_id` varchar(45) NOT NULL,
  `points` int NOT NULL DEFAULT '0',
  `customer_id` int NOT NULL,
  PRIMARY KEY (`id`,`customer_id`),
  KEY `fk_loyality_program_customer1_idx` (`customer_id`),
  CONSTRAINT `fk_loyality_program_customer1` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loyality_program`
--

LOCK TABLES `loyality_program` WRITE;
/*!40000 ALTER TABLE `loyality_program` DISABLE KEYS */;
/*!40000 ALTER TABLE `loyality_program` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `maintenance_register`
--

DROP TABLE IF EXISTS `maintenance_register`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `maintenance_register` (
  `id` int NOT NULL,
  `service_request_guest_register_booking_id` int NOT NULL,
  `staff_assigned_hotel_staff_id` int NOT NULL,
  `allocation_date` datetime NOT NULL,
  `completion_date` datetime NOT NULL,
  PRIMARY KEY (`id`,`service_request_guest_register_booking_id`,`staff_assigned_hotel_staff_id`),
  KEY `fk_service_request_has_staff_assigned_hotel_staff_assigned__idx` (`staff_assigned_hotel_staff_id`),
  KEY `fk_service_request_has_staff_assigned_hotel_service_request_idx` (`id`,`service_request_guest_register_booking_id`),
  CONSTRAINT `fk_service_request_has_staff_assigned_hotel_service_request1` FOREIGN KEY (`id`, `service_request_guest_register_booking_id`) REFERENCES `service_request` (`guest_register_id`, `guest_register_booking_id`),
  CONSTRAINT `fk_service_request_has_staff_assigned_hotel_staff_assigned_ho1` FOREIGN KEY (`staff_assigned_hotel_staff_id`) REFERENCES `staff_assigned_hotel` (`staff_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `maintenance_register`
--

LOCK TABLES `maintenance_register` WRITE;
/*!40000 ALTER TABLE `maintenance_register` DISABLE KEYS */;
/*!40000 ALTER TABLE `maintenance_register` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `id` int NOT NULL,
  `amount` float DEFAULT NULL,
  `bank_tx_ref` varchar(45) CHARACTER SET big5 COLLATE big5_chinese_ci DEFAULT NULL COMMENT 'This will hold reference number of the payment trasaction with bank',
  `date` datetime DEFAULT NULL,
  `booking_id` int NOT NULL,
  PRIMARY KEY (`id`,`booking_id`),
  KEY `fk_payment_booking1_idx` (`booking_id`),
  CONSTRAINT `fk_payment_booking1` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `promotion`
--

DROP TABLE IF EXISTS `promotion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `promotion` (
  `id` int NOT NULL,
  `amount` float DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `promotion`
--

LOCK TABLES `promotion` WRITE;
/*!40000 ALTER TABLE `promotion` DISABLE KEYS */;
/*!40000 ALTER TABLE `promotion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `report_type`
--

DROP TABLE IF EXISTS `report_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `report_type` (
  `id` int NOT NULL,
  `name` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `report_type`
--

LOCK TABLES `report_type` WRITE;
/*!40000 ALTER TABLE `report_type` DISABLE KEYS */;
/*!40000 ALTER TABLE `report_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reports`
--

DROP TABLE IF EXISTS `reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reports` (
  `payment_id` int NOT NULL,
  `payment_booking_id` int NOT NULL,
  `report_type_id` int NOT NULL,
  `booking_id` int NOT NULL,
  PRIMARY KEY (`report_type_id`,`booking_id`),
  KEY `fk_reports_payment1_idx` (`payment_id`,`payment_booking_id`),
  KEY `fk_reports_booking1_idx` (`booking_id`),
  CONSTRAINT `fk_reports_booking1` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`id`),
  CONSTRAINT `fk_reports_payment1` FOREIGN KEY (`payment_id`, `payment_booking_id`) REFERENCES `payment` (`id`, `booking_id`),
  CONSTRAINT `fk_reports_report_type1` FOREIGN KEY (`report_type_id`) REFERENCES `report_type` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reports`
--

LOCK TABLES `reports` WRITE;
/*!40000 ALTER TABLE `reports` DISABLE KEYS */;
/*!40000 ALTER TABLE `reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room`
--

DROP TABLE IF EXISTS `room`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room` (
  `id` int NOT NULL AUTO_INCREMENT,
  `room_num` varchar(45) NOT NULL,
  `floor` varchar(45) DEFAULT NULL,
  `allocated` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `hotel_id` int NOT NULL,
  `room_type_id` int NOT NULL,
  PRIMARY KEY (`id`,`hotel_id`,`room_type_id`),
  KEY `fk_room_hotel1_idx` (`hotel_id`),
  KEY `fk_room_room_type1_idx` (`room_type_id`),
  CONSTRAINT `fk_room_hotel1` FOREIGN KEY (`hotel_id`) REFERENCES `hotel` (`id`),
  CONSTRAINT `fk_room_room_type1` FOREIGN KEY (`room_type_id`) REFERENCES `room_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2021 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room`
--

LOCK TABLES `room` WRITE;
/*!40000 ALTER TABLE `room` DISABLE KEYS */;
INSERT INTO `room` VALUES (1,'10001','1','Yes',100,6),(2,'10002','2','No',100,14),(3,'10003','4','No',100,12),(4,'10004','4','Yes',100,11),(5,'10005','5','No',100,2),(6,'10006','7','No',100,14),(7,'10007','10','Yes',100,5),(8,'10008','1','No',100,2),(9,'10009','2','No',100,9),(10,'10010','5','No',100,13),(11,'10011','3','Yes',100,4),(12,'10012','2','No',100,11),(13,'10013','4','No',100,2),(14,'10014','3','Yes',100,7),(15,'10015','4','No',100,12),(16,'10016','1','Yes',100,1),(17,'10017','7','Yes',100,8),(18,'10018','2','Yes',100,7),(19,'10019','3','Yes',100,10),(20,'10020','5','No',100,11),(21,'0101','4','Yes',1,2),(22,'0102','10','Yes',1,11),(23,'0103','5','Yes',1,3),(24,'0104','4','No',1,7),(25,'0105','1','No',1,7),(26,'0106','8','Yes',1,13),(27,'0107','8','Yes',1,10),(28,'0108','3','Yes',1,6),(29,'0109','3','Yes',1,9),(30,'0110','3','No',1,1),(31,'0111','9','Yes',1,3),(32,'0112','6','No',1,1),(33,'0113','1','Yes',1,11),(34,'0114','1','No',1,7),(35,'0115','10','Yes',1,13),(36,'0116','6','Yes',1,4),(37,'0117','4','No',1,10),(38,'0118','6','No',1,15),(39,'0119','9','Yes',1,12),(40,'0120','9','No',1,3),(41,'0201','3','Yes',2,9),(42,'0202','2','Yes',2,4),(43,'0203','10','Yes',2,13),(44,'0204','7','Yes',2,5),(45,'0205','9','No',2,8),(46,'0206','10','Yes',2,8),(47,'0207','7','No',2,15),(48,'0208','8','Yes',2,9),(49,'0209','7','Yes',2,15),(50,'0210','1','No',2,12),(51,'0211','1','Yes',2,7),(52,'0212','5','Yes',2,2),(53,'0213','6','No',2,5),(54,'0214','3','No',2,2),(55,'0215','1','Yes',2,4),(56,'0216','5','Yes',2,14),(57,'0217','5','Yes',2,5),(58,'0218','9','No',2,12),(59,'0219','10','No',2,11),(60,'0220','10','Yes',2,7),(61,'0301','10','No',3,10),(62,'0302','10','Yes',3,10),(63,'0303','6','No',3,5),(64,'0304','9','Yes',3,7),(65,'0305','9','No',3,13),(66,'0306','3','Yes',3,1),(67,'0307','9','Yes',3,8),(68,'0308','8','Yes',3,1),(69,'0309','9','No',3,6),(70,'0310','5','Yes',3,9),(71,'0311','5','Yes',3,7),(72,'0312','1','No',3,3),(73,'0313','7','No',3,10),(74,'0314','10','No',3,9),(75,'0315','9','No',3,7),(76,'0316','5','Yes',3,9),(77,'0317','8','Yes',3,3),(78,'0318','3','Yes',3,7),(79,'0319','9','Yes',3,15),(80,'0320','5','Yes',3,8),(81,'0401','3','Yes',4,4),(82,'0402','5','Yes',4,3),(83,'0403','10','Yes',4,6),(84,'0404','8','Yes',4,1),(85,'0405','7','Yes',4,7),(86,'0406','5','Yes',4,10),(87,'0407','10','No',4,1),(88,'0408','1','No',4,3),(89,'0409','5','Yes',4,13),(90,'0410','2','No',4,7),(91,'0411','3','No',4,6),(92,'0412','6','No',4,10),(93,'0413','6','No',4,1),(94,'0414','7','No',4,8),(95,'0415','10','Yes',4,6),(96,'0416','5','Yes',4,5),(97,'0417','1','Yes',4,7),(98,'0418','10','No',4,9),(99,'0419','7','No',4,3),(100,'0420','6','Yes',4,9),(101,'0501','9','No',5,10),(102,'0502','6','Yes',5,1),(103,'0503','1','No',5,7),(104,'0504','4','No',5,15),(105,'0505','7','Yes',5,9),(106,'0506','3','No',5,7),(107,'0507','7','No',5,3),(108,'0508','1','Yes',5,13),(109,'0509','3','Yes',5,10),(110,'0510','6','Yes',5,12),(111,'0511','9','No',5,5),(112,'0512','4','No',5,12),(113,'0513','6','No',5,12),(114,'0514','9','No',5,9),(115,'0515','4','No',5,1),(116,'0516','3','Yes',5,5),(117,'0517','2','No',5,12),(118,'0518','7','No',5,13),(119,'0519','8','No',5,7),(120,'0520','6','Yes',5,7),(121,'0601','2','Yes',6,12),(122,'0602','1','No',6,9),(123,'0603','2','Yes',6,8),(124,'0604','9','No',6,14),(125,'0605','9','Yes',6,14),(126,'0606','10','No',6,1),(127,'0607','7','No',6,2),(128,'0608','10','Yes',6,8),(129,'0609','1','No',6,3),(130,'0610','2','No',6,6),(131,'0611','7','No',6,6),(132,'0612','4','Yes',6,8),(133,'0613','8','Yes',6,3),(134,'0614','6','Yes',6,5),(135,'0615','2','No',6,2),(136,'0616','7','Yes',6,8),(137,'0617','6','Yes',6,3),(138,'0618','5','Yes',6,6),(139,'0619','1','No',6,8),(140,'0620','1','No',6,3),(141,'0701','5','Yes',7,7),(142,'0702','10','No',7,8),(143,'0703','7','Yes',7,15),(144,'0704','6','Yes',7,4),(145,'0705','4','Yes',7,3),(146,'0706','9','Yes',7,9),(147,'0707','6','Yes',7,11),(148,'0708','4','No',7,1),(149,'0709','1','No',7,13),(150,'0710','6','No',7,5),(151,'0711','9','No',7,5),(152,'0712','5','No',7,14),(153,'0713','6','Yes',7,11),(154,'0714','1','No',7,8),(155,'0715','6','Yes',7,3),(156,'0716','1','No',7,10),(157,'0717','5','No',7,13),(158,'0718','4','No',7,5),(159,'0719','6','No',7,10),(160,'0720','5','Yes',7,11),(161,'0801','4','Yes',8,1),(162,'0802','4','Yes',8,12),(163,'0803','2','No',8,8),(164,'0804','3','No',8,5),(165,'0805','10','Yes',8,14),(166,'0806','10','Yes',8,10),(167,'0807','10','Yes',8,1),(168,'0808','4','No',8,9),(169,'0809','7','No',8,7),(170,'0810','9','Yes',8,15),(171,'0811','9','No',8,1),(172,'0812','7','Yes',8,10),(173,'0813','4','No',8,2),(174,'0814','1','Yes',8,10),(175,'0815','1','No',8,10),(176,'0816','6','Yes',8,12),(177,'0817','1','Yes',8,8),(178,'0818','1','No',8,15),(179,'0819','2','No',8,1),(180,'0820','9','Yes',8,4),(181,'0901','5','Yes',9,5),(182,'0902','4','Yes',9,1),(183,'0903','10','No',9,7),(184,'0904','3','Yes',9,10),(185,'0905','4','Yes',9,6),(186,'0906','7','No',9,5),(187,'0907','4','Yes',9,7),(188,'0908','2','Yes',9,11),(189,'0909','10','Yes',9,4),(190,'0910','3','No',9,7),(191,'0911','10','No',9,14),(192,'0912','5','No',9,8),(193,'0913','9','Yes',9,9),(194,'0914','1','No',9,8),(195,'0915','2','Yes',9,1),(196,'0916','7','Yes',9,10),(197,'0917','8','No',9,3),(198,'0918','4','No',9,1),(199,'0919','7','Yes',9,3),(200,'0920','3','Yes',9,14),(201,'1001','8','No',10,11),(202,'1002','3','No',10,7),(203,'1003','8','Yes',10,5),(204,'1004','4','No',10,7),(205,'1005','9','No',10,8),(206,'1006','3','No',10,1),(207,'1007','3','No',10,14),(208,'1008','9','No',10,10),(209,'1009','1','No',10,14),(210,'1010','3','Yes',10,6),(211,'1011','6','No',10,2),(212,'1012','6','Yes',10,14),(213,'1013','3','No',10,11),(214,'1014','3','No',10,2),(215,'1015','1','No',10,1),(216,'1016','1','Yes',10,2),(217,'1017','5','No',10,11),(218,'1018','7','Yes',10,6),(219,'1019','5','Yes',10,3),(220,'1020','2','No',10,4),(221,'1101','8','Yes',11,1),(222,'1102','9','No',11,5),(223,'1103','1','No',11,12),(224,'1104','9','Yes',11,15),(225,'1105','6','No',11,13),(226,'1106','9','No',11,15),(227,'1107','5','Yes',11,11),(228,'1108','7','No',11,13),(229,'1109','3','No',11,11),(230,'1110','1','Yes',11,13),(231,'1111','4','No',11,4),(232,'1112','8','No',11,3),(233,'1113','4','No',11,7),(234,'1114','8','No',11,2),(235,'1115','4','No',11,12),(236,'1116','9','No',11,13),(237,'1117','8','Yes',11,14),(238,'1118','10','No',11,14),(239,'1119','9','No',11,15),(240,'1120','2','No',11,7),(241,'1201','6','Yes',12,4),(242,'1202','3','Yes',12,12),(243,'1203','9','No',12,12),(244,'1204','5','No',12,4),(245,'1205','8','Yes',12,15),(246,'1206','3','Yes',12,13),(247,'1207','1','No',12,15),(248,'1208','10','No',12,1),(249,'1209','5','Yes',12,13),(250,'1210','7','No',12,7),(251,'1211','6','No',12,15),(252,'1212','4','Yes',12,2),(253,'1213','9','Yes',12,10),(254,'1214','4','No',12,1),(255,'1215','6','No',12,1),(256,'1216','10','No',12,6),(257,'1217','9','No',12,6),(258,'1218','5','No',12,7),(259,'1219','5','No',12,14),(260,'1220','1','Yes',12,15),(261,'1301','6','No',13,7),(262,'1302','7','No',13,13),(263,'1303','10','No',13,14),(264,'1304','8','No',13,11),(265,'1305','5','No',13,13),(266,'1306','2','Yes',13,5),(267,'1307','1','No',13,9),(268,'1308','8','No',13,8),(269,'1309','2','No',13,3),(270,'1310','7','No',13,5),(271,'1311','2','No',13,1),(272,'1312','4','No',13,5),(273,'1313','3','Yes',13,10),(274,'1314','4','No',13,2),(275,'1315','5','Yes',13,10),(276,'1316','4','Yes',13,10),(277,'1317','10','Yes',13,4),(278,'1318','8','No',13,2),(279,'1319','10','No',13,3),(280,'1320','7','Yes',13,4),(281,'1401','2','Yes',14,2),(282,'1402','6','No',14,1),(283,'1403','1','No',14,1),(284,'1404','2','Yes',14,2),(285,'1405','4','No',14,14),(286,'1406','2','Yes',14,4),(287,'1407','3','Yes',14,2),(288,'1408','7','No',14,13),(289,'1409','3','No',14,2),(290,'1410','3','Yes',14,7),(291,'1411','7','No',14,6),(292,'1412','9','No',14,5),(293,'1413','6','No',14,9),(294,'1414','8','No',14,7),(295,'1415','3','Yes',14,6),(296,'1416','6','No',14,4),(297,'1417','2','Yes',14,9),(298,'1418','5','Yes',14,4),(299,'1419','5','Yes',14,6),(300,'1420','4','Yes',14,8),(301,'1501','4','No',15,15),(302,'1502','6','No',15,3),(303,'1503','1','No',15,3),(304,'1504','4','Yes',15,12),(305,'1505','2','Yes',15,3),(306,'1506','8','Yes',15,8),(307,'1507','5','Yes',15,8),(308,'1508','7','Yes',15,8),(309,'1509','5','Yes',15,3),(310,'1510','1','Yes',15,6),(311,'1511','3','No',15,3),(312,'1512','6','No',15,10),(313,'1513','3','No',15,10),(314,'1514','4','No',15,12),(315,'1515','5','Yes',15,12),(316,'1516','10','Yes',15,8),(317,'1517','9','Yes',15,15),(318,'1518','4','Yes',15,5),(319,'1519','9','No',15,6),(320,'1520','7','Yes',15,3),(321,'1601','1','Yes',16,3),(322,'1602','9','Yes',16,12),(323,'1603','7','Yes',16,9),(324,'1604','10','Yes',16,4),(325,'1605','8','No',16,1),(326,'1606','5','Yes',16,11),(327,'1607','4','No',16,2),(328,'1608','5','Yes',16,14),(329,'1609','6','Yes',16,9),(330,'1610','5','No',16,15),(331,'1611','3','No',16,5),(332,'1612','6','Yes',16,15),(333,'1613','2','No',16,13),(334,'1614','5','Yes',16,8),(335,'1615','8','No',16,10),(336,'1616','4','Yes',16,14),(337,'1617','10','Yes',16,9),(338,'1618','4','No',16,15),(339,'1619','4','Yes',16,6),(340,'1620','2','Yes',16,7),(341,'1701','8','Yes',17,8),(342,'1702','7','No',17,8),(343,'1703','9','Yes',17,5),(344,'1704','6','Yes',17,14),(345,'1705','8','No',17,9),(346,'1706','1','No',17,10),(347,'1707','7','No',17,10),(348,'1708','5','No',17,6),(349,'1709','8','Yes',17,10),(350,'1710','4','No',17,8),(351,'1711','6','Yes',17,5),(352,'1712','3','Yes',17,5),(353,'1713','2','Yes',17,10),(354,'1714','9','No',17,2),(355,'1715','2','No',17,5),(356,'1716','8','Yes',17,13),(357,'1717','10','No',17,9),(358,'1718','6','No',17,3),(359,'1719','2','No',17,12),(360,'1720','7','Yes',17,13),(361,'1801','8','Yes',18,13),(362,'1802','1','Yes',18,14),(363,'1803','4','No',18,15),(364,'1804','6','No',18,7),(365,'1805','1','Yes',18,12),(366,'1806','4','No',18,7),(367,'1807','7','No',18,7),(368,'1808','8','No',18,13),(369,'1809','9','Yes',18,2),(370,'1810','6','No',18,13),(371,'1811','2','No',18,9),(372,'1812','5','Yes',18,14),(373,'1813','7','Yes',18,14),(374,'1814','10','Yes',18,12),(375,'1815','5','Yes',18,14),(376,'1816','4','No',18,13),(377,'1817','9','Yes',18,8),(378,'1818','1','No',18,10),(379,'1819','1','Yes',18,4),(380,'1820','3','No',18,8),(381,'1901','10','No',19,4),(382,'1902','7','No',19,6),(383,'1903','6','Yes',19,9),(384,'1904','1','Yes',19,3),(385,'1905','4','No',19,15),(386,'1906','9','Yes',19,2),(387,'1907','9','Yes',19,6),(388,'1908','6','Yes',19,14),(389,'1909','9','No',19,6),(390,'1910','2','Yes',19,2),(391,'1911','8','Yes',19,2),(392,'1912','2','No',19,7),(393,'1913','9','No',19,6),(394,'1914','9','No',19,7),(395,'1915','4','Yes',19,13),(396,'1916','5','No',19,7),(397,'1917','9','Yes',19,14),(398,'1918','1','No',19,10),(399,'1919','2','No',19,14),(400,'1920','3','Yes',19,14),(401,'2001','8','No',20,8),(402,'2002','8','Yes',20,14),(403,'2003','10','Yes',20,13),(404,'2004','9','No',20,9),(405,'2005','10','Yes',20,3),(406,'2006','8','No',20,12),(407,'2007','5','Yes',20,2),(408,'2008','5','No',20,7),(409,'2009','5','Yes',20,10),(410,'2010','4','No',20,3),(411,'2011','7','No',20,11),(412,'2012','5','No',20,10),(413,'2013','6','Yes',20,9),(414,'2014','8','Yes',20,10),(415,'2015','9','Yes',20,11),(416,'2016','5','Yes',20,8),(417,'2017','6','Yes',20,5),(418,'2018','9','No',20,11),(419,'2019','6','No',20,3),(420,'2020','2','Yes',20,14),(421,'2101','9','Yes',21,11),(422,'2102','8','Yes',21,6),(423,'2103','8','No',21,9),(424,'2104','6','Yes',21,15),(425,'2105','4','No',21,13),(426,'2106','2','No',21,12),(427,'2107','9','No',21,14),(428,'2108','2','Yes',21,3),(429,'2109','3','Yes',21,11),(430,'2110','7','No',21,3),(431,'2111','6','Yes',21,5),(432,'2112','10','Yes',21,1),(433,'2113','6','No',21,5),(434,'2114','6','Yes',21,3),(435,'2115','7','Yes',21,1),(436,'2116','5','Yes',21,2),(437,'2117','2','No',21,12),(438,'2118','5','Yes',21,10),(439,'2119','2','Yes',21,3),(440,'2120','2','No',21,10),(441,'2201','9','No',22,1),(442,'2202','9','Yes',22,5),(443,'2203','10','Yes',22,15),(444,'2204','6','No',22,3),(445,'2205','9','Yes',22,14),(446,'2206','5','No',22,12),(447,'2207','2','Yes',22,1),(448,'2208','9','Yes',22,15),(449,'2209','1','No',22,15),(450,'2210','10','Yes',22,5),(451,'2211','6','No',22,6),(452,'2212','4','No',22,10),(453,'2213','4','Yes',22,6),(454,'2214','10','No',22,11),(455,'2215','3','No',22,13),(456,'2216','1','Yes',22,3),(457,'2217','9','No',22,1),(458,'2218','9','No',22,15),(459,'2219','9','No',22,15),(460,'2220','2','Yes',22,4),(461,'2301','1','No',23,8),(462,'2302','9','No',23,11),(463,'2303','4','Yes',23,10),(464,'2304','5','No',23,12),(465,'2305','6','No',23,4),(466,'2306','7','No',23,9),(467,'2307','6','No',23,9),(468,'2308','9','No',23,1),(469,'2309','8','Yes',23,11),(470,'2310','1','Yes',23,11),(471,'2311','2','No',23,2),(472,'2312','2','Yes',23,4),(473,'2313','5','Yes',23,9),(474,'2314','3','No',23,10),(475,'2315','10','No',23,2),(476,'2316','7','Yes',23,14),(477,'2317','6','No',23,11),(478,'2318','7','Yes',23,2),(479,'2319','8','Yes',23,6),(480,'2320','9','No',23,7),(481,'2401','1','No',24,2),(482,'2402','2','No',24,14),(483,'2403','2','No',24,2),(484,'2404','6','Yes',24,11),(485,'2405','2','No',24,1),(486,'2406','7','Yes',24,1),(487,'2407','8','Yes',24,14),(488,'2408','6','No',24,10),(489,'2409','10','No',24,2),(490,'2410','8','No',24,15),(491,'2411','3','Yes',24,9),(492,'2412','1','Yes',24,2),(493,'2413','5','No',24,12),(494,'2414','8','No',24,3),(495,'2415','10','No',24,13),(496,'2416','3','No',24,15),(497,'2417','6','No',24,2),(498,'2418','6','Yes',24,10),(499,'2419','6','No',24,6),(500,'2420','3','Yes',24,6),(501,'2501','6','Yes',25,4),(502,'2502','3','No',25,4),(503,'2503','10','No',25,7),(504,'2504','6','No',25,1),(505,'2505','4','No',25,2),(506,'2506','5','No',25,12),(507,'2507','10','No',25,5),(508,'2508','5','No',25,1),(509,'2509','8','No',25,7),(510,'2510','8','No',25,5),(511,'2511','8','Yes',25,9),(512,'2512','9','Yes',25,15),(513,'2513','7','No',25,10),(514,'2514','6','No',25,12),(515,'2515','10','Yes',25,5),(516,'2516','3','No',25,1),(517,'2517','1','No',25,14),(518,'2518','9','No',25,10),(519,'2519','6','Yes',25,11),(520,'2520','1','Yes',25,5),(521,'2601','4','Yes',26,4),(522,'2602','5','Yes',26,4),(523,'2603','5','Yes',26,9),(524,'2604','9','Yes',26,11),(525,'2605','6','Yes',26,14),(526,'2606','5','Yes',26,3),(527,'2607','6','Yes',26,12),(528,'2608','2','Yes',26,4),(529,'2609','9','Yes',26,8),(530,'2610','9','Yes',26,8),(531,'2611','2','Yes',26,5),(532,'2612','6','No',26,3),(533,'2613','4','Yes',26,14),(534,'2614','7','No',26,10),(535,'2615','9','No',26,12),(536,'2616','3','Yes',26,14),(537,'2617','8','Yes',26,1),(538,'2618','1','No',26,2),(539,'2619','1','Yes',26,14),(540,'2620','9','No',26,14),(541,'2701','9','No',27,11),(542,'2702','5','No',27,12),(543,'2703','5','Yes',27,1),(544,'2704','2','No',27,8),(545,'2705','3','Yes',27,11),(546,'2706','3','No',27,8),(547,'2707','6','Yes',27,4),(548,'2708','6','No',27,4),(549,'2709','6','Yes',27,5),(550,'2710','1','Yes',27,3),(551,'2711','9','Yes',27,12),(552,'2712','2','Yes',27,2),(553,'2713','6','No',27,10),(554,'2714','1','No',27,6),(555,'2715','9','No',27,6),(556,'2716','8','Yes',27,12),(557,'2717','8','Yes',27,9),(558,'2718','10','No',27,14),(559,'2719','7','Yes',27,14),(560,'2720','8','Yes',27,2),(561,'2801','8','No',28,15),(562,'2802','2','Yes',28,6),(563,'2803','5','Yes',28,9),(564,'2804','5','Yes',28,4),(565,'2805','10','No',28,1),(566,'2806','6','No',28,2),(567,'2807','8','Yes',28,5),(568,'2808','7','Yes',28,13),(569,'2809','7','No',28,8),(570,'2810','2','Yes',28,8),(571,'2811','4','No',28,15),(572,'2812','3','Yes',28,14),(573,'2813','7','Yes',28,4),(574,'2814','1','Yes',28,13),(575,'2815','8','Yes',28,5),(576,'2816','2','No',28,5),(577,'2817','8','No',28,6),(578,'2818','5','No',28,13),(579,'2819','3','Yes',28,13),(580,'2820','1','No',28,7),(581,'2901','10','Yes',29,11),(582,'2902','7','Yes',29,10),(583,'2903','1','Yes',29,10),(584,'2904','7','No',29,3),(585,'2905','3','Yes',29,15),(586,'2906','9','No',29,15),(587,'2907','9','No',29,7),(588,'2908','7','No',29,2),(589,'2909','5','No',29,6),(590,'2910','7','No',29,14),(591,'2911','10','No',29,15),(592,'2912','2','No',29,5),(593,'2913','1','No',29,11),(594,'2914','6','Yes',29,11),(595,'2915','1','Yes',29,4),(596,'2916','9','No',29,14),(597,'2917','5','Yes',29,13),(598,'2918','1','Yes',29,11),(599,'2919','6','No',29,2),(600,'2920','9','No',29,11),(601,'3001','8','No',30,13),(602,'3002','8','No',30,12),(603,'3003','7','Yes',30,8),(604,'3004','1','No',30,12),(605,'3005','7','No',30,5),(606,'3006','8','No',30,9),(607,'3007','2','No',30,14),(608,'3008','1','Yes',30,6),(609,'3009','4','Yes',30,11),(610,'3010','3','No',30,9),(611,'3011','4','No',30,2),(612,'3012','9','No',30,13),(613,'3013','8','No',30,8),(614,'3014','1','Yes',30,10),(615,'3015','4','No',30,5),(616,'3016','1','Yes',30,12),(617,'3017','10','Yes',30,3),(618,'3018','4','Yes',30,9),(619,'3019','3','Yes',30,7),(620,'3020','10','Yes',30,8),(621,'3101','10','Yes',31,14),(622,'3102','8','No',31,3),(623,'3103','9','No',31,2),(624,'3104','3','No',31,2),(625,'3105','1','No',31,10),(626,'3106','5','Yes',31,9),(627,'3107','7','Yes',31,14),(628,'3108','2','No',31,1),(629,'3109','8','Yes',31,9),(630,'3110','8','Yes',31,12),(631,'3111','6','Yes',31,13),(632,'3112','3','Yes',31,13),(633,'3113','7','Yes',31,4),(634,'3114','9','Yes',31,5),(635,'3115','10','Yes',31,15),(636,'3116','3','Yes',31,15),(637,'3117','4','No',31,6),(638,'3118','3','No',31,9),(639,'3119','1','Yes',31,4),(640,'3120','10','Yes',31,9),(641,'3201','7','No',32,4),(642,'3202','1','No',32,2),(643,'3203','9','No',32,13),(644,'3204','6','No',32,3),(645,'3205','3','No',32,6),(646,'3206','3','No',32,2),(647,'3207','7','No',32,3),(648,'3208','9','Yes',32,10),(649,'3209','2','Yes',32,6),(650,'3210','1','No',32,1),(651,'3211','1','No',32,9),(652,'3212','7','Yes',32,5),(653,'3213','2','Yes',32,7),(654,'3214','10','No',32,10),(655,'3215','9','Yes',32,7),(656,'3216','4','No',32,13),(657,'3217','2','Yes',32,9),(658,'3218','4','No',32,15),(659,'3219','2','No',32,9),(660,'3220','3','No',32,3),(661,'3301','9','Yes',33,10),(662,'3302','1','No',33,13),(663,'3303','8','No',33,14),(664,'3304','10','No',33,9),(665,'3305','9','Yes',33,15),(666,'3306','10','Yes',33,1),(667,'3307','2','Yes',33,14),(668,'3308','9','Yes',33,8),(669,'3309','4','No',33,2),(670,'3310','10','No',33,11),(671,'3311','4','Yes',33,14),(672,'3312','10','No',33,14),(673,'3313','7','No',33,10),(674,'3314','3','Yes',33,12),(675,'3315','5','Yes',33,7),(676,'3316','1','No',33,7),(677,'3317','4','Yes',33,12),(678,'3318','4','Yes',33,5),(679,'3319','4','No',33,6),(680,'3320','3','Yes',33,6),(681,'3401','10','No',34,9),(682,'3402','3','Yes',34,7),(683,'3403','8','No',34,13),(684,'3404','6','Yes',34,1),(685,'3405','5','Yes',34,14),(686,'3406','6','Yes',34,11),(687,'3407','10','No',34,4),(688,'3408','7','No',34,10),(689,'3409','6','Yes',34,1),(690,'3410','9','No',34,6),(691,'3411','3','No',34,4),(692,'3412','8','No',34,3),(693,'3413','2','Yes',34,14),(694,'3414','10','No',34,1),(695,'3415','6','Yes',34,2),(696,'3416','3','No',34,7),(697,'3417','10','No',34,2),(698,'3418','8','Yes',34,15),(699,'3419','8','Yes',34,14),(700,'3420','3','No',34,11),(701,'3501','6','No',35,5),(702,'3502','9','No',35,6),(703,'3503','6','No',35,3),(704,'3504','4','No',35,5),(705,'3505','1','Yes',35,9),(706,'3506','9','Yes',35,8),(707,'3507','5','No',35,8),(708,'3508','1','Yes',35,9),(709,'3509','7','Yes',35,7),(710,'3510','5','No',35,2),(711,'3511','9','Yes',35,8),(712,'3512','7','No',35,7),(713,'3513','8','No',35,9),(714,'3514','3','Yes',35,12),(715,'3515','1','No',35,5),(716,'3516','1','No',35,3),(717,'3517','2','Yes',35,5),(718,'3518','10','Yes',35,15),(719,'3519','10','No',35,7),(720,'3520','7','No',35,4),(721,'3601','6','No',36,6),(722,'3602','1','No',36,6),(723,'3603','10','No',36,14),(724,'3604','10','No',36,10),(725,'3605','7','No',36,2),(726,'3606','10','Yes',36,10),(727,'3607','9','Yes',36,9),(728,'3608','9','No',36,12),(729,'3609','10','No',36,14),(730,'3610','6','Yes',36,15),(731,'3611','7','Yes',36,3),(732,'3612','2','No',36,11),(733,'3613','9','No',36,4),(734,'3614','3','Yes',36,6),(735,'3615','7','Yes',36,2),(736,'3616','1','No',36,5),(737,'3617','3','No',36,5),(738,'3618','8','Yes',36,4),(739,'3619','6','Yes',36,1),(740,'3620','8','No',36,2),(741,'3701','6','Yes',37,1),(742,'3702','10','No',37,7),(743,'3703','5','No',37,1),(744,'3704','10','No',37,9),(745,'3705','2','No',37,7),(746,'3706','1','Yes',37,9),(747,'3707','7','Yes',37,2),(748,'3708','1','No',37,14),(749,'3709','3','Yes',37,10),(750,'3710','2','Yes',37,13),(751,'3711','8','No',37,13),(752,'3712','8','Yes',37,2),(753,'3713','5','Yes',37,9),(754,'3714','2','No',37,9),(755,'3715','9','No',37,4),(756,'3716','2','No',37,14),(757,'3717','3','Yes',37,11),(758,'3718','7','Yes',37,2),(759,'3719','6','Yes',37,12),(760,'3720','4','Yes',37,13),(761,'3801','9','No',38,13),(762,'3802','5','No',38,11),(763,'3803','9','Yes',38,10),(764,'3804','6','Yes',38,14),(765,'3805','6','Yes',38,11),(766,'3806','1','No',38,5),(767,'3807','7','Yes',38,5),(768,'3808','10','Yes',38,8),(769,'3809','1','Yes',38,1),(770,'3810','5','Yes',38,15),(771,'3811','3','Yes',38,13),(772,'3812','8','No',38,15),(773,'3813','6','No',38,6),(774,'3814','1','Yes',38,12),(775,'3815','6','Yes',38,12),(776,'3816','10','Yes',38,6),(777,'3817','4','No',38,13),(778,'3818','3','No',38,14),(779,'3819','3','No',38,15),(780,'3820','3','Yes',38,11),(781,'3901','2','No',39,4),(782,'3902','9','Yes',39,11),(783,'3903','5','No',39,2),(784,'3904','8','No',39,4),(785,'3905','1','No',39,14),(786,'3906','6','No',39,1),(787,'3907','8','No',39,7),(788,'3908','7','No',39,5),(789,'3909','3','No',39,10),(790,'3910','4','No',39,14),(791,'3911','7','Yes',39,15),(792,'3912','9','No',39,15),(793,'3913','6','No',39,2),(794,'3914','1','No',39,7),(795,'3915','8','Yes',39,3),(796,'3916','9','No',39,8),(797,'3917','8','No',39,10),(798,'3918','7','Yes',39,12),(799,'3919','5','No',39,14),(800,'3920','3','Yes',39,6),(801,'4001','5','Yes',40,1),(802,'4002','3','No',40,5),(803,'4003','9','Yes',40,6),(804,'4004','5','Yes',40,2),(805,'4005','8','No',40,7),(806,'4006','6','Yes',40,3),(807,'4007','6','No',40,3),(808,'4008','4','Yes',40,9),(809,'4009','3','No',40,11),(810,'4010','1','Yes',40,10),(811,'4011','7','Yes',40,6),(812,'4012','10','No',40,14),(813,'4013','9','Yes',40,2),(814,'4014','9','Yes',40,13),(815,'4015','5','No',40,3),(816,'4016','6','No',40,13),(817,'4017','1','No',40,15),(818,'4018','7','Yes',40,10),(819,'4019','3','No',40,10),(820,'4020','6','No',40,2),(821,'4101','4','No',41,1),(822,'4102','4','No',41,14),(823,'4103','4','Yes',41,2),(824,'4104','2','No',41,13),(825,'4105','6','No',41,5),(826,'4106','8','Yes',41,2),(827,'4107','1','No',41,3),(828,'4108','4','No',41,15),(829,'4109','8','Yes',41,3),(830,'4110','3','No',41,15),(831,'4111','7','No',41,6),(832,'4112','6','Yes',41,10),(833,'4113','9','No',41,15),(834,'4114','2','Yes',41,12),(835,'4115','9','No',41,12),(836,'4116','4','No',41,6),(837,'4117','3','No',41,3),(838,'4118','1','No',41,5),(839,'4119','1','No',41,4),(840,'4120','2','Yes',41,6),(841,'4201','6','Yes',42,11),(842,'4202','5','No',42,10),(843,'4203','6','Yes',42,2),(844,'4204','3','No',42,2),(845,'4205','4','Yes',42,4),(846,'4206','6','Yes',42,12),(847,'4207','5','Yes',42,13),(848,'4208','3','Yes',42,6),(849,'4209','10','Yes',42,2),(850,'4210','2','Yes',42,2),(851,'4211','4','No',42,2),(852,'4212','4','Yes',42,3),(853,'4213','9','No',42,14),(854,'4214','6','Yes',42,6),(855,'4215','7','No',42,15),(856,'4216','8','Yes',42,10),(857,'4217','8','No',42,7),(858,'4218','9','Yes',42,1),(859,'4219','6','Yes',42,10),(860,'4220','2','No',42,11),(861,'4301','7','Yes',43,14),(862,'4302','5','No',43,2),(863,'4303','5','No',43,1),(864,'4304','7','Yes',43,7),(865,'4305','7','Yes',43,14),(866,'4306','5','Yes',43,1),(867,'4307','10','Yes',43,3),(868,'4308','6','Yes',43,7),(869,'4309','7','Yes',43,15),(870,'4310','1','Yes',43,13),(871,'4311','4','No',43,6),(872,'4312','6','Yes',43,15),(873,'4313','1','Yes',43,5),(874,'4314','9','No',43,2),(875,'4315','6','No',43,9),(876,'4316','3','No',43,11),(877,'4317','3','Yes',43,5),(878,'4318','3','Yes',43,10),(879,'4319','6','No',43,2),(880,'4320','10','No',43,8),(881,'4401','7','Yes',44,11),(882,'4402','4','Yes',44,8),(883,'4403','3','Yes',44,15),(884,'4404','5','Yes',44,2),(885,'4405','5','No',44,2),(886,'4406','6','No',44,13),(887,'4407','6','Yes',44,6),(888,'4408','7','Yes',44,3),(889,'4409','6','Yes',44,3),(890,'4410','3','No',44,5),(891,'4411','5','Yes',44,14),(892,'4412','8','Yes',44,9),(893,'4413','3','Yes',44,14),(894,'4414','8','No',44,6),(895,'4415','8','No',44,4),(896,'4416','2','No',44,8),(897,'4417','1','Yes',44,3),(898,'4418','5','No',44,1),(899,'4419','1','Yes',44,2),(900,'4420','1','Yes',44,11),(901,'4501','2','Yes',45,2),(902,'4502','5','Yes',45,4),(903,'4503','6','No',45,3),(904,'4504','5','Yes',45,14),(905,'4505','7','No',45,4),(906,'4506','1','No',45,3),(907,'4507','8','No',45,15),(908,'4508','8','Yes',45,15),(909,'4509','3','Yes',45,11),(910,'4510','6','Yes',45,4),(911,'4511','1','Yes',45,11),(912,'4512','9','Yes',45,3),(913,'4513','8','No',45,2),(914,'4514','7','No',45,14),(915,'4515','7','No',45,14),(916,'4516','6','Yes',45,12),(917,'4517','8','No',45,7),(918,'4518','5','No',45,10),(919,'4519','4','Yes',45,15),(920,'4520','9','No',45,12),(921,'4601','5','No',46,14),(922,'4602','4','No',46,5),(923,'4603','9','Yes',46,5),(924,'4604','7','Yes',46,10),(925,'4605','9','No',46,14),(926,'4606','4','Yes',46,15),(927,'4607','10','Yes',46,8),(928,'4608','7','Yes',46,1),(929,'4609','10','No',46,13),(930,'4610','10','No',46,14),(931,'4611','1','Yes',46,2),(932,'4612','4','No',46,3),(933,'4613','4','Yes',46,13),(934,'4614','10','Yes',46,9),(935,'4615','9','Yes',46,7),(936,'4616','3','No',46,7),(937,'4617','7','No',46,4),(938,'4618','4','No',46,5),(939,'4619','7','Yes',46,10),(940,'4620','7','Yes',46,5),(941,'4701','6','No',47,2),(942,'4702','3','No',47,10),(943,'4703','3','Yes',47,3),(944,'4704','8','No',47,14),(945,'4705','6','Yes',47,5),(946,'4706','1','No',47,15),(947,'4707','5','Yes',47,15),(948,'4708','8','No',47,3),(949,'4709','8','Yes',47,11),(950,'4710','3','No',47,4),(951,'4711','7','No',47,8),(952,'4712','8','No',47,10),(953,'4713','6','No',47,14),(954,'4714','8','No',47,4),(955,'4715','1','Yes',47,14),(956,'4716','5','No',47,7),(957,'4717','8','No',47,8),(958,'4718','7','Yes',47,11),(959,'4719','9','No',47,9),(960,'4720','9','Yes',47,4),(961,'4801','1','Yes',48,14),(962,'4802','9','Yes',48,13),(963,'4803','3','No',48,11),(964,'4804','10','Yes',48,14),(965,'4805','7','Yes',48,13),(966,'4806','10','No',48,1),(967,'4807','7','Yes',48,4),(968,'4808','1','No',48,12),(969,'4809','9','No',48,8),(970,'4810','6','No',48,2),(971,'4811','10','No',48,5),(972,'4812','5','Yes',48,14),(973,'4813','2','Yes',48,15),(974,'4814','2','Yes',48,9),(975,'4815','5','No',48,5),(976,'4816','5','No',48,13),(977,'4817','5','Yes',48,9),(978,'4818','9','Yes',48,10),(979,'4819','5','No',48,3),(980,'4820','7','No',48,1),(981,'4901','1','No',49,1),(982,'4902','5','No',49,11),(983,'4903','9','No',49,3),(984,'4904','2','No',49,7),(985,'4905','8','No',49,4),(986,'4906','6','No',49,7),(987,'4907','6','No',49,13),(988,'4908','1','Yes',49,13),(989,'4909','9','Yes',49,6),(990,'4910','1','No',49,7),(991,'4911','6','Yes',49,9),(992,'4912','5','Yes',49,8),(993,'4913','4','No',49,7),(994,'4914','9','Yes',49,13),(995,'4915','4','Yes',49,5),(996,'4916','7','No',49,6),(997,'4917','9','Yes',49,14),(998,'4918','7','Yes',49,6),(999,'4919','8','Yes',49,14),(1000,'4920','1','Yes',49,8),(1001,'5001','10','Yes',50,5),(1002,'5002','2','No',50,13),(1003,'5003','6','Yes',50,11),(1004,'5004','4','Yes',50,5),(1005,'5005','2','No',50,6),(1006,'5006','7','No',50,14),(1007,'5007','10','Yes',50,10),(1008,'5008','4','No',50,13),(1009,'5009','9','Yes',50,11),(1010,'5010','7','Yes',50,9),(1011,'5011','9','No',50,7),(1012,'5012','6','Yes',50,14),(1013,'5013','6','No',50,8),(1014,'5014','7','Yes',50,3),(1015,'5015','10','Yes',50,3),(1016,'5016','9','No',50,10),(1017,'5017','4','No',50,5),(1018,'5018','10','No',50,10),(1019,'5019','7','No',50,10),(1020,'5020','10','Yes',50,1),(1021,'5101','8','Yes',51,14),(1022,'5102','4','Yes',51,9),(1023,'5103','6','No',51,12),(1024,'5104','9','Yes',51,3),(1025,'5105','8','Yes',51,3),(1026,'5106','7','No',51,5),(1027,'5107','7','Yes',51,7),(1028,'5108','6','Yes',51,1),(1029,'5109','10','No',51,8),(1030,'5110','4','Yes',51,9),(1031,'5111','2','No',51,4),(1032,'5112','5','No',51,8),(1033,'5113','8','No',51,7),(1034,'5114','2','No',51,2),(1035,'5115','4','Yes',51,9),(1036,'5116','7','Yes',51,10),(1037,'5117','7','Yes',51,10),(1038,'5118','5','No',51,5),(1039,'5119','8','Yes',51,2),(1040,'5120','1','Yes',51,12),(1041,'5201','2','No',52,6),(1042,'5202','9','Yes',52,12),(1043,'5203','5','Yes',52,2),(1044,'5204','9','Yes',52,5),(1045,'5205','8','No',52,8),(1046,'5206','7','Yes',52,14),(1047,'5207','10','Yes',52,4),(1048,'5208','10','No',52,10),(1049,'5209','5','Yes',52,1),(1050,'5210','7','No',52,13),(1051,'5211','4','Yes',52,14),(1052,'5212','2','No',52,12),(1053,'5213','9','No',52,3),(1054,'5214','10','No',52,6),(1055,'5215','7','Yes',52,6),(1056,'5216','6','Yes',52,14),(1057,'5217','8','Yes',52,15),(1058,'5218','10','No',52,10),(1059,'5219','9','Yes',52,12),(1060,'5220','1','Yes',52,2),(1061,'5301','10','Yes',53,12),(1062,'5302','5','Yes',53,12),(1063,'5303','2','No',53,1),(1064,'5304','10','No',53,7),(1065,'5305','8','Yes',53,2),(1066,'5306','2','No',53,2),(1067,'5307','10','Yes',53,5),(1068,'5308','6','No',53,12),(1069,'5309','5','No',53,15),(1070,'5310','2','Yes',53,2),(1071,'5311','4','Yes',53,12),(1072,'5312','7','No',53,2),(1073,'5313','1','Yes',53,1),(1074,'5314','10','Yes',53,10),(1075,'5315','1','No',53,8),(1076,'5316','1','No',53,2),(1077,'5317','8','Yes',53,3),(1078,'5318','4','Yes',53,14),(1079,'5319','10','Yes',53,10),(1080,'5320','7','Yes',53,14),(1081,'5401','1','Yes',54,2),(1082,'5402','6','Yes',54,12),(1083,'5403','3','Yes',54,2),(1084,'5404','4','No',54,6),(1085,'5405','4','Yes',54,5),(1086,'5406','1','No',54,15),(1087,'5407','1','No',54,8),(1088,'5408','8','Yes',54,10),(1089,'5409','1','Yes',54,11),(1090,'5410','6','Yes',54,13),(1091,'5411','1','No',54,15),(1092,'5412','8','Yes',54,8),(1093,'5413','5','No',54,11),(1094,'5414','3','Yes',54,4),(1095,'5415','2','Yes',54,2),(1096,'5416','9','Yes',54,14),(1097,'5417','1','Yes',54,9),(1098,'5418','9','Yes',54,14),(1099,'5419','2','No',54,2),(1100,'5420','4','Yes',54,9),(1101,'5501','8','No',55,15),(1102,'5502','1','No',55,6),(1103,'5503','3','No',55,1),(1104,'5504','7','Yes',55,13),(1105,'5505','7','No',55,14),(1106,'5506','9','No',55,4),(1107,'5507','10','No',55,10),(1108,'5508','6','Yes',55,1),(1109,'5509','4','Yes',55,8),(1110,'5510','8','No',55,7),(1111,'5511','1','Yes',55,3),(1112,'5512','6','Yes',55,3),(1113,'5513','4','No',55,7),(1114,'5514','4','Yes',55,15),(1115,'5515','6','No',55,11),(1116,'5516','5','No',55,8),(1117,'5517','6','Yes',55,3),(1118,'5518','5','No',55,5),(1119,'5519','8','No',55,3),(1120,'5520','1','No',55,14),(1121,'5601','10','No',56,4),(1122,'5602','7','Yes',56,10),(1123,'5603','8','Yes',56,15),(1124,'5604','6','No',56,5),(1125,'5605','10','No',56,4),(1126,'5606','8','Yes',56,13),(1127,'5607','10','No',56,11),(1128,'5608','3','No',56,3),(1129,'5609','10','Yes',56,4),(1130,'5610','7','Yes',56,4),(1131,'5611','6','Yes',56,14),(1132,'5612','2','No',56,3),(1133,'5613','3','No',56,14),(1134,'5614','10','No',56,12),(1135,'5615','8','Yes',56,1),(1136,'5616','10','No',56,1),(1137,'5617','2','Yes',56,9),(1138,'5618','4','Yes',56,3),(1139,'5619','1','Yes',56,2),(1140,'5620','9','Yes',56,11),(1141,'5701','6','Yes',57,11),(1142,'5702','4','Yes',57,1),(1143,'5703','2','No',57,12),(1144,'5704','10','Yes',57,6),(1145,'5705','5','No',57,6),(1146,'5706','5','No',57,4),(1147,'5707','3','No',57,4),(1148,'5708','3','Yes',57,12),(1149,'5709','9','No',57,12),(1150,'5710','5','No',57,1),(1151,'5711','6','Yes',57,7),(1152,'5712','10','No',57,13),(1153,'5713','5','No',57,1),(1154,'5714','9','Yes',57,7),(1155,'5715','6','Yes',57,4),(1156,'5716','1','No',57,2),(1157,'5717','1','No',57,7),(1158,'5718','9','Yes',57,6),(1159,'5719','3','Yes',57,7),(1160,'5720','1','Yes',57,1),(1161,'5801','7','No',58,11),(1162,'5802','1','Yes',58,2),(1163,'5803','4','No',58,15),(1164,'5804','2','No',58,13),(1165,'5805','9','Yes',58,14),(1166,'5806','3','Yes',58,9),(1167,'5807','6','No',58,2),(1168,'5808','6','Yes',58,8),(1169,'5809','3','No',58,4),(1170,'5810','10','No',58,6),(1171,'5811','5','No',58,13),(1172,'5812','9','Yes',58,12),(1173,'5813','1','No',58,3),(1174,'5814','8','No',58,9),(1175,'5815','4','No',58,12),(1176,'5816','9','Yes',58,7),(1177,'5817','1','No',58,3),(1178,'5818','9','Yes',58,11),(1179,'5819','6','No',58,9),(1180,'5820','5','Yes',58,6),(1181,'5901','3','No',59,13),(1182,'5902','3','No',59,15),(1183,'5903','6','Yes',59,14),(1184,'5904','10','Yes',59,2),(1185,'5905','5','Yes',59,15),(1186,'5906','8','Yes',59,7),(1187,'5907','5','Yes',59,8),(1188,'5908','8','No',59,11),(1189,'5909','5','No',59,14),(1190,'5910','10','Yes',59,9),(1191,'5911','7','No',59,14),(1192,'5912','4','No',59,3),(1193,'5913','3','Yes',59,5),(1194,'5914','6','No',59,3),(1195,'5915','8','No',59,4),(1196,'5916','3','No',59,6),(1197,'5917','3','No',59,12),(1198,'5918','4','Yes',59,1),(1199,'5919','1','Yes',59,11),(1200,'5920','1','Yes',59,14),(1201,'6001','5','Yes',60,10),(1202,'6002','2','Yes',60,13),(1203,'6003','9','No',60,10),(1204,'6004','9','Yes',60,3),(1205,'6005','10','Yes',60,14),(1206,'6006','8','Yes',60,4),(1207,'6007','8','Yes',60,13),(1208,'6008','2','Yes',60,4),(1209,'6009','9','Yes',60,8),(1210,'6010','9','No',60,11),(1211,'6011','2','No',60,12),(1212,'6012','4','No',60,3),(1213,'6013','3','No',60,11),(1214,'6014','9','Yes',60,6),(1215,'6015','4','No',60,13),(1216,'6016','5','No',60,12),(1217,'6017','2','Yes',60,14),(1218,'6018','4','No',60,8),(1219,'6019','9','No',60,11),(1220,'6020','6','Yes',60,10),(1221,'6101','8','No',61,14),(1222,'6102','10','Yes',61,12),(1223,'6103','3','No',61,7),(1224,'6104','4','Yes',61,1),(1225,'6105','10','No',61,3),(1226,'6106','8','No',61,2),(1227,'6107','9','Yes',61,2),(1228,'6108','6','No',61,11),(1229,'6109','2','No',61,3),(1230,'6110','5','No',61,10),(1231,'6111','8','No',61,7),(1232,'6112','2','Yes',61,1),(1233,'6113','7','Yes',61,5),(1234,'6114','5','No',61,14),(1235,'6115','6','No',61,5),(1236,'6116','10','Yes',61,3),(1237,'6117','3','No',61,9),(1238,'6118','8','Yes',61,12),(1239,'6119','1','No',61,7),(1240,'6120','8','Yes',61,12),(1241,'6201','5','No',62,10),(1242,'6202','2','Yes',62,12),(1243,'6203','4','No',62,6),(1244,'6204','7','No',62,12),(1245,'6205','4','Yes',62,4),(1246,'6206','3','No',62,13),(1247,'6207','8','Yes',62,10),(1248,'6208','3','No',62,10),(1249,'6209','1','No',62,15),(1250,'6210','9','No',62,11),(1251,'6211','10','No',62,8),(1252,'6212','7','Yes',62,4),(1253,'6213','5','No',62,15),(1254,'6214','10','No',62,15),(1255,'6215','5','No',62,1),(1256,'6216','2','No',62,3),(1257,'6217','4','Yes',62,4),(1258,'6218','6','No',62,10),(1259,'6219','4','Yes',62,15),(1260,'6220','5','Yes',62,11),(1261,'6301','5','Yes',63,1),(1262,'6302','6','No',63,11),(1263,'6303','6','Yes',63,8),(1264,'6304','1','Yes',63,6),(1265,'6305','6','No',63,13),(1266,'6306','4','No',63,6),(1267,'6307','7','No',63,6),(1268,'6308','2','Yes',63,7),(1269,'6309','10','No',63,6),(1270,'6310','8','No',63,12),(1271,'6311','8','Yes',63,3),(1272,'6312','1','No',63,5),(1273,'6313','4','No',63,4),(1274,'6314','7','Yes',63,4),(1275,'6315','8','No',63,13),(1276,'6316','7','Yes',63,8),(1277,'6317','5','No',63,2),(1278,'6318','7','Yes',63,5),(1279,'6319','3','No',63,10),(1280,'6320','9','Yes',63,15),(1281,'6401','1','No',64,13),(1282,'6402','1','Yes',64,11),(1283,'6403','6','Yes',64,6),(1284,'6404','5','No',64,6),(1285,'6405','5','Yes',64,11),(1286,'6406','5','Yes',64,13),(1287,'6407','6','No',64,9),(1288,'6408','3','Yes',64,8),(1289,'6409','6','Yes',64,4),(1290,'6410','4','Yes',64,7),(1291,'6411','5','No',64,10),(1292,'6412','10','Yes',64,12),(1293,'6413','2','Yes',64,13),(1294,'6414','3','No',64,8),(1295,'6415','1','No',64,14),(1296,'6416','10','Yes',64,12),(1297,'6417','8','No',64,5),(1298,'6418','8','Yes',64,13),(1299,'6419','5','No',64,3),(1300,'6420','7','Yes',64,12),(1301,'6501','4','No',65,14),(1302,'6502','6','Yes',65,8),(1303,'6503','9','Yes',65,9),(1304,'6504','10','Yes',65,5),(1305,'6505','6','Yes',65,6),(1306,'6506','7','No',65,7),(1307,'6507','2','Yes',65,6),(1308,'6508','6','Yes',65,5),(1309,'6509','4','Yes',65,7),(1310,'6510','6','No',65,1),(1311,'6511','6','Yes',65,10),(1312,'6512','4','Yes',65,10),(1313,'6513','6','No',65,13),(1314,'6514','3','Yes',65,3),(1315,'6515','8','Yes',65,4),(1316,'6516','8','Yes',65,9),(1317,'6517','5','No',65,13),(1318,'6518','5','Yes',65,14),(1319,'6519','3','No',65,13),(1320,'6520','4','No',65,15),(1321,'6601','3','Yes',66,11),(1322,'6602','2','Yes',66,7),(1323,'6603','6','No',66,4),(1324,'6604','10','Yes',66,14),(1325,'6605','9','No',66,1),(1326,'6606','9','Yes',66,14),(1327,'6607','8','No',66,3),(1328,'6608','4','No',66,7),(1329,'6609','3','Yes',66,15),(1330,'6610','7','No',66,6),(1331,'6611','5','No',66,7),(1332,'6612','3','Yes',66,5),(1333,'6613','7','Yes',66,8),(1334,'6614','5','Yes',66,3),(1335,'6615','1','No',66,3),(1336,'6616','1','No',66,12),(1337,'6617','4','No',66,13),(1338,'6618','6','Yes',66,15),(1339,'6619','7','Yes',66,7),(1340,'6620','10','No',66,3),(1341,'6701','7','No',67,4),(1342,'6702','7','Yes',67,8),(1343,'6703','9','No',67,2),(1344,'6704','1','No',67,10),(1345,'6705','2','Yes',67,9),(1346,'6706','5','Yes',67,13),(1347,'6707','9','Yes',67,9),(1348,'6708','6','Yes',67,15),(1349,'6709','5','Yes',67,2),(1350,'6710','3','No',67,5),(1351,'6711','4','Yes',67,2),(1352,'6712','2','No',67,9),(1353,'6713','1','Yes',67,7),(1354,'6714','2','Yes',67,10),(1355,'6715','10','No',67,5),(1356,'6716','4','No',67,11),(1357,'6717','5','No',67,3),(1358,'6718','8','Yes',67,9),(1359,'6719','2','No',67,7),(1360,'6720','9','Yes',67,1),(1361,'6801','8','No',68,10),(1362,'6802','6','Yes',68,5),(1363,'6803','10','Yes',68,14),(1364,'6804','10','Yes',68,6),(1365,'6805','2','No',68,12),(1366,'6806','9','No',68,13),(1367,'6807','7','Yes',68,12),(1368,'6808','3','Yes',68,7),(1369,'6809','2','No',68,11),(1370,'6810','3','Yes',68,3),(1371,'6811','1','Yes',68,13),(1372,'6812','2','No',68,14),(1373,'6813','3','No',68,3),(1374,'6814','3','No',68,3),(1375,'6815','2','No',68,2),(1376,'6816','6','Yes',68,11),(1377,'6817','5','Yes',68,4),(1378,'6818','7','Yes',68,9),(1379,'6819','5','No',68,7),(1380,'6820','1','No',68,1),(1381,'6901','1','No',69,3),(1382,'6902','9','No',69,2),(1383,'6903','3','No',69,12),(1384,'6904','9','Yes',69,11),(1385,'6905','4','No',69,1),(1386,'6906','5','No',69,6),(1387,'6907','9','No',69,4),(1388,'6908','7','No',69,4),(1389,'6909','4','No',69,15),(1390,'6910','7','Yes',69,3),(1391,'6911','4','Yes',69,5),(1392,'6912','2','Yes',69,10),(1393,'6913','8','No',69,11),(1394,'6914','10','No',69,2),(1395,'6915','6','Yes',69,5),(1396,'6916','6','No',69,15),(1397,'6917','1','Yes',69,6),(1398,'6918','9','Yes',69,4),(1399,'6919','8','Yes',69,5),(1400,'6920','6','Yes',69,13),(1401,'7001','2','No',70,14),(1402,'7002','2','No',70,9),(1403,'7003','4','Yes',70,8),(1404,'7004','7','Yes',70,12),(1405,'7005','10','No',70,5),(1406,'7006','5','Yes',70,11),(1407,'7007','7','Yes',70,4),(1408,'7008','3','Yes',70,1),(1409,'7009','9','No',70,12),(1410,'7010','9','No',70,1),(1411,'7011','5','No',70,6),(1412,'7012','8','Yes',70,11),(1413,'7013','6','No',70,4),(1414,'7014','1','Yes',70,5),(1415,'7015','2','Yes',70,6),(1416,'7016','4','No',70,2),(1417,'7017','5','Yes',70,3),(1418,'7018','8','No',70,7),(1419,'7019','4','Yes',70,5),(1420,'7020','8','No',70,15),(1421,'7101','8','No',71,9),(1422,'7102','1','No',71,3),(1423,'7103','4','No',71,9),(1424,'7104','2','Yes',71,10),(1425,'7105','5','No',71,8),(1426,'7106','6','Yes',71,15),(1427,'7107','7','Yes',71,11),(1428,'7108','7','No',71,10),(1429,'7109','1','No',71,1),(1430,'7110','3','Yes',71,15),(1431,'7111','4','No',71,2),(1432,'7112','9','No',71,10),(1433,'7113','7','No',71,6),(1434,'7114','4','No',71,10),(1435,'7115','2','Yes',71,13),(1436,'7116','5','No',71,9),(1437,'7117','9','No',71,15),(1438,'7118','8','Yes',71,13),(1439,'7119','9','Yes',71,10),(1440,'7120','1','Yes',71,1),(1441,'7201','6','No',72,2),(1442,'7202','1','No',72,14),(1443,'7203','1','Yes',72,1),(1444,'7204','6','No',72,5),(1445,'7205','2','No',72,10),(1446,'7206','8','No',72,2),(1447,'7207','1','Yes',72,14),(1448,'7208','4','No',72,14),(1449,'7209','10','Yes',72,14),(1450,'7210','1','No',72,15),(1451,'7211','9','No',72,8),(1452,'7212','1','Yes',72,9),(1453,'7213','10','Yes',72,6),(1454,'7214','9','Yes',72,3),(1455,'7215','2','Yes',72,7),(1456,'7216','5','No',72,15),(1457,'7217','10','No',72,3),(1458,'7218','10','No',72,3),(1459,'7219','3','Yes',72,2),(1460,'7220','3','Yes',72,7),(1461,'7301','6','Yes',73,3),(1462,'7302','2','Yes',73,13),(1463,'7303','5','No',73,13),(1464,'7304','9','No',73,15),(1465,'7305','6','No',73,11),(1466,'7306','8','Yes',73,14),(1467,'7307','3','No',73,8),(1468,'7308','8','Yes',73,4),(1469,'7309','8','Yes',73,3),(1470,'7310','4','No',73,4),(1471,'7311','3','Yes',73,11),(1472,'7312','2','Yes',73,11),(1473,'7313','8','No',73,15),(1474,'7314','5','No',73,10),(1475,'7315','7','No',73,3),(1476,'7316','4','Yes',73,4),(1477,'7317','10','No',73,5),(1478,'7318','4','Yes',73,7),(1479,'7319','9','No',73,2),(1480,'7320','3','No',73,9),(1481,'7401','8','No',74,8),(1482,'7402','7','Yes',74,14),(1483,'7403','2','No',74,2),(1484,'7404','3','Yes',74,6),(1485,'7405','5','Yes',74,9),(1486,'7406','7','No',74,13),(1487,'7407','6','Yes',74,5),(1488,'7408','4','Yes',74,1),(1489,'7409','7','Yes',74,15),(1490,'7410','7','Yes',74,4),(1491,'7411','10','Yes',74,5),(1492,'7412','3','Yes',74,7),(1493,'7413','6','Yes',74,7),(1494,'7414','4','No',74,6),(1495,'7415','5','Yes',74,10),(1496,'7416','1','Yes',74,6),(1497,'7417','4','Yes',74,6),(1498,'7418','7','Yes',74,8),(1499,'7419','2','No',74,1),(1500,'7420','8','No',74,7),(1501,'7501','3','Yes',75,5),(1502,'7502','9','Yes',75,15),(1503,'7503','7','Yes',75,10),(1504,'7504','1','Yes',75,7),(1505,'7505','6','No',75,5),(1506,'7506','2','Yes',75,7),(1507,'7507','4','No',75,5),(1508,'7508','4','No',75,8),(1509,'7509','8','Yes',75,9),(1510,'7510','7','No',75,7),(1511,'7511','1','No',75,7),(1512,'7512','4','No',75,8),(1513,'7513','9','Yes',75,12),(1514,'7514','2','Yes',75,1),(1515,'7515','1','Yes',75,4),(1516,'7516','7','Yes',75,8),(1517,'7517','9','No',75,10),(1518,'7518','5','Yes',75,4),(1519,'7519','10','Yes',75,2),(1520,'7520','3','Yes',75,4),(1521,'7601','8','Yes',76,1),(1522,'7602','4','No',76,3),(1523,'7603','10','Yes',76,14),(1524,'7604','2','Yes',76,2),(1525,'7605','8','No',76,14),(1526,'7606','7','Yes',76,13),(1527,'7607','10','Yes',76,1),(1528,'7608','9','No',76,5),(1529,'7609','4','Yes',76,8),(1530,'7610','1','Yes',76,8),(1531,'7611','2','No',76,8),(1532,'7612','5','Yes',76,1),(1533,'7613','7','No',76,4),(1534,'7614','7','Yes',76,7),(1535,'7615','10','Yes',76,2),(1536,'7616','7','Yes',76,11),(1537,'7617','10','Yes',76,11),(1538,'7618','9','No',76,1),(1539,'7619','9','No',76,14),(1540,'7620','6','No',76,13),(1541,'7701','9','No',77,14),(1542,'7702','3','Yes',77,9),(1543,'7703','10','Yes',77,7),(1544,'7704','3','No',77,12),(1545,'7705','9','Yes',77,8),(1546,'7706','2','No',77,2),(1547,'7707','9','Yes',77,2),(1548,'7708','3','Yes',77,13),(1549,'7709','2','Yes',77,6),(1550,'7710','7','Yes',77,7),(1551,'7711','7','Yes',77,1),(1552,'7712','6','Yes',77,2),(1553,'7713','5','Yes',77,13),(1554,'7714','5','Yes',77,2),(1555,'7715','6','Yes',77,15),(1556,'7716','9','Yes',77,5),(1557,'7717','5','No',77,15),(1558,'7718','10','No',77,9),(1559,'7719','2','No',77,1),(1560,'7720','9','No',77,8),(1561,'7801','1','No',78,1),(1562,'7802','5','Yes',78,13),(1563,'7803','9','No',78,13),(1564,'7804','3','Yes',78,3),(1565,'7805','9','Yes',78,14),(1566,'7806','2','Yes',78,9),(1567,'7807','3','No',78,3),(1568,'7808','7','Yes',78,5),(1569,'7809','1','No',78,7),(1570,'7810','9','Yes',78,12),(1571,'7811','4','No',78,15),(1572,'7812','4','Yes',78,12),(1573,'7813','10','Yes',78,9),(1574,'7814','5','No',78,9),(1575,'7815','5','Yes',78,12),(1576,'7816','4','No',78,4),(1577,'7817','2','No',78,13),(1578,'7818','10','Yes',78,6),(1579,'7819','2','No',78,13),(1580,'7820','4','No',78,14),(1581,'7901','4','Yes',79,9),(1582,'7902','3','Yes',79,8),(1583,'7903','10','No',79,10),(1584,'7904','9','No',79,4),(1585,'7905','9','Yes',79,15),(1586,'7906','3','Yes',79,10),(1587,'7907','3','No',79,9),(1588,'7908','2','No',79,7),(1589,'7909','2','No',79,5),(1590,'7910','7','Yes',79,12),(1591,'7911','2','Yes',79,6),(1592,'7912','2','No',79,5),(1593,'7913','10','No',79,10),(1594,'7914','6','No',79,1),(1595,'7915','3','No',79,6),(1596,'7916','1','No',79,3),(1597,'7917','8','No',79,1),(1598,'7918','1','Yes',79,6),(1599,'7919','3','No',79,3),(1600,'7920','9','No',79,12),(1601,'8001','2','Yes',80,10),(1602,'8002','4','No',80,14),(1603,'8003','9','Yes',80,5),(1604,'8004','6','Yes',80,5),(1605,'8005','5','No',80,15),(1606,'8006','2','No',80,15),(1607,'8007','3','Yes',80,7),(1608,'8008','10','No',80,15),(1609,'8009','4','Yes',80,10),(1610,'8010','4','Yes',80,9),(1611,'8011','2','Yes',80,14),(1612,'8012','9','No',80,11),(1613,'8013','7','Yes',80,9),(1614,'8014','4','No',80,11),(1615,'8015','3','Yes',80,13),(1616,'8016','7','No',80,10),(1617,'8017','3','Yes',80,10),(1618,'8018','5','No',80,9),(1619,'8019','8','No',80,11),(1620,'8020','4','No',80,7),(1621,'8101','2','No',81,11),(1622,'8102','9','No',81,11),(1623,'8103','3','No',81,7),(1624,'8104','2','No',81,10),(1625,'8105','8','Yes',81,14),(1626,'8106','9','Yes',81,5),(1627,'8107','5','Yes',81,7),(1628,'8108','2','Yes',81,14),(1629,'8109','8','No',81,7),(1630,'8110','8','Yes',81,13),(1631,'8111','9','Yes',81,12),(1632,'8112','3','Yes',81,15),(1633,'8113','3','No',81,11),(1634,'8114','8','Yes',81,8),(1635,'8115','8','Yes',81,11),(1636,'8116','4','No',81,13),(1637,'8117','10','Yes',81,2),(1638,'8118','1','Yes',81,7),(1639,'8119','1','Yes',81,10),(1640,'8120','1','No',81,6),(1641,'8201','4','Yes',82,9),(1642,'8202','8','No',82,10),(1643,'8203','3','No',82,12),(1644,'8204','4','Yes',82,13),(1645,'8205','8','No',82,4),(1646,'8206','10','No',82,5),(1647,'8207','2','No',82,10),(1648,'8208','4','No',82,2),(1649,'8209','2','Yes',82,7),(1650,'8210','2','Yes',82,10),(1651,'8211','2','No',82,11),(1652,'8212','6','Yes',82,12),(1653,'8213','6','Yes',82,9),(1654,'8214','7','Yes',82,3),(1655,'8215','1','Yes',82,6),(1656,'8216','7','No',82,13),(1657,'8217','1','Yes',82,4),(1658,'8218','8','Yes',82,9),(1659,'8219','1','No',82,13),(1660,'8220','1','Yes',82,13),(1661,'8301','7','Yes',83,13),(1662,'8302','1','Yes',83,13),(1663,'8303','4','No',83,14),(1664,'8304','5','No',83,2),(1665,'8305','6','No',83,5),(1666,'8306','3','Yes',83,1),(1667,'8307','4','No',83,1),(1668,'8308','5','Yes',83,3),(1669,'8309','5','Yes',83,5),(1670,'8310','9','Yes',83,5),(1671,'8311','10','Yes',83,2),(1672,'8312','5','No',83,5),(1673,'8313','7','Yes',83,2),(1674,'8314','3','Yes',83,3),(1675,'8315','6','No',83,8),(1676,'8316','9','No',83,14),(1677,'8317','5','No',83,5),(1678,'8318','5','Yes',83,8),(1679,'8319','1','Yes',83,3),(1680,'8320','9','No',83,6),(1681,'8401','6','No',84,11),(1682,'8402','8','Yes',84,8),(1683,'8403','2','No',84,15),(1684,'8404','8','Yes',84,2),(1685,'8405','10','No',84,6),(1686,'8406','10','No',84,7),(1687,'8407','8','No',84,3),(1688,'8408','2','Yes',84,4),(1689,'8409','3','No',84,1),(1690,'8410','6','Yes',84,2),(1691,'8411','4','No',84,13),(1692,'8412','1','No',84,5),(1693,'8413','7','No',84,5),(1694,'8414','8','No',84,6),(1695,'8415','9','No',84,8),(1696,'8416','3','Yes',84,4),(1697,'8417','1','No',84,5),(1698,'8418','7','No',84,2),(1699,'8419','3','No',84,6),(1700,'8420','3','No',84,14),(1701,'8501','3','Yes',85,5),(1702,'8502','10','No',85,9),(1703,'8503','4','No',85,15),(1704,'8504','7','Yes',85,3),(1705,'8505','9','No',85,1),(1706,'8506','5','Yes',85,9),(1707,'8507','4','No',85,9),(1708,'8508','3','No',85,6),(1709,'8509','9','Yes',85,4),(1710,'8510','3','No',85,12),(1711,'8511','8','No',85,8),(1712,'8512','4','Yes',85,1),(1713,'8513','5','Yes',85,8),(1714,'8514','10','Yes',85,1),(1715,'8515','6','No',85,2),(1716,'8516','10','No',85,2),(1717,'8517','10','No',85,6),(1718,'8518','6','No',85,7),(1719,'8519','8','No',85,11),(1720,'8520','4','Yes',85,4),(1721,'8601','4','No',86,14),(1722,'8602','2','Yes',86,10),(1723,'8603','2','Yes',86,10),(1724,'8604','5','No',86,1),(1725,'8605','6','Yes',86,14),(1726,'8606','7','Yes',86,14),(1727,'8607','6','No',86,14),(1728,'8608','10','Yes',86,2),(1729,'8609','8','Yes',86,9),(1730,'8610','8','No',86,8),(1731,'8611','2','No',86,10),(1732,'8612','4','Yes',86,9),(1733,'8613','6','Yes',86,15),(1734,'8614','7','Yes',86,15),(1735,'8615','5','No',86,12),(1736,'8616','2','Yes',86,7),(1737,'8617','3','Yes',86,8),(1738,'8618','10','Yes',86,4),(1739,'8619','2','No',86,3),(1740,'8620','3','No',86,1),(1741,'8701','3','No',87,10),(1742,'8702','10','Yes',87,13),(1743,'8703','3','No',87,15),(1744,'8704','9','No',87,11),(1745,'8705','4','No',87,3),(1746,'8706','7','No',87,4),(1747,'8707','7','Yes',87,5),(1748,'8708','5','Yes',87,12),(1749,'8709','5','No',87,1),(1750,'8710','1','No',87,1),(1751,'8711','6','No',87,1),(1752,'8712','10','No',87,14),(1753,'8713','9','Yes',87,9),(1754,'8714','4','Yes',87,9),(1755,'8715','7','No',87,14),(1756,'8716','6','No',87,3),(1757,'8717','3','Yes',87,13),(1758,'8718','4','Yes',87,15),(1759,'8719','2','No',87,8),(1760,'8720','7','No',87,15),(1761,'8801','1','No',88,11),(1762,'8802','5','Yes',88,12),(1763,'8803','2','Yes',88,5),(1764,'8804','9','No',88,13),(1765,'8805','10','Yes',88,3),(1766,'8806','9','Yes',88,9),(1767,'8807','9','Yes',88,1),(1768,'8808','8','Yes',88,4),(1769,'8809','9','No',88,6),(1770,'8810','1','Yes',88,8),(1771,'8811','10','Yes',88,3),(1772,'8812','1','No',88,4),(1773,'8813','6','No',88,12),(1774,'8814','2','No',88,5),(1775,'8815','1','Yes',88,13),(1776,'8816','7','No',88,11),(1777,'8817','1','Yes',88,15),(1778,'8818','2','No',88,12),(1779,'8819','8','Yes',88,5),(1780,'8820','4','Yes',88,7),(1781,'8901','10','No',89,8),(1782,'8902','3','Yes',89,10),(1783,'8903','5','No',89,7),(1784,'8904','3','Yes',89,11),(1785,'8905','9','No',89,2),(1786,'8906','2','Yes',89,15),(1787,'8907','5','No',89,8),(1788,'8908','3','No',89,15),(1789,'8909','10','No',89,15),(1790,'8910','2','No',89,3),(1791,'8911','4','Yes',89,10),(1792,'8912','3','Yes',89,6),(1793,'8913','4','No',89,2),(1794,'8914','8','Yes',89,9),(1795,'8915','8','Yes',89,7),(1796,'8916','6','No',89,12),(1797,'8917','3','No',89,12),(1798,'8918','9','No',89,11),(1799,'8919','1','No',89,12),(1800,'8920','5','Yes',89,13),(1801,'9001','2','Yes',90,5),(1802,'9002','1','Yes',90,8),(1803,'9003','8','No',90,7),(1804,'9004','6','No',90,14),(1805,'9005','1','No',90,9),(1806,'9006','1','Yes',90,2),(1807,'9007','3','Yes',90,9),(1808,'9008','4','Yes',90,8),(1809,'9009','4','Yes',90,8),(1810,'9010','7','No',90,13),(1811,'9011','4','Yes',90,11),(1812,'9012','10','No',90,13),(1813,'9013','10','Yes',90,10),(1814,'9014','9','No',90,1),(1815,'9015','3','Yes',90,7),(1816,'9016','7','Yes',90,6),(1817,'9017','9','No',90,3),(1818,'9018','6','Yes',90,10),(1819,'9019','2','No',90,11),(1820,'9020','3','No',90,13),(1821,'9101','4','No',91,4),(1822,'9102','9','Yes',91,6),(1823,'9103','10','No',91,13),(1824,'9104','3','Yes',91,12),(1825,'9105','7','Yes',91,12),(1826,'9106','4','No',91,11),(1827,'9107','3','Yes',91,6),(1828,'9108','1','No',91,1),(1829,'9109','7','No',91,8),(1830,'9110','6','Yes',91,6),(1831,'9111','8','No',91,5),(1832,'9112','2','No',91,6),(1833,'9113','5','No',91,2),(1834,'9114','9','Yes',91,1),(1835,'9115','7','No',91,5),(1836,'9116','2','Yes',91,4),(1837,'9117','5','Yes',91,10),(1838,'9118','4','No',91,7),(1839,'9119','2','No',91,9),(1840,'9120','2','Yes',91,13),(1841,'9201','2','No',92,3),(1842,'9202','1','No',92,13),(1843,'9203','6','Yes',92,13),(1844,'9204','10','Yes',92,2),(1845,'9205','2','No',92,13),(1846,'9206','7','No',92,1),(1847,'9207','3','No',92,4),(1848,'9208','1','Yes',92,10),(1849,'9209','8','No',92,8),(1850,'9210','6','Yes',92,5),(1851,'9211','8','Yes',92,5),(1852,'9212','6','Yes',92,3),(1853,'9213','3','Yes',92,8),(1854,'9214','7','Yes',92,11),(1855,'9215','1','No',92,1),(1856,'9216','7','No',92,8),(1857,'9217','10','Yes',92,7),(1858,'9218','1','No',92,6),(1859,'9219','2','No',92,10),(1860,'9220','1','No',92,11),(1861,'9301','4','No',93,6),(1862,'9302','1','Yes',93,2),(1863,'9303','1','Yes',93,14),(1864,'9304','7','Yes',93,13),(1865,'9305','7','Yes',93,1),(1866,'9306','5','No',93,3),(1867,'9307','3','Yes',93,5),(1868,'9308','8','No',93,15),(1869,'9309','9','Yes',93,2),(1870,'9310','4','No',93,5),(1871,'9311','4','No',93,12),(1872,'9312','8','No',93,10),(1873,'9313','8','Yes',93,2),(1874,'9314','3','No',93,8),(1875,'9315','7','Yes',93,8),(1876,'9316','10','No',93,10),(1877,'9317','4','No',93,11),(1878,'9318','10','Yes',93,11),(1879,'9319','6','Yes',93,8),(1880,'9320','8','No',93,7),(1881,'9401','10','Yes',94,9),(1882,'9402','7','Yes',94,3),(1883,'9403','8','No',94,2),(1884,'9404','9','No',94,3),(1885,'9405','8','Yes',94,14),(1886,'9406','2','No',94,2),(1887,'9407','4','No',94,14),(1888,'9408','7','Yes',94,12),(1889,'9409','4','Yes',94,8),(1890,'9410','1','No',94,15),(1891,'9411','6','Yes',94,2),(1892,'9412','8','No',94,14),(1893,'9413','10','Yes',94,14),(1894,'9414','1','No',94,11),(1895,'9415','7','No',94,14),(1896,'9416','5','No',94,12),(1897,'9417','3','No',94,8),(1898,'9418','9','No',94,11),(1899,'9419','4','Yes',94,15),(1900,'9420','5','Yes',94,1),(1901,'9501','5','No',95,14),(1902,'9502','6','Yes',95,9),(1903,'9503','4','Yes',95,15),(1904,'9504','8','No',95,6),(1905,'9505','4','Yes',95,15),(1906,'9506','3','No',95,1),(1907,'9507','3','No',95,11),(1908,'9508','5','No',95,4),(1909,'9509','3','No',95,8),(1910,'9510','8','No',95,13),(1911,'9511','1','No',95,7),(1912,'9512','4','Yes',95,3),(1913,'9513','10','Yes',95,6),(1914,'9514','4','No',95,8),(1915,'9515','5','Yes',95,2),(1916,'9516','8','Yes',95,4),(1917,'9517','2','Yes',95,12),(1918,'9518','1','No',95,1),(1919,'9519','1','Yes',95,12),(1920,'9520','10','Yes',95,7),(1921,'9601','9','Yes',96,5),(1922,'9602','7','No',96,9),(1923,'9603','5','Yes',96,6),(1924,'9604','4','Yes',96,5),(1925,'9605','1','Yes',96,9),(1926,'9606','10','No',96,7),(1927,'9607','10','Yes',96,7),(1928,'9608','10','Yes',96,6),(1929,'9609','1','No',96,4),(1930,'9610','4','Yes',96,7),(1931,'9611','9','Yes',96,1),(1932,'9612','4','No',96,8),(1933,'9613','7','No',96,4),(1934,'9614','7','No',96,3),(1935,'9615','5','No',96,7),(1936,'9616','9','No',96,1),(1937,'9617','6','Yes',96,7),(1938,'9618','2','Yes',96,7),(1939,'9619','5','No',96,4),(1940,'9620','4','Yes',96,12),(1941,'9701','10','Yes',97,7),(1942,'9702','7','No',97,15),(1943,'9703','4','No',97,1),(1944,'9704','10','Yes',97,8),(1945,'9705','9','Yes',97,14),(1946,'9706','10','Yes',97,2),(1947,'9707','1','Yes',97,4),(1948,'9708','4','Yes',97,9),(1949,'9709','10','Yes',97,11),(1950,'9710','5','Yes',97,13),(1951,'9711','2','Yes',97,5),(1952,'9712','6','Yes',97,5),(1953,'9713','7','No',97,4),(1954,'9714','8','No',97,10),(1955,'9715','4','No',97,14),(1956,'9716','1','Yes',97,1),(1957,'9717','2','No',97,3),(1958,'9718','5','Yes',97,1),(1959,'9719','8','No',97,5),(1960,'9720','5','Yes',97,6),(1961,'9801','5','No',98,14),(1962,'9802','8','No',98,4),(1963,'9803','5','No',98,7),(1964,'9804','1','Yes',98,6),(1965,'9805','7','No',98,3),(1966,'9806','2','No',98,5),(1967,'9807','9','No',98,1),(1968,'9808','7','Yes',98,8),(1969,'9809','5','Yes',98,6),(1970,'9810','5','Yes',98,1),(1971,'9811','10','Yes',98,1),(1972,'9812','3','Yes',98,2),(1973,'9813','9','Yes',98,6),(1974,'9814','1','Yes',98,10),(1975,'9815','8','No',98,14),(1976,'9816','1','No',98,14),(1977,'9817','9','Yes',98,15),(1978,'9818','6','Yes',98,8),(1979,'9819','10','Yes',98,9),(1980,'9820','8','No',98,3),(1981,'9901','8','Yes',99,14),(1982,'9902','7','Yes',99,8),(1983,'9903','7','No',99,9),(1984,'9904','10','Yes',99,3),(1985,'9905','3','No',99,9),(1986,'9906','8','Yes',99,9),(1987,'9907','3','Yes',99,13),(1988,'9908','9','Yes',99,5),(1989,'9909','9','No',99,10),(1990,'9910','3','No',99,5),(1991,'9911','2','No',99,9),(1992,'9912','3','No',99,13),(1993,'9913','3','Yes',99,6),(1994,'9914','4','No',99,15),(1995,'9915','2','Yes',99,1),(1996,'9916','7','Yes',99,11),(1997,'9917','1','Yes',99,12),(1998,'9918','5','No',99,7),(1999,'9919','8','Yes',99,13),(2000,'9920','9','Yes',99,14),(2001,'10001','1','Yes',100,6),(2002,'10002','2','No',100,14),(2003,'10003','4','No',100,12),(2004,'10004','4','Yes',100,11),(2005,'10005','5','No',100,2),(2006,'10006','7','No',100,14),(2007,'10007','10','Yes',100,5),(2008,'10008','1','No',100,2),(2009,'10009','2','No',100,9),(2010,'10010','5','No',100,13),(2011,'10011','3','Yes',100,4),(2012,'10012','2','No',100,11),(2013,'10013','4','No',100,2),(2014,'10014','3','Yes',100,7),(2015,'10015','4','No',100,12),(2016,'10016','1','Yes',100,1),(2017,'10017','7','Yes',100,8),(2018,'10018','2','Yes',100,7),(2019,'10019','3','Yes',100,10),(2020,'10020','5','No',100,11);
/*!40000 ALTER TABLE `room` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room_type`
--

DROP TABLE IF EXISTS `room_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `type` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room_type`
--

LOCK TABLES `room_type` WRITE;
/*!40000 ALTER TABLE `room_type` DISABLE KEYS */;
INSERT INTO `room_type` VALUES (1,'Single Room'),(2,'Double Room'),(3,'Twin Room'),(4,'Deluxe Room'),(5,'Executive Room'),(6,'Suite'),(7,'Presidential Suite'),(8,'Studio Room'),(9,'Family Room'),(10,'Connecting Room'),(11,'Accessible Room'),(12,'Penthouse Suite'),(13,'Superior Room'),(14,'Economy Room'),(15,'Bungalow Villa');
/*!40000 ALTER TABLE `room_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_request`
--

DROP TABLE IF EXISTS `service_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_request` (
  `guest_register_id` int NOT NULL,
  `guest_register_booking_id` int NOT NULL,
  `status` varchar(45) DEFAULT NULL,
  `work_status_type_id` int NOT NULL,
  `request_date` datetime NOT NULL,
  PRIMARY KEY (`guest_register_id`,`guest_register_booking_id`,`work_status_type_id`),
  KEY `fk_service_request_work_status_type1_idx` (`work_status_type_id`),
  CONSTRAINT `fk_service_request_guest_register1` FOREIGN KEY (`guest_register_id`, `guest_register_booking_id`) REFERENCES `guest_register` (`id`, `booking_id`),
  CONSTRAINT `fk_service_request_work_status_type1` FOREIGN KEY (`work_status_type_id`) REFERENCES `work_status_type` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_request`
--

LOCK TABLES `service_request` WRITE;
/*!40000 ALTER TABLE `service_request` DISABLE KEYS */;
/*!40000 ALTER TABLE `service_request` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_type`
--

DROP TABLE IF EXISTS `service_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_type` (
  `id` int NOT NULL,
  `type` varchar(45) NOT NULL,
  `service_request_guest_register_id` int NOT NULL,
  `service_request_guest_register_booking_id` int NOT NULL,
  PRIMARY KEY (`id`,`service_request_guest_register_id`,`service_request_guest_register_booking_id`),
  KEY `fk_service_type_service_request1_idx` (`service_request_guest_register_id`,`service_request_guest_register_booking_id`),
  CONSTRAINT `fk_service_type_service_request1` FOREIGN KEY (`service_request_guest_register_id`, `service_request_guest_register_booking_id`) REFERENCES `service_request` (`guest_register_id`, `guest_register_booking_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_type`
--

LOCK TABLES `service_type` WRITE;
/*!40000 ALTER TABLE `service_type` DISABLE KEYS */;
/*!40000 ALTER TABLE `service_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  `chain_id` int NOT NULL,
  PRIMARY KEY (`id`,`chain_id`),
  KEY `fk_staff_Chain1_idx` (`chain_id`),
  CONSTRAINT `fk_staff_Chain1` FOREIGN KEY (`chain_id`) REFERENCES `chain` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=501 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff`
--

LOCK TABLES `staff` WRITE;
/*!40000 ALTER TABLE `staff` DISABLE KEYS */;
INSERT INTO `staff` VALUES (1,'Amit Sharma',1),(2,'Riya Kapoor',1),(3,'Sanjay Patel',1),(4,'Neha Singh',1),(5,'Rajesh Kumar',1),(6,'Pooja Mehta',1),(7,'Vikram Joshi',1),(8,'Sneha Nair',1),(9,'Deepak Rao',1),(10,'Anita Verma',1),(11,'Mohit Gupta',1),(12,'Shreya Das',1),(13,'Karan Malhotra',1),(14,'Divya Singh',1),(15,'Arjun Shah',1),(16,'Sunita Reddy',1),(17,'Rohit Chawla',1),(18,'Priya Jain',1),(19,'Suresh Iyer',1),(20,'Meena Sinha',1),(21,'John Smith',1),(22,'Emily Johnson',1),(23,'Michael Brown',1),(24,'Olivia Davis',1),(25,'David Wilson',1),(26,'Sophia Lee',1),(27,'James Martin',1),(28,'Isabella White',1),(29,'Robert Harris',1),(30,'Emma Clark',1),(31,'Liam Lewis',1),(32,'Mia Walker',1),(33,'Noah Hall',1),(34,'Ava Allen',1),(35,'William Young',1),(36,'Charlotte King',1),(37,'Benjamin Wright',1),(38,'Amelia Scott',1),(39,'Lucas Green',1),(40,'Harper Adams',1),(41,'Ethan Baker',1),(42,'Evelyn Gonzalez',1),(43,'Mason Nelson',1),(44,'Abigail Carter',1),(45,'Logan Mitchell',1),(46,'Ella Perez',1),(47,'Jacob Roberts',1),(48,'Madison Turner',1),(49,'Jayden Phillips',1),(50,'Lily Campbell',1),(51,'Rahul Verma',2),(52,'Anjali Singh',2),(53,'Aakash Mehta',2),(54,'Neetu Sharma',2),(55,'Siddharth Joshi',2),(56,'Kavita Reddy',2),(57,'Rohan Gupta',2),(58,'Swati Nair',2),(59,'Manish Kumar',2),(60,'Pallavi Shah',2),(61,'John Doe',2),(62,'Emma Watson',2),(63,'Ethan Hunt',2),(64,'Sophia Turner',2),(65,'Mason King',2),(66,'Olivia Green',2),(67,'Logan Hall',2),(68,'Ava Baker',2),(69,'Jacob Adams',2),(70,'Isabella Nelson',2),(71,'William Carter',2),(72,'Mia Mitchell',2),(73,'James Perez',2),(74,'Charlotte Roberts',2),(75,'Benjamin Turner',2),(76,'Amelia Phillips',2),(77,'Lucas Campbell',2),(78,'Harper Parker',2),(79,'Michael Evans',2),(80,'Emily Collins',2),(81,'David Stewart',2),(82,'Elizabeth Morris',2),(83,'Daniel Rogers',2),(84,'Abigail Reed',2),(85,'Matthew Cook',2),(86,'Madison Morgan',2),(87,'Joseph Bell',2),(88,'Ella Murphy',2),(89,'Samuel Bailey',2),(90,'Lily Rivera',2),(91,'Christopher Cooper',2),(92,'Grace Richardson',2),(93,'Andrew Cox',2),(94,'Chloe Howard',2),(95,'Joshua Ward',2),(96,'Victoria Flores',2),(97,'Nathan Price',2),(98,'Zoe Brooks',2),(99,'Jonathan Bennett',2),(100,'Nora Gray',2),(101,'Karan Singh',3),(102,'Anita Joshi',3),(103,'Ravi Patel',3),(104,'Meera Nair',3),(105,'Vikas Kumar',3),(106,'Sunita Sharma',3),(107,'Rahul Joshi',3),(108,'Neha Reddy',3),(109,'Suresh Rao',3),(110,'Divya Jain',3),(111,'John Carter',3),(112,'Emily Harris',3),(113,'Michael Turner',3),(114,'Olivia Parker',3),(115,'David Evans',3),(116,'Sophia Collins',3),(117,'James Stewart',3),(118,'Isabella Morris',3),(119,'William Rogers',3),(120,'Mia Reed',3),(121,'Benjamin Cook',3),(122,'Amelia Morgan',3),(123,'Lucas Bell',3),(124,'Harper Murphy',3),(125,'Ethan Bailey',3),(126,'Evelyn Rivera',3),(127,'Mason Cooper',3),(128,'Abigail Richardson',3),(129,'Logan Cox',3),(130,'Ella Howard',3),(131,'Jacob Ward',3),(132,'Madison Flores',3),(133,'Jayden Price',3),(134,'Lily Brooks',3),(135,'Alexander Bennett',3),(136,'Grace Gray',3),(137,'Samuel James',3),(138,'Chloe Watson',3),(139,'Nathan Bell',3),(140,'Victoria Kelly',3),(141,'Ryan Reed',3),(142,'Zoe Stewart',3),(143,'Jonathan Morgan',3),(144,'Nora Perry',3),(145,'Andrew Howard',3),(146,'Samantha Green',3),(147,'Joshua James',3),(148,'Jessica Brooks',3),(149,'Brandon Bailey',3),(150,'Lauren Cox',3),(151,'Rahul Kumar',4),(152,'Priya Sharma',4),(153,'Suresh Iyer',4),(154,'Neha Reddy',4),(155,'Karan Patel',4),(156,'Meena Singh',4),(157,'Anil Joshi',4),(158,'Sunita Rao',4),(159,'Rohit Jain',4),(160,'Divya Nair',4),(161,'John Smith',4),(162,'Emily Johnson',4),(163,'Michael Brown',4),(164,'Olivia Davis',4),(165,'David Wilson',4),(166,'Sophia Lee',4),(167,'James Martin',4),(168,'Isabella White',4),(169,'Robert Harris',4),(170,'Emma Clark',4),(171,'Liam Lewis',4),(172,'Mia Walker',4),(173,'Noah Hall',4),(174,'Ava Allen',4),(175,'William Young',4),(176,'Charlotte King',4),(177,'Benjamin Wright',4),(178,'Amelia Scott',4),(179,'Lucas Green',4),(180,'Harper Adams',4),(181,'Ethan Baker',4),(182,'Evelyn Gonzalez',4),(183,'Mason Nelson',4),(184,'Abigail Carter',4),(185,'Logan Mitchell',4),(186,'Ella Perez',4),(187,'Jacob Roberts',4),(188,'Madison Turner',4),(189,'Jayden Phillips',4),(190,'Lily Campbell',4),(191,'Alexander Parker',4),(192,'Grace Evans',4),(193,'Samuel Collins',4),(194,'Chloe Ward',4),(195,'Nathan Price',4),(196,'Victoria Flores',4),(197,'Ryan Brooks',4),(198,'Zoe Bennett',4),(199,'Jonathan Gray',4),(200,'Nora James',4),(201,'Vikram Das',5),(202,'Priya Patel',5),(203,'Suresh Rao',5),(204,'Meera Nair',5),(205,'Karan Singh',5),(206,'Sneha Sharma',5),(207,'Arjun Kumar',5),(208,'Divya Joshi',5),(209,'Rohit Verma',5),(210,'Anita Shah',5),(211,'John Carter',5),(212,'Emily Harris',5),(213,'Michael Turner',5),(214,'Olivia Parker',5),(215,'David Evans',5),(216,'Sophia Collins',5),(217,'James Stewart',5),(218,'Isabella Morris',5),(219,'William Rogers',5),(220,'Mia Reed',5),(221,'Benjamin Cook',5),(222,'Amelia Morgan',5),(223,'Lucas Bell',5),(224,'Harper Murphy',5),(225,'Ethan Bailey',5),(226,'Evelyn Rivera',5),(227,'Mason Cooper',5),(228,'Abigail Richardson',5),(229,'Logan Cox',5),(230,'Ella Howard',5),(231,'Jacob Ward',5),(232,'Madison Flores',5),(233,'Jayden Price',5),(234,'Lily Brooks',5),(235,'Alexander Bennett',5),(236,'Grace Gray',5),(237,'Samuel James',5),(238,'Chloe Watson',5),(239,'Nathan Bell',5),(240,'Victoria Kelly',5),(241,'Ryan Reed',5),(242,'Zoe Stewart',5),(243,'Jonathan Morgan',5),(244,'Nora Perry',5),(245,'Andrew Howard',5),(246,'Samantha Green',5),(247,'Joshua James',5),(248,'Jessica Brooks',5),(249,'Brandon Bailey',5),(250,'Lauren Cox',5),(251,'Amit Verma',6),(252,'Riya Kapoor',6),(253,'Sanjay Patel',6),(254,'Neha Singh',6),(255,'Rajesh Kumar',6),(256,'Pooja Mehta',6),(257,'Vikram Joshi',6),(258,'Sneha Nair',6),(259,'Deepak Rao',6),(260,'Anita Verma',6),(261,'Mohit Gupta',6),(262,'Shreya Das',6),(263,'Karan Malhotra',6),(264,'Divya Singh',6),(265,'Arjun Shah',6),(266,'Sunita Reddy',6),(267,'Rohit Chawla',6),(268,'Priya Jain',6),(269,'Suresh Iyer',6),(270,'Meena Sinha',6),(271,'John Smith',6),(272,'Emily Johnson',6),(273,'Michael Brown',6),(274,'Olivia Davis',6),(275,'David Wilson',6),(276,'Sophia Lee',6),(277,'James Martin',6),(278,'Isabella White',6),(279,'Robert Harris',6),(280,'Emma Clark',6),(281,'Liam Lewis',6),(282,'Mia Walker',6),(283,'Noah Hall',6),(284,'Ava Allen',6),(285,'William Young',6),(286,'Charlotte King',6),(287,'Benjamin Wright',6),(288,'Amelia Scott',6),(289,'Lucas Green',6),(290,'Harper Adams',6),(291,'Ethan Baker',6),(292,'Evelyn Gonzalez',6),(293,'Mason Nelson',6),(294,'Abigail Carter',6),(295,'Logan Mitchell',6),(296,'Ella Perez',6),(297,'Jacob Roberts',6),(298,'Madison Turner',6),(299,'Jayden Phillips',6),(300,'Lily Campbell',6),(301,'Rahul Verma',7),(302,'Anjali Singh',7),(303,'Aakash Mehta',7),(304,'Neetu Sharma',7),(305,'Siddharth Joshi',7),(306,'Kavita Reddy',7),(307,'Rohan Gupta',7),(308,'Swati Nair',7),(309,'Manish Kumar',7),(310,'Pallavi Shah',7),(311,'John Doe',7),(312,'Emma Watson',7),(313,'Ethan Hunt',7),(314,'Sophia Turner',7),(315,'Mason King',7),(316,'Olivia Green',7),(317,'Logan Hall',7),(318,'Ava Baker',7),(319,'Jacob Adams',7),(320,'Isabella Nelson',7),(321,'William Carter',7),(322,'Mia Mitchell',7),(323,'James Perez',7),(324,'Charlotte Roberts',7),(325,'Benjamin Turner',7),(326,'Amelia Phillips',7),(327,'Lucas Campbell',7),(328,'Harper Parker',7),(329,'Michael Evans',7),(330,'Emily Collins',7),(331,'David Stewart',7),(332,'Elizabeth Morris',7),(333,'Daniel Rogers',7),(334,'Abigail Reed',7),(335,'Matthew Cook',7),(336,'Madison Morgan',7),(337,'Joseph Bell',7),(338,'Ella Murphy',7),(339,'Samuel Bailey',7),(340,'Lily Rivera',7),(341,'Christopher Cooper',7),(342,'Grace Richardson',7),(343,'Andrew Cox',7),(344,'Chloe Howard',7),(345,'Joshua Ward',7),(346,'Victoria Flores',7),(347,'Nathan Price',7),(348,'Zoe Brooks',7),(349,'Jonathan Bennett',7),(350,'Nora Gray',7),(351,'Karan Singh',8),(352,'Anita Joshi',8),(353,'Ravi Patel',8),(354,'Meera Nair',8),(355,'Vikas Kumar',8),(356,'Sunita Sharma',8),(357,'Rahul Joshi',8),(358,'Neha Reddy',8),(359,'Suresh Rao',8),(360,'Divya Jain',8),(361,'John Carter',8),(362,'Emily Harris',8),(363,'Michael Turner',8),(364,'Olivia Parker',8),(365,'David Evans',8),(366,'Sophia Collins',8),(367,'James Stewart',8),(368,'Isabella Morris',8),(369,'William Rogers',8),(370,'Mia Reed',8),(371,'Benjamin Cook',8),(372,'Amelia Morgan',8),(373,'Lucas Bell',8),(374,'Harper Murphy',8),(375,'Ethan Bailey',8),(376,'Evelyn Rivera',8),(377,'Mason Cooper',8),(378,'Abigail Richardson',8),(379,'Logan Cox',8),(380,'Ella Howard',8),(381,'Jacob Ward',8),(382,'Madison Flores',8),(383,'Jayden Price',8),(384,'Lily Brooks',8),(385,'Alexander Bennett',8),(386,'Grace Gray',8),(387,'Samuel James',8),(388,'Chloe Watson',8),(389,'Nathan Bell',8),(390,'Victoria Kelly',8),(391,'Ryan Reed',8),(392,'Zoe Stewart',8),(393,'Jonathan Morgan',8),(394,'Nora Perry',8),(395,'Andrew Howard',8),(396,'Samantha Green',8),(397,'Joshua James',8),(398,'Jessica Brooks',8),(399,'Brandon Bailey',8),(400,'Lauren Cox',8),(401,'Rahul Kumar',9),(402,'Priya Sharma',9),(403,'Suresh Iyer',9),(404,'Neha Reddy',9),(405,'Karan Patel',9),(406,'Meena Singh',9),(407,'Anil Joshi',9),(408,'Sunita Rao',9),(409,'Rohit Jain',9),(410,'Divya Nair',9),(411,'John Smith',9),(412,'Emily Johnson',9),(413,'Michael Brown',9),(414,'Olivia Davis',9),(415,'David Wilson',9),(416,'Sophia Lee',9),(417,'James Martin',9),(418,'Isabella White',9),(419,'Robert Harris',9),(420,'Emma Clark',9),(421,'Liam Lewis',9),(422,'Mia Walker',9),(423,'Noah Hall',9),(424,'Ava Allen',9),(425,'William Young',9),(426,'Charlotte King',9),(427,'Benjamin Wright',9),(428,'Amelia Scott',9),(429,'Lucas Green',9),(430,'Harper Adams',9),(431,'Ethan Baker',9),(432,'Evelyn Gonzalez',9),(433,'Mason Nelson',9),(434,'Abigail Carter',9),(435,'Logan Mitchell',9),(436,'Ella Perez',9),(437,'Jacob Roberts',9),(438,'Madison Turner',9),(439,'Jayden Phillips',9),(440,'Lily Campbell',9),(441,'Alexander Parker',9),(442,'Grace Evans',9),(443,'Samuel Collins',9),(444,'Chloe Ward',9),(445,'Nathan Price',9),(446,'Victoria Flores',9),(447,'Ryan Brooks',9),(448,'Zoe Bennett',9),(449,'Jonathan Gray',9),(450,'Nora James',9),(451,'Vikram Das',10),(452,'Priya Sharma',10),(453,'Suresh Rao',10),(454,'Meera Nair',10),(455,'Karan Singh',10),(456,'Sneha Patel',10),(457,'Arjun Kumar',10),(458,'Divya Joshi',10),(459,'Rohit Verma',10),(460,'Anita Shah',10),(461,'John Carter',10),(462,'Emily Harris',10),(463,'Michael Turner',10),(464,'Olivia Parker',10),(465,'David Evans',10),(466,'Sophia Collins',10),(467,'James Stewart',10),(468,'Isabella Morris',10),(469,'William Rogers',10),(470,'Mia Reed',10),(471,'Benjamin Cook',10),(472,'Amelia Morgan',10),(473,'Lucas Bell',10),(474,'Harper Murphy',10),(475,'Ethan Bailey',10),(476,'Evelyn Rivera',10),(477,'Mason Cooper',10),(478,'Abigail Richardson',10),(479,'Logan Cox',10),(480,'Ella Howard',10),(481,'Jacob Ward',10),(482,'Madison Flores',10),(483,'Jayden Price',10),(484,'Lily Brooks',10),(485,'Alexander Bennett',10),(486,'Grace Gray',10),(487,'Samuel James',10),(488,'Chloe Watson',10),(489,'Nathan Bell',10),(490,'Victoria Kelly',10),(491,'Ryan Reed',10),(492,'Zoe Stewart',10),(493,'Jonathan Morgan',10),(494,'Nora Perry',10),(495,'Andrew Howard',10),(496,'Samantha Green',10),(497,'Joshua James',10),(498,'Jessica Brooks',10),(499,'Brandon Bailey',10),(500,'Lauren Cox',10);
/*!40000 ALTER TABLE `staff` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff_assigned_hotel`
--

DROP TABLE IF EXISTS `staff_assigned_hotel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff_assigned_hotel` (
  `staff_id` int NOT NULL,
  `hotel_id` int NOT NULL,
  `chain_id` int NOT NULL,
  `start_date` datetime NOT NULL,
  `end_date` datetime NOT NULL,
  `staff_role_type_id` int NOT NULL,
  PRIMARY KEY (`staff_id`),
  KEY `fk_staff_has_hotel_hotel1_idx` (`hotel_id`,`chain_id`),
  KEY `fk_staff_assigned_hotel_staff_role_type1_idx` (`staff_role_type_id`),
  KEY `fk_staff_has_hotel_staff1_idx` (`staff_id`),
  CONSTRAINT `fk_staff_assigned_hotel_staff_role_type1` FOREIGN KEY (`staff_role_type_id`) REFERENCES `staff_role_type` (`id`),
  CONSTRAINT `fk_staff_has_hotel_hotel1` FOREIGN KEY (`hotel_id`, `chain_id`) REFERENCES `hotel` (`id`, `chain_id`),
  CONSTRAINT `fk_staff_has_hotel_staff1` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff_assigned_hotel`
--

LOCK TABLES `staff_assigned_hotel` WRITE;
/*!40000 ALTER TABLE `staff_assigned_hotel` DISABLE KEYS */;
INSERT INTO `staff_assigned_hotel` VALUES (1,3,1,'2026-06-05 21:06:48','2027-03-05 21:06:48',1),(2,6,1,'2026-01-24 23:46:24','2026-07-24 23:46:24',1),(3,2,1,'2026-04-19 15:46:19','2027-03-19 15:46:19',1),(4,7,1,'2026-02-02 03:59:50','2026-09-02 03:59:50',1),(5,6,1,'2027-03-21 03:26:53','2027-06-30 09:00:00',1),(6,1,1,'2025-11-10 11:38:00','2026-08-10 11:38:00',1),(7,1,1,'2027-04-25 01:57:42','2027-06-30 09:00:00',1),(8,6,1,'2025-11-06 17:38:02','2026-11-06 17:38:02',1),(9,2,1,'2027-04-28 18:20:02','2027-06-30 09:00:00',1),(10,9,1,'2027-03-23 09:45:03','2027-06-30 09:00:00',1),(11,7,1,'2025-11-25 19:51:09','2026-10-25 19:51:09',1),(12,4,1,'2025-12-07 10:56:59','2026-11-07 10:56:59',1),(13,1,1,'2027-06-17 07:50:02','2027-06-30 09:00:00',1),(14,8,1,'2026-09-24 16:48:44','2027-04-24 16:48:44',1),(15,10,1,'2027-05-02 23:40:00','2027-06-30 09:00:00',1),(16,9,1,'2027-01-13 10:01:53','2027-06-30 09:00:00',1),(17,6,1,'2026-01-11 23:25:29','2026-09-11 23:25:29',1),(18,8,1,'2026-08-27 01:10:59','2027-05-27 01:10:59',1),(19,6,1,'2027-01-16 13:05:34','2027-06-30 09:00:00',1),(20,10,1,'2026-03-27 09:46:43','2026-09-27 09:46:43',1),(21,9,1,'2026-06-28 06:56:47','2027-03-28 06:56:47',1),(22,1,1,'2026-12-24 16:36:05','2027-06-24 16:36:05',1),(23,10,1,'2027-06-15 15:42:54','2027-06-30 09:00:00',1),(24,1,1,'2027-01-15 19:47:56','2027-06-30 09:00:00',1),(25,4,1,'2027-06-09 21:05:59','2027-06-30 09:00:00',1),(26,5,1,'2026-06-06 03:13:59','2027-02-06 03:13:59',1),(27,8,1,'2025-10-25 11:35:39','2026-07-25 11:35:39',1),(28,6,1,'2026-01-10 11:14:31','2026-10-10 11:14:31',1),(29,1,1,'2027-06-28 14:32:13','2027-06-30 09:00:00',1),(30,3,1,'2027-06-18 04:50:55','2027-06-30 09:00:00',1),(31,10,1,'2027-05-02 01:39:22','2027-06-30 09:00:00',1),(32,4,1,'2026-02-02 02:34:12','2027-01-02 02:34:12',1),(33,8,1,'2027-05-04 19:05:34','2027-06-30 09:00:00',1),(34,10,1,'2026-12-12 16:48:31','2027-06-30 09:00:00',1),(35,2,1,'2026-09-20 15:13:03','2027-06-30 09:00:00',1),(36,9,1,'2025-12-06 18:35:12','2026-06-06 18:35:12',1),(37,7,1,'2027-02-16 20:07:46','2027-06-30 09:00:00',1),(38,8,1,'2026-09-08 11:05:01','2027-04-08 11:05:01',1),(39,4,1,'2026-03-10 14:41:14','2027-02-10 14:41:14',1),(40,2,1,'2027-05-17 16:27:03','2027-06-30 09:00:00',1),(41,10,1,'2027-01-20 08:05:42','2027-06-30 09:00:00',1),(42,4,1,'2025-10-28 06:36:55','2026-04-28 06:36:55',1),(43,2,1,'2026-08-05 20:29:06','2027-06-05 20:29:06',1),(44,6,1,'2025-08-26 04:03:43','2026-06-26 04:03:43',1),(45,1,1,'2027-05-07 02:10:27','2027-06-30 09:00:00',1),(46,3,1,'2027-03-20 22:36:49','2027-06-30 09:00:00',1),(47,4,1,'2026-09-07 06:54:48','2027-06-30 09:00:00',1),(48,7,1,'2026-08-02 16:02:52','2027-05-02 16:02:52',1),(49,3,1,'2026-08-29 10:31:19','2027-06-30 09:00:00',1),(50,8,1,'2026-09-13 05:59:06','2027-06-30 09:00:00',1),(51,17,2,'2025-11-10 21:43:40','2026-09-10 21:43:40',1),(52,19,2,'2026-06-27 10:32:34','2027-06-27 10:32:34',1),(53,20,2,'2025-09-30 05:32:27','2026-03-28 05:32:27',1),(54,15,2,'2027-04-28 06:51:50','2027-06-30 09:00:00',1),(55,19,2,'2026-07-17 08:27:22','2027-06-30 09:00:00',1),(56,12,2,'2025-08-30 09:02:11','2026-05-28 09:02:11',1),(57,16,2,'2026-06-18 02:17:37','2026-12-18 02:17:37',1),(58,15,2,'2026-03-19 00:09:40','2026-09-19 00:09:40',1),(59,14,2,'2025-10-12 10:06:30','2026-09-12 10:06:30',1),(60,12,2,'2026-02-03 19:51:02','2026-08-03 19:51:02',1),(61,13,2,'2026-12-04 05:27:31','2027-06-30 09:00:00',1),(62,13,2,'2026-10-17 11:07:07','2027-04-17 11:07:07',1),(63,11,2,'2026-04-23 12:04:47','2026-11-23 12:04:47',1),(64,20,2,'2026-07-30 00:19:23','2027-03-28 00:19:23',1),(65,19,2,'2026-11-26 16:04:15','2027-06-30 09:00:00',1),(66,15,2,'2025-11-28 06:40:03','2026-06-28 06:40:03',1),(67,11,2,'2026-08-06 09:35:05','2027-06-30 09:00:00',1),(68,18,2,'2025-08-07 12:55:47','2026-06-07 12:55:47',1),(69,19,2,'2026-02-19 06:06:08','2026-09-19 06:06:08',1),(70,18,2,'2025-09-05 03:00:24','2026-05-05 03:00:24',1),(71,15,2,'2025-10-07 19:19:14','2026-07-07 19:19:14',1),(72,13,2,'2026-09-21 03:09:10','2027-06-30 09:00:00',1),(73,16,2,'2026-03-16 06:21:00','2027-02-16 06:21:00',1),(74,14,2,'2026-06-30 23:19:08','2027-01-28 23:19:08',1),(75,11,2,'2026-08-28 09:17:45','2027-02-28 09:17:45',1),(76,20,2,'2027-06-26 01:09:55','2027-06-30 09:00:00',1),(77,12,2,'2026-06-06 17:51:20','2026-12-06 17:51:20',1),(78,17,2,'2025-10-30 20:59:56','2026-05-28 20:59:56',1),(79,20,2,'2026-04-12 22:15:49','2027-03-12 22:15:49',1),(80,13,2,'2027-01-06 03:05:10','2027-06-30 09:00:00',1),(81,19,2,'2026-05-15 20:40:08','2027-05-15 20:40:08',1),(82,16,2,'2026-02-21 01:13:07','2027-01-21 01:13:07',1),(83,18,2,'2025-12-27 06:07:57','2026-10-27 06:07:57',1),(84,18,2,'2027-05-31 13:37:35','2027-06-30 09:00:00',1),(85,11,2,'2026-07-06 21:02:20','2027-06-06 21:02:20',1),(86,14,2,'2026-09-06 20:46:30','2027-06-30 09:00:00',1),(87,20,2,'2026-02-04 03:27:24','2026-08-04 03:27:24',1),(88,13,2,'2026-06-23 20:35:09','2026-12-23 20:35:09',1),(89,17,2,'2027-01-19 17:58:31','2027-06-30 09:00:00',1),(90,16,2,'2026-11-16 04:49:35','2027-06-30 09:00:00',1),(91,18,2,'2025-08-14 13:14:19','2026-03-14 13:14:19',1),(92,17,2,'2027-03-14 01:27:05','2027-06-30 09:00:00',1),(93,15,2,'2026-09-15 14:53:17','2027-04-15 14:53:17',1),(94,19,2,'2026-06-16 11:09:23','2027-01-16 11:09:23',1),(95,19,2,'2026-11-03 15:23:57','2027-06-30 09:00:00',1),(96,12,2,'2027-01-26 12:36:05','2027-06-30 09:00:00',1),(97,13,2,'2025-08-27 07:30:23','2026-04-27 07:30:23',1),(98,20,2,'2027-06-22 08:45:35','2027-06-30 09:00:00',1),(99,15,2,'2027-01-22 20:01:25','2027-06-30 09:00:00',1),(100,16,2,'2027-02-03 19:10:43','2027-06-30 09:00:00',1),(101,24,3,'2026-12-03 17:27:15','2027-06-30 09:00:00',1),(102,29,3,'2025-11-29 07:01:08','2026-08-28 07:01:08',1),(103,26,3,'2027-05-21 01:10:27','2027-06-30 09:00:00',1),(104,29,3,'2027-04-19 13:08:43','2027-06-30 09:00:00',1),(105,27,3,'2026-12-14 22:13:56','2027-06-30 09:00:00',1),(106,21,3,'2026-06-22 22:34:25','2027-02-22 22:34:25',1),(107,26,3,'2027-04-22 15:28:22','2027-06-30 09:00:00',1),(108,30,3,'2025-11-16 02:43:36','2026-11-16 02:43:36',1),(109,29,3,'2027-05-11 18:21:19','2027-06-30 09:00:00',1),(110,26,3,'2027-01-24 22:03:25','2027-06-30 09:00:00',1),(111,24,3,'2027-03-14 22:36:37','2027-06-30 09:00:00',1),(112,26,3,'2025-07-26 01:30:35','2026-04-26 01:30:35',1),(113,25,3,'2025-10-04 08:23:41','2026-09-04 08:23:41',1),(114,26,3,'2026-12-19 22:05:36','2027-06-30 09:00:00',1),(115,23,3,'2025-09-12 11:32:22','2026-09-12 11:32:22',1),(116,30,3,'2026-05-11 23:58:54','2027-02-11 23:58:54',1),(117,23,3,'2027-02-19 06:27:26','2027-06-30 09:00:00',1),(118,21,3,'2027-02-13 14:04:46','2027-06-30 09:00:00',1),(119,26,3,'2027-01-17 16:26:31','2027-06-30 09:00:00',1),(120,26,3,'2025-08-05 20:10:40','2026-06-05 20:10:40',1),(121,29,3,'2025-07-24 12:55:29','2026-05-24 12:55:29',1),(122,29,3,'2027-04-27 11:16:08','2027-06-30 09:00:00',1),(123,28,3,'2026-06-04 20:12:18','2027-03-04 20:12:18',1),(124,23,3,'2026-07-14 05:42:46','2027-05-14 05:42:46',1),(125,28,3,'2026-03-19 19:45:28','2027-02-19 19:45:28',1),(126,24,3,'2027-04-19 17:45:26','2027-06-30 09:00:00',1),(127,27,3,'2026-12-17 01:23:24','2027-06-30 09:00:00',1),(128,27,3,'2027-03-01 09:17:53','2027-06-30 09:00:00',1),(129,27,3,'2026-10-14 23:46:46','2027-06-30 09:00:00',1),(130,23,3,'2026-04-23 23:12:41','2026-12-23 23:12:41',1),(131,29,3,'2026-01-27 12:58:57','2027-01-27 12:58:57',1),(132,23,3,'2027-03-03 20:53:00','2027-06-30 09:00:00',1),(133,30,3,'2026-11-30 21:10:27','2027-06-30 09:00:00',1),(134,29,3,'2026-05-21 10:21:58','2027-05-21 10:21:58',1),(135,24,3,'2027-01-29 05:56:15','2027-06-30 09:00:00',1),(136,30,3,'2025-11-12 09:41:32','2026-06-12 09:41:32',1),(137,25,3,'2026-11-29 12:56:34','2027-05-28 12:56:34',1),(138,25,3,'2026-12-24 01:26:31','2027-06-30 09:00:00',1),(139,28,3,'2026-11-14 09:57:37','2027-06-14 09:57:37',1),(140,25,3,'2027-02-20 08:40:35','2027-06-30 09:00:00',1),(141,23,3,'2025-07-10 07:56:22','2026-02-10 07:56:22',1),(142,22,3,'2027-02-15 03:32:31','2027-06-30 09:00:00',1),(143,25,3,'2025-09-06 03:22:24','2026-04-06 03:22:24',1),(144,27,3,'2026-09-01 16:24:30','2027-06-01 16:24:30',1),(145,26,3,'2026-08-05 08:23:41','2027-04-05 08:23:41',1),(146,23,3,'2026-12-31 14:03:57','2027-06-30 09:00:00',1),(147,24,3,'2027-02-24 00:43:12','2027-06-30 09:00:00',1),(148,28,3,'2026-10-01 08:17:44','2027-05-01 08:17:44',1),(149,25,3,'2026-01-05 22:55:02','2027-01-05 22:55:02',1),(150,29,3,'2026-03-04 11:07:59','2027-03-04 11:07:59',1),(151,31,4,'2026-01-25 20:49:27','2026-08-25 20:49:27',1),(152,33,4,'2027-01-22 21:23:24','2027-06-30 09:00:00',1),(153,31,4,'2026-10-03 08:08:52','2027-05-03 08:08:52',1),(154,37,4,'2025-10-03 16:33:27','2026-08-03 16:33:27',1),(155,38,4,'2027-06-01 15:47:03','2027-06-30 09:00:00',1),(156,39,4,'2026-04-16 23:52:54','2026-10-16 23:52:54',1),(157,35,4,'2026-08-29 05:44:29','2027-06-30 09:00:00',1),(158,38,4,'2026-07-16 00:42:04','2027-01-16 00:42:04',1),(159,39,4,'2025-09-16 00:42:59','2026-09-16 00:42:59',1),(160,34,4,'2026-08-06 22:32:51','2027-06-30 09:00:00',1),(161,35,4,'2027-06-29 16:28:13','2027-06-30 09:00:00',1),(162,33,4,'2025-09-14 13:41:42','2026-05-14 13:41:42',1),(163,40,4,'2027-01-03 15:34:07','2027-06-30 09:00:00',1),(164,38,4,'2025-07-13 22:17:38','2026-01-13 22:17:38',1),(165,38,4,'2026-10-11 05:49:24','2027-06-30 09:00:00',1),(166,32,4,'2026-12-22 15:16:24','2027-06-30 09:00:00',1),(167,38,4,'2027-05-01 13:57:37','2027-06-30 09:00:00',1),(168,38,4,'2026-01-31 23:23:49','2026-07-28 23:23:49',1),(169,38,4,'2027-02-16 05:52:51','2027-06-30 09:00:00',1),(170,38,4,'2027-01-11 04:59:55','2027-06-30 09:00:00',1),(171,31,4,'2025-10-28 01:08:09','2026-09-28 01:08:09',1),(172,34,4,'2025-08-03 21:35:43','2026-04-03 21:35:43',1),(173,39,4,'2026-04-25 14:50:18','2026-10-25 14:50:18',1),(174,39,4,'2027-01-14 19:49:47','2027-06-30 09:00:00',1),(175,39,4,'2026-07-09 02:52:24','2027-01-09 02:52:24',1),(176,32,4,'2026-11-04 02:06:23','2027-06-30 09:00:00',1),(177,38,4,'2026-01-10 08:08:58','2026-09-10 08:08:58',1),(178,37,4,'2026-04-08 16:18:45','2026-10-08 16:18:45',1),(179,35,4,'2027-01-06 03:13:02','2027-06-30 09:00:00',1),(180,33,4,'2025-07-17 13:56:07','2026-01-17 13:56:07',1),(181,33,4,'2025-12-06 23:43:52','2026-06-06 23:43:52',1),(182,40,4,'2026-05-18 22:37:58','2026-11-18 22:37:58',1),(183,37,4,'2026-05-09 09:37:14','2027-03-09 09:37:14',1),(184,34,4,'2026-06-06 04:55:48','2027-01-06 04:55:48',1),(185,38,4,'2027-02-21 09:45:13','2027-06-30 09:00:00',1),(186,36,4,'2027-03-24 07:20:47','2027-06-30 09:00:00',1),(187,40,4,'2026-03-03 09:47:19','2027-01-03 09:47:19',1),(188,38,4,'2025-07-10 16:41:18','2026-03-10 16:41:18',1),(189,34,4,'2027-06-25 02:10:44','2027-06-30 09:00:00',1),(190,31,4,'2027-05-03 04:02:57','2027-06-30 09:00:00',1),(191,34,4,'2027-04-08 08:46:52','2027-06-30 09:00:00',1),(192,31,4,'2027-04-22 06:49:13','2027-06-30 09:00:00',1),(193,31,4,'2025-12-14 07:29:49','2026-11-14 07:29:49',1),(194,35,4,'2025-11-02 21:57:12','2026-07-02 21:57:12',1),(195,40,4,'2025-10-21 18:43:37','2026-08-21 18:43:37',1),(196,39,4,'2025-08-22 03:03:01','2026-03-22 03:03:01',1),(197,40,4,'2027-05-09 02:09:26','2027-06-30 09:00:00',1),(198,31,4,'2026-11-13 22:19:55','2027-06-30 09:00:00',1),(199,34,4,'2025-07-08 09:11:06','2026-01-08 09:11:06',1),(200,32,4,'2026-12-22 20:53:00','2027-06-30 09:00:00',1),(201,48,5,'2027-05-30 03:22:12','2027-06-30 09:00:00',1),(202,50,5,'2026-02-21 14:42:53','2027-01-21 14:42:53',1),(203,44,5,'2027-02-22 18:14:19','2027-06-30 09:00:00',1),(204,46,5,'2025-09-08 05:57:29','2026-09-08 05:57:29',1),(205,47,5,'2026-06-29 09:42:22','2027-05-28 09:42:22',1),(206,44,5,'2027-01-29 00:16:19','2027-06-30 09:00:00',1),(207,44,5,'2025-12-13 17:25:32','2026-08-13 17:25:32',1),(208,47,5,'2026-01-06 18:44:37','2027-01-06 18:44:37',1),(209,49,5,'2025-10-01 17:29:17','2026-04-01 17:29:17',1),(210,50,5,'2026-01-09 22:55:14','2026-12-09 22:55:14',1),(211,45,5,'2027-06-14 01:01:58','2027-06-30 09:00:00',1),(212,41,5,'2025-11-20 17:15:23','2026-05-20 17:15:23',1),(213,41,5,'2026-06-17 20:16:20','2027-03-17 20:16:20',1),(214,50,5,'2025-09-08 07:43:39','2026-07-08 07:43:39',1),(215,46,5,'2027-06-15 04:36:51','2027-06-30 09:00:00',1),(216,42,5,'2027-02-15 08:55:24','2027-06-30 09:00:00',1),(217,49,5,'2025-09-04 18:44:33','2026-09-04 18:44:33',1),(218,42,5,'2027-05-19 06:39:22','2027-06-30 09:00:00',1),(219,48,5,'2026-03-16 10:32:22','2027-01-16 10:32:22',1),(220,49,5,'2026-09-10 16:04:33','2027-06-10 16:04:33',1),(221,46,5,'2026-06-10 02:21:45','2027-03-10 02:21:45',1),(222,43,5,'2026-02-22 09:00:40','2026-09-22 09:00:40',1),(223,46,5,'2025-11-01 18:30:30','2026-08-01 18:30:30',1),(224,47,5,'2027-01-24 09:21:22','2027-06-30 09:00:00',1),(225,49,5,'2026-12-19 22:11:17','2027-06-30 09:00:00',1),(226,48,5,'2025-09-18 12:31:40','2026-04-18 12:31:40',1),(227,41,5,'2025-12-01 21:11:57','2026-06-01 21:11:57',1),(228,45,5,'2025-07-10 14:25:03','2026-05-10 14:25:03',1),(229,46,5,'2027-06-05 21:47:21','2027-06-30 09:00:00',1),(230,45,5,'2026-03-15 09:05:17','2026-10-15 09:05:17',1),(231,47,5,'2026-05-15 09:39:14','2026-12-15 09:39:14',1),(232,49,5,'2027-01-30 22:28:55','2027-06-30 09:00:00',1),(233,42,5,'2027-04-29 10:33:17','2027-06-30 09:00:00',1),(234,42,5,'2025-11-14 12:22:10','2026-06-14 12:22:10',1),(235,45,5,'2025-12-04 07:04:53','2026-07-04 07:04:53',1),(236,45,5,'2027-06-14 02:54:06','2027-06-30 09:00:00',1),(237,44,5,'2025-07-08 18:10:50','2026-01-08 18:10:50',1),(238,41,5,'2027-05-09 03:37:43','2027-06-30 09:00:00',1),(239,48,5,'2027-05-29 12:25:10','2027-06-30 09:00:00',1),(240,43,5,'2027-03-07 19:59:01','2027-06-30 09:00:00',1),(241,42,5,'2025-11-01 15:27:59','2026-10-01 15:27:59',1),(242,47,5,'2026-03-16 16:44:09','2027-02-16 16:44:09',1),(243,43,5,'2025-12-06 21:13:32','2026-07-06 21:13:32',1),(244,44,5,'2027-06-14 13:09:21','2027-06-30 09:00:00',1),(245,43,5,'2026-05-15 10:29:17','2026-11-15 10:29:17',1),(246,45,5,'2025-11-19 18:31:10','2026-07-19 18:31:10',1),(247,48,5,'2027-04-14 22:38:27','2027-06-30 09:00:00',1),(248,50,5,'2027-04-29 01:25:18','2027-06-30 09:00:00',1),(249,49,5,'2026-09-17 06:45:53','2027-05-17 06:45:53',1),(250,46,5,'2025-11-06 22:22:53','2026-11-06 22:22:53',1),(251,51,6,'2026-01-10 01:17:41','2026-11-10 01:17:41',1),(252,51,6,'2026-09-10 04:25:27','2027-05-10 04:25:27',1),(253,51,6,'2026-03-10 15:06:33','2026-12-10 15:06:33',1),(254,58,6,'2026-03-24 19:12:37','2026-12-24 19:12:37',1),(255,55,6,'2026-12-23 12:58:43','2027-06-30 09:00:00',1),(256,56,6,'2026-06-08 06:30:49','2027-03-08 06:30:49',1),(257,55,6,'2025-12-12 12:31:01','2026-08-12 12:31:01',1),(258,60,6,'2025-10-02 08:32:06','2026-09-02 08:32:06',1),(259,51,6,'2025-10-10 23:45:31','2026-10-10 23:45:31',1),(260,52,6,'2025-08-17 16:22:01','2026-04-17 16:22:01',1),(261,56,6,'2025-08-05 20:13:52','2026-05-05 20:13:52',1),(262,54,6,'2026-10-06 07:38:26','2027-06-30 09:00:00',1),(263,51,6,'2026-08-22 05:48:27','2027-06-30 09:00:00',1),(264,55,6,'2027-03-17 12:21:17','2027-06-30 09:00:00',1),(265,56,6,'2025-07-20 00:50:09','2026-06-20 00:50:09',1),(266,54,6,'2026-05-25 21:45:14','2027-03-25 21:45:14',1),(267,57,6,'2027-01-08 23:17:39','2027-06-30 09:00:00',1),(268,59,6,'2025-10-13 05:18:12','2026-06-13 05:18:12',1),(269,51,6,'2026-04-24 19:46:10','2027-04-24 19:46:10',1),(270,54,6,'2026-11-21 09:09:24','2027-06-30 09:00:00',1),(271,60,6,'2027-06-25 01:22:16','2027-06-30 09:00:00',1),(272,54,6,'2027-03-04 03:40:00','2027-06-30 09:00:00',1),(273,57,6,'2025-10-06 02:13:12','2026-05-06 02:13:12',1),(274,60,6,'2026-05-08 16:07:09','2027-01-08 16:07:09',1),(275,52,6,'2025-08-20 19:41:28','2026-03-20 19:41:28',1),(276,55,6,'2025-11-30 11:23:25','2026-11-28 11:23:25',1),(277,55,6,'2027-06-24 01:45:17','2027-06-30 09:00:00',1),(278,57,6,'2026-06-18 16:20:33','2027-01-18 16:20:33',1),(279,58,6,'2027-05-12 22:31:27','2027-06-30 09:00:00',1),(280,52,6,'2025-08-16 04:30:44','2026-03-16 04:30:44',1),(281,56,6,'2025-11-27 13:40:30','2026-05-27 13:40:30',1),(282,52,6,'2026-11-19 19:56:01','2027-06-30 09:00:00',1),(283,56,6,'2026-08-21 14:32:20','2027-03-21 14:32:20',1),(284,59,6,'2025-07-07 17:29:43','2026-04-07 17:29:43',1),(285,55,6,'2027-02-14 07:35:40','2027-06-30 09:00:00',1),(286,51,6,'2027-05-07 15:36:42','2027-06-30 09:00:00',1),(287,51,6,'2026-03-13 05:57:19','2027-03-13 05:57:19',1),(288,52,6,'2025-09-24 16:51:45','2026-07-24 16:51:45',1),(289,51,6,'2025-07-21 06:29:57','2026-01-21 06:29:57',1),(290,56,6,'2025-11-17 04:12:50','2026-07-17 04:12:50',1),(291,59,6,'2026-01-24 09:26:59','2026-12-24 09:26:59',1),(292,59,6,'2025-11-28 13:15:44','2026-10-28 13:15:44',1),(293,54,6,'2025-08-03 16:54:31','2026-08-03 16:54:31',1),(294,57,6,'2026-02-22 23:20:28','2026-08-22 23:20:28',1),(295,58,6,'2027-03-11 20:07:01','2027-06-30 09:00:00',1),(296,55,6,'2026-01-23 14:02:35','2026-12-23 14:02:35',1),(297,52,6,'2026-03-31 03:34:26','2026-11-28 03:34:26',1),(298,60,6,'2026-10-16 17:56:04','2027-05-16 17:56:04',1),(299,58,6,'2025-07-22 05:14:02','2026-07-22 05:14:02',1),(300,57,6,'2025-11-01 09:22:59','2026-05-01 09:22:59',1),(301,63,7,'2027-04-07 03:43:53','2027-06-30 09:00:00',1),(302,62,7,'2025-08-17 06:24:51','2026-08-17 06:24:51',1),(303,67,7,'2027-04-11 01:58:31','2027-06-30 09:00:00',1),(304,70,7,'2026-10-10 09:12:52','2027-06-30 09:00:00',1),(305,70,7,'2025-07-03 05:06:09','2026-04-03 05:06:09',1),(306,70,7,'2027-01-09 09:58:17','2027-06-30 09:00:00',1),(307,69,7,'2026-12-05 19:04:11','2027-06-30 09:00:00',1),(308,62,7,'2027-01-16 23:31:33','2027-06-30 09:00:00',1),(309,67,7,'2025-10-10 13:55:24','2026-08-10 13:55:24',1),(310,68,7,'2027-02-16 18:37:34','2027-06-30 09:00:00',1),(311,64,7,'2026-01-03 05:27:31','2026-12-03 05:27:31',1),(312,64,7,'2026-05-27 19:24:30','2026-12-27 19:24:30',1),(313,69,7,'2026-08-25 21:26:16','2027-06-25 21:26:16',1),(314,67,7,'2026-10-10 10:41:00','2027-06-30 09:00:00',1),(315,67,7,'2026-01-24 01:16:20','2026-09-24 01:16:20',1),(316,65,7,'2026-01-22 02:23:27','2027-01-22 02:23:27',1),(317,68,7,'2027-03-02 18:26:34','2027-06-30 09:00:00',1),(318,66,7,'2026-12-10 04:22:41','2027-06-30 09:00:00',1),(319,66,7,'2025-10-13 01:52:50','2026-05-13 01:52:50',1),(320,63,7,'2026-11-25 20:39:48','2027-06-30 09:00:00',1),(321,66,7,'2026-05-23 08:04:21','2027-01-23 08:04:21',1),(322,65,7,'2026-03-24 09:35:41','2026-10-24 09:35:41',1),(323,68,7,'2026-12-19 17:05:47','2027-06-30 09:00:00',1),(324,61,7,'2025-07-13 11:18:24','2026-05-13 11:18:24',1),(325,63,7,'2025-07-07 16:31:30','2026-06-07 16:31:30',1),(326,64,7,'2026-12-20 05:58:32','2027-06-30 09:00:00',1),(327,68,7,'2027-03-15 04:39:09','2027-06-30 09:00:00',1),(328,61,7,'2027-04-16 19:47:20','2027-06-30 09:00:00',1),(329,65,7,'2027-05-06 14:37:21','2027-06-30 09:00:00',1),(330,61,7,'2025-07-16 19:09:48','2026-03-16 19:09:48',1),(331,61,7,'2026-11-12 05:36:31','2027-06-30 09:00:00',1),(332,66,7,'2026-02-10 00:08:07','2026-10-10 00:08:07',1),(333,61,7,'2025-12-26 10:02:55','2026-10-26 10:02:55',1),(334,65,7,'2026-10-06 19:16:53','2027-06-30 09:00:00',1),(335,69,7,'2026-03-20 02:39:03','2026-12-20 02:39:03',1),(336,70,7,'2027-03-27 23:51:10','2027-06-30 09:00:00',1),(337,68,7,'2026-02-15 15:10:07','2026-12-15 15:10:07',1),(338,68,7,'2026-04-29 19:50:43','2027-01-28 19:50:43',1),(339,61,7,'2026-10-07 19:39:41','2027-06-30 09:00:00',1),(340,69,7,'2025-07-14 23:38:50','2026-05-14 23:38:50',1),(341,70,7,'2027-01-06 19:13:09','2027-06-30 09:00:00',1),(342,66,7,'2025-10-17 22:49:19','2026-06-17 22:49:19',1),(343,65,7,'2026-02-05 13:33:15','2027-01-05 13:33:15',1),(344,65,7,'2026-12-29 10:50:31','2027-06-30 09:00:00',1),(345,69,7,'2025-11-10 05:49:01','2026-08-10 05:49:01',1),(346,68,7,'2026-10-20 14:51:07','2027-06-30 09:00:00',1),(347,65,7,'2026-06-24 12:52:07','2026-12-24 12:52:07',1),(348,69,7,'2026-05-24 18:16:02','2026-12-24 18:16:02',1),(349,64,7,'2026-01-13 22:16:59','2026-07-13 22:16:59',1),(350,64,7,'2025-12-19 05:56:54','2026-12-19 05:56:54',1),(351,76,8,'2026-09-11 20:49:02','2027-06-30 09:00:00',1),(352,76,8,'2026-07-02 01:30:56','2027-04-02 01:30:56',1),(353,80,8,'2026-10-21 02:45:55','2027-06-30 09:00:00',1),(354,80,8,'2026-11-05 13:31:56','2027-05-05 13:31:56',1),(355,71,8,'2027-02-07 04:07:57','2027-06-30 09:00:00',1),(356,71,8,'2026-10-22 23:44:30','2027-06-30 09:00:00',1),(357,76,8,'2025-08-03 12:32:11','2026-08-03 12:32:11',1),(358,72,8,'2025-09-10 22:41:25','2026-03-10 22:41:25',1),(359,76,8,'2026-06-11 04:10:50','2027-06-11 04:10:50',1),(360,80,8,'2027-06-24 07:04:11','2027-06-30 09:00:00',1),(361,80,8,'2027-03-01 22:56:23','2027-06-30 09:00:00',1),(362,74,8,'2025-11-20 17:17:44','2026-09-20 17:17:44',1),(363,77,8,'2026-06-14 14:50:52','2027-05-14 14:50:52',1),(364,71,8,'2027-01-03 15:09:05','2027-06-30 09:00:00',1),(365,74,8,'2026-05-04 19:22:00','2026-11-04 19:22:00',1),(366,74,8,'2026-04-07 21:29:49','2027-04-07 21:29:49',1),(367,74,8,'2026-09-25 13:28:27','2027-03-25 13:28:27',1),(368,75,8,'2027-05-26 15:45:55','2027-06-30 09:00:00',1),(369,72,8,'2025-09-23 00:10:31','2026-04-23 00:10:31',1),(370,78,8,'2026-06-27 15:37:24','2027-03-27 15:37:24',1),(371,73,8,'2026-05-07 00:42:47','2026-12-07 00:42:47',1),(372,73,8,'2027-06-01 19:05:19','2027-06-30 09:00:00',1),(373,78,8,'2027-01-09 17:41:02','2027-06-30 09:00:00',1),(374,75,8,'2025-12-26 19:59:26','2026-06-26 19:59:26',1),(375,77,8,'2026-12-02 02:28:41','2027-06-02 02:28:41',1),(376,80,8,'2026-07-14 15:55:38','2027-06-30 09:00:00',1),(377,75,8,'2026-09-29 17:29:26','2027-06-28 17:29:26',1),(378,74,8,'2026-03-14 14:29:08','2027-01-14 14:29:08',1),(379,74,8,'2025-07-10 13:07:13','2026-06-10 13:07:13',1),(380,75,8,'2026-12-11 23:33:51','2027-06-11 23:33:51',1),(381,72,8,'2026-08-30 01:40:03','2027-06-30 09:00:00',1),(382,79,8,'2027-06-03 12:47:35','2027-06-30 09:00:00',1),(383,73,8,'2027-01-02 01:28:15','2027-06-30 09:00:00',1),(384,75,8,'2026-04-11 01:10:47','2027-04-11 01:10:47',1),(385,77,8,'2026-03-27 00:05:06','2027-01-27 00:05:06',1),(386,79,8,'2026-08-25 21:29:21','2027-06-30 09:00:00',1),(387,71,8,'2027-05-17 01:26:01','2027-06-30 09:00:00',1),(388,79,8,'2026-04-29 21:17:21','2026-10-28 21:17:21',1),(389,80,8,'2026-01-28 08:48:11','2026-11-28 08:48:11',1),(390,74,8,'2027-03-29 16:05:45','2027-06-30 09:00:00',1),(391,72,8,'2026-03-02 08:24:17','2026-09-02 08:24:17',1),(392,75,8,'2025-08-25 02:20:36','2026-06-25 02:20:36',1),(393,76,8,'2025-11-30 06:41:06','2026-06-28 06:41:06',1),(394,74,8,'2027-01-29 11:08:10','2027-06-30 09:00:00',1),(395,76,8,'2027-06-12 23:59:16','2027-06-30 09:00:00',1),(396,79,8,'2025-07-12 13:40:38','2026-04-12 13:40:38',1),(397,80,8,'2026-01-21 13:48:16','2026-08-21 13:48:16',1),(398,72,8,'2025-12-01 21:17:17','2026-09-01 21:17:17',1),(399,75,8,'2026-12-06 08:35:02','2027-06-30 09:00:00',1),(400,76,8,'2026-01-31 18:39:36','2026-08-28 18:39:36',1),(401,84,9,'2027-02-10 10:59:39','2027-06-30 09:00:00',1),(402,89,9,'2025-12-17 21:25:37','2026-10-17 21:25:37',1),(403,90,9,'2027-03-28 14:54:13','2027-06-30 09:00:00',1),(404,90,9,'2025-09-29 12:29:50','2026-07-28 12:29:50',1),(405,88,9,'2026-10-27 18:36:03','2027-05-27 18:36:03',1),(406,85,9,'2026-06-22 23:40:04','2027-04-22 23:40:04',1),(407,90,9,'2026-12-09 11:17:41','2027-06-30 09:00:00',1),(408,84,9,'2025-09-21 10:57:09','2026-05-21 10:57:09',1),(409,84,9,'2025-07-14 23:54:45','2026-01-14 23:54:45',1),(410,83,9,'2026-08-07 14:12:42','2027-04-07 14:12:42',1),(411,87,9,'2027-06-03 21:08:56','2027-06-30 09:00:00',1),(412,81,9,'2025-12-09 09:37:12','2026-06-09 09:37:12',1),(413,84,9,'2026-05-12 06:34:55','2027-04-12 06:34:55',1),(414,82,9,'2025-12-29 18:39:11','2026-10-28 18:39:11',1),(415,85,9,'2026-11-26 08:53:43','2027-06-30 09:00:00',1),(416,86,9,'2026-11-22 21:34:23','2027-05-22 21:34:23',1),(417,81,9,'2025-10-19 14:10:57','2026-08-19 14:10:57',1),(418,82,9,'2027-01-23 11:07:48','2027-06-30 09:00:00',1),(419,83,9,'2027-05-27 08:13:28','2027-06-30 09:00:00',1),(420,87,9,'2026-01-02 12:21:57','2026-07-02 12:21:57',1),(421,84,9,'2025-08-04 03:35:41','2026-06-04 03:35:41',1),(422,89,9,'2027-06-09 04:37:09','2027-06-30 09:00:00',1),(423,88,9,'2025-11-26 01:36:29','2026-07-26 01:36:29',1),(424,82,9,'2025-09-06 22:51:50','2026-04-06 22:51:50',1),(425,85,9,'2025-08-28 07:46:12','2026-02-28 07:46:12',1),(426,88,9,'2025-09-07 19:37:00','2026-08-07 19:37:00',1),(427,88,9,'2026-04-01 01:24:15','2026-11-01 01:24:15',1),(428,85,9,'2026-12-03 12:32:45','2027-06-30 09:00:00',1),(429,83,9,'2026-09-25 08:08:17','2027-06-25 08:08:17',1),(430,89,9,'2026-08-08 05:28:33','2027-04-08 05:28:33',1),(431,88,9,'2026-03-11 09:48:53','2027-03-11 09:48:53',1),(432,90,9,'2026-11-12 11:53:29','2027-06-12 11:53:29',1),(433,90,9,'2027-05-20 19:49:59','2027-06-30 09:00:00',1),(434,86,9,'2026-09-12 08:44:05','2027-06-12 08:44:05',1),(435,87,9,'2026-12-02 20:45:31','2027-06-02 20:45:31',1),(436,88,9,'2026-05-15 15:05:53','2026-11-15 15:05:53',1),(437,90,9,'2026-11-18 18:58:08','2027-06-30 09:00:00',1),(438,83,9,'2027-04-18 02:31:54','2027-06-30 09:00:00',1),(439,82,9,'2027-05-15 02:35:11','2027-06-30 09:00:00',1),(440,84,9,'2025-10-03 14:31:39','2026-05-03 14:31:39',1),(441,81,9,'2026-02-20 08:27:37','2026-11-20 08:27:37',1),(442,88,9,'2026-05-02 04:08:23','2027-02-02 04:08:23',1),(443,83,9,'2026-06-06 06:00:25','2027-05-06 06:00:25',1),(444,87,9,'2026-02-22 06:55:00','2027-01-22 06:55:00',1),(445,86,9,'2026-04-10 18:04:52','2027-02-10 18:04:52',1),(446,83,9,'2025-07-15 08:31:49','2026-06-15 08:31:49',1),(447,81,9,'2026-02-13 17:51:06','2026-08-13 17:51:06',1),(448,83,9,'2026-11-22 18:18:45','2027-06-30 09:00:00',1),(449,86,9,'2026-08-13 03:26:36','2027-04-13 03:26:36',1),(450,86,9,'2026-06-11 18:34:45','2027-05-11 18:34:45',1),(451,92,10,'2026-02-28 14:00:26','2026-11-28 14:00:26',1),(452,100,10,'2025-07-18 14:51:06','2026-04-18 14:51:06',1),(453,99,10,'2026-10-29 16:42:16','2027-06-30 09:00:00',1),(454,94,10,'2026-07-18 21:47:07','2027-06-30 09:00:00',1),(455,95,10,'2027-03-20 23:07:04','2027-06-30 09:00:00',1),(456,93,10,'2026-10-12 23:06:37','2027-06-30 09:00:00',1),(457,94,10,'2026-08-18 09:35:01','2027-04-18 09:35:01',1),(458,93,10,'2026-11-05 18:28:44','2027-05-05 18:28:44',1),(459,92,10,'2027-02-08 22:01:46','2027-06-30 09:00:00',1),(460,91,10,'2027-02-19 12:05:06','2027-06-30 09:00:00',1),(461,93,10,'2025-09-11 03:59:08','2026-04-11 03:59:08',1),(462,97,10,'2027-03-16 10:26:13','2027-06-30 09:00:00',1),(463,93,10,'2027-05-18 04:54:35','2027-06-30 09:00:00',1),(464,100,10,'2026-01-14 03:54:51','2026-12-14 03:54:51',1),(465,95,10,'2026-12-27 16:01:33','2027-06-30 09:00:00',1),(466,96,10,'2025-11-10 08:06:28','2026-09-10 08:06:28',1),(467,95,10,'2025-08-22 17:40:54','2026-05-22 17:40:54',1),(468,100,10,'2025-09-23 09:39:39','2026-09-23 09:39:39',1),(469,94,10,'2027-04-21 23:36:05','2027-06-30 09:00:00',1),(470,98,10,'2026-08-18 08:43:29','2027-02-18 08:43:29',1),(471,97,10,'2027-06-18 15:13:20','2027-06-30 09:00:00',1),(472,94,10,'2027-06-24 02:16:51','2027-06-30 09:00:00',1),(473,94,10,'2027-05-23 03:01:57','2027-06-30 09:00:00',1),(474,100,10,'2026-12-04 16:38:24','2027-06-30 09:00:00',1),(475,91,10,'2026-08-10 13:41:19','2027-04-10 13:41:19',1),(476,99,10,'2027-03-18 06:36:47','2027-06-30 09:00:00',1),(477,100,10,'2027-06-01 12:36:18','2027-06-30 09:00:00',1),(478,92,10,'2026-07-14 12:13:46','2027-03-14 12:13:46',1),(479,96,10,'2025-08-13 05:30:43','2026-08-13 05:30:43',1),(480,92,10,'2026-04-07 02:43:11','2027-03-07 02:43:11',1),(481,93,10,'2026-01-24 06:36:11','2026-09-24 06:36:11',1),(482,97,10,'2026-03-11 00:01:15','2026-09-11 00:01:15',1),(483,98,10,'2026-10-10 00:57:09','2027-05-10 00:57:09',1),(484,94,10,'2027-02-09 02:43:09','2027-06-30 09:00:00',1),(485,97,10,'2026-01-12 15:34:07','2026-10-12 15:34:07',1),(486,91,10,'2026-04-05 20:54:38','2026-10-05 20:54:38',1),(487,98,10,'2025-09-23 05:33:07','2026-08-23 05:33:07',1),(488,97,10,'2025-09-05 21:44:31','2026-06-05 21:44:31',1),(489,100,10,'2026-01-26 12:45:01','2026-08-26 12:45:01',1),(490,99,10,'2025-09-11 14:16:10','2026-07-11 14:16:10',1),(491,94,10,'2026-01-26 22:43:52','2026-10-26 22:43:52',1),(492,96,10,'2027-03-08 21:06:00','2027-06-30 09:00:00',1),(493,94,10,'2027-05-20 05:30:20','2027-06-30 09:00:00',1),(494,98,10,'2026-12-01 18:46:02','2027-06-30 09:00:00',1),(495,94,10,'2026-07-27 10:07:13','2027-04-27 10:07:13',1),(496,96,10,'2025-10-02 13:57:03','2026-10-02 13:57:03',1),(497,94,10,'2026-09-13 08:02:46','2027-06-30 09:00:00',1),(498,94,10,'2026-02-11 23:46:34','2026-12-11 23:46:34',1),(499,99,10,'2026-05-31 23:48:37','2026-11-28 23:48:37',1),(500,92,10,'2026-12-12 01:50:21','2027-06-30 09:00:00',1);
/*!40000 ALTER TABLE `staff_assigned_hotel` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff_role_type`
--

DROP TABLE IF EXISTS `staff_role_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff_role_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `staff_role_name` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff_role_type`
--

LOCK TABLES `staff_role_type` WRITE;
/*!40000 ALTER TABLE `staff_role_type` DISABLE KEYS */;
INSERT INTO `staff_role_type` VALUES (1,'General Manager'),(2,'Assistant Manager'),(3,'Front Desk Receptionist'),(4,'Concierge'),(5,'Bellhop'),(6,'Housekeeping Supervisor'),(7,'Room Attendant'),(8,'Maintenance Technician'),(9,'Executive Chef'),(10,'Sous Chef'),(11,'Line Cook'),(12,'Pastry Chef'),(13,'Waiter/Waitress'),(14,'Banquet Server'),(15,'Bartender'),(16,'Security Officer'),(17,'Valet Parking Attendant'),(18,'Laundry Attendant'),(19,'Spa Therapist'),(20,'Event Coordinator');
/*!40000 ALTER TABLE `staff_role_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `work_status_type`
--

DROP TABLE IF EXISTS `work_status_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `work_status_type` (
  `id` int NOT NULL,
  `status_name` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `work_status_type`
--

LOCK TABLES `work_status_type` WRITE;
/*!40000 ALTER TABLE `work_status_type` DISABLE KEYS */;
INSERT INTO `work_status_type` VALUES (1,'Task Assigned'),(2,'In Progress'),(3,'On Hold'),(4,'Completed'),(5,'Cancelled'),(6,'Pending Review'),(7,'Reopened'),(8,'Escalated'),(9,'Deferred'),(10,'Closed');
/*!40000 ALTER TABLE `work_status_type` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-06-28 17:02:12
