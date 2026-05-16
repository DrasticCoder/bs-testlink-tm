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
-- Table structure for table `tl_events`
--

DROP TABLE IF EXISTS `tl_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_events` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `transaction_id` int(10) unsigned NOT NULL DEFAULT 0,
  `log_level` smallint(5) unsigned NOT NULL DEFAULT 0,
  `source` varchar(45) DEFAULT NULL,
  `description` text NOT NULL,
  `fired_at` int(10) unsigned NOT NULL DEFAULT 0,
  `activity` varchar(45) DEFAULT NULL,
  `object_id` int(10) unsigned DEFAULT NULL,
  `object_type` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tl_transaction_id` (`transaction_id`),
  KEY `tl_fired_at` (`fired_at`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_events`
--

LOCK TABLES `tl_events` WRITE;
/*!40000 ALTER TABLE `tl_events` DISABLE KEYS */;
INSERT INTO `tl_events` VALUES (1,1,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:21:\"audit_login_succeeded\";s:6:\"params\";a:2:{i:0;s:5:\"admin\";i:1;s:12:\"192.168.65.1\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778930734,'LOGIN',1,'users'),(2,2,2,'GUI','No project found: Assume a new installation and redirect to create it',1778930734,NULL,0,NULL),(3,3,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:25:\"audit_testproject_created\";s:6:\"params\";a:1:{i:0;s:17:\"DrasticCoder_Proj\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778930828,'CREATE',1,'testprojects'),(4,4,2,'GUI','E_NOTICE\nUndefined index: help - in /var/www/html/testlink/gui/templates_c/c126309d81c6087932793b988c561185a5b2a23e.file.projectEdit.tpl.php - Line 133',1778930832,'PHP',0,NULL),(5,5,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:22:\"audit_testplan_created\";s:6:\"params\";a:2:{i:0;s:17:\"DrasticCoder_Proj\";i:1;s:16:\"Drastic_TestPlan\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778930892,'CREATED',2,'testplans'),(6,6,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:19:\"audit_build_created\";s:6:\"params\";a:3:{i:0;s:17:\"DrasticCoder_Proj\";i:1;s:16:\"Drastic_TestPlan\";i:2;s:13:\"Drastic_BUILD\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778930942,'CREATE',1,'builds'),(7,7,2,'GUI','E_NOTICE\nUndefined property: stdClass::$milestone - in /var/www/html/testlink/gui/templates_c/0c8797c7d8d4c0c258e0e2c7257defa1f5047505.file.planMilestonesEdit.tpl.php - Line 157',1778930996,'PHP',0,NULL),(8,7,2,'GUI','E_NOTICE\nUndefined property: stdClass::$milestone - in /var/www/html/testlink/gui/templates_c/0c8797c7d8d4c0c258e0e2c7257defa1f5047505.file.planMilestonesEdit.tpl.php - Line 173',1778930996,'PHP',0,NULL),(9,7,2,'GUI','E_NOTICE\nUndefined property: stdClass::$milestone - in /var/www/html/testlink/gui/templates_c/0c8797c7d8d4c0c258e0e2c7257defa1f5047505.file.planMilestonesEdit.tpl.php - Line 183',1778930996,'PHP',0,NULL),(10,7,2,'GUI','E_NOTICE\nUndefined property: stdClass::$milestone - in /var/www/html/testlink/gui/templates_c/0c8797c7d8d4c0c258e0e2c7257defa1f5047505.file.planMilestonesEdit.tpl.php - Line 196',1778930996,'PHP',0,NULL),(11,7,2,'GUI','E_NOTICE\nUndefined property: stdClass::$milestone - in /var/www/html/testlink/gui/templates_c/0c8797c7d8d4c0c258e0e2c7257defa1f5047505.file.planMilestonesEdit.tpl.php - Line 220',1778930996,'PHP',0,NULL),(12,7,2,'GUI','E_NOTICE\nUndefined property: stdClass::$milestone - in /var/www/html/testlink/gui/templates_c/0c8797c7d8d4c0c258e0e2c7257defa1f5047505.file.planMilestonesEdit.tpl.php - Line 246',1778930996,'PHP',0,NULL),(13,7,2,'GUI','E_NOTICE\nUndefined property: stdClass::$milestone - in /var/www/html/testlink/gui/templates_c/0c8797c7d8d4c0c258e0e2c7257defa1f5047505.file.planMilestonesEdit.tpl.php - Line 260',1778930996,'PHP',0,NULL),(14,7,2,'GUI','E_NOTICE\nUndefined property: stdClass::$milestone - in /var/www/html/testlink/gui/templates_c/0c8797c7d8d4c0c258e0e2c7257defa1f5047505.file.planMilestonesEdit.tpl.php - Line 274',1778930996,'PHP',0,NULL),(15,8,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:23:\"audit_milestone_created\";s:6:\"params\";a:2:{i:0;s:16:\"Drastic_TestPlan\";i:1;s:17:\"Drastic_Milestone\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778931019,'CREATE',1,'milestones'),(16,9,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:20:\"audit_cfield_created\";s:6:\"params\";a:1:{i:0;s:13:\"CustomField_1\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778931082,'CREATE',1,'custom_fields'),(17,9,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:21:\"audit_cfield_assigned\";s:6:\"params\";a:2:{i:0;s:13:\"CustomField_1\";i:1;s:17:\"DrasticCoder_Proj\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778931082,'ASSIGN',1,'testprojects'),(18,10,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:20:\"audit_cfield_created\";s:6:\"params\";a:1:{i:0;s:13:\"CustomField_2\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778931097,'CREATE',2,'custom_fields'),(19,10,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:21:\"audit_cfield_assigned\";s:6:\"params\";a:2:{i:0;s:13:\"CustomField_2\";i:1;s:17:\"DrasticCoder_Proj\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778931097,'ASSIGN',1,'testprojects'),(20,11,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:20:\"audit_cfield_created\";s:6:\"params\";a:1:{i:0;s:21:\"CustomField_3_numeric\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778931127,'CREATE',3,'custom_fields'),(21,11,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:21:\"audit_cfield_assigned\";s:6:\"params\";a:2:{i:0;s:21:\"CustomField_3_numeric\";i:1;s:17:\"DrasticCoder_Proj\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778931127,'ASSIGN',1,'testprojects'),(22,12,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:20:\"audit_cfield_created\";s:6:\"params\";a:1:{i:0;s:13:\"CustomField_4\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778931165,'CREATE',4,'custom_fields'),(23,12,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:21:\"audit_cfield_assigned\";s:6:\"params\";a:2:{i:0;s:13:\"CustomField_4\";i:1;s:17:\"DrasticCoder_Proj\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778931165,'ASSIGN',1,'testprojects'),(24,13,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:20:\"audit_cfield_created\";s:6:\"params\";a:1:{i:0;s:13:\"CustomField_5\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778931185,'CREATE',5,'custom_fields'),(25,14,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:21:\"audit_cfield_assigned\";s:6:\"params\";a:2:{i:0;s:13:\"CustomField_5\";i:1;s:17:\"DrasticCoder_Proj\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778931868,'ASSIGN',1,'testprojects'),(26,15,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:22:\"audit_req_spec_created\";s:6:\"params\";a:2:{i:0;s:17:\"DrasticCoder_Proj\";i:1;s:10:\"Sample Req\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778931919,'CREATE',3,'req_specs'),(27,16,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:24:\"audit_attachment_created\";s:6:\"params\";a:2:{i:0;s:10:\"sample img\";i:1;s:14:\"sample-img.png\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778931943,'CREATE',3,'attachments'),(28,17,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:18:\"audit_user_created\";s:6:\"params\";a:1:{i:0;s:4:\"user\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778932048,'CREATE',2,'users'),(29,18,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:21:\"audit_keyword_created\";s:6:\"params\";a:1:{i:0;s:15:\"Drastic_Keyword\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778932122,'CREATE',1,'keywords'),(30,19,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:21:\"audit_keyword_created\";s:6:\"params\";a:1:{i:0;s:4:\"KW_1\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778932139,'CREATE',2,'keywords'),(31,20,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:22:\"audit_req_spec_created\";s:6:\"params\";a:2:{i:0;s:17:\"DrasticCoder_Proj\";i:1;s:20:\"System Req specs doc\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778932219,'CREATE',5,'req_specs'),(32,21,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:24:\"audit_attachment_created\";s:6:\"params\";a:2:{i:0;s:15:\"sample txt file\";i:1;s:10:\"simple.txt\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778932234,'CREATE',5,'attachments'),(33,22,16,'GUI','O:18:\"tlMetaStringHelper\":4:{s:5:\"label\";s:24:\"audit_attachment_created\";s:6:\"params\";a:2:{i:0;s:10:\"sample jpg\";i:1;s:10:\"sample.jpg\";}s:13:\"bDontLocalize\";b:0;s:14:\"bDontFireEvent\";b:0;}',1778933748,'CREATE',1,'attachments');
/*!40000 ALTER TABLE `tl_events` ENABLE KEYS */;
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

-- Dump completed on 2026-05-17  0:08:11
