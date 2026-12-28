/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.20-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: jetsetfly
-- ------------------------------------------------------
-- Server version	10.11.20-MariaDB-ubu2204

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Dumping data for table `airline`
--

LOCK TABLES `airline` WRITE;
/*!40000 ALTER TABLE `airline` DISABLE KEYS */;
INSERT INTO `airline` VALUES
(1,'Demo Air','2026-12-28 12:32:16',1),
(2,'Sample Jet','2026-12-28 12:32:16',1);
/*!40000 ALTER TABLE `airline` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `flight`
--

LOCK TABLES `flight` WRITE;
/*!40000 ALTER TABLE `flight` DISABLE KEYS */;
INSERT INTO `flight` VALUES
(8,101,120,1),
(9,202,150,2);
/*!40000 ALTER TABLE `flight` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `flight_schedule`
--

LOCK TABLES `flight_schedule` WRITE;
/*!40000 ALTER TABLE `flight_schedule` DISABLE KEYS */;
INSERT INTO `flight_schedule` VALUES
(17,'BOM','MAA','2027-01-15 09:00:00','2027-01-15 10:45:00',101),
(18,'MAA','BOM','2027-01-16 18:00:00','2027-01-16 19:45:00',202),
(19,'BOM','DEL','2027-01-20 07:00:00','2027-01-20 09:10:00',101),
(20,'BOM','BGL','2027-01-22 14:00:00','2027-01-22 15:45:00',202);
/*!40000 ALTER TABLE `flight_schedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `class`
--

LOCK TABLES `class` WRITE;
/*!40000 ALTER TABLE `class` DISABLE KEYS */;
INSERT INTO `class` VALUES
(22,'Economy Class',90,101),
(23,'Business Class',20,101),
(24,'First Class',10,101),
(25,'Economy Class',110,202),
(26,'Business Class',30,202),
(27,'First Class',10,202);
/*!40000 ALTER TABLE `class` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `flight_availabality`
--

LOCK TABLES `flight_availabality` WRITE;
/*!40000 ALTER TABLE `flight_availabality` DISABLE KEYS */;
INSERT INTO `flight_availabality` VALUES
(17,89,20,10,17),
(18,110,30,10,18),
(20,90,20,10,19),
(21,90,20,10,20);
/*!40000 ALTER TABLE `flight_availabality` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `seat_cost`
--

LOCK TABLES `seat_cost` WRITE;
/*!40000 ALTER TABLE `seat_cost` DISABLE KEYS */;
INSERT INTO `seat_cost` VALUES
(42,4000,'2027-01-15',22,17,'Economy Class'),
(43,9000,'2027-01-15',23,17,'Business Class'),
(44,15000,'2027-01-15',24,17,'First Class'),
(45,4000,'2027-01-16',25,18,'Economy Class'),
(46,9000,'2027-01-16',26,18,'Business Class'),
(47,15000,'2027-01-16',27,18,'First Class'),
(49,4500,'2027-01-20',22,19,'Economy Class'),
(50,9500,'2027-01-20',23,19,'Business Class'),
(51,15500,'2027-01-20',24,19,'First Class'),
(52,4500,'2027-01-22',25,20,'Economy Class'),
(53,9500,'2027-01-22',26,20,'Business Class'),
(54,15500,'2027-01-22',27,20,'First Class');
/*!40000 ALTER TABLE `seat_cost` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-28 21:44:43
