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
-- Table structure for table `questions`
--

DROP TABLE IF EXISTS `questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `questions` (
  `question_id` int NOT NULL AUTO_INCREMENT,
  `exam_id` int NOT NULL,
  `question_text` text NOT NULL,
  `type` enum('MCQ','SUBJECTIVE') NOT NULL,
  `marks` int NOT NULL,
  PRIMARY KEY (`question_id`),
  KEY `exam_id` (`exam_id`),
  CONSTRAINT `questions_ibfk_1` FOREIGN KEY (`exam_id`) REFERENCES `exams` (`exam_id`) ON DELETE CASCADE,
  CONSTRAINT `questions_chk_1` CHECK ((`marks` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `questions`
--

LOCK TABLES `questions` WRITE;
/*!40000 ALTER TABLE `questions` DISABLE KEYS */;
INSERT INTO `questions` VALUES (1,1,'Java is?','MCQ',1),(2,1,'HTML stands for?','MCQ',1),(3,1,'SQL is used for?','MCQ',1),(4,1,'CSS is used for?','MCQ',1),(5,1,'JavaScript is?','MCQ',1),(6,1,'Which of the following is NOT a feature of Java?','MCQ',1),(7,1,'What is output of 5+3+\"Java\"?','MCQ',1),(8,1,'Which SQL clause removes duplicates?','MCQ',1),(9,1,'Which HTTP method is idempotent?','MCQ',1),(10,1,'Which data structure uses FIFO?','MCQ',1),(11,1,'Which is used for session tracking?','MCQ',1),(12,1,'Which normal form removes transitive dependency?','MCQ',1),(13,1,'ACID stands for?','MCQ',1),(14,1,'Which CSS property controls text size?','MCQ',1),(15,1,'Which JS keyword is block scoped?','MCQ',1),(16,1,'Which company developed Java?','MCQ',1),(17,1,'Which tag is used for hyperlink in HTML?','MCQ',1),(18,1,'Which database is NoSQL?','MCQ',1),(19,1,'Which loop executes at least once?','MCQ',1),(20,1,'Which keyword is used for inheritance in Java?','MCQ',1),(21,1,'What is primary key?','MCQ',1),(22,1,'Which is not OOP concept?','MCQ',1),(23,1,'Which operator is used for comparison?','MCQ',1),(24,1,'Which protocol is used for web?','MCQ',1),(25,1,'Which language runs in browser?','MCQ',1),(26,1,'2,6,12,20,?','MCQ',1),(27,1,'Which sorting is fastest avg?','MCQ',1),(28,1,'Stack follows?','MCQ',1),(29,1,'Which is frontend language?','MCQ',1),(30,1,'Which is backend language?','MCQ',1);
/*!40000 ALTER TABLE `questions` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-24 13:51:40
