DROP SCHEMA IF EXISTS `biodatarace`;
CREATE DATABASE IF NOT EXISTS `biodatarace`;
USE `biodatarace`;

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
-- Temporary view structure for view `active_injuries_view`
--

DROP TABLE IF EXISTS `active_injuries_view`;
/*!50001 DROP VIEW IF EXISTS `active_injuries_view`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `active_injuries_view` AS SELECT 
 1 AS `Athlete_Name`,
 1 AS `Injury`,
 1 AS `date_occurred`,
 1 AS `status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `athlete_summary_view`
--

DROP TABLE IF EXISTS `athlete_summary_view`;
/*!50001 DROP VIEW IF EXISTS `athlete_summary_view`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `athlete_summary_view` AS SELECT 
 1 AS `name`,
 1 AS `sport`,
 1 AS `Total_Sessions`,
 1 AS `Best_VO2_Max`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `athletes`
--

DROP TABLE IF EXISTS `athletes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `athletes` (
  `athlete_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(40) NOT NULL,
  `birth_date` date NOT NULL,
  `gender` enum('Male','Female') NOT NULL,
  `sport` enum('Football','Basketball','Track','Taekwondo','Swimming') NOT NULL,
  `email` varchar(50) NOT NULL,
  `team_id` int DEFAULT NULL,
  PRIMARY KEY (`athlete_id`),
  UNIQUE KEY `email` (`email`),
  KEY `team_id` (`team_id`),
  CONSTRAINT `athletes_ibfk_1` FOREIGN KEY (`team_id`) REFERENCES `teams` (`team_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `athletes`
--

LOCK TABLES `athletes` WRITE;
/*!40000 ALTER TABLE `athletes` DISABLE KEYS */;
INSERT INTO `athletes` VALUES (1,'Kostas Mitroglou','1985-12-12','Male','Football','kmit@auth.gr',1),(2,'Usain Bolt','1990-12-13','Male','Track','ubolt@auth.gr',2),(3,'Fourtounas Giorgos','2002-06-30','Male','Taekwondo','gfou@auth.gr',3);
/*!40000 ALTER TABLE `athletes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `avghr_view`
--

DROP TABLE IF EXISTS `avghr_view`;
/*!50001 DROP VIEW IF EXISTS `avghr_view`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `avghr_view` AS SELECT 
 1 AS `Athlete_Name`,
 1 AS `Average_Heart_Rate`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `biological_tests`
--

DROP TABLE IF EXISTS `biological_tests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biological_tests` (
  `athlete_id` int NOT NULL,
  `doctor_id` int NOT NULL,
  `date` datetime NOT NULL,
  `test_type` varchar(30) DEFAULT NULL,
  `lactic_acid` float DEFAULT NULL,
  `hematocrit` float DEFAULT NULL,
  `glucose` float DEFAULT NULL,
  PRIMARY KEY (`athlete_id`,`doctor_id`,`date`),
  KEY `doctor_id` (`doctor_id`),
  CONSTRAINT `biological_tests_ibfk_1` FOREIGN KEY (`athlete_id`) REFERENCES `athletes` (`athlete_id`) ON DELETE CASCADE,
  CONSTRAINT `biological_tests_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `biological_tests`
--

LOCK TABLES `biological_tests` WRITE;
/*!40000 ALTER TABLE `biological_tests` DISABLE KEYS */;
INSERT INTO `biological_tests` VALUES (1,1,'2025-02-21 09:00:00','Blood',8,45,100),(2,2,'2024-05-06 10:00:00','Routine',12,42,120),(3,3,'2025-08-09 11:00:00','Physical',13,37,80);
/*!40000 ALTER TABLE `biological_tests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `coach_manages_team`
--

DROP TABLE IF EXISTS `coach_manages_team`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `coach_manages_team` (
  `coach_id` int NOT NULL,
  `team_id` int NOT NULL,
  PRIMARY KEY (`coach_id`,`team_id`),
  KEY `team_id` (`team_id`),
  CONSTRAINT `coach_manages_team_ibfk_1` FOREIGN KEY (`coach_id`) REFERENCES `coaches` (`coach_id`) ON DELETE CASCADE,
  CONSTRAINT `coach_manages_team_ibfk_2` FOREIGN KEY (`team_id`) REFERENCES `teams` (`team_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coach_manages_team`
--

LOCK TABLES `coach_manages_team` WRITE;
/*!40000 ALTER TABLE `coach_manages_team` DISABLE KEYS */;
INSERT INTO `coach_manages_team` VALUES (1,1),(2,2),(3,3);
/*!40000 ALTER TABLE `coach_manages_team` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `coaches`
--

DROP TABLE IF EXISTS `coaches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `coaches` (
  `coach_id` int NOT NULL AUTO_INCREMENT,
  `coach_name` varchar(40) NOT NULL,
  `email` varchar(50) NOT NULL,
  PRIMARY KEY (`coach_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coaches`
--

LOCK TABLES `coaches` WRITE;
/*!40000 ALTER TABLE `coaches` DISABLE KEYS */;
INSERT INTO `coaches` VALUES (1,'Mourinho','mour@gmail.com'),(2,'Nentidis','nent@gmail.com'),(3,'Loutseskou','louts@gmail.com');
/*!40000 ALTER TABLE `coaches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `devices`
--

DROP TABLE IF EXISTS `devices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `devices` (
  `device_id` int NOT NULL AUTO_INCREMENT,
  `type` varchar(30) NOT NULL,
  `model` varchar(30) NOT NULL,
  `status` enum('Assigned','Free','Broken') DEFAULT 'Free',
  `assigned_athlete_id` int DEFAULT NULL,
  PRIMARY KEY (`device_id`),
  KEY `assigned_athlete_id` (`assigned_athlete_id`),
  CONSTRAINT `devices_ibfk_1` FOREIGN KEY (`assigned_athlete_id`) REFERENCES `athletes` (`athlete_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `devices`
--

LOCK TABLES `devices` WRITE;
/*!40000 ALTER TABLE `devices` DISABLE KEYS */;
INSERT INTO `devices` VALUES (1,'Heart_rate_monitor','Stryker7','Assigned',1),(2,'Smartwatch','Garmin2','Free',NULL),(3,'Speed_meter','Speed3','Assigned',3);
/*!40000 ALTER TABLE `devices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctors`
--

DROP TABLE IF EXISTS `doctors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctors` (
  `doctor_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(40) NOT NULL,
  `email` varchar(50) NOT NULL,
  `speciality` varchar(30) NOT NULL,
  PRIMARY KEY (`doctor_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctors`
--

LOCK TABLES `doctors` WRITE;
/*!40000 ALTER TABLE `doctors` DISABLE KEYS */;
INSERT INTO `doctors` VALUES (1,'Kostas Marinos','rak@gmail.com','Pathologist'),(2,'Petrou Lampros','roul@gmail.com','Pediatrician'),(3,'Thomas Nikou','ref@gmail.com','Surgeon');
/*!40000 ALTER TABLE `doctors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `injuries`
--

DROP TABLE IF EXISTS `injuries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `injuries` (
  `athlete_id` int NOT NULL,
  `date_occurred` date NOT NULL,
  `description` varchar(120) DEFAULT NULL,
  `status` enum('Injured','Recovered') NOT NULL,
  `recovery_plan` text,
  PRIMARY KEY (`athlete_id`,`date_occurred`),
  CONSTRAINT `injuries_ibfk_1` FOREIGN KEY (`athlete_id`) REFERENCES `athletes` (`athlete_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `injuries`
--

LOCK TABLES `injuries` WRITE;
/*!40000 ALTER TABLE `injuries` DISABLE KEYS */;
INSERT INTO `injuries` VALUES (1,'2024-12-18','Recovery','Injured','Rest 12 days'),(2,'2025-01-27','Ice treatment','Injured','Ice for 31 days'),(3,'2025-04-30','Massage','Recovered','Massage 15 days');
/*!40000 ALTER TABLE `injuries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `performance_indicators`
--

DROP TABLE IF EXISTS `performance_indicators`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `performance_indicators` (
  `athlete_id` int NOT NULL,
  `date` date NOT NULL,
  `vo2_max` float DEFAULT NULL,
  `fat_percentage` float DEFAULT NULL,
  `reaction_time` float DEFAULT NULL,
  PRIMARY KEY (`athlete_id`,`date`),
  CONSTRAINT `performance_indicators_ibfk_1` FOREIGN KEY (`athlete_id`) REFERENCES `athletes` (`athlete_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `performance_indicators`
--

LOCK TABLES `performance_indicators` WRITE;
/*!40000 ALTER TABLE `performance_indicators` DISABLE KEYS */;
INSERT INTO `performance_indicators` VALUES (1,'2025-04-19',55.3,11,0.567),(2,'2023-10-13',59.1,12,0.742),(3,'2025-11-16',49.9,15,0.49);
/*!40000 ALTER TABLE `performance_indicators` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `athlete_id` int NOT NULL,
  `date` datetime NOT NULL,
  `duration` int DEFAULT NULL COMMENT 'Duration in minutes',
  `intensity` enum('Low','Medium','High') DEFAULT NULL,
  `type` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`athlete_id`,`date`),
  CONSTRAINT `sessions_ibfk_1` FOREIGN KEY (`athlete_id`) REFERENCES `athletes` (`athlete_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES (1,'2024-03-12 10:00:00',60,'Low','Goalie Training'),(2,'2025-09-30 18:00:00',30,'High','Running'),(3,'2024-01-04 15:00:00',45,'High','Punches');
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teams`
--

DROP TABLE IF EXISTS `teams`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teams` (
  `team_id` int NOT NULL AUTO_INCREMENT,
  `team_name` varchar(40) NOT NULL,
  `sport` enum('Football','Basketball','Track','Taekwondo','Swimming') NOT NULL,
  PRIMARY KEY (`team_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teams`
--

LOCK TABLES `teams` WRITE;
/*!40000 ALTER TABLE `teams` DISABLE KEYS */;
INSERT INTO `teams` VALUES (1,'PAOK','Football'),(2,'Panathinaikos','Track'),(3,'Aris','Taekwondo');
/*!40000 ALTER TABLE `teams` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wearable_data`
--

DROP TABLE IF EXISTS `wearable_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wearable_data` (
  `athlete_id` int NOT NULL,
  `session_date` datetime NOT NULL,
  `timestamp` datetime NOT NULL,
  `device_id` int NOT NULL,
  `heart_rate` float DEFAULT NULL,
  `steps` int DEFAULT NULL,
  `calories` float DEFAULT NULL,
  `avg_speed` float DEFAULT NULL,
  `oxygen_consumption` float DEFAULT NULL,
  PRIMARY KEY (`athlete_id`,`session_date`,`timestamp`),
  KEY `device_id` (`device_id`),
  CONSTRAINT `wearable_data_ibfk_1` FOREIGN KEY (`athlete_id`, `session_date`) REFERENCES `sessions` (`athlete_id`, `date`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `wearable_data_ibfk_2` FOREIGN KEY (`device_id`) REFERENCES `devices` (`device_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wearable_data`
--

LOCK TABLES `wearable_data` WRITE;
/*!40000 ALTER TABLE `wearable_data` DISABLE KEYS */;
INSERT INTO `wearable_data` VALUES (1,'2024-03-12 10:00:00','2024-03-12 10:05:24',1,140,2300,300,12,35.5),(2,'2025-09-30 18:00:00','2025-09-30 18:30:25',2,167,5500,500,9,43.3);
/*!40000 ALTER TABLE `wearable_data` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `active_injuries_view`
--

/*!50001 DROP VIEW IF EXISTS `active_injuries_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `active_injuries_view` AS select `a`.`name` AS `Athlete_Name`,`i`.`description` AS `Injury`,`i`.`date_occurred` AS `date_occurred`,`i`.`status` AS `status` from (`injuries` `i` join `athletes` `a` on((`i`.`athlete_id` = `a`.`athlete_id`))) where (`i`.`status` <> 'Recovered') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `athlete_summary_view`
--

/*!50001 DROP VIEW IF EXISTS `athlete_summary_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `athlete_summary_view` AS select `a`.`name` AS `name`,`a`.`sport` AS `sport`,count(`s`.`date`) AS `Total_Sessions`,max(`pi`.`vo2_max`) AS `Best_VO2_Max` from ((`athletes` `a` left join `sessions` `s` on((`a`.`athlete_id` = `s`.`athlete_id`))) left join `performance_indicators` `pi` on((`a`.`athlete_id` = `pi`.`athlete_id`))) group by `a`.`athlete_id`,`a`.`name`,`a`.`sport` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `avghr_view`
--

/*!50001 DROP VIEW IF EXISTS `avghr_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `avghr_view` AS select `a`.`name` AS `Athlete_Name`,avg(`wd`.`heart_rate`) AS `Average_Heart_Rate` from (`wearable_data` `wd` join `athletes` `a` on((`wd`.`athlete_id` = `a`.`athlete_id`))) group by `a`.`athlete_id`,`a`.`name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-18 12:14:15
