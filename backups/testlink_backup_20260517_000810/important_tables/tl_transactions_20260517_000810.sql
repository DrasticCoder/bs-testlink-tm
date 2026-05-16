-- MySQL dump 10.13  Distrib 9.6.0, for macos26.2 (arm64)
--
-- Host: 127.0.0.1    Database: testlink
-- ------------------------------------------------------
-- Server version	5.5.5-10.3.39-MariaDB-1:10.3.39+maria~ubu2004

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
-- Table structure for table `tl_transactions`
--

DROP TABLE IF EXISTS `tl_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_transactions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `entry_point` varchar(45) NOT NULL DEFAULT '',
  `start_time` int(10) unsigned NOT NULL DEFAULT 0,
  `end_time` int(10) unsigned NOT NULL DEFAULT 0,
  `user_id` int(10) unsigned NOT NULL DEFAULT 0,
  `session_id` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_transactions`
--

LOCK TABLES `tl_transactions` WRITE;
/*!40000 ALTER TABLE `tl_transactions` DISABLE KEYS */;
INSERT INTO `tl_transactions` VALUES (1,'/testlink/login.php',1778930734,1778930734,1,'tgpomqol2unkd06rlv1vv19fu1'),(2,'/testlink/lib/general/mainPage.php',1778930734,1778930734,1,'tgpomqol2unkd06rlv1vv19fu1'),(3,'/testlink/lib/project/projectEdit.php',1778930828,1778930828,1,'tgpomqol2unkd06rlv1vv19fu1'),(4,'/testlink/lib/project/projectEdit.php',1778930832,1778930832,1,'tgpomqol2unkd06rlv1vv19fu1'),(5,'/testlink/lib/plan/planEdit.php',1778930892,1778930892,1,'tgpomqol2unkd06rlv1vv19fu1'),(6,'/testlink/lib/plan/buildEdit.php',1778930942,1778930942,1,'tgpomqol2unkd06rlv1vv19fu1'),(7,'/testlink/lib/plan/planMilestonesEdit.php',1778930996,1778930996,1,'tgpomqol2unkd06rlv1vv19fu1'),(8,'/testlink/lib/plan/planMilestonesEdit.php',1778931019,1778931019,1,'tgpomqol2unkd06rlv1vv19fu1'),(9,'/testlink/lib/cfields/cfieldsEdit.php',1778931082,1778931082,1,'tgpomqol2unkd06rlv1vv19fu1'),(10,'/testlink/lib/cfields/cfieldsEdit.php',1778931097,1778931097,1,'tgpomqol2unkd06rlv1vv19fu1'),(11,'/testlink/lib/cfields/cfieldsEdit.php',1778931127,1778931127,1,'tgpomqol2unkd06rlv1vv19fu1'),(12,'/testlink/lib/cfields/cfieldsEdit.php',1778931165,1778931165,1,'tgpomqol2unkd06rlv1vv19fu1'),(13,'/testlink/lib/cfields/cfieldsEdit.php',1778931185,1778931185,1,'tgpomqol2unkd06rlv1vv19fu1'),(14,'/lib/cfields/cfieldsTprojectAssign.php',1778931868,1778931868,1,'tgpomqol2unkd06rlv1vv19fu1'),(15,'/testlink/lib/requirements/reqSpecEdit.php',1778931919,1778931919,1,'tgpomqol2unkd06rlv1vv19fu1'),(16,'/testlink/lib/requirements/reqSpecEdit.php',1778931943,1778931943,1,'tgpomqol2unkd06rlv1vv19fu1'),(17,'/testlink/lib/usermanagement/usersEdit.php',1778932048,1778932048,1,'tgpomqol2unkd06rlv1vv19fu1'),(18,'/testlink/lib/keywords/keywordsEdit.php',1778932122,1778932122,1,'tgpomqol2unkd06rlv1vv19fu1'),(19,'/testlink/lib/keywords/keywordsEdit.php',1778932139,1778932139,1,'tgpomqol2unkd06rlv1vv19fu1'),(20,'/testlink/lib/requirements/reqSpecEdit.php',1778932219,1778932219,1,'tgpomqol2unkd06rlv1vv19fu1'),(21,'/testlink/lib/requirements/reqSpecEdit.php',1778932234,1778932234,1,'tgpomqol2unkd06rlv1vv19fu1'),(22,'/testlink/lib/testcases/containerEdit.php',1778933748,1778933748,1,'tgpomqol2unkd06rlv1vv19fu1');
/*!40000 ALTER TABLE `tl_transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'testlink'
--

--
-- Dumping routines for database 'testlink'
--
--
-- WARNING: can't read the INFORMATION_SCHEMA.libraries table. It's most probably an old server 5.5.5-10.3.39-MariaDB-1:10.3.39+maria~ubu2004.
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-17  0:08:12
