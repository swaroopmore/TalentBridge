-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: internship_db
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `options`
--

DROP TABLE IF EXISTS `options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `options` (
  `option_id` int NOT NULL AUTO_INCREMENT,
  `question_id` int NOT NULL,
  `option_text` varchar(255) NOT NULL,
  `is_correct` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`option_id`),
  KEY `question_id` (`question_id`),
  CONSTRAINT `options_ibfk_1` FOREIGN KEY (`question_id`) REFERENCES `questions` (`question_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=111 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `options`
--

LOCK TABLES `options` WRITE;
/*!40000 ALTER TABLE `options` DISABLE KEYS */;
INSERT INTO `options` VALUES (1,1,'Programming Language',1),(2,1,'Database',0),(3,2,'HyperText Markup Language',1),(4,2,'HighText Machine Language',0),(5,3,'Database',1),(6,3,'Styling',0),(7,4,'Styling',1),(8,4,'Backend',0),(9,5,'Programming Language',1),(10,5,'DBMS',0),(11,6,'Platform Independent',0),(12,6,'Object-Oriented',0),(13,6,'Pointer Arithmetic',1),(14,6,'Secure',0),(15,7,'Java8',0),(16,7,'8Java',1),(17,7,'53Java',0),(18,7,'Error',0),(19,8,'UNIQUE',0),(20,8,'DISTINCT',1),(21,8,'REMOVE',0),(22,8,'FILTER',0),(23,9,'POST',0),(24,9,'GET',1),(25,9,'PATCH',0),(26,9,'CONNECT',0),(27,10,'Stack',0),(28,10,'Queue',1),(29,10,'Tree',0),(30,10,'Graph',0),(31,11,'Cookie',0),(32,11,'Session',0),(33,11,'URL Rewriting',0),(34,11,'All',1),(35,12,'1NF',0),(36,12,'2NF',0),(37,12,'3NF',1),(38,12,'BCNF',0),(39,13,'Atomicity Consistency Isolation Durability',1),(40,13,'Wrong1',0),(41,13,'Wrong2',0),(42,13,'Wrong3',0),(43,14,'font-weight',0),(44,14,'font-size',1),(45,14,'text-style',0),(46,14,'size',0),(47,15,'var',0),(48,15,'let',1),(49,15,'static',0),(50,15,'const',0),(51,16,'Microsoft',0),(52,16,'Sun Microsystems',1),(53,16,'Google',0),(54,16,'IBM',0),(55,17,'<a>',1),(56,17,'<img>',0),(57,17,'<link>',0),(58,17,'<href>',0),(59,18,'MongoDB',1),(60,18,'MySQL',0),(61,18,'Oracle',0),(62,18,'PostgreSQL',0),(63,19,'for',0),(64,19,'while',0),(65,19,'do while',1),(66,19,'none',0),(67,20,'extends',1),(68,20,'implements',0),(69,20,'inherit',0),(70,20,'super',0),(71,21,'Unique identifier',1),(72,21,'Duplicate field',0),(73,21,'Foreign key',0),(74,21,'None',0),(75,22,'Encapsulation',0),(76,22,'Inheritance',0),(77,22,'Polymorphism',0),(78,22,'Compilation',1),(79,23,'=',0),(80,23,'==',1),(81,23,'+=',0),(82,23,'!=',0),(83,24,'HTTP',1),(84,24,'FTP',0),(85,24,'SMTP',0),(86,24,'TCP',0),(87,25,'Java',0),(88,25,'Python',0),(89,25,'JavaScript',1),(90,25,'C++',0),(91,26,'28',0),(92,26,'30',1),(93,26,'32',0),(94,26,'36',0),(95,27,'Bubble',0),(96,27,'Selection',0),(97,27,'Quick',1),(98,27,'Insertion',0),(99,28,'FIFO',0),(100,28,'LIFO',1),(101,28,'Both',0),(102,28,'None',0),(103,29,'HTML',1),(104,29,'Java',0),(105,29,'SQL',0),(106,29,'Python',0),(107,30,'Java',1),(108,30,'HTML',0),(109,30,'CSS',0),(110,30,'XML',0);
/*!40000 ALTER TABLE `options` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-24 13:51:39
