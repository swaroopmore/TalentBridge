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
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('ADMIN','STUDENT') NOT NULL,
  `is_logged_in` tinyint(1) DEFAULT '0',
  `last_login` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Admin','admin@gmail.com','1234','ADMIN',0,NULL,'2026-04-20 04:49:00'),(2,'Swaroop','student@gmail.com','1234','STUDENT',0,NULL,'2026-04-20 04:49:00'),(3,'Bhumika','bhu@gmail.com','1234','STUDENT',0,NULL,'2026-04-20 06:13:29'),(4,'Yashodeep Thakre','yasho@gmail.com','yasho','STUDENT',0,NULL,'2026-04-20 13:20:36'),(5,'Ankush Deshmukh','ankush@gmail.com','ankush','STUDENT',0,NULL,'2026-04-20 14:13:11'),(6,'Manish Zond ','manish@gmail.com','manish','STUDENT',0,NULL,'2026-04-20 14:48:47'),(7,'Anushka Mahajan','anushka@gmail.com','anushka','STUDENT',0,NULL,'2026-04-21 04:01:56'),(8,'Naman Shetty','naman@gmail.com','naman','STUDENT',0,NULL,'2026-04-21 16:08:24'),(9,'Ravi Girwalkar','ravi@gmail.com','ravi','STUDENT',0,NULL,'2026-04-21 16:24:26'),(10,'Abhishek Sharma','abhi@gmail.com','abhi','STUDENT',0,NULL,'2026-04-21 16:58:33'),(11,'Rohit Sharma','rohit@gmail.com','rohit','STUDENT',0,NULL,'2026-04-21 18:09:44'),(12,'Varad Zond','varad@gmail.com','varad','STUDENT',0,NULL,'2026-04-21 19:09:15'),(14,'Virat Kohli','virat@gmail.com','virat','STUDENT',0,NULL,'2026-04-21 20:01:33'),(16,'Toshan Madhwani','toshan@gmail.com','tohan','STUDENT',0,NULL,'2026-04-22 05:36:56'),(17,'Yash Sanap','yash@gmail.com','yash','STUDENT',0,NULL,'2026-04-24 01:52:46'),(18,'Shubham','shubham@gmail.com','shub','STUDENT',0,NULL,'2026-04-24 05:07:46'),(19,'pritam','pritam@gmail.com','pritam@123','STUDENT',0,NULL,'2026-04-24 05:48:09');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-24 13:51:38
