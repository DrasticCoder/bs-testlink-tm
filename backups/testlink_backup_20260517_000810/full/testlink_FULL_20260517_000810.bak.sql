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
-- Table structure for table `tl_assignment_status`
--

DROP TABLE IF EXISTS `tl_assignment_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_assignment_status` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `description` varchar(100) NOT NULL DEFAULT 'unknown',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_assignment_status`
--

LOCK TABLES `tl_assignment_status` WRITE;
/*!40000 ALTER TABLE `tl_assignment_status` DISABLE KEYS */;
INSERT INTO `tl_assignment_status` VALUES (1,'open'),(2,'closed'),(3,'completed'),(4,'todo_urgent'),(5,'todo');
/*!40000 ALTER TABLE `tl_assignment_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_assignment_types`
--

DROP TABLE IF EXISTS `tl_assignment_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_assignment_types` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `fk_table` varchar(30) DEFAULT '',
  `description` varchar(100) NOT NULL DEFAULT 'unknown',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_assignment_types`
--

LOCK TABLES `tl_assignment_types` WRITE;
/*!40000 ALTER TABLE `tl_assignment_types` DISABLE KEYS */;
INSERT INTO `tl_assignment_types` VALUES (1,'testplan_tcversions','testcase_execution'),(2,'tcversions','testcase_review');
/*!40000 ALTER TABLE `tl_assignment_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_attachments`
--

DROP TABLE IF EXISTS `tl_attachments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_attachments` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `fk_id` int(10) unsigned NOT NULL DEFAULT 0,
  `fk_table` varchar(250) DEFAULT '',
  `title` varchar(250) DEFAULT '',
  `description` varchar(250) DEFAULT '',
  `file_name` varchar(250) NOT NULL DEFAULT '',
  `file_path` varchar(250) DEFAULT '',
  `file_size` int(11) NOT NULL DEFAULT 0,
  `file_type` varchar(250) NOT NULL DEFAULT '',
  `date_added` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `content` longblob DEFAULT NULL,
  `compression_type` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `tl_attachments_idx1` (`fk_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_attachments`
--

LOCK TABLES `tl_attachments` WRITE;
/*!40000 ALTER TABLE `tl_attachments` DISABLE KEYS */;
INSERT INTO `tl_attachments` VALUES (1,3,'req_specs','sample img','','sample-img.png','req_specs/3/02e480ac95194fe77c73736a2e8781f5.png',91739,'image/png','2026-05-16 11:45:43',NULL,1),(2,5,'req_specs','sample txt file','','simple.txt','req_specs/5/8b046cd6d6e2bc00c4fcc6f9bbbb026c.txt',225,'text/plain','2026-05-16 11:50:34',NULL,1),(3,1,'nodes_hierarchy','sample jpg','','sample.jpg','nodes_hierarchy/1/7288c81b2b1e97ccca82dd7fc5fc18b9.jpg',102117,'image/jpeg','2026-05-16 12:15:48',NULL,1);
/*!40000 ALTER TABLE `tl_attachments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_builds`
--

DROP TABLE IF EXISTS `tl_builds`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_builds` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `testplan_id` int(10) unsigned NOT NULL DEFAULT 0,
  `name` varchar(100) NOT NULL DEFAULT 'undefined',
  `notes` text DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `is_open` tinyint(1) NOT NULL DEFAULT 1,
  `author_id` int(10) unsigned DEFAULT NULL,
  `creation_ts` timestamp NOT NULL DEFAULT current_timestamp(),
  `release_date` date DEFAULT NULL,
  `closed_on_date` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tl_name` (`testplan_id`,`name`),
  KEY `tl_testplan_id` (`testplan_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Available builds';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_builds`
--

LOCK TABLES `tl_builds` WRITE;
/*!40000 ALTER TABLE `tl_builds` DISABLE KEYS */;
INSERT INTO `tl_builds` VALUES (1,2,'Drastic_BUILD','<p>\r\n	<harper-render-box popover=\"manual\" style=\"pointer-events: none; border-width: medium; border-style: none; border-color: currentcolor; border-image: initial; visibility: hidden !important;\"></harper-render-box>sample build</p>\r\n',1,1,NULL,'2026-05-16 11:29:02','2026-05-30',NULL);
/*!40000 ALTER TABLE `tl_builds` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_cfield_build_design_values`
--

DROP TABLE IF EXISTS `tl_cfield_build_design_values`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_cfield_build_design_values` (
  `field_id` int(10) NOT NULL DEFAULT 0,
  `node_id` int(10) NOT NULL DEFAULT 0,
  `value` varchar(4000) NOT NULL DEFAULT '',
  PRIMARY KEY (`field_id`,`node_id`),
  KEY `tl_idx_cfield_build_design_values` (`node_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_cfield_build_design_values`
--

LOCK TABLES `tl_cfield_build_design_values` WRITE;
/*!40000 ALTER TABLE `tl_cfield_build_design_values` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_cfield_build_design_values` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_cfield_design_values`
--

DROP TABLE IF EXISTS `tl_cfield_design_values`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_cfield_design_values` (
  `field_id` int(10) NOT NULL DEFAULT 0,
  `node_id` int(10) NOT NULL DEFAULT 0,
  `value` varchar(4000) NOT NULL DEFAULT '',
  PRIMARY KEY (`field_id`,`node_id`),
  KEY `tl_idx_cfield_design_values` (`node_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_cfield_design_values`
--

LOCK TABLES `tl_cfield_design_values` WRITE;
/*!40000 ALTER TABLE `tl_cfield_design_values` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_cfield_design_values` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_cfield_execution_values`
--

DROP TABLE IF EXISTS `tl_cfield_execution_values`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_cfield_execution_values` (
  `field_id` int(10) NOT NULL DEFAULT 0,
  `execution_id` int(10) NOT NULL DEFAULT 0,
  `testplan_id` int(10) NOT NULL DEFAULT 0,
  `tcversion_id` int(10) NOT NULL DEFAULT 0,
  `value` varchar(4000) NOT NULL DEFAULT '',
  PRIMARY KEY (`field_id`,`execution_id`,`testplan_id`,`tcversion_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_cfield_execution_values`
--

LOCK TABLES `tl_cfield_execution_values` WRITE;
/*!40000 ALTER TABLE `tl_cfield_execution_values` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_cfield_execution_values` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_cfield_node_types`
--

DROP TABLE IF EXISTS `tl_cfield_node_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_cfield_node_types` (
  `field_id` int(10) NOT NULL DEFAULT 0,
  `node_type_id` int(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`field_id`,`node_type_id`),
  KEY `tl_idx_custom_fields_assign` (`node_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_cfield_node_types`
--

LOCK TABLES `tl_cfield_node_types` WRITE;
/*!40000 ALTER TABLE `tl_cfield_node_types` DISABLE KEYS */;
INSERT INTO `tl_cfield_node_types` VALUES (1,3),(2,3),(3,3),(4,3),(5,3);
/*!40000 ALTER TABLE `tl_cfield_node_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_cfield_testplan_design_values`
--

DROP TABLE IF EXISTS `tl_cfield_testplan_design_values`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_cfield_testplan_design_values` (
  `field_id` int(10) NOT NULL DEFAULT 0,
  `link_id` int(10) NOT NULL DEFAULT 0 COMMENT 'point to testplan_tcversion id',
  `value` varchar(4000) NOT NULL DEFAULT '',
  PRIMARY KEY (`field_id`,`link_id`),
  KEY `tl_idx_cfield_tplan_design_val` (`link_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_cfield_testplan_design_values`
--

LOCK TABLES `tl_cfield_testplan_design_values` WRITE;
/*!40000 ALTER TABLE `tl_cfield_testplan_design_values` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_cfield_testplan_design_values` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_cfield_testprojects`
--

DROP TABLE IF EXISTS `tl_cfield_testprojects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_cfield_testprojects` (
  `field_id` int(10) unsigned NOT NULL DEFAULT 0,
  `testproject_id` int(10) unsigned NOT NULL DEFAULT 0,
  `display_order` smallint(5) unsigned NOT NULL DEFAULT 1,
  `location` smallint(5) unsigned NOT NULL DEFAULT 1,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `required` tinyint(1) NOT NULL DEFAULT 0,
  `required_on_design` tinyint(1) NOT NULL DEFAULT 0,
  `required_on_execution` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`field_id`,`testproject_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_cfield_testprojects`
--

LOCK TABLES `tl_cfield_testprojects` WRITE;
/*!40000 ALTER TABLE `tl_cfield_testprojects` DISABLE KEYS */;
INSERT INTO `tl_cfield_testprojects` VALUES (1,1,1,1,1,0,0,0),(2,1,1,1,1,0,0,0),(3,1,1,1,1,0,0,0),(4,1,1,1,1,0,0,0),(5,1,1,1,1,0,0,0);
/*!40000 ALTER TABLE `tl_cfield_testprojects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_custom_fields`
--

DROP TABLE IF EXISTS `tl_custom_fields`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_custom_fields` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL DEFAULT '',
  `label` varchar(64) NOT NULL DEFAULT '' COMMENT 'label to display on user interface',
  `type` smallint(6) NOT NULL DEFAULT 0,
  `possible_values` varchar(4000) NOT NULL DEFAULT '',
  `default_value` varchar(4000) NOT NULL DEFAULT '',
  `valid_regexp` varchar(255) NOT NULL DEFAULT '',
  `length_min` int(10) NOT NULL DEFAULT 0,
  `length_max` int(10) NOT NULL DEFAULT 0,
  `show_on_design` tinyint(3) unsigned NOT NULL DEFAULT 1 COMMENT '1=> show it during specification design',
  `enable_on_design` tinyint(3) unsigned NOT NULL DEFAULT 1 COMMENT '1=> user can write/manage it during specification design',
  `show_on_execution` tinyint(3) unsigned NOT NULL DEFAULT 0 COMMENT '1=> show it during test case execution',
  `enable_on_execution` tinyint(3) unsigned NOT NULL DEFAULT 0 COMMENT '1=> user can write/manage it during test case execution',
  `show_on_testplan_design` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `enable_on_testplan_design` tinyint(3) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tl_idx_custom_fields_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_custom_fields`
--

LOCK TABLES `tl_custom_fields` WRITE;
/*!40000 ALTER TABLE `tl_custom_fields` DISABLE KEYS */;
INSERT INTO `tl_custom_fields` VALUES (1,'CustomField_1','Drastic_CF-1',0,'','','',0,0,1,1,1,0,0,0),(2,'CustomField_2','Drastic_CF-2',0,'','','',0,0,1,1,1,0,0,0),(3,'CustomField_3_numeric','Drastic_CF-3_numeric',1,'','','',0,0,1,1,1,0,0,0),(4,'CustomField_4','Drastic_CF-4_NoDisplyOnExec',0,'','','',0,0,1,1,0,0,0,0),(5,'CustomField_5','Drastic_CF-5',5,'SampleValue','','',0,0,1,1,0,0,0,0);
/*!40000 ALTER TABLE `tl_custom_fields` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_db_version`
--

DROP TABLE IF EXISTS `tl_db_version`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_db_version` (
  `version` varchar(50) NOT NULL DEFAULT 'unknown',
  `upgrade_ts` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `notes` text DEFAULT NULL,
  PRIMARY KEY (`version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_db_version`
--

LOCK TABLES `tl_db_version` WRITE;
/*!40000 ALTER TABLE `tl_db_version` DISABLE KEYS */;
INSERT INTO `tl_db_version` VALUES ('DB 1.9.14','2026-05-16 11:25:23','TestLink 1.9.14');
/*!40000 ALTER TABLE `tl_db_version` ENABLE KEYS */;
UNLOCK TABLES;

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
-- Table structure for table `tl_execution_bugs`
--

DROP TABLE IF EXISTS `tl_execution_bugs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_execution_bugs` (
  `execution_id` int(10) unsigned NOT NULL DEFAULT 0,
  `bug_id` varchar(64) NOT NULL DEFAULT '0',
  PRIMARY KEY (`execution_id`,`bug_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_execution_bugs`
--

LOCK TABLES `tl_execution_bugs` WRITE;
/*!40000 ALTER TABLE `tl_execution_bugs` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_execution_bugs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_execution_tcsteps`
--

DROP TABLE IF EXISTS `tl_execution_tcsteps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_execution_tcsteps` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `execution_id` int(10) unsigned NOT NULL DEFAULT 0,
  `tcstep_id` int(10) unsigned NOT NULL DEFAULT 0,
  `notes` text DEFAULT NULL,
  `status` char(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tl_execution_tcsteps_idx1` (`execution_id`,`tcstep_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_execution_tcsteps`
--

LOCK TABLES `tl_execution_tcsteps` WRITE;
/*!40000 ALTER TABLE `tl_execution_tcsteps` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_execution_tcsteps` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_executions`
--

DROP TABLE IF EXISTS `tl_executions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_executions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `build_id` int(10) NOT NULL DEFAULT 0,
  `tester_id` int(10) unsigned DEFAULT NULL,
  `execution_ts` datetime DEFAULT NULL,
  `status` char(1) DEFAULT NULL,
  `testplan_id` int(10) unsigned NOT NULL DEFAULT 0,
  `tcversion_id` int(10) unsigned NOT NULL DEFAULT 0,
  `tcversion_number` smallint(5) unsigned NOT NULL DEFAULT 1,
  `platform_id` int(10) unsigned NOT NULL DEFAULT 0,
  `execution_type` tinyint(1) NOT NULL DEFAULT 1 COMMENT '1 -> manual, 2 -> automated',
  `execution_duration` decimal(6,2) DEFAULT NULL COMMENT 'NULL will be considered as NO DATA Provided by user',
  `notes` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tl_executions_idx1` (`testplan_id`,`tcversion_id`,`platform_id`,`build_id`),
  KEY `tl_executions_idx2` (`execution_type`),
  KEY `tl_executions_idx3` (`tcversion_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_executions`
--

LOCK TABLES `tl_executions` WRITE;
/*!40000 ALTER TABLE `tl_executions` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_executions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_inventory`
--

DROP TABLE IF EXISTS `tl_inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_inventory` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `testproject_id` int(10) unsigned NOT NULL,
  `owner_id` int(10) unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `ipaddress` varchar(255) NOT NULL,
  `content` text DEFAULT NULL,
  `creation_ts` timestamp NOT NULL DEFAULT current_timestamp(),
  `modification_ts` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`id`),
  KEY `tl_inventory_idx1` (`testproject_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_inventory`
--

LOCK TABLES `tl_inventory` WRITE;
/*!40000 ALTER TABLE `tl_inventory` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_inventory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_issuetrackers`
--

DROP TABLE IF EXISTS `tl_issuetrackers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_issuetrackers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `type` int(10) DEFAULT 0,
  `cfg` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tl_issuetrackers_uidx1` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_issuetrackers`
--

LOCK TABLES `tl_issuetrackers` WRITE;
/*!40000 ALTER TABLE `tl_issuetrackers` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_issuetrackers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_keywords`
--

DROP TABLE IF EXISTS `tl_keywords`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_keywords` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `keyword` varchar(100) NOT NULL DEFAULT '',
  `testproject_id` int(10) unsigned NOT NULL DEFAULT 0,
  `notes` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tl_testproject_id` (`testproject_id`),
  KEY `tl_keyword` (`keyword`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_keywords`
--

LOCK TABLES `tl_keywords` WRITE;
/*!40000 ALTER TABLE `tl_keywords` DISABLE KEYS */;
INSERT INTO `tl_keywords` VALUES (1,'Drastic_Keyword',1,'sample keyword'),(2,'KW_1',1,'sample Keyword 1');
/*!40000 ALTER TABLE `tl_keywords` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_milestones`
--

DROP TABLE IF EXISTS `tl_milestones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_milestones` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `testplan_id` int(10) unsigned NOT NULL DEFAULT 0,
  `target_date` date DEFAULT NULL,
  `start_date` date NOT NULL DEFAULT '0000-00-00',
  `a` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `b` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `c` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `name` varchar(100) NOT NULL DEFAULT 'undefined',
  PRIMARY KEY (`id`),
  UNIQUE KEY `tl_name_testplan_id` (`name`,`testplan_id`),
  KEY `tl_testplan_id` (`testplan_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_milestones`
--

LOCK TABLES `tl_milestones` WRITE;
/*!40000 ALTER TABLE `tl_milestones` DISABLE KEYS */;
INSERT INTO `tl_milestones` VALUES (1,2,'2026-05-30','2026-05-18',5,2,3,'Drastic_Milestone');
/*!40000 ALTER TABLE `tl_milestones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_node_types`
--

DROP TABLE IF EXISTS `tl_node_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_node_types` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `description` varchar(100) NOT NULL DEFAULT 'testproject',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_node_types`
--

LOCK TABLES `tl_node_types` WRITE;
/*!40000 ALTER TABLE `tl_node_types` DISABLE KEYS */;
INSERT INTO `tl_node_types` VALUES (1,'testproject'),(2,'testsuite'),(3,'testcase'),(4,'testcase_version'),(5,'testplan'),(6,'requirement_spec'),(7,'requirement'),(8,'requirement_version'),(9,'testcase_step'),(10,'requirement_revision'),(11,'requirement_spec_revision'),(12,'build'),(13,'platform'),(14,'user');
/*!40000 ALTER TABLE `tl_node_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_nodes_hierarchy`
--

DROP TABLE IF EXISTS `tl_nodes_hierarchy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_nodes_hierarchy` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `parent_id` int(10) unsigned DEFAULT NULL,
  `node_type_id` int(10) unsigned NOT NULL DEFAULT 1,
  `node_order` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tl_pid_m_nodeorder` (`parent_id`,`node_order`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_nodes_hierarchy`
--

LOCK TABLES `tl_nodes_hierarchy` WRITE;
/*!40000 ALTER TABLE `tl_nodes_hierarchy` DISABLE KEYS */;
INSERT INTO `tl_nodes_hierarchy` VALUES (1,'DrasticCoder_Proj',NULL,1,1),(2,'Drastic_TestPlan',1,5,0),(3,'Sample Req',1,6,1),(4,'Sample Req',3,11,0),(5,'System Req specs doc',1,6,2),(6,'System Req specs doc',5,11,0);
/*!40000 ALTER TABLE `tl_nodes_hierarchy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_object_keywords`
--

DROP TABLE IF EXISTS `tl_object_keywords`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_object_keywords` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `fk_id` int(10) unsigned NOT NULL DEFAULT 0,
  `fk_table` varchar(30) DEFAULT '',
  `keyword_id` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_object_keywords`
--

LOCK TABLES `tl_object_keywords` WRITE;
/*!40000 ALTER TABLE `tl_object_keywords` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_object_keywords` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_platforms`
--

DROP TABLE IF EXISTS `tl_platforms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_platforms` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `testproject_id` int(10) unsigned NOT NULL,
  `notes` text NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tl_idx_platforms` (`testproject_id`,`name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_platforms`
--

LOCK TABLES `tl_platforms` WRITE;
/*!40000 ALTER TABLE `tl_platforms` DISABLE KEYS */;
INSERT INTO `tl_platforms` VALUES (1,'Drastic_Platform',1,'<p>\r\n	<harper-render-box popover=\"manual\" style=\"pointer-events: none; border-width: medium; border-style: none; border-color: currentcolor; border-image: initial; visibility: hidden !important;\"></harper-render-box>Sample pltform&nbsp;</p>');
/*!40000 ALTER TABLE `tl_platforms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_req_coverage`
--

DROP TABLE IF EXISTS `tl_req_coverage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_req_coverage` (
  `req_id` int(10) NOT NULL,
  `testcase_id` int(10) NOT NULL,
  `author_id` int(10) unsigned DEFAULT NULL,
  `creation_ts` timestamp NOT NULL DEFAULT current_timestamp(),
  `review_requester_id` int(10) unsigned DEFAULT NULL,
  `review_request_ts` timestamp NULL DEFAULT NULL,
  KEY `tl_req_testcase` (`req_id`,`testcase_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='relation test case ** requirements';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_req_coverage`
--

LOCK TABLES `tl_req_coverage` WRITE;
/*!40000 ALTER TABLE `tl_req_coverage` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_req_coverage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_req_relations`
--

DROP TABLE IF EXISTS `tl_req_relations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_req_relations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `source_id` int(10) unsigned NOT NULL,
  `destination_id` int(10) unsigned NOT NULL,
  `relation_type` smallint(5) unsigned NOT NULL DEFAULT 1,
  `author_id` int(10) unsigned DEFAULT NULL,
  `creation_ts` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_req_relations`
--

LOCK TABLES `tl_req_relations` WRITE;
/*!40000 ALTER TABLE `tl_req_relations` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_req_relations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_req_revisions`
--

DROP TABLE IF EXISTS `tl_req_revisions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_req_revisions` (
  `parent_id` int(10) unsigned NOT NULL,
  `id` int(10) unsigned NOT NULL,
  `revision` smallint(5) unsigned NOT NULL DEFAULT 1,
  `req_doc_id` varchar(64) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `scope` text DEFAULT NULL,
  `status` char(1) NOT NULL DEFAULT 'V',
  `type` char(1) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `is_open` tinyint(1) NOT NULL DEFAULT 1,
  `expected_coverage` int(10) NOT NULL DEFAULT 1,
  `log_message` text DEFAULT NULL,
  `author_id` int(10) unsigned DEFAULT NULL,
  `creation_ts` timestamp NOT NULL DEFAULT current_timestamp(),
  `modifier_id` int(10) unsigned DEFAULT NULL,
  `modification_ts` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`id`),
  UNIQUE KEY `tl_req_revisions_uidx1` (`parent_id`,`revision`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_req_revisions`
--

LOCK TABLES `tl_req_revisions` WRITE;
/*!40000 ALTER TABLE `tl_req_revisions` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_req_revisions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_req_specs`
--

DROP TABLE IF EXISTS `tl_req_specs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_req_specs` (
  `id` int(10) unsigned NOT NULL,
  `testproject_id` int(10) unsigned NOT NULL,
  `doc_id` varchar(64) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tl_req_spec_uk1` (`doc_id`,`testproject_id`),
  KEY `tl_testproject_id` (`testproject_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Dev. Documents (e.g. System Requirements Specification)';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_req_specs`
--

LOCK TABLES `tl_req_specs` WRITE;
/*!40000 ALTER TABLE `tl_req_specs` DISABLE KEYS */;
INSERT INTO `tl_req_specs` VALUES (3,1,'Drastic_ReqSpecDoc'),(5,1,'SysReqSpecsDoc');
/*!40000 ALTER TABLE `tl_req_specs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_req_specs_revisions`
--

DROP TABLE IF EXISTS `tl_req_specs_revisions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_req_specs_revisions` (
  `parent_id` int(10) unsigned NOT NULL,
  `id` int(10) unsigned NOT NULL,
  `revision` smallint(5) unsigned NOT NULL DEFAULT 1,
  `doc_id` varchar(64) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `scope` text DEFAULT NULL,
  `total_req` int(10) NOT NULL DEFAULT 0,
  `status` int(10) unsigned DEFAULT 1,
  `type` char(1) DEFAULT NULL,
  `log_message` text DEFAULT NULL,
  `author_id` int(10) unsigned DEFAULT NULL,
  `creation_ts` timestamp NOT NULL DEFAULT current_timestamp(),
  `modifier_id` int(10) unsigned DEFAULT NULL,
  `modification_ts` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`id`),
  UNIQUE KEY `tl_req_specs_revisions_uidx1` (`parent_id`,`revision`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_req_specs_revisions`
--

LOCK TABLES `tl_req_specs_revisions` WRITE;
/*!40000 ALTER TABLE `tl_req_specs_revisions` DISABLE KEYS */;
INSERT INTO `tl_req_specs_revisions` VALUES (3,4,1,'Drastic_ReqSpecDoc','Sample Req','<p>\r\n	<harper-render-box popover=\"manual\" style=\"pointer-events: none; border-width: medium; border-style: none; border-color: currentcolor; border-image: initial; visibility: hidden !important;\"></harper-render-box>This is a sample req spec doc</p>',0,1,'1','Requirement Specification Created',1,'2026-05-16 11:45:19',NULL,'0000-00-00 00:00:00'),(5,6,1,'SysReqSpecsDoc','System Req specs doc','<p>\r\n	<harper-render-box popover=\"manual\" style=\"pointer-events: none; border-width: medium; border-style: none; border-color: currentcolor; border-image: initial; visibility: hidden !important;\"></harper-render-box>sampleee sys req spec doc</p>',0,1,'3','Requirement Specification Created',1,'2026-05-16 11:50:19',NULL,'0000-00-00 00:00:00');
/*!40000 ALTER TABLE `tl_req_specs_revisions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_req_versions`
--

DROP TABLE IF EXISTS `tl_req_versions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_req_versions` (
  `id` int(10) unsigned NOT NULL,
  `version` smallint(5) unsigned NOT NULL DEFAULT 1,
  `revision` smallint(5) unsigned NOT NULL DEFAULT 1,
  `scope` text DEFAULT NULL,
  `status` char(1) NOT NULL DEFAULT 'V',
  `type` char(1) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `is_open` tinyint(1) NOT NULL DEFAULT 1,
  `expected_coverage` int(10) NOT NULL DEFAULT 1,
  `author_id` int(10) unsigned DEFAULT NULL,
  `creation_ts` timestamp NOT NULL DEFAULT current_timestamp(),
  `modifier_id` int(10) unsigned DEFAULT NULL,
  `modification_ts` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `log_message` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_req_versions`
--

LOCK TABLES `tl_req_versions` WRITE;
/*!40000 ALTER TABLE `tl_req_versions` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_req_versions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_reqmgrsystems`
--

DROP TABLE IF EXISTS `tl_reqmgrsystems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_reqmgrsystems` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `type` int(10) DEFAULT 0,
  `cfg` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tl_reqmgrsystems_uidx1` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_reqmgrsystems`
--

LOCK TABLES `tl_reqmgrsystems` WRITE;
/*!40000 ALTER TABLE `tl_reqmgrsystems` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_reqmgrsystems` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_requirements`
--

DROP TABLE IF EXISTS `tl_requirements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_requirements` (
  `id` int(10) unsigned NOT NULL,
  `srs_id` int(10) unsigned NOT NULL,
  `req_doc_id` varchar(64) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tl_requirements_req_doc_id` (`srs_id`,`req_doc_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_requirements`
--

LOCK TABLES `tl_requirements` WRITE;
/*!40000 ALTER TABLE `tl_requirements` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_requirements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_rights`
--

DROP TABLE IF EXISTS `tl_rights`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_rights` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `description` varchar(100) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  UNIQUE KEY `tl_rights_descr` (`description`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_rights`
--

LOCK TABLES `tl_rights` WRITE;
/*!40000 ALTER TABLE `tl_rights` DISABLE KEYS */;
INSERT INTO `tl_rights` VALUES (18,'cfield_management'),(17,'cfield_view'),(22,'events_mgt'),(36,'exec_delete'),(35,'exec_edit_notes'),(41,'exec_testcases_assigned_to_me'),(31,'issuetracker_management'),(32,'issuetracker_view'),(29,'keyword_assignment'),(9,'mgt_modify_key'),(12,'mgt_modify_product'),(11,'mgt_modify_req'),(7,'mgt_modify_tc'),(16,'mgt_testplan_create'),(30,'mgt_unfreeze_req'),(13,'mgt_users'),(20,'mgt_view_events'),(8,'mgt_view_key'),(10,'mgt_view_req'),(6,'mgt_view_tc'),(21,'mgt_view_usergroups'),(24,'platform_management'),(25,'platform_view'),(26,'project_inventory_management'),(27,'project_inventory_view'),(33,'reqmgrsystem_management'),(34,'reqmgrsystem_view'),(28,'req_tcase_link_management'),(14,'role_management'),(19,'system_configuration'),(43,'testplan_add_remove_platforms'),(2,'testplan_create_build'),(1,'testplan_execute'),(3,'testplan_metrics'),(40,'testplan_milestone_overview'),(4,'testplan_planning'),(45,'testplan_set_urgent_testcases'),(46,'testplan_show_testcases_newest_versions'),(37,'testplan_unlink_executed_testcases'),(44,'testplan_update_linked_testcase_versions'),(5,'testplan_user_role_assignment'),(38,'testproject_delete_executed_testcases'),(39,'testproject_edit_executed_testcases'),(42,'testproject_metrics_dashboard'),(23,'testproject_user_role_assignment'),(15,'user_role_assignment');
/*!40000 ALTER TABLE `tl_rights` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_risk_assignments`
--

DROP TABLE IF EXISTS `tl_risk_assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_risk_assignments` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `testplan_id` int(10) unsigned NOT NULL DEFAULT 0,
  `node_id` int(10) unsigned NOT NULL DEFAULT 0,
  `risk` char(1) NOT NULL DEFAULT '2',
  `importance` char(1) NOT NULL DEFAULT 'M',
  PRIMARY KEY (`id`),
  UNIQUE KEY `tl_risk_assignments_tplan_node_id` (`testplan_id`,`node_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_risk_assignments`
--

LOCK TABLES `tl_risk_assignments` WRITE;
/*!40000 ALTER TABLE `tl_risk_assignments` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_risk_assignments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_role_rights`
--

DROP TABLE IF EXISTS `tl_role_rights`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_role_rights` (
  `role_id` int(10) NOT NULL DEFAULT 0,
  `right_id` int(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`role_id`,`right_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_role_rights`
--

LOCK TABLES `tl_role_rights` WRITE;
/*!40000 ALTER TABLE `tl_role_rights` DISABLE KEYS */;
INSERT INTO `tl_role_rights` VALUES (4,3),(4,6),(4,7),(4,8),(4,9),(4,10),(4,11),(5,3),(5,6),(5,8),(6,1),(6,2),(6,3),(6,6),(6,7),(6,8),(6,9),(6,11),(6,25),(6,27),(7,1),(7,3),(7,6),(7,8),(8,1),(8,2),(8,3),(8,4),(8,5),(8,6),(8,7),(8,8),(8,9),(8,10),(8,11),(8,12),(8,13),(8,14),(8,15),(8,16),(8,17),(8,18),(8,19),(8,20),(8,21),(8,22),(8,23),(8,24),(8,25),(8,26),(8,27),(8,30),(8,31),(8,32),(8,33),(8,34),(8,35),(8,36),(8,37),(8,38),(8,39),(8,40),(8,41),(8,42),(8,43),(8,44),(8,45),(8,46),(9,1),(9,2),(9,3),(9,4),(9,5),(9,6),(9,7),(9,8),(9,9),(9,10),(9,11),(9,15),(9,16),(9,24),(9,25),(9,26),(9,27);
/*!40000 ALTER TABLE `tl_role_rights` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_roles`
--

DROP TABLE IF EXISTS `tl_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_roles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `description` varchar(100) NOT NULL DEFAULT '',
  `notes` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tl_role_rights_roles_descr` (`description`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_roles`
--

LOCK TABLES `tl_roles` WRITE;
/*!40000 ALTER TABLE `tl_roles` DISABLE KEYS */;
INSERT INTO `tl_roles` VALUES (1,'<reserved system role 1>',NULL),(2,'<reserved system role 2>',NULL),(3,'<no rights>',NULL),(4,'test designer',NULL),(5,'guest',NULL),(6,'senior tester',NULL),(7,'tester',NULL),(8,'admin',NULL),(9,'leader',NULL);
/*!40000 ALTER TABLE `tl_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_tcsteps`
--

DROP TABLE IF EXISTS `tl_tcsteps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_tcsteps` (
  `id` int(10) unsigned NOT NULL,
  `step_number` int(11) NOT NULL DEFAULT 1,
  `actions` text DEFAULT NULL,
  `expected_results` text DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `execution_type` tinyint(1) NOT NULL DEFAULT 1 COMMENT '1 -> manual, 2 -> automated',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_tcsteps`
--

LOCK TABLES `tl_tcsteps` WRITE;
/*!40000 ALTER TABLE `tl_tcsteps` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_tcsteps` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_tcversions`
--

DROP TABLE IF EXISTS `tl_tcversions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_tcversions` (
  `id` int(10) unsigned NOT NULL,
  `tc_external_id` int(10) unsigned DEFAULT NULL,
  `version` smallint(5) unsigned NOT NULL DEFAULT 1,
  `layout` smallint(5) unsigned NOT NULL DEFAULT 1,
  `status` smallint(5) unsigned NOT NULL DEFAULT 1,
  `summary` text DEFAULT NULL,
  `preconditions` text DEFAULT NULL,
  `importance` smallint(5) unsigned NOT NULL DEFAULT 2,
  `author_id` int(10) unsigned DEFAULT NULL,
  `creation_ts` timestamp NOT NULL DEFAULT current_timestamp(),
  `updater_id` int(10) unsigned DEFAULT NULL,
  `modification_ts` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `is_open` tinyint(1) NOT NULL DEFAULT 1,
  `execution_type` tinyint(1) NOT NULL DEFAULT 1 COMMENT '1 -> manual, 2 -> automated',
  `estimated_exec_duration` decimal(6,2) DEFAULT NULL COMMENT 'NULL will be considered as NO DATA Provided by user',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_tcversions`
--

LOCK TABLES `tl_tcversions` WRITE;
/*!40000 ALTER TABLE `tl_tcversions` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_tcversions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_testcase_keywords`
--

DROP TABLE IF EXISTS `tl_testcase_keywords`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_testcase_keywords` (
  `testcase_id` int(10) unsigned NOT NULL DEFAULT 0,
  `keyword_id` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`testcase_id`,`keyword_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_testcase_keywords`
--

LOCK TABLES `tl_testcase_keywords` WRITE;
/*!40000 ALTER TABLE `tl_testcase_keywords` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_testcase_keywords` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_testcase_relations`
--

DROP TABLE IF EXISTS `tl_testcase_relations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_testcase_relations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `source_id` int(10) unsigned NOT NULL,
  `destination_id` int(10) unsigned NOT NULL,
  `relation_type` smallint(5) unsigned NOT NULL DEFAULT 1,
  `author_id` int(10) unsigned DEFAULT NULL,
  `creation_ts` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_testcase_relations`
--

LOCK TABLES `tl_testcase_relations` WRITE;
/*!40000 ALTER TABLE `tl_testcase_relations` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_testcase_relations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_testplan_platforms`
--

DROP TABLE IF EXISTS `tl_testplan_platforms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_testplan_platforms` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `testplan_id` int(10) unsigned NOT NULL,
  `platform_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tl_idx_testplan_platforms` (`testplan_id`,`platform_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Connects a testplan with platforms';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_testplan_platforms`
--

LOCK TABLES `tl_testplan_platforms` WRITE;
/*!40000 ALTER TABLE `tl_testplan_platforms` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_testplan_platforms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_testplan_tcversions`
--

DROP TABLE IF EXISTS `tl_testplan_tcversions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_testplan_tcversions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `testplan_id` int(10) unsigned NOT NULL DEFAULT 0,
  `tcversion_id` int(10) unsigned NOT NULL DEFAULT 0,
  `node_order` int(10) unsigned NOT NULL DEFAULT 1,
  `urgency` smallint(5) NOT NULL DEFAULT 2,
  `platform_id` int(10) unsigned NOT NULL DEFAULT 0,
  `author_id` int(10) unsigned DEFAULT NULL,
  `creation_ts` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `tl_testplan_tcversions_tplan_tcversion` (`testplan_id`,`tcversion_id`,`platform_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_testplan_tcversions`
--

LOCK TABLES `tl_testplan_tcversions` WRITE;
/*!40000 ALTER TABLE `tl_testplan_tcversions` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_testplan_tcversions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_testplans`
--

DROP TABLE IF EXISTS `tl_testplans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_testplans` (
  `id` int(10) unsigned NOT NULL,
  `testproject_id` int(10) unsigned NOT NULL DEFAULT 0,
  `notes` text DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `is_open` tinyint(1) NOT NULL DEFAULT 1,
  `is_public` tinyint(1) NOT NULL DEFAULT 1,
  `api_key` varchar(64) NOT NULL DEFAULT '829a2ded3ed0829a2dedd8ab81dfa2c77e8235bc3ed0d8ab81dfa2c77e8235bc',
  PRIMARY KEY (`id`),
  UNIQUE KEY `tl_testplans_api_key` (`api_key`),
  KEY `tl_testplans_testproject_id_active` (`testproject_id`,`active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_testplans`
--

LOCK TABLES `tl_testplans` WRITE;
/*!40000 ALTER TABLE `tl_testplans` DISABLE KEYS */;
INSERT INTO `tl_testplans` VALUES (2,1,'<p>\r\n	<harper-render-box popover=\"manual\" style=\"pointer-events: none; border-width: medium; border-style: none; border-color: currentcolor; border-image: initial; visibility: hidden !important;\"></harper-render-box>This is a saample test plan</p>',1,1,1,'310fde9e47935b957e9b9e067e813709d7cfef3ea112f4a6ef9cdee21dbdbd05');
/*!40000 ALTER TABLE `tl_testplans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_testproject_issuetracker`
--

DROP TABLE IF EXISTS `tl_testproject_issuetracker`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_testproject_issuetracker` (
  `testproject_id` int(10) unsigned NOT NULL,
  `issuetracker_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`testproject_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_testproject_issuetracker`
--

LOCK TABLES `tl_testproject_issuetracker` WRITE;
/*!40000 ALTER TABLE `tl_testproject_issuetracker` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_testproject_issuetracker` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_testproject_reqmgrsystem`
--

DROP TABLE IF EXISTS `tl_testproject_reqmgrsystem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_testproject_reqmgrsystem` (
  `testproject_id` int(10) unsigned NOT NULL,
  `reqmgrsystem_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`testproject_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_testproject_reqmgrsystem`
--

LOCK TABLES `tl_testproject_reqmgrsystem` WRITE;
/*!40000 ALTER TABLE `tl_testproject_reqmgrsystem` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_testproject_reqmgrsystem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_testprojects`
--

DROP TABLE IF EXISTS `tl_testprojects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_testprojects` (
  `id` int(10) unsigned NOT NULL,
  `notes` text DEFAULT NULL,
  `color` varchar(12) NOT NULL DEFAULT '#9BD',
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `option_reqs` tinyint(1) NOT NULL DEFAULT 0,
  `option_priority` tinyint(1) NOT NULL DEFAULT 0,
  `option_automation` tinyint(1) NOT NULL DEFAULT 0,
  `options` text DEFAULT NULL,
  `prefix` varchar(16) NOT NULL,
  `tc_counter` int(10) unsigned NOT NULL DEFAULT 0,
  `is_public` tinyint(1) NOT NULL DEFAULT 1,
  `issue_tracker_enabled` tinyint(1) NOT NULL DEFAULT 0,
  `reqmgr_integration_enabled` tinyint(1) NOT NULL DEFAULT 0,
  `api_key` varchar(64) NOT NULL DEFAULT '0d8ab81dfa2c77e8235bc829a2ded3edfa2c78235bc829a27eded3ed0d8ab81d',
  PRIMARY KEY (`id`),
  UNIQUE KEY `tl_testprojects_prefix` (`prefix`),
  UNIQUE KEY `tl_testprojects_api_key` (`api_key`),
  KEY `tl_testprojects_id_active` (`id`,`active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_testprojects`
--

LOCK TABLES `tl_testprojects` WRITE;
/*!40000 ALTER TABLE `tl_testprojects` DISABLE KEYS */;
INSERT INTO `tl_testprojects` VALUES (1,'<p>\r\n	<harper-render-box popover=\"manual\" style=\"pointer-events: none; border-width: medium; border-style: none; border-color: currentcolor; border-image: initial; visibility: hidden !important;\"></harper-render-box>This is a sample project</p>','',1,0,0,0,'O:8:\"stdClass\":4:{s:19:\"requirementsEnabled\";i:1;s:19:\"testPriorityEnabled\";i:1;s:17:\"automationEnabled\";i:1;s:16:\"inventoryEnabled\";i:1;}','Drastic_#',0,1,0,0,'258c7290d50fbad9c6f1e07e6268b3d566a5a9773ef57e5facb797720a411fe0');
/*!40000 ALTER TABLE `tl_testprojects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_testsuites`
--

DROP TABLE IF EXISTS `tl_testsuites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_testsuites` (
  `id` int(10) unsigned NOT NULL,
  `details` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_testsuites`
--

LOCK TABLES `tl_testsuites` WRITE;
/*!40000 ALTER TABLE `tl_testsuites` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_testsuites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_text_templates`
--

DROP TABLE IF EXISTS `tl_text_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_text_templates` (
  `id` int(10) unsigned NOT NULL,
  `type` smallint(5) unsigned NOT NULL,
  `title` varchar(100) NOT NULL,
  `template_data` text DEFAULT NULL,
  `author_id` int(10) unsigned DEFAULT NULL,
  `creation_ts` datetime NOT NULL DEFAULT '1900-00-00 01:00:00',
  `is_public` tinyint(1) NOT NULL DEFAULT 0,
  UNIQUE KEY `idx_text_templates` (`type`,`title`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Global Project Templates';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_text_templates`
--

LOCK TABLES `tl_text_templates` WRITE;
/*!40000 ALTER TABLE `tl_text_templates` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_text_templates` ENABLE KEYS */;
UNLOCK TABLES;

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
-- Table structure for table `tl_user_assignments`
--

DROP TABLE IF EXISTS `tl_user_assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_user_assignments` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `type` int(10) unsigned NOT NULL DEFAULT 1,
  `feature_id` int(10) unsigned NOT NULL DEFAULT 0,
  `user_id` int(10) unsigned DEFAULT 0,
  `build_id` int(10) unsigned DEFAULT 0,
  `deadline_ts` datetime DEFAULT NULL,
  `assigner_id` int(10) unsigned DEFAULT 0,
  `creation_ts` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` int(10) unsigned DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `tl_user_assignments_feature_id` (`feature_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_user_assignments`
--

LOCK TABLES `tl_user_assignments` WRITE;
/*!40000 ALTER TABLE `tl_user_assignments` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_user_assignments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_user_group`
--

DROP TABLE IF EXISTS `tl_user_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_user_group` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tl_idx_user_group` (`title`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_user_group`
--

LOCK TABLES `tl_user_group` WRITE;
/*!40000 ALTER TABLE `tl_user_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_user_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_user_group_assign`
--

DROP TABLE IF EXISTS `tl_user_group_assign`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_user_group_assign` (
  `usergroup_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  UNIQUE KEY `tl_idx_user_group_assign` (`usergroup_id`,`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_user_group_assign`
--

LOCK TABLES `tl_user_group_assign` WRITE;
/*!40000 ALTER TABLE `tl_user_group_assign` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_user_group_assign` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_user_testplan_roles`
--

DROP TABLE IF EXISTS `tl_user_testplan_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_user_testplan_roles` (
  `user_id` int(10) NOT NULL DEFAULT 0,
  `testplan_id` int(10) NOT NULL DEFAULT 0,
  `role_id` int(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`user_id`,`testplan_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_user_testplan_roles`
--

LOCK TABLES `tl_user_testplan_roles` WRITE;
/*!40000 ALTER TABLE `tl_user_testplan_roles` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_user_testplan_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_user_testproject_roles`
--

DROP TABLE IF EXISTS `tl_user_testproject_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_user_testproject_roles` (
  `user_id` int(10) NOT NULL DEFAULT 0,
  `testproject_id` int(10) NOT NULL DEFAULT 0,
  `role_id` int(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`user_id`,`testproject_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_user_testproject_roles`
--

LOCK TABLES `tl_user_testproject_roles` WRITE;
/*!40000 ALTER TABLE `tl_user_testproject_roles` DISABLE KEYS */;
/*!40000 ALTER TABLE `tl_user_testproject_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tl_users`
--

DROP TABLE IF EXISTS `tl_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tl_users` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `login` varchar(30) NOT NULL DEFAULT '',
  `password` varchar(32) NOT NULL DEFAULT '',
  `role_id` int(10) unsigned NOT NULL DEFAULT 0,
  `email` varchar(100) NOT NULL DEFAULT '',
  `first` varchar(30) NOT NULL DEFAULT '',
  `last` varchar(30) NOT NULL DEFAULT '',
  `locale` varchar(10) NOT NULL DEFAULT 'en_GB',
  `default_testproject_id` int(10) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `script_key` varchar(32) DEFAULT NULL,
  `cookie_string` varchar(64) NOT NULL DEFAULT '',
  `auth_method` varchar(10) DEFAULT '',
  PRIMARY KEY (`id`),
  UNIQUE KEY `tl_users_login` (`login`),
  UNIQUE KEY `tl_users_cookie_string` (`cookie_string`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='User information';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tl_users`
--

LOCK TABLES `tl_users` WRITE;
/*!40000 ALTER TABLE `tl_users` DISABLE KEYS */;
INSERT INTO `tl_users` VALUES (1,'admin','21232f297a57a5a743894a0e4a801fc3',8,'','Testlink','Administrator','en_GB',NULL,1,'437b24f347ac344b9e36aed3c3d91237','aa25c273f0e12fe3fe02f6bd02af060921232f297a57a5a743894a0e4a801fc3',''),(2,'user','ee11cbb19052e40b07aac0ca060c23ee',7,'user@mailinator.com','sample','user','en_GB',NULL,1,NULL,'43f4948332754586f56ce4faf8f2ddf0a70c68a95003c5f392708cf568982285','');
/*!40000 ALTER TABLE `tl_users` ENABLE KEYS */;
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
