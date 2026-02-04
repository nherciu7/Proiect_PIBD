-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: pibd_herciu_172
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `mailinglists`
--

DROP TABLE IF EXISTS `mailinglists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mailinglists` (
  `list_id` int NOT NULL AUTO_INCREMENT,
  `list_name` varchar(100) NOT NULL,
  `description` text,
  PRIMARY KEY (`list_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mailinglists`
--

LOCK TABLES `mailinglists` WRITE;
/*!40000 ALTER TABLE `mailinglists` DISABLE KEYS */;
INSERT INTO `mailinglists` VALUES (1,'Newsletter IT','Noutăți din lumea tech'),(2,'Anunțuri Administrative','Doar chestii oficiale'),(3,'Promoții','Reduceri și oferte'),(4,'test final','testam aplicatia ');
/*!40000 ALTER TABLE `mailinglists` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `member_list_subscriptions`
--

DROP TABLE IF EXISTS `member_list_subscriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `member_list_subscriptions` (
  `subscription_id` int NOT NULL AUTO_INCREMENT,
  `member_id` int DEFAULT NULL,
  `list_id` int DEFAULT NULL,
  PRIMARY KEY (`subscription_id`),
  KEY `member_id` (`member_id`),
  KEY `list_id` (`list_id`),
  CONSTRAINT `member_list_subscriptions_ibfk_1` FOREIGN KEY (`member_id`) REFERENCES `members` (`member_id`) ON DELETE CASCADE,
  CONSTRAINT `member_list_subscriptions_ibfk_2` FOREIGN KEY (`list_id`) REFERENCES `mailinglists` (`list_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `member_list_subscriptions`
--

LOCK TABLES `member_list_subscriptions` WRITE;
/*!40000 ALTER TABLE `member_list_subscriptions` DISABLE KEYS */;
INSERT INTO `member_list_subscriptions` VALUES (1,1,1),(2,1,3),(3,2,2);
/*!40000 ALTER TABLE `member_list_subscriptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `members`
--

DROP TABLE IF EXISTS `members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `members` (
  `member_id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `join_date` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`member_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `members`
--

LOCK TABLES `members` WRITE;
/*!40000 ALTER TABLE `members` DISABLE KEYS */;
INSERT INTO `members` VALUES (1,'Nichita Herciu','nichita@pibd.ro','2026-01-12 15:36:53'),(2,'Student Test','student@test.ro','2026-01-12 15:36:53'),(3,'Profesor Test','prof@test.ro','2026-01-12 15:36:53'),(4,'Alexandru','alex@pibd.ro','2026-01-12 15:48:21');
/*!40000 ALTER TABLE `members` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-12 16:37:11
