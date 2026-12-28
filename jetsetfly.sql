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
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admin_r`
--

DROP TABLE IF EXISTS `admin_r`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_r` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `airline`
--

DROP TABLE IF EXISTS `airline`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `airline` (
  `ano` int(255) NOT NULL AUTO_INCREMENT,
  `aname` varchar(128) NOT NULL,
  `added_date` varchar(128) NOT NULL DEFAULT current_timestamp(),
  `no_of_flights` int(255) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ano`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `booking`
--

DROP TABLE IF EXISTS `booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking` (
  `booking_id` int(11) NOT NULL AUTO_INCREMENT,
  `id` int(11) NOT NULL,
  PRIMARY KEY (`booking_id`),
  KEY `id` (`id`),
  CONSTRAINT `booking_ibfk_1` FOREIGN KEY (`id`) REFERENCES `register` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `class`
--

DROP TABLE IF EXISTS `class`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `class` (
  `class_id` int(255) NOT NULL AUTO_INCREMENT,
  `cname` varchar(20) NOT NULL,
  `noofseats` int(255) NOT NULL DEFAULT 0,
  `fno` int(255) NOT NULL,
  PRIMARY KEY (`class_id`),
  KEY `fno` (`fno`),
  CONSTRAINT `class_ibfk_1` FOREIGN KEY (`fno`) REFERENCES `flight` (`fno`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `feedback`
--

DROP TABLE IF EXISTS `feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback` (
  `seq_no` int(255) NOT NULL AUTO_INCREMENT,
  `firstimpression` varchar(255) NOT NULL,
  `come` varchar(255) NOT NULL,
  `missing` varchar(255) NOT NULL,
  `rating` int(10) NOT NULL,
  `id` int(255) NOT NULL,
  PRIMARY KEY (`seq_no`),
  KEY `id` (`id`),
  CONSTRAINT `feedback_ibfk_1` FOREIGN KEY (`id`) REFERENCES `register` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `flight`
--

DROP TABLE IF EXISTS `flight`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `flight` (
  `seq_no` int(255) NOT NULL AUTO_INCREMENT,
  `fno` int(255) NOT NULL,
  `tnoseats` int(255) NOT NULL,
  `ano` int(11) NOT NULL,
  PRIMARY KEY (`seq_no`),
  UNIQUE KEY `fno` (`fno`),
  KEY `ano` (`ano`),
  CONSTRAINT `flight_ibfk_1` FOREIGN KEY (`ano`) REFERENCES `airline` (`ano`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `flight_availabality`
--

DROP TABLE IF EXISTS `flight_availabality`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `flight_availabality` (
  `s` int(11) NOT NULL AUTO_INCREMENT,
  `seatsofeco` int(11) NOT NULL DEFAULT 0,
  `seatsofbsn` int(11) NOT NULL DEFAULT 0,
  `seatsoffrt` int(11) NOT NULL DEFAULT 0,
  `seq_no` int(11) NOT NULL,
  PRIMARY KEY (`s`),
  KEY `seq_no` (`seq_no`),
  CONSTRAINT `flight_availabality_ibfk_1` FOREIGN KEY (`seq_no`) REFERENCES `flight_schedule` (`seq_no`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `flight_schedule`
--

DROP TABLE IF EXISTS `flight_schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `flight_schedule` (
  `seq_no` int(255) NOT NULL AUTO_INCREMENT,
  `source` varchar(255) NOT NULL,
  `destination` varchar(255) NOT NULL,
  `adatetime` datetime NOT NULL,
  `ddatetime` datetime NOT NULL,
  `fno` int(11) NOT NULL,
  PRIMARY KEY (`seq_no`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `otp_table`
--

DROP TABLE IF EXISTS `otp_table`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `otp_table` (
  `otp_id` int(50) NOT NULL AUTO_INCREMENT,
  `email` varchar(255) NOT NULL,
  `otp` varchar(255) NOT NULL,
  PRIMARY KEY (`otp_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `passenger`
--

DROP TABLE IF EXISTS `passenger`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `passenger` (
  `pid` int(255) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `mobile` varchar(255) NOT NULL,
  `dob` date NOT NULL,
  `gender` varchar(255) NOT NULL,
  `id` int(11) NOT NULL,
  `seq_no` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  PRIMARY KEY (`pid`),
  KEY `id` (`id`),
  KEY `seq_no` (`seq_no`),
  KEY `booking_id` (`booking_id`),
  CONSTRAINT `passenger_ibfk_1` FOREIGN KEY (`seq_no`) REFERENCES `flight_schedule` (`seq_no`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `passenger_ibfk_2` FOREIGN KEY (`id`) REFERENCES `register` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `payid` int(255) NOT NULL AUTO_INCREMENT,
  `nop` int(255) NOT NULL,
  `cop` int(255) NOT NULL,
  `fno` int(255) NOT NULL,
  `seq_no` int(255) NOT NULL,
  `id` int(255) NOT NULL,
  `booking_id` int(11) NOT NULL,
  PRIMARY KEY (`payid`),
  KEY `seq_no` (`seq_no`),
  KEY `id` (`id`),
  KEY `booking_id` (`booking_id`),
  CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`seq_no`) REFERENCES `flight_schedule` (`seq_no`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `payment_ibfk_2` FOREIGN KEY (`id`) REFERENCES `register` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `register`
--

DROP TABLE IF EXISTS `register`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `register` (
  `id` int(255) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL DEFAULT 'Mr.',
  `firstname` varchar(255) NOT NULL DEFAULT 'Ganesh',
  `lastname` varchar(255) NOT NULL DEFAULT 'Mali',
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `mobile` bigint(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `seat_cost`
--

DROP TABLE IF EXISTS `seat_cost`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `seat_cost` (
  `pid` int(11) NOT NULL AUTO_INCREMENT,
  `price` int(11) NOT NULL,
  `date` date NOT NULL,
  `class_id` int(11) NOT NULL,
  `seq_no` int(11) NOT NULL,
  `classname` varchar(50) NOT NULL,
  PRIMARY KEY (`pid`),
  KEY `seq_no` (`seq_no`),
  CONSTRAINT `seat_cost_ibfk_1` FOREIGN KEY (`seq_no`) REFERENCES `flight_schedule` (`seq_no`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ticket`
--

DROP TABLE IF EXISTS `ticket`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket` (
  `tno` int(255) NOT NULL AUTO_INCREMENT,
  `aname` varchar(50) NOT NULL,
  `fno` int(255) NOT NULL,
  `src` varchar(255) NOT NULL,
  `dest` varchar(255) NOT NULL,
  `ddt` datetime NOT NULL,
  `adt` datetime NOT NULL,
  `prn` varchar(255) NOT NULL,
  `cname` varchar(255) NOT NULL,
  `bookdatetime` datetime NOT NULL DEFAULT current_timestamp(),
  `pid` int(255) NOT NULL,
  `id` int(255) NOT NULL,
  `seq_no` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  PRIMARY KEY (`tno`),
  KEY `pid` (`pid`),
  KEY `id` (`id`),
  KEY `seq_no` (`seq_no`),
  KEY `booking_id` (`booking_id`),
  CONSTRAINT `ticket_ibfk_1` FOREIGN KEY (`pid`) REFERENCES `passenger` (`pid`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `ticket_ibfk_2` FOREIGN KEY (`id`) REFERENCES `register` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `ticket_ibfk_3` FOREIGN KEY (`seq_no`) REFERENCES `flight_schedule` (`seq_no`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-28 12:19:47
