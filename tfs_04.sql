-- MySQL dump 10.13  Distrib 5.6.35, for Win32 (AMD64)
--
-- Host: 127.0.0.1    Database: tfs_04
-- ------------------------------------------------------
-- Server version	5.6.35

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `tfs_04`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `tfs_04` /*!40100 DEFAULT CHARACTER SET utf8 */;

USE `tfs_04`;

--
-- Table structure for table `account_viplist`
--

DROP TABLE IF EXISTS `account_viplist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `account_viplist` (
  `account_id` int(11) NOT NULL,
  `world_id` tinyint(4) unsigned NOT NULL DEFAULT '0',
  `player_id` int(11) NOT NULL,
  `description` varchar(128) NOT NULL,
  `icon` int(11) unsigned NOT NULL,
  `notify` tinyint(1) NOT NULL,
  UNIQUE KEY `account_id_2` (`account_id`,`player_id`),
  KEY `account_id` (`account_id`),
  KEY `player_id` (`player_id`),
  KEY `world_id` (`world_id`),
  CONSTRAINT `account_viplist_ibfk_1` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `account_viplist_ibfk_2` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_viplist`
--

LOCK TABLES `account_viplist` WRITE;
/*!40000 ALTER TABLE `account_viplist` DISABLE KEYS */;
/*!40000 ALTER TABLE `account_viplist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accounts`
--

DROP TABLE IF EXISTS `accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `accounts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(32) NOT NULL DEFAULT '',
  `password` varchar(255) NOT NULL,
  `salt` varchar(40) NOT NULL DEFAULT '',
  `premdays` int(11) NOT NULL DEFAULT '0',
  `lastday` int(10) unsigned NOT NULL DEFAULT '0',
  `email` varchar(255) NOT NULL DEFAULT '',
  `key` varchar(32) NOT NULL DEFAULT '0',
  `blocked` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'internal usage',
  `warnings` int(11) NOT NULL DEFAULT '0',
  `group_id` int(11) NOT NULL DEFAULT '1',
  `page_lastday` int(11) NOT NULL,
  `email_new` varchar(255) NOT NULL,
  `email_new_time` int(15) NOT NULL,
  `created` int(11) NOT NULL DEFAULT '0',
  `rlname` varchar(255) NOT NULL DEFAULT '',
  `location` varchar(255) NOT NULL DEFAULT '',
  `page_access` int(11) NOT NULL DEFAULT '0',
  `email_code` varchar(255) NOT NULL DEFAULT '0',
  `next_email` int(11) NOT NULL DEFAULT '0',
  `premium_points` int(11) NOT NULL DEFAULT '0',
  `vote` int(11) NOT NULL,
  `last_post` int(11) NOT NULL DEFAULT '0',
  `flag` varchar(255) NOT NULL,
  `vip_time` int(15) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=7663271 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts`
--

LOCK TABLES `accounts` WRITE;
/*!40000 ALTER TABLE `accounts` DISABLE KEYS */;
INSERT INTO `accounts` VALUES (7663270,'testing','dc724af18fbdd4e59189f5fe768a5f8311527050','',0,0,'brutalberserker@gmail.com','0',0,0,1,0,'',0,0,'','',0,'0',0,0,0,0,'',0);
/*!40000 ALTER TABLE `accounts` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`127.0.0.1`*/ /*!50003 TRIGGER `ondelete_accounts` BEFORE DELETE ON `accounts`
 FOR EACH ROW BEGIN
	DELETE FROM `bans` WHERE `type` IN (3, 4) AND `value` = OLD.`id`;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `bans`
--

DROP TABLE IF EXISTS `bans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `bans` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `type` tinyint(1) NOT NULL COMMENT '1 - ip, 2 - player, 3 - account, 4 - notation',
  `value` int(10) unsigned NOT NULL COMMENT 'ip - ip address, player - player_id, account - account_id, notation - account_id',
  `param` int(10) unsigned NOT NULL COMMENT 'ip - mask, player - type (1 - report, 2 - lock, 3 - ban), account - player, notation - player',
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `expires` int(11) NOT NULL DEFAULT '-1',
  `added` int(10) unsigned NOT NULL,
  `admin_id` int(10) unsigned NOT NULL DEFAULT '0',
  `comment` text NOT NULL,
  `reason` int(10) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `type` (`type`,`value`),
  KEY `active` (`active`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bans`
--

LOCK TABLES `bans` WRITE;
/*!40000 ALTER TABLE `bans` DISABLE KEYS */;
/*!40000 ALTER TABLE `bans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `environment_killers`
--

DROP TABLE IF EXISTS `environment_killers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `environment_killers` (
  `kill_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  KEY `kill_id` (`kill_id`),
  CONSTRAINT `environment_killers_ibfk_1` FOREIGN KEY (`kill_id`) REFERENCES `killers` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `environment_killers`
--

LOCK TABLES `environment_killers` WRITE;
/*!40000 ALTER TABLE `environment_killers` DISABLE KEYS */;
/*!40000 ALTER TABLE `environment_killers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `global_storage`
--

DROP TABLE IF EXISTS `global_storage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `global_storage` (
  `key` varchar(32) NOT NULL,
  `world_id` tinyint(4) unsigned NOT NULL DEFAULT '0',
  `value` text NOT NULL,
  UNIQUE KEY `key` (`key`,`world_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `global_storage`
--

LOCK TABLES `global_storage` WRITE;
/*!40000 ALTER TABLE `global_storage` DISABLE KEYS */;
/*!40000 ALTER TABLE `global_storage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guild_invites`
--

DROP TABLE IF EXISTS `guild_invites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `guild_invites` (
  `player_id` int(11) NOT NULL DEFAULT '0',
  `guild_id` int(11) NOT NULL DEFAULT '0',
  UNIQUE KEY `player_id` (`player_id`,`guild_id`),
  KEY `guild_id` (`guild_id`),
  CONSTRAINT `guild_invites_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE,
  CONSTRAINT `guild_invites_ibfk_2` FOREIGN KEY (`guild_id`) REFERENCES `guilds` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guild_invites`
--

LOCK TABLES `guild_invites` WRITE;
/*!40000 ALTER TABLE `guild_invites` DISABLE KEYS */;
/*!40000 ALTER TABLE `guild_invites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guild_kills`
--

DROP TABLE IF EXISTS `guild_kills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `guild_kills` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `guild_id` int(11) NOT NULL,
  `war_id` int(11) NOT NULL,
  `death_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `guild_id` (`guild_id`),
  KEY `war_id` (`war_id`),
  KEY `death_id` (`death_id`),
  CONSTRAINT `guild_kills_ibfk_1` FOREIGN KEY (`guild_id`) REFERENCES `guilds` (`id`) ON DELETE CASCADE,
  CONSTRAINT `guild_kills_ibfk_2` FOREIGN KEY (`war_id`) REFERENCES `guild_wars` (`id`) ON DELETE CASCADE,
  CONSTRAINT `guild_kills_ibfk_3` FOREIGN KEY (`death_id`) REFERENCES `player_deaths` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guild_kills`
--

LOCK TABLES `guild_kills` WRITE;
/*!40000 ALTER TABLE `guild_kills` DISABLE KEYS */;
/*!40000 ALTER TABLE `guild_kills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guild_ranks`
--

DROP TABLE IF EXISTS `guild_ranks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `guild_ranks` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `guild_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `level` int(11) NOT NULL COMMENT '1 - leader, 2 - vice leader, 3 - member',
  PRIMARY KEY (`id`),
  KEY `guild_id` (`guild_id`),
  CONSTRAINT `guild_ranks_ibfk_1` FOREIGN KEY (`guild_id`) REFERENCES `guilds` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guild_ranks`
--

LOCK TABLES `guild_ranks` WRITE;
/*!40000 ALTER TABLE `guild_ranks` DISABLE KEYS */;
INSERT INTO `guild_ranks` VALUES (1,1,'Leader',3),(2,1,'Vice-Leader',2),(3,1,'Member',1);
/*!40000 ALTER TABLE `guild_ranks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guild_wars`
--

DROP TABLE IF EXISTS `guild_wars`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `guild_wars` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `guild_id` int(11) NOT NULL,
  `enemy_id` int(11) NOT NULL,
  `begin` bigint(20) NOT NULL DEFAULT '0',
  `end` bigint(20) NOT NULL DEFAULT '0',
  `frags` int(10) unsigned NOT NULL DEFAULT '0',
  `payment` bigint(20) unsigned NOT NULL DEFAULT '0',
  `guild_kills` int(10) unsigned NOT NULL DEFAULT '0',
  `enemy_kills` int(10) unsigned NOT NULL DEFAULT '0',
  `status` tinyint(1) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `status` (`status`),
  KEY `guild_id` (`guild_id`),
  KEY `enemy_id` (`enemy_id`),
  CONSTRAINT `guild_wars_ibfk_1` FOREIGN KEY (`guild_id`) REFERENCES `guilds` (`id`) ON DELETE CASCADE,
  CONSTRAINT `guild_wars_ibfk_2` FOREIGN KEY (`enemy_id`) REFERENCES `guilds` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guild_wars`
--

LOCK TABLES `guild_wars` WRITE;
/*!40000 ALTER TABLE `guild_wars` DISABLE KEYS */;
/*!40000 ALTER TABLE `guild_wars` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guilds`
--

DROP TABLE IF EXISTS `guilds`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `guilds` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `world_id` tinyint(4) unsigned NOT NULL DEFAULT '0',
  `name` varchar(255) NOT NULL,
  `ownerid` int(11) NOT NULL,
  `creationdata` int(11) NOT NULL,
  `checkdata` int(11) NOT NULL,
  `motd` varchar(255) NOT NULL,
  `balance` bigint(20) unsigned NOT NULL DEFAULT '0',
  `description` text NOT NULL,
  `logo_gfx_name` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`,`world_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guilds`
--

LOCK TABLES `guilds` WRITE;
/*!40000 ALTER TABLE `guilds` DISABLE KEYS */;
INSERT INTO `guilds` VALUES (1,0,'michumichu',7,1396134992,0,'',0,'New guild. Leader must edit this text :)','');
/*!40000 ALTER TABLE `guilds` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`127.0.0.1`*/ /*!50003 TRIGGER `oncreate_guilds` AFTER INSERT ON `guilds`
 FOR EACH ROW BEGIN
	INSERT INTO `guild_ranks` (`name`, `level`, `guild_id`) VALUES ('Leader', 3, NEW.`id`);
	INSERT INTO `guild_ranks` (`name`, `level`, `guild_id`) VALUES ('Vice-Leader', 2, NEW.`id`);
	INSERT INTO `guild_ranks` (`name`, `level`, `guild_id`) VALUES ('Member', 1, NEW.`id`);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`127.0.0.1`*/ /*!50003 TRIGGER `ondelete_guilds` BEFORE DELETE ON `guilds`
 FOR EACH ROW BEGIN
	UPDATE `players` SET `guildnick` = '', `rank_id` = 0 WHERE `rank_id` IN (SELECT `id` FROM `guild_ranks` WHERE `guild_id` = OLD.`id`);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `house_auctions`
--

DROP TABLE IF EXISTS `house_auctions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `house_auctions` (
  `house_id` int(10) unsigned NOT NULL,
  `world_id` tinyint(4) unsigned NOT NULL DEFAULT '0',
  `player_id` int(11) NOT NULL,
  `bid` int(10) unsigned NOT NULL DEFAULT '0',
  `limit` int(10) unsigned NOT NULL DEFAULT '0',
  `endtime` bigint(20) unsigned NOT NULL DEFAULT '0',
  UNIQUE KEY `house_id` (`house_id`,`world_id`),
  KEY `player_id` (`player_id`),
  CONSTRAINT `house_auctions_ibfk_1` FOREIGN KEY (`house_id`, `world_id`) REFERENCES `houses` (`id`, `world_id`) ON DELETE CASCADE,
  CONSTRAINT `house_auctions_ibfk_2` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `house_auctions`
--

LOCK TABLES `house_auctions` WRITE;
/*!40000 ALTER TABLE `house_auctions` DISABLE KEYS */;
/*!40000 ALTER TABLE `house_auctions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `house_data`
--

DROP TABLE IF EXISTS `house_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `house_data` (
  `house_id` int(10) unsigned NOT NULL,
  `world_id` tinyint(4) unsigned NOT NULL DEFAULT '0',
  `data` longblob NOT NULL,
  UNIQUE KEY `house_id` (`house_id`,`world_id`),
  CONSTRAINT `house_data_ibfk_1` FOREIGN KEY (`house_id`, `world_id`) REFERENCES `houses` (`id`, `world_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `house_data`
--

LOCK TABLES `house_data` WRITE;
/*!40000 ALTER TABLE `house_data` DISABLE KEYS */;
/*!40000 ALTER TABLE `house_data` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `house_lists`
--

DROP TABLE IF EXISTS `house_lists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `house_lists` (
  `house_id` int(10) unsigned NOT NULL,
  `world_id` tinyint(4) unsigned NOT NULL DEFAULT '0',
  `listid` int(11) NOT NULL,
  `list` text NOT NULL,
  UNIQUE KEY `house_id` (`house_id`,`world_id`,`listid`),
  CONSTRAINT `house_lists_ibfk_1` FOREIGN KEY (`house_id`, `world_id`) REFERENCES `houses` (`id`, `world_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `house_lists`
--

LOCK TABLES `house_lists` WRITE;
/*!40000 ALTER TABLE `house_lists` DISABLE KEYS */;
/*!40000 ALTER TABLE `house_lists` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `houses`
--

DROP TABLE IF EXISTS `houses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `houses` (
  `id` int(10) unsigned NOT NULL,
  `world_id` tinyint(4) unsigned NOT NULL DEFAULT '0',
  `owner` int(11) NOT NULL,
  `paid` int(10) unsigned NOT NULL DEFAULT '0',
  `warnings` int(11) NOT NULL DEFAULT '0',
  `lastwarning` int(10) unsigned NOT NULL DEFAULT '0',
  `name` varchar(255) NOT NULL,
  `town` int(10) unsigned NOT NULL DEFAULT '0',
  `size` int(10) unsigned NOT NULL DEFAULT '0',
  `price` int(10) unsigned NOT NULL DEFAULT '0',
  `rent` int(10) unsigned NOT NULL DEFAULT '0',
  `doors` int(10) unsigned NOT NULL DEFAULT '0',
  `beds` int(10) unsigned NOT NULL DEFAULT '0',
  `tiles` int(10) unsigned NOT NULL DEFAULT '0',
  `guild` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `clear` tinyint(1) unsigned NOT NULL DEFAULT '0',
  UNIQUE KEY `id` (`id`,`world_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `houses`
--

LOCK TABLES `houses` WRITE;
/*!40000 ALTER TABLE `houses` DISABLE KEYS */;
INSERT INTO `houses` VALUES (1,0,0,0,0,0,'Rhyves Flats 14',2,14,25000,0,2,2,25,0,0),(2,0,0,0,0,0,'Rhyves Flats 15',2,16,27000,0,2,2,27,0,0),(3,0,0,0,0,0,'Rhyves Flats 16',2,10,20000,0,3,2,20,0,0),(4,0,0,0,0,0,'Baraganor Boulevard 1',3,27,41000,0,2,2,41,0,0),(5,0,0,0,0,0,'Saund Top 1',5,13,24000,0,2,2,24,0,0),(6,0,0,0,0,0,'Kazgal Close 1',3,32,43000,0,2,2,43,0,0),(7,0,0,0,0,0,'Tower Flat',2,10,19000,0,2,2,19,0,0),(8,0,0,0,0,0,'Castle Street 1',2,26,40000,0,4,2,40,0,0),(9,0,0,0,0,0,'Seaview 2',2,36,59000,0,5,4,59,0,0),(10,0,0,0,0,0,'Seaview 1',2,26,40000,0,4,2,40,0,0),(11,0,0,0,0,0,'Hill Hut 1',2,23,35000,0,2,2,35,0,0),(12,0,0,0,0,0,'Hill Hut 2',2,23,35000,0,3,2,35,0,0),(13,0,0,0,0,0,'Farm Lane 1',2,16,31000,0,2,2,31,0,0),(14,0,0,0,0,0,'Farm Lane 2',2,30,54000,0,6,2,54,0,0),(15,0,0,0,0,0,'Church Avenue 1',2,18,29000,0,2,2,29,0,0),(16,0,0,0,0,0,'Church Avenue 2',2,18,29000,0,2,2,29,0,0),(17,0,0,0,0,0,'Church Avenue 3',2,34,49000,0,3,2,49,0,0),(18,0,0,0,0,0,'Church Avenue 4',2,23,36000,0,2,2,36,0,0),(19,0,0,0,0,0,'Church Avenue 5',2,16,28000,0,1,2,28,0,0),(20,0,0,0,0,0,'Church Avenue 7',2,20,32000,0,2,2,32,0,0),(21,0,0,0,0,0,'Edron 21',9,67,91000,0,3,4,91,0,0),(22,0,0,0,0,0,'Edron 22',9,74,91000,0,3,4,91,0,0),(23,0,0,0,0,0,'City Walls 1',2,26,36000,0,3,2,36,0,0),(24,0,0,0,0,0,'City Walls 2',2,26,36000,0,1,2,36,0,0),(25,0,0,0,0,0,'City Walls 3',2,36,46000,0,1,2,46,0,0),(26,0,0,0,0,0,'City Walls 4',2,36,46000,0,1,2,46,0,0),(27,0,0,0,0,0,'Hilltop 1',2,28,42000,0,3,2,42,0,0),(28,0,0,0,0,0,'Hilltop 2',2,33,48000,0,4,2,48,0,0),(29,0,0,0,0,0,'Hilltop 3',2,42,62000,0,4,2,62,0,0),(30,0,0,0,0,0,'Hilltop Hall',2,159,242000,0,10,4,242,0,0),(31,0,0,0,0,0,'Rhyves Flats 1',2,10,20000,0,2,2,20,0,0),(32,0,0,0,0,0,'Rhyves Flats 2',2,10,20000,0,2,2,20,0,0),(33,0,0,0,0,0,'Rhyves Flats 3',2,10,20000,0,2,2,20,0,0),(34,0,0,0,0,0,'Rhyves Flats 4',2,10,20000,0,1,2,20,0,0),(35,0,0,0,0,0,'Rhyves Flats 5',2,10,19000,0,1,2,19,0,0),(36,0,0,0,0,0,'Rhyves Flats 6',2,10,19000,0,1,2,19,0,0),(37,0,0,0,0,0,'Rhyves Flats 7',2,10,19000,0,1,2,19,0,0),(38,0,0,0,0,0,'Rhyves Flats 8',2,10,20000,0,2,2,20,0,0),(39,0,0,0,0,0,'Rhyves Flats 9',2,10,19000,0,2,2,19,0,0),(40,0,0,0,0,0,'Rhyves Flats 10',2,10,19000,0,1,2,19,0,0),(41,0,0,0,0,0,'Rhyves Flats 11',2,10,19000,0,1,2,19,0,0),(42,0,0,0,0,0,'Rhyves Flats 13',2,13,24000,0,1,2,24,0,0),(43,0,0,0,0,0,'Rhyves Flats 12',2,10,20000,0,2,2,20,0,0),(44,0,0,0,0,0,'Baraganor Boulevard 2',3,31,46000,0,2,2,46,0,0),(45,0,0,0,0,0,'Baraganor Boulevard 3',3,31,44000,0,2,2,44,0,0),(46,0,0,0,0,0,'Baraganor Boulevard 4',3,27,41000,0,2,2,41,0,0),(47,0,0,0,0,0,'Baraganor Boulevard 5',3,27,41000,0,2,2,41,0,0),(48,0,0,0,0,0,'Baraganor Boulevard 6',3,27,41000,0,2,2,41,0,0),(49,0,0,0,0,0,'Baraganor Boulevard 7',3,32,43000,0,2,2,43,0,0),(50,0,0,0,0,0,'Baraganor Boulevard 8',3,32,47000,0,2,2,47,0,0),(51,0,0,0,0,0,'Kazgal Close 2',3,31,42000,0,2,2,42,0,0),(52,0,0,0,0,0,'Kazgal Close 3',3,31,42000,0,2,2,42,0,0),(53,0,0,0,0,0,'Kazgal Close 4',3,32,44000,0,2,2,44,0,0),(54,0,0,0,0,0,'Kazgal Close 5',3,32,43000,0,2,2,43,0,0),(55,0,0,0,0,0,'Kazgal Close6',3,32,43000,0,2,2,43,0,0),(56,0,0,0,0,0,'Kazgal Close 7',3,32,43000,0,2,2,43,0,0),(57,0,0,0,0,0,'Kazgal Close 8',3,32,43000,0,2,2,43,0,0),(58,0,0,0,0,0,'Hammersmith Hall',3,166,278000,0,0,8,278,0,0),(59,0,0,0,0,0,'Varnack\'s Cavern',3,187,289000,0,0,8,289,0,0),(60,0,0,0,0,0,'Saund Street 1',5,10,20000,0,1,2,20,0,0),(61,0,0,0,0,0,'Saund Street 2',5,14,25000,0,2,2,25,0,0),(62,0,0,0,0,0,'Saund Street 3',5,10,19000,0,2,2,19,0,0),(63,0,0,0,0,0,'Saund Street 4',5,14,25000,0,2,2,25,0,0),(64,0,0,0,0,0,'Saund Street 5',5,10,19000,0,1,2,19,0,0),(65,0,0,0,0,0,'Saund Top 2',5,14,24000,0,2,2,24,0,0),(66,0,0,0,0,0,'Saund Top 3',5,11,24000,0,3,4,24,0,0),(67,0,0,0,0,0,'Dock Street 1',4,18,30000,0,3,2,30,0,0),(68,0,0,0,0,0,'Dock Street 2',4,19,35000,0,1,2,35,0,0),(69,0,0,0,0,0,'Dock Street 3',4,42,68000,0,3,2,68,0,0),(70,0,0,0,0,0,'Nomad Hill 1',4,14,27000,0,3,2,27,0,0),(71,0,0,0,0,0,'Nomad Hill 2',4,16,31000,0,3,2,31,0,0),(72,0,0,0,0,0,'Nomad Hill 3',4,22,52000,0,6,4,52,0,0),(73,0,0,0,0,0,'Great Hall 1',4,22,38000,0,1,2,38,0,0),(74,0,0,0,0,0,'Great Hall 2',4,24,43000,0,1,4,43,0,0),(75,0,0,0,0,0,'Tarat Road 1',4,23,36000,0,1,2,36,0,0),(76,0,0,0,0,0,'Temple Terrace 1',4,33,47000,0,2,2,47,0,0),(77,0,0,0,0,0,'Temple Terrace 2',4,29,41000,0,2,2,41,0,0),(78,0,0,0,0,0,'Temple Terrace 3',4,30,41000,0,1,2,41,0,0),(79,0,0,0,0,0,'Tarat Road 2',4,23,36000,0,1,2,36,0,0),(80,0,0,0,0,0,'Tarat Road 3',4,31,49000,0,1,2,49,0,0),(81,0,0,0,0,0,'Tarat Road 4',4,19,35000,0,1,2,35,0,0),(82,0,0,0,0,0,'Tarat Road 6',4,44,68000,0,4,4,68,0,0),(83,0,0,0,0,0,'Tarat Road 7',4,13,24000,0,1,2,24,0,0),(84,0,0,0,0,0,'Tarat Road 8',4,26,39000,0,3,2,39,0,0),(85,0,0,0,0,0,'Tarat Road 9',4,20,35000,0,2,4,35,0,0),(86,0,0,0,0,0,'Smith Lane 1',4,23,36000,0,1,2,36,0,0),(87,0,0,0,0,0,'Smith Lane 2',4,28,42000,0,1,2,42,0,0),(88,0,0,0,0,0,'Smith Lane 3',4,32,49000,0,1,4,49,0,0),(89,0,0,0,0,0,'Smith Lane 4',4,26,40000,0,1,2,40,0,0),(90,0,0,0,0,0,'Smith Lane 5',4,18,30000,0,1,2,30,0,0),(91,0,0,0,0,0,'Smith Lane 6',4,24,44000,0,3,4,44,0,0),(92,0,0,0,0,0,'Smith Lane 7',4,26,44000,0,2,2,44,0,0),(93,0,0,0,0,0,'Smith Lane Shop',4,28,52000,0,3,2,52,0,0),(94,0,0,0,0,0,'Snowcapped Street 1',4,23,35000,0,3,2,35,0,0),(95,0,0,0,0,0,'Snowcapped Street 2',4,18,30000,0,2,2,30,0,0),(96,0,0,0,0,0,'Snowcapped Street 3',4,18,30000,0,3,2,30,0,0),(97,0,0,0,0,0,'Wall Flat 1',4,13,27000,0,1,2,27,0,0),(98,0,0,0,0,0,'Wall Flat 2',4,13,27000,0,2,2,27,0,0),(99,0,0,0,0,0,'Wall Flat 3',4,27,49000,0,1,2,49,0,0),(100,0,0,0,0,0,'Wall Flat 4',4,10,19000,0,0,2,19,0,0),(101,0,0,0,0,0,'Farm Lane 3',2,24,40000,0,1,4,40,0,0),(102,0,0,0,0,0,'Farm Lane 4',2,30,54000,0,3,2,54,0,0),(103,0,0,0,0,0,'The Square 1',2,22,35000,0,2,2,35,0,0),(104,0,0,0,0,0,'The Square 2 (Shop)',2,26,52000,0,3,4,52,0,0),(105,0,0,0,0,0,'Central Hall',2,163,236000,0,8,16,236,0,0),(106,0,0,0,0,0,'The Square 3',2,18,29000,0,2,2,29,0,0),(107,0,0,0,0,0,'The Square 4 (Shop)',2,33,61000,0,3,2,61,0,0),(108,0,0,0,0,0,'Church Avenue 6',2,20,35000,0,2,2,35,0,0),(109,0,0,0,0,0,'Castle Street 2',2,23,36000,0,3,2,36,0,0),(110,0,0,0,0,0,'Castle Street 3',2,24,41000,0,4,2,41,0,0),(111,0,0,0,0,0,'Armory Flat 1',2,20,35000,0,1,4,35,0,0),(112,0,0,0,0,0,'Armory Flat 2',2,20,35000,0,2,2,35,0,0),(113,0,0,0,0,0,'Ab\'dendriel 8',3,7,10000,0,1,2,10,0,0),(114,0,0,0,0,0,'Ab\'dendriel 9',3,10,13000,0,1,2,13,0,0),(115,0,0,0,0,0,'Ab\'dendriel 10',3,10,18000,0,1,2,18,0,0),(116,0,0,0,0,0,'Ab\'dendriel 11',3,6,11000,0,1,2,11,0,0),(117,0,0,0,0,0,'Ab\'dendriel 12',3,10,18000,0,1,2,18,0,0),(118,0,0,0,0,0,'Ab\'dendriel 13',3,6,13000,0,1,2,13,0,0),(119,0,0,0,0,0,'Ab\'dendriel 14',3,10,14000,0,1,2,14,0,0),(120,0,0,0,0,0,'Ab\'dendriel 15',3,6,11000,0,1,2,11,0,0),(121,0,0,0,0,0,'Ab\'dendriel 16',3,10,18000,0,1,2,18,0,0),(122,0,0,0,0,0,'Ab\'dendriel 17',3,6,13000,0,1,2,13,0,0),(123,0,0,0,0,0,'Ab\'dendriel 18',3,10,17000,0,1,2,17,0,0),(124,0,0,0,0,0,'Ab\'dendriel 19',3,12,22000,0,1,4,22,0,0),(125,0,0,0,0,0,'Ab\'dendriel 20',3,12,19000,0,1,2,19,0,0),(126,0,0,0,0,0,'Ab\'dendriel 21',3,12,22000,0,1,4,22,0,0),(127,0,0,0,0,0,'Ab\'dendriel 22',3,12,19000,0,1,4,19,0,0),(128,0,0,0,0,0,'Ab\'dendriel 23',3,21,33000,0,1,6,33,0,0),(129,0,0,0,0,0,'Ab\'dendriel 24',3,12,19000,0,1,4,19,0,0),(130,0,0,0,0,0,'Ab\'dendriel 25',3,10,17000,0,1,2,17,0,0),(131,0,0,0,0,0,'Ab\'dendriel 26',3,21,30000,0,1,4,30,0,0),(132,0,0,0,0,0,'Ab\'dendriel 27',3,12,21000,0,1,4,21,0,0),(133,0,0,0,0,0,'Ab\'dendriel 28',3,19,30000,0,1,6,30,0,0),(134,0,0,0,0,0,'Ab\'dendriel 29',3,16,25000,0,1,4,25,0,0),(135,0,0,0,0,0,'Ab\'dendriel 30',3,20,29000,0,1,4,29,0,0),(136,0,0,0,0,0,'Ab\'dendriel 31',3,24,36000,0,1,6,36,0,0),(137,0,0,0,0,0,'Ab\'dendriel 32',3,11,17000,0,1,4,17,0,0),(138,0,0,0,0,0,'Ab\'dendriel 33',3,11,16000,0,1,4,16,0,0),(139,0,0,0,0,0,'Ab\'dendriel 34',3,17,25000,0,1,4,25,0,0),(140,0,0,0,0,0,'Ab\'dendriel 35',3,14,25000,0,1,4,25,0,0),(141,0,0,0,0,0,'Ab\'dendriel 36',3,21,31000,0,1,4,31,0,0),(142,0,0,0,0,0,'Ab\'dendriel 37',3,24,31000,0,1,2,31,0,0),(143,0,0,0,0,0,'Ab\'dendriel 38',3,9,16000,0,1,2,16,0,0),(144,0,0,0,0,0,'Ab\'dendriel 39',3,16,24000,0,1,4,24,0,0),(145,0,0,0,0,0,'Ab\'dendriel 40',3,14,20000,0,0,2,20,0,0),(146,0,0,0,0,0,'Ab\'dendriel 41',3,18,33000,0,3,2,33,0,0),(147,0,0,0,0,0,'Ab\'dendriel 42',3,6,12000,0,1,2,12,0,0),(148,0,0,0,0,0,'Svargrond Skim I',0,5,7000,0,0,2,20,0,0),(149,0,0,0,0,0,'Svargrond Skim J',0,7,8000,0,0,1,14,0,0),(150,0,0,0,0,0,'Svargrond House MI',0,14,15000,0,0,1,25,0,0),(151,0,0,0,0,0,'Svargrond House IO',0,57,60000,0,1,3,89,0,0),(152,0,0,0,0,0,'Svargrond House ImK',0,29,31000,0,2,2,50,0,0),(153,0,0,0,0,0,'Comarca Subun',0,59,61000,0,1,2,90,0,0),(154,0,0,0,0,0,'Comarca Subdo',0,43,45000,0,1,2,81,0,0),(155,0,0,0,0,0,'Ab\'dendriel 50',3,10,16000,0,1,2,16,0,0),(156,0,0,0,0,0,'Comarca Subcu',0,52,54000,0,1,2,72,0,0),(157,0,0,0,0,0,'Comarca Subci',0,41,43000,0,1,2,77,0,0),(158,0,0,0,0,0,'Comarca Subse',0,31,33000,0,1,2,62,0,0),(159,0,0,0,0,0,'Comarca Subsi',0,66,68000,0,1,2,92,0,0),(160,0,0,0,0,0,'Comarca Suboc',0,44,46000,0,1,2,64,0,0),(161,0,0,0,0,0,'Comarca SubNu',0,38,40000,0,1,2,56,0,0),(162,0,0,0,0,0,'Comarca SubDi',0,26,28000,0,1,2,43,0,0),(163,0,0,0,0,0,'Comarca Subon',0,35,35000,0,1,0,48,0,0),(164,0,0,0,0,0,'Unnamed House #164',1,33,35000,0,4,2,51,0,0),(165,0,0,0,0,0,'Unnamed House #165',1,19,20000,0,1,1,24,0,0),(166,0,0,0,0,0,'Unnamed House #166',1,34,37000,0,2,3,65,0,0),(167,0,0,0,0,0,'Comarca SubDie',0,30,33000,0,1,3,49,0,0),(168,0,0,0,0,0,'Unnamed House #168',1,9,9000,0,1,0,11,0,0),(169,0,0,0,0,0,'Ab\'dendriel 64',3,7,14000,0,1,2,14,0,0),(170,0,0,0,0,0,'Ab\'dendriel 65',3,7,10000,0,1,2,10,0,0),(171,0,0,0,0,0,'Ab\'dendriel 66',3,7,10000,0,1,2,10,0,0),(172,0,0,0,0,0,'Ab\'dendriel 67',3,7,10000,0,1,2,10,0,0),(173,0,0,0,0,0,'Ab\'dendriel 68',3,7,10000,0,1,2,10,0,0),(174,0,0,0,0,0,'Ab\'dendriel 69',3,7,10000,0,1,2,10,0,0),(175,0,0,0,0,0,'Ab\'dendriel 70',3,7,10000,0,1,2,10,0,0),(176,0,0,0,0,0,'Ab\'dendriel 71',3,7,10000,0,1,2,10,0,0),(177,0,0,0,0,0,'Ab\'dendriel 72',3,7,10000,0,1,2,10,0,0),(178,0,0,0,0,0,'Ab\'dendriel Guild House 1',3,263,331000,0,11,20,331,0,0),(179,0,0,0,0,0,'Ab\'dendriel Guild House 2',3,426,501000,0,21,36,501,0,0),(180,0,0,0,0,0,'Unnamed House #180',8,121,123000,0,4,2,145,0,0),(181,0,0,0,0,0,'Unnamed House #181',8,69,71000,0,3,2,86,0,0),(182,0,0,0,0,0,'Unnamed House #182',8,79,82000,0,4,3,105,0,0),(183,0,0,0,0,0,'Unnamed House #183',8,35,36000,0,2,1,45,0,0),(184,0,0,0,0,0,'Kazordoon 5',4,7,15000,0,1,2,15,0,0),(185,0,0,0,0,0,'Unnamed House #185',8,18,19000,0,2,1,25,0,0),(186,0,0,0,0,0,'Unnamed House #186',8,83,85000,0,7,2,125,0,0),(187,0,0,0,0,0,'Unnamed House #187',8,125,128000,0,5,3,170,0,0),(188,0,0,0,0,0,'Unnamed House #188',8,32,35000,0,3,3,42,0,0),(189,0,0,0,0,0,'Unnamed House #189',8,44,46000,0,3,2,60,0,0),(190,0,0,0,0,0,'Unnamed House #190',8,34,36000,0,2,2,47,0,0),(191,0,0,0,0,0,'Unnamed House #191',8,36,37000,0,2,1,42,0,0),(192,0,0,0,0,0,'Unnamed House #192',8,102,105000,0,6,3,132,0,0),(193,0,0,0,0,0,'Unnamed House #193',8,89,93000,0,5,4,124,0,0),(194,0,0,0,0,0,'Kazordoon 15',4,7,16000,0,1,2,16,0,0),(195,0,0,0,0,0,'Kazordoon 16',4,4,10000,0,1,2,10,0,0),(196,0,0,0,0,0,'Kazordoon 17',4,7,10000,0,1,2,10,0,0),(197,0,0,0,0,0,'Kazordoon 18',4,7,10000,0,1,2,10,0,0),(198,0,0,0,0,0,'Unnamed House #198',5,23,24000,0,2,1,29,0,0),(199,0,0,0,0,0,'Unnamed House #199',5,21,23000,0,2,2,29,0,0),(200,0,0,0,0,0,'Unnamed House #200',5,19,20000,0,1,1,30,0,0),(201,0,0,0,0,0,'Unnamed House #201',5,16,17000,0,1,1,24,0,0),(202,0,0,0,0,0,'Unnamed House #202',5,23,24000,0,2,1,31,0,0),(203,0,0,0,0,0,'Unnamed House #203',5,20,21000,0,2,1,25,0,0),(204,0,0,0,0,0,'Unnamed House #204',5,20,21000,0,2,1,25,0,0),(205,0,0,0,0,0,'Unnamed House #205',5,14,15000,0,1,1,20,0,0),(206,0,0,0,0,0,'Kazordoon 27',4,4,10000,0,1,2,10,0,0),(207,0,0,0,0,0,'Kazordoon 28',4,7,14000,0,1,2,14,0,0),(208,0,0,0,0,0,'Unnamed House #208',5,10,11000,0,1,1,16,0,0),(209,0,0,0,0,0,'Unnamed House #209',5,10,11000,0,1,1,16,0,0),(210,0,0,0,0,0,'Unnamed House #210',5,21,23000,0,2,2,35,0,0),(211,0,0,0,0,0,'Unnamed House #211',5,23,24000,0,2,1,35,0,0),(212,0,0,0,0,0,'Kazordoon 33',4,16,28000,0,1,4,28,0,0),(213,0,0,0,0,0,'Kazordoon 34',4,16,27000,0,1,3,27,0,0),(214,0,0,0,0,0,'Kazordoon 35',4,16,28000,0,0,4,28,0,0),(215,0,0,0,0,0,'Kazordoon 36',4,16,28000,0,1,4,28,0,0),(216,0,0,0,0,0,'Kazordoon 37',4,18,33000,0,1,6,33,0,0),(217,0,0,0,0,0,'Kazordoon 38',4,23,41000,0,1,6,41,0,0),(218,0,0,0,0,0,'Kazordoon 39',4,20,34000,0,1,6,34,0,0),(219,0,0,0,0,0,'Unnamed House #219',5,10,11000,0,1,1,13,0,0),(220,0,0,0,0,0,'Kazordoon 41',4,4,9000,0,1,2,9,0,0),(221,0,0,0,0,0,'Kazordoon 42',4,4,9000,0,1,2,9,0,0),(222,0,0,0,0,0,'Kazordoon 43',4,4,9000,0,1,2,9,0,0),(223,0,0,0,0,0,'Kazordoon 44',4,4,9000,0,1,2,9,0,0),(224,0,0,0,0,0,'Kazordoon 45',4,4,10000,0,1,2,10,0,0),(225,0,0,0,0,0,'Kazordoon 46',4,4,10000,0,1,2,10,0,0),(226,0,0,0,0,0,'Kazordoon 47',4,4,10000,0,1,2,10,0,0),(227,0,0,0,0,0,'Kazordoon 48',4,4,9000,0,1,2,9,0,0),(228,0,0,0,0,0,'Kazordoon 49',4,11,20000,0,1,4,20,0,0),(229,0,0,0,0,0,'Kazordoon 50',4,4,9000,0,1,2,9,0,0),(230,0,0,0,0,0,'Kazordoon 51',4,4,9000,0,1,2,9,0,0),(231,0,0,0,0,0,'Kazordoon 52',4,4,9000,0,1,2,9,0,0),(232,0,0,0,0,0,'Kazordoon 53',4,4,10000,0,1,2,10,0,0),(233,0,0,0,0,0,'Kazordoon 54',4,14,23000,0,1,2,23,0,0),(234,0,0,0,0,0,'Kazordoon 55',4,14,24000,0,0,2,24,0,0),(235,0,0,0,0,0,'Kazordoon 56',4,14,24000,0,1,2,24,0,0),(236,0,0,0,0,0,'Kazordoon 57',4,14,24000,0,1,2,24,0,0),(237,0,0,0,0,0,'Kazordoon 58',4,14,23000,0,1,2,23,0,0),(238,0,0,0,0,0,'Kazordoon 59',4,14,23000,0,1,2,23,0,0),(239,0,0,0,0,0,'Kazordoon 60',4,30,45000,0,1,6,45,0,0),(240,0,0,0,0,0,'Kazordoon 61',4,30,45000,0,1,6,45,0,0),(241,0,0,0,0,0,'Kazordoon 62',4,30,45000,0,1,6,45,0,0),(242,0,0,0,0,0,'Kazordoon 63',4,34,51000,0,2,6,51,0,0),(243,0,0,0,0,0,'Kazordoon 64',4,21,32000,0,1,4,32,0,0),(244,0,0,0,0,0,'Kazordoon 65',4,21,32000,0,1,4,32,0,0),(245,0,0,0,0,0,'Kazordoon 66',4,21,32000,0,1,4,32,0,0),(246,0,0,0,0,0,'Kazordoon 67',4,21,33000,0,1,4,33,0,0),(247,0,0,0,0,0,'Kazordoon 68',4,16,29000,0,1,4,29,0,0),(248,0,0,0,0,0,'Kazordoon Guild House 1',4,279,345000,0,18,34,345,0,0),(249,0,0,0,0,0,'Unnamed House #249',11,13,14000,0,1,1,18,0,0),(250,0,0,0,0,0,'Kazordoon Guild House 3',4,243,350000,0,15,36,350,0,0),(251,0,0,0,0,0,'Unnamed House #251',11,4,4000,0,1,0,6,0,0),(252,0,0,0,0,0,'Thais 1',5,19,26000,0,2,2,26,0,0),(253,0,0,0,0,0,'Thais 2',5,35,45000,0,3,4,45,0,0),(254,0,0,0,0,0,'Thais 3',5,48,59000,0,4,8,59,0,0),(255,0,0,0,0,0,'Thais 4',5,22,28000,0,1,4,28,0,0),(256,0,0,0,0,0,'Thais 5',5,21,29000,0,1,4,29,0,0),(257,0,0,0,0,0,'Thais 6',5,21,30000,0,1,4,30,0,0),(258,0,0,0,0,0,'Thais 7',5,21,30000,0,1,4,30,0,0),(259,0,0,0,0,0,'Thais 8',5,16,25000,0,1,4,25,0,0),(260,0,0,0,0,0,'Thais 90',5,285,480000,0,21,14,480,0,0),(261,0,0,0,0,0,'Thais 10',5,17,21000,0,1,4,21,0,0),(262,0,0,0,0,0,'Thais 11',5,17,21000,0,1,4,21,0,0),(263,0,0,0,0,0,'Thais 12',5,17,21000,0,1,4,21,0,0),(264,0,0,0,0,0,'Thais 13',5,16,21000,0,1,4,21,0,0),(265,0,0,0,0,0,'Thais 14',5,12,13000,0,1,0,13,0,0),(266,0,0,0,0,0,'Thais 15',5,12,13000,0,1,0,13,0,0),(267,0,0,0,0,0,'Thais 16',5,13,13000,0,1,0,13,0,0),(268,0,0,0,0,0,'Thais 17',5,12,13000,0,1,0,13,0,0),(269,0,0,0,0,0,'Thais 18',5,13,13000,0,1,0,13,0,0),(270,0,0,0,0,0,'Thais 19',5,13,13000,0,1,0,13,0,0),(271,0,0,0,0,0,'Thais 20',5,16,17000,0,1,0,17,0,0),(272,0,0,0,0,0,'Thais 21',5,13,13000,0,1,0,13,0,0),(273,0,0,0,0,0,'Thais 22',5,16,17000,0,1,0,17,0,0),(274,0,0,0,0,0,'Thais 23',5,13,13000,0,1,0,13,0,0),(275,0,0,0,0,0,'Thais 24',5,17,17000,0,1,0,17,0,0),(276,0,0,0,0,0,'Thais 25',5,12,13000,0,1,0,13,0,0),(277,0,0,0,0,0,'Thais 26',5,17,17000,0,1,0,17,0,0),(278,0,0,0,0,0,'Thais 27',5,13,13000,0,1,0,13,0,0),(279,0,0,0,0,0,'Thais 28',5,19,19000,0,1,0,19,0,0),(280,0,0,0,0,0,'Thais 29',5,48,58000,0,5,6,58,0,0),(281,0,0,0,0,0,'Thais 30',5,25,41000,0,1,6,41,0,0),(282,0,0,0,0,0,'Thais 31',5,129,142000,0,4,0,142,0,0),(283,0,0,0,0,0,'Thais 32',5,17,17000,0,1,0,17,0,0),(284,0,0,0,0,0,'Thais 33',5,17,17000,0,1,0,17,0,0),(285,0,0,0,0,0,'Thais 34',5,17,17000,0,1,0,17,0,0),(286,0,0,0,0,0,'Thais 35',5,17,17000,0,1,0,17,0,0),(287,0,0,0,0,0,'Thais 36',5,16,17000,0,1,0,17,0,0),(288,0,0,0,0,0,'Thais 37',5,17,17000,0,1,0,17,0,0),(289,0,0,0,0,0,'Thais 38',5,24,25000,0,1,0,25,0,0),(290,0,0,0,0,0,'Thais 39',5,24,25000,0,1,0,25,0,0),(291,0,0,0,0,0,'Thais 40',5,18,20000,0,2,2,20,0,0),(292,0,0,0,0,0,'Thais 41',5,25,30000,0,2,4,30,1,0),(293,0,0,0,0,0,'Thais 42',5,24,30000,0,2,4,30,0,0),(294,0,0,0,0,0,'Thais 43',5,17,20000,0,2,2,20,0,0),(295,0,0,0,0,0,'Thais 44',5,16,20000,0,2,2,20,0,0),(296,0,0,0,0,0,'Thais 45',5,14,17000,0,1,2,17,0,0),(297,0,0,0,0,0,'Thais 46',5,15,17000,0,1,2,17,0,0),(298,0,0,0,0,0,'Thais 47',5,15,17000,0,1,2,17,0,0),(299,0,0,0,0,0,'Thais 48',5,15,17000,0,1,2,17,0,0),(300,0,0,0,0,0,'Thais 49',5,15,17000,0,1,2,17,0,0),(301,0,0,0,0,0,'Thais 50',5,17,19000,0,1,2,19,0,0),(302,0,0,0,0,0,'Thais 51',5,23,29000,0,2,3,29,0,0),(303,0,0,0,0,0,'Thais 52',5,23,30000,0,2,4,30,0,0),(304,0,0,0,0,0,'Thais 53',5,17,20000,0,2,2,20,0,0),(305,0,0,0,0,0,'Thais 54',5,18,20000,0,2,2,20,0,0),(306,0,0,0,0,0,'Thais 55',5,14,17000,0,1,2,17,0,0),(307,0,0,0,0,0,'Thais 56',5,63,82000,0,7,4,82,0,0),(308,0,0,0,0,0,'Thais 57',5,63,89000,0,7,4,89,0,0),(309,0,0,0,0,0,'Thais 58',5,67,102000,0,7,4,102,0,0),(310,0,0,0,0,0,'Thais 59',5,63,145000,0,7,4,145,0,0),(311,0,0,0,0,0,'Thais 60',5,45,50000,0,2,0,50,0,0),(312,0,0,0,0,0,'Thais 61',5,55,62000,0,1,0,62,0,0),(313,0,0,0,0,0,'Thais 62',5,20,21000,0,1,0,21,0,0),(314,0,0,0,0,0,'Unnamed House #314',13,20,21000,0,2,1,35,0,0),(315,0,0,0,0,0,'Unnamed House #315',13,38,40000,0,2,2,54,0,0),(316,0,0,0,0,0,'Thais 63',5,18,19000,0,1,0,19,0,0),(317,0,0,0,0,0,'Thais 66',5,19,19000,0,1,0,19,0,0),(318,0,0,0,0,0,'Thais 67',5,12,13000,0,1,0,13,0,0),(319,0,0,0,0,0,'Thais 68',5,12,13000,0,1,0,13,0,0),(320,0,0,0,0,0,'Thais 69',5,13,13000,0,1,0,13,0,0),(321,0,0,0,0,0,'Thais 70',5,13,13000,0,1,0,13,0,0),(322,0,0,0,0,0,'Thais 71',5,12,13000,0,1,0,13,0,0),(323,0,0,0,0,0,'Thais 72',5,13,13000,0,1,0,13,0,0),(324,0,0,0,0,0,'Thais 73',5,15,16000,0,1,0,16,0,0),(325,0,0,0,0,0,'Thais 74',5,15,16000,0,1,0,16,0,0),(326,0,0,0,0,0,'Thais 75',5,7,7000,0,1,0,7,0,0),(327,0,0,0,0,0,'Thais 76',5,6,7000,0,1,0,7,0,0),(328,0,0,0,0,0,'Thais 77',5,12,30000,0,1,0,30,0,0),(329,0,0,0,0,0,'Thais 78',5,12,30000,0,1,0,30,0,0),(330,0,0,0,0,0,'Thais 79',5,13,24000,0,1,0,24,0,0),(331,0,0,0,0,0,'Thais 80',5,13,29000,0,1,0,29,0,0),(332,0,0,0,0,0,'Thais 81',5,18,30000,0,1,0,30,0,0),(333,0,0,0,0,0,'Thais 82',5,12,25000,0,1,0,25,0,0),(334,0,0,0,0,0,'Thais 83',5,13,30000,0,1,0,30,0,0),(335,0,0,0,0,0,'Thais 84',5,12,29000,0,1,0,29,0,0),(336,0,0,0,0,0,'Thais 85',5,17,19000,0,1,0,19,0,0),(337,0,0,0,0,0,'Thais 86',5,13,27000,0,1,0,27,0,0),(338,0,0,0,0,0,'Thais 87',5,12,25000,0,1,0,25,0,0),(339,0,0,0,0,0,'Unnamed House #339',15,27,29000,0,1,2,50,0,0),(340,0,0,0,0,0,'Thais 89',5,21,41000,0,2,0,41,0,0),(341,0,0,0,0,0,'Unnamed House #341',15,20,22000,0,1,2,37,0,0),(342,0,0,0,0,0,'Greenshore 1',5,248,325000,0,14,24,325,0,0),(343,0,0,0,0,0,'Greenshore 2',5,129,164000,0,11,19,164,0,0),(344,0,0,0,0,0,'Greenshore 3',5,30,37000,0,1,6,37,0,0),(345,0,0,0,0,0,'Greenshore 4',5,23,37000,0,1,4,37,0,0),(346,0,0,0,0,0,'Greenshore 5',5,24,25000,0,1,0,25,0,0),(347,0,0,0,0,0,'Greenshore 6',5,21,26000,0,0,2,26,0,0),(348,0,0,0,0,0,'Greenshore 7',5,119,146000,0,7,12,146,0,0),(349,0,0,0,0,0,'Greenshore 8',5,18,21000,0,1,2,21,0,0),(350,0,0,0,0,0,'Greenshore 9',5,113,143000,0,8,8,143,0,0),(351,0,0,0,0,0,'Thais 92',5,25,44000,0,2,0,44,0,0),(352,0,0,0,0,0,'Thais 93',5,17,23000,0,2,0,23,0,0),(353,0,0,0,0,0,'Thais 91',5,12,21000,0,0,0,21,0,0),(354,0,0,0,0,0,'Thais 94',5,23,37000,0,2,0,37,0,0),(355,0,0,0,0,0,'Thais 95',5,17,23000,0,2,0,23,0,0),(356,0,0,0,0,0,'Thais 96',5,319,591000,0,17,46,591,0,0),(357,0,0,0,0,0,'Unnamed House #357',11,21,23000,0,4,2,36,0,0),(358,0,0,0,0,0,'Fibula 3',5,111,137000,0,6,14,137,0,0),(359,0,0,0,0,0,'Fibula 4',5,10,18000,0,1,1,18,0,0),(360,0,0,0,0,0,'Fibula 5',5,10,18000,0,1,2,18,0,0),(361,0,0,0,0,0,'Fibula 6',5,20,31000,0,1,4,31,0,0),(362,0,0,0,0,0,'Fibula 7',5,21,29000,0,1,4,29,0,0),(363,0,0,0,0,0,'Fibula 8',5,41,65000,0,1,8,65,0,0),(364,0,0,0,0,0,'Fibula 9',5,520,612000,0,18,52,612,0,0),(365,0,0,0,0,0,'Thais Guild House 1',5,306,361000,0,13,17,361,0,0),(366,0,0,0,0,0,'Thais Guild House 2',5,299,347000,0,20,0,347,0,0),(367,0,0,0,0,0,'Thais Guild House 3',5,317,387000,0,19,46,387,0,0),(368,0,0,0,0,0,'Thais Guild House 4',5,515,640000,0,28,42,640,0,0),(369,0,0,0,0,0,'Thais Guild House 5',5,535,835000,0,38,69,835,0,0),(370,0,0,0,0,0,'Unnamed House #370',16,9,9000,0,2,0,18,0,0),(371,0,0,0,0,0,'Unnamed House #371',16,14,14000,0,2,0,21,0,0),(372,0,0,0,0,0,'Unnamed House #372',16,12,12000,0,2,0,21,0,0),(373,0,0,0,0,0,'Unnamed House #373',16,9,9000,0,2,0,18,0,0),(374,0,0,0,0,0,'Unnamed House #374',16,20,20000,0,2,0,31,0,0),(375,0,0,0,0,0,'Unnamed House #375',16,16,17000,0,1,1,29,0,0),(376,0,0,0,0,0,'Unnamed House #376',1,7,8000,0,1,1,12,0,0),(377,0,0,0,0,0,'Unnamed House #377',1,10,11000,0,1,1,13,0,0),(1252,0,0,0,0,0,'Yalahar 1',1,176,233000,0,4,6,233,0,0),(1253,0,0,0,0,0,'Yalahar 2',1,112,165000,0,4,4,165,0,0),(1254,0,0,0,0,0,'Yalahar Guildhall 2',1,448,751000,0,12,54,751,0,0),(1255,0,0,0,0,0,'Yalahar 3',1,97,139000,0,4,4,139,0,0),(1256,0,0,0,0,0,'Yalahar 4',1,79,114000,0,5,8,114,0,0),(1257,0,0,0,0,0,'Yalahar 5',1,110,159000,0,7,8,159,0,0),(1258,0,0,0,0,0,'Yalahar Guildhall 1',1,414,565000,0,20,62,565,0,0),(1259,0,0,0,0,0,'Yalahar 6',1,133,163000,0,4,4,163,0,0),(1260,0,0,0,0,0,'Yalahar 7',1,120,198000,0,5,8,198,0,0),(1261,0,0,0,0,0,'Yalahar 8',1,87,133000,0,2,4,133,0,0),(1262,0,0,0,0,0,'Yalahar 9',1,113,131000,0,2,4,131,0,0),(1263,0,0,0,0,0,'Yalahar 10',1,129,175000,0,5,4,175,0,0),(1264,0,0,0,0,0,'Yalahar 11',1,235,286000,0,4,8,286,0,0),(1265,0,0,0,0,0,'Yalahar Guildhall 3',1,309,508000,0,21,68,508,0,0),(1266,0,0,0,0,0,'Yalahar 12',1,143,181000,0,3,8,181,0,0),(1267,0,0,0,0,0,'Yalahar 13',1,127,164000,0,4,8,164,0,0),(1268,0,0,0,0,0,'Yalahar 14',1,120,170000,0,6,4,170,0,0),(1269,0,0,0,0,0,'Yalahar 15',1,173,237000,0,7,10,237,0,0),(1270,0,0,0,0,0,'Yalahar 16',1,147,179000,0,8,4,179,0,0),(1271,0,0,0,0,0,'Svargrond House 1',13,12,21000,0,1,4,21,0,0),(1276,0,0,0,0,0,'Svargrond House 3',13,11,25000,0,1,4,25,0,0),(1277,0,0,0,0,0,'Svargrond House 4',13,16,27000,0,1,4,27,0,0),(1278,0,0,0,0,0,'Svargrond House 5',13,51,92000,0,5,8,92,0,0),(1279,0,0,0,0,0,'Svargrond House 6',13,65,91000,0,2,0,91,0,0),(1280,0,0,0,0,0,'Svargrond House 7',13,47,81000,0,4,4,81,0,0),(1281,0,0,0,0,0,'Svargrond House 8',13,77,120000,0,4,6,120,0,0),(1282,0,0,0,0,0,'Svargrond House 9',13,29,51000,0,3,8,51,0,0),(1283,0,0,0,0,0,'Svargrond House 10',13,65,94000,0,3,8,94,0,0),(1284,0,0,0,0,0,'Svargrond House 11',13,233,367000,0,11,48,367,0,0),(1285,0,0,0,0,0,'Svargrond House 12',13,43,66000,0,3,4,66,0,0),(1286,0,0,0,0,0,'Svargrond House 13',13,22,42000,0,2,4,42,0,0),(1288,0,0,0,0,0,'Svargrond House 14',13,20,36000,0,2,2,36,0,0),(1289,0,0,0,0,0,'Svargrond House 15',13,30,44000,0,3,4,44,0,0),(1290,0,0,0,0,0,'Svargrond House 16',13,26,42000,0,2,4,42,0,0),(1291,0,0,0,0,0,'Svargrond House 17',13,59,82000,0,1,6,82,0,0),(1292,0,0,0,0,0,'Svargrond House 18',13,20,33000,0,1,4,33,0,0),(1293,0,0,0,0,0,'Svargrond House 19',13,53,72000,0,4,6,72,0,0),(1294,0,0,0,0,0,'Svargrond House 20',13,81,135000,0,4,6,135,0,0),(1295,0,0,0,0,0,'Svargrond House 21',13,27,50000,0,2,4,50,0,0),(1296,0,0,0,0,0,'Svargrond House 22',13,46,76000,0,4,4,76,0,0),(1297,0,0,0,0,0,'Svargrond House 23',13,17,33000,0,2,2,33,0,0),(1298,0,0,0,0,0,'Svargrond House 24',13,17,33000,0,2,2,33,0,0),(1299,0,0,0,0,0,'Svargrond House 25',13,20,31000,0,1,0,31,0,0),(1300,0,0,0,0,0,'Svargrond House 26',13,27,48000,0,3,4,48,0,0),(1301,0,0,0,0,0,'Svargrond House 27',13,35,57000,0,3,6,57,0,0),(1302,0,0,0,0,0,'Svargrond House 28',13,98,148000,0,5,8,148,0,0),(1303,0,0,0,0,0,'Svargrond House 29',13,16,31000,0,2,2,31,0,0),(1304,0,0,0,0,0,'Svargrond House 30',13,25,52000,0,3,6,52,0,0),(1305,0,0,0,0,0,'Svargrond House 31',13,15,31000,0,2,2,31,0,0),(1306,0,0,0,0,0,'Svargrond House 32',13,34,56000,0,2,4,56,0,0),(1307,0,0,0,0,0,'Svargrond House 33',13,35,54000,0,3,6,54,0,0),(1308,0,0,0,0,0,'Svargrond House 34',13,70,107000,0,5,6,107,0,0),(1309,0,0,0,0,0,'Svargrond House 35',13,83,115000,0,3,6,115,0,0),(1310,0,0,0,0,0,'Svargrond House 36',13,23,47000,0,2,4,47,0,0),(1311,0,0,0,0,0,'Svargrond House 37',13,275,540000,0,15,60,540,0,0),(1312,0,0,0,0,0,'Svargrond House 38',13,20,35000,0,1,4,35,0,0),(1313,0,0,0,0,0,'Svargrond House 39',13,23,42000,0,2,4,42,0,0),(1314,0,0,0,0,0,'Svargrond House 40',13,33,68000,0,3,6,68,0,0),(1315,0,0,0,0,0,'Svargrond House 41',13,27,50000,0,2,4,50,0,0),(1316,0,0,0,0,0,'Svargrond House 42',13,23,43000,0,2,4,43,0,0),(1317,0,0,0,0,0,'Svargrond House 43',13,23,42000,0,2,4,42,0,0),(1318,0,0,0,0,0,'Svargrond House 44',13,22,40000,0,2,4,40,0,0),(1319,0,0,0,0,0,'Svargrond House 45',13,8,21000,0,1,4,21,0,0),(1320,0,0,0,0,0,'Svargrond House 46',13,8,21000,0,1,4,21,0,0),(1323,0,0,0,0,0,'Svargrond House 47',13,10,21000,0,1,2,21,0,0),(1324,0,0,0,0,0,'Svargrond House 48',13,10,17000,0,1,2,17,0,0),(1325,0,0,0,0,0,'Svargrond House 49',13,8,16000,0,1,4,16,0,0),(1327,0,0,0,0,0,'Liberty Bay Flat #1327',12,471,733000,0,9,51,733,0,0),(1329,0,0,0,0,0,'Liberty Bay Flat #1329',12,178,270000,0,6,12,270,0,0),(1330,0,0,0,0,0,'Liberty Bay Flat #1330',12,115,176000,0,2,6,176,0,0),(1331,0,0,0,0,0,'Liberty Bay Flat #1331',12,133,195000,0,4,8,195,0,0),(1332,0,0,0,0,0,'Liberty Bay Flat #1332',12,12,25000,0,0,4,25,0,0),(1333,0,0,0,0,0,'Liberty Bay Flat #1333',12,12,26000,0,0,4,26,0,0),(1334,0,0,0,0,0,'Liberty Bay Flat #1334',12,12,25000,0,0,4,25,0,0),(1335,0,0,0,0,0,'Liberty Bay Flat #1335',12,12,26000,0,0,4,26,0,0),(1336,0,0,0,0,0,'Liberty Bay Flat #1336',12,12,28000,0,0,4,28,0,0),(1337,0,0,0,0,0,'Liberty Bay Flat #1337',12,12,25000,0,0,4,25,0,0),(1338,0,0,0,0,0,'Liberty Bay Flat #1338',12,12,25000,0,1,4,25,0,0),(1339,0,0,0,0,0,'Liberty Bay Flat #1339',12,12,24000,0,1,4,24,0,0),(1340,0,0,0,0,0,'Liberty Bay Flat #1340',12,12,25000,0,1,4,25,0,0),(1341,0,0,0,0,0,'Liberty Bay Flat #1341',12,12,25000,0,1,4,25,0,0),(1342,0,0,0,0,0,'Liberty Bay Flat #1342',12,12,26000,0,1,4,26,0,0),(1343,0,0,0,0,0,'Liberty Bay Flat #1343',12,12,25000,0,1,4,25,0,0),(1344,0,0,0,0,0,'Liberty Bay Flat #1344',12,102,154000,0,3,8,154,0,0),(1345,0,0,0,0,0,'Liberty Bay Flat #1345',12,87,135000,0,4,4,135,0,0),(1346,0,0,0,0,0,'Liberty Bay Flat #1346',12,82,143000,0,5,8,143,0,0),(1349,0,0,0,0,0,'Liberty Bay Flat #1349',12,121,175000,0,3,4,175,0,0),(1351,0,0,0,0,0,'Liberty Bay Flat #1351',12,43,66000,0,2,4,66,0,0),(1353,0,0,0,0,0,'Liberty Bay Flat #1353',12,107,175000,0,5,8,175,0,0),(1354,0,0,0,0,0,'Liberty Bay Flat #1354',12,58,87000,0,3,8,87,0,0),(1355,0,0,0,0,0,'Liberty Bay Flat #1355',12,49,77000,0,1,6,77,0,0),(1356,0,0,0,0,0,'Liberty Bay Flat #1356',12,40,66000,0,1,6,66,0,0),(1357,0,0,0,0,0,'Liberty Bay Flat #1357',12,22,40000,0,1,6,40,0,0),(1358,0,0,0,0,0,'Liberty Bay Flat #1358',12,12,25000,0,0,4,25,0,0),(1359,0,0,0,0,0,'Liberty Bay Flat #1359',12,13,25000,0,1,4,25,0,0),(1361,0,0,0,0,0,'Liberty Bay Flat #1361',12,30,51000,0,1,6,51,0,0),(1362,0,0,0,0,0,'Svargrond Flat 9',13,17,37000,0,2,4,37,0,0),(1364,0,0,0,0,0,'Svargrond Flat 2',13,82,125000,0,4,6,125,0,0),(1365,0,0,0,0,0,'Svargrond Flat 3',13,7,17000,0,1,2,17,0,0),(1366,0,0,0,0,0,'Svargrond Flat 4',13,5,17000,0,1,4,17,0,0),(1367,0,0,0,0,0,'Svargrond Flat 5',13,7,17000,0,1,2,17,0,0),(1368,0,0,0,0,0,'Svargrond Flat 6',13,7,17000,0,1,2,17,0,0),(1372,0,0,0,0,0,'Port Hope Flat 1',10,20,36000,0,1,4,36,0,0),(1373,0,0,0,0,0,'Port Hope Flat 2',10,22,36000,0,1,2,36,0,0),(1374,0,0,0,0,0,'Port Hope Flat 3',10,22,42000,0,1,2,42,0,0),(1375,0,0,0,0,0,'Port Hope Flat 4',10,29,49000,0,2,2,49,0,0),(1378,0,0,0,0,0,'Port Hope Flat 5',10,158,238000,0,2,10,238,0,0),(1383,0,0,0,0,0,'Port Hope Flat 6',10,170,235000,0,5,2,235,0,0),(1384,0,0,0,0,0,'Port Hope\'s Mansion',10,4,12000,0,1,2,12,0,0),(1385,0,0,0,0,0,'Port Hope Flat #1385',10,4,12000,0,1,2,12,0,0),(1386,0,0,0,0,0,'Port Hope Flat #1386',10,4,14000,0,1,2,14,0,0),(1387,0,0,0,0,0,'Port Hope Flat #1387',10,10,25000,0,1,6,25,0,0),(1388,0,0,0,0,0,'Port Hope Flat #1388',10,9,25000,0,1,6,25,0,0),(1389,0,0,0,0,0,'Port Hope Flat #1389',10,13,36000,0,1,12,36,0,0),(1390,0,0,0,0,0,'Port Hope Flat #1390',10,8,16000,0,1,0,16,0,0),(1391,0,0,0,0,0,'Port Hope Flat #1391',10,14,25000,0,1,2,25,0,0),(1392,0,0,0,0,0,'Port Hope Flat #1392',10,6,16000,0,1,2,16,0,0),(1393,0,0,0,0,0,'Port Hope Flat #1393',10,6,16000,0,1,2,16,0,0),(1394,0,0,0,0,0,'Port Hope Flat #1394',10,6,16000,0,1,2,16,0,0),(1395,0,0,0,0,0,'Port Hope Flat #1395',10,32,49000,0,1,4,49,0,0),(1396,0,0,0,0,0,'Port Hope Flat #1396',10,11,25000,0,1,4,25,0,0),(1397,0,0,0,0,0,'Port Hope Flat #1397',10,16,30000,0,1,4,30,0,0),(1398,0,0,0,0,0,'Port Hope Flat #1398',10,21,36000,0,1,4,36,0,0),(1399,0,0,0,0,0,'Port Hope Flat #1399',10,89,141000,0,3,8,141,0,0),(1400,0,0,0,0,0,'Port Hope Flat #1400',10,44,60000,0,1,0,60,0,0),(1401,0,0,0,0,0,'Port Hope Flat #1401',10,16,30000,0,1,4,30,0,0),(1403,0,0,0,0,0,'Port Hope Flat #1403',10,32,54000,0,1,8,54,0,0),(1404,0,0,0,0,0,'Port Hope Flat #1404',10,36,56000,0,1,6,56,0,0),(1405,0,0,0,0,0,'Port Hope Flat #1405',10,10,20000,0,1,2,20,0,0),(1406,0,0,0,0,0,'Port Hope Flat #1406',10,13,24000,0,1,2,24,0,0),(1407,0,0,0,0,0,'Port Hope Flat #1407',10,7,17000,0,1,2,17,0,0),(1408,0,0,0,0,0,'Port Hope Flat #1408',10,66,98000,0,1,6,98,0,0),(1409,0,0,0,0,0,'Port Hope Flat #1409',10,13,25000,0,1,2,25,0,0),(1410,0,0,0,0,0,'Port Hope Flat #1410',10,10,20000,0,1,2,20,0,0),(1411,0,0,0,0,0,'Port Hope Flat #1411',10,25,48000,0,2,4,48,0,0),(1412,0,0,0,0,0,'Port Hope Flat #1412',10,6,15000,0,1,2,15,0,0),(1413,0,0,0,0,0,'Port Hope Flat #1413',10,20,36000,0,1,4,36,0,0),(1414,0,0,0,0,0,'Port Hope Flat #1414',10,23,42000,0,1,6,42,0,0),(1415,0,0,0,0,0,'Port Hope Flat #1415',10,80,142000,0,3,14,142,0,0),(1417,0,0,0,0,0,'Port Hope Flat #1417',10,112,133000,0,3,8,133,0,0),(1418,0,0,0,0,0,'Port Hope Flat #1418',10,44,71000,0,1,6,71,0,0),(1419,0,0,0,0,0,'Port Hope Flat #1419',10,58,95000,0,2,6,95,0,0),(1420,0,0,0,0,0,'Port Hope Flat #1420',10,13,25000,0,1,4,25,0,0),(1421,0,0,0,0,0,'Port Hope Flat #1421',10,13,27000,0,1,4,27,0,0),(1422,0,0,0,0,0,'Port Hope Flat #1422',10,11,25000,0,1,4,25,0,0),(1423,0,0,0,0,0,'Port Hope Flat #1423',10,6,16000,0,1,2,16,0,0),(1424,0,0,0,0,0,'Port Hope Flat #1424',10,39,60000,0,1,2,60,0,0),(1425,0,0,0,0,0,'Port Hope Flat #1425',10,13,25000,0,1,4,25,0,0),(1426,0,0,0,0,0,'Port Hope Flat #1426',10,8,20000,0,1,4,20,0,0),(1427,0,0,0,0,0,'Port Hope Flat #1427',10,16,30000,0,1,4,30,0,0),(1428,0,0,0,0,0,'Port Hope Flat #1428',10,9,20000,0,1,4,20,0,0),(1429,0,0,0,0,0,'Port Hope Flat #1429',10,10,25000,0,1,6,25,0,0),(1430,0,0,0,0,0,'Port Hope Flat #1430',10,10,30000,0,1,10,30,0,0),(1431,0,0,0,0,0,'Port Hope Flat #1431',10,2,10000,0,1,2,10,0,0),(1432,0,0,0,0,0,'Port Hope Flat #1432',10,4,13000,0,1,2,13,0,0),(1433,0,0,0,0,0,'Port Hope Flat #1433',10,4,16000,0,1,4,16,0,0),(1434,0,0,0,0,0,'Port Hope Flat #1434',10,6,11000,0,1,2,11,0,0),(1435,0,0,0,0,0,'Port Hope Flat #1435',10,6,11000,0,1,2,11,0,0),(1436,0,0,0,0,0,'Port Hope Flat #1436',10,4,12000,0,1,4,12,0,0),(1437,0,0,0,0,0,'Port Hope Flat #1437',10,4,12000,0,1,4,12,0,0),(1438,0,0,0,0,0,'Port Hope Flat #1438',10,27,49000,0,2,4,49,0,0),(1439,0,0,0,0,0,'Port Hope Flat #1439',10,16,30000,0,1,4,30,0,0),(1440,0,0,0,0,0,'Port Hope Flat #1440',10,23,49000,0,2,6,49,0,0),(1443,0,0,0,0,0,'Liberty Bay Flat #1443',12,8,20000,0,1,4,20,0,0),(1445,0,0,0,0,0,'Liberty Bay Flat #1445',12,15,26000,0,1,4,26,0,0),(1446,0,0,0,0,0,'Liberty Bay Flat #1446',12,13,22000,0,2,4,22,0,0),(1447,0,0,0,0,0,'Liberty Bay Flat #1447',12,15,26000,0,1,4,26,0,0),(1448,0,0,0,0,0,'Liberty Bay Flat #1448',12,11,16000,0,1,2,16,0,0),(1449,0,0,0,0,0,'Liberty Bay Flat #1449',12,9,17000,0,1,4,17,0,0),(1450,0,0,0,0,0,'Liberty Bay Flat #1450',12,14,25000,0,2,4,25,0,0),(1451,0,0,0,0,0,'Liberty Bay Flat #1451',12,15,23000,0,1,2,23,0,0),(1452,0,0,0,0,0,'Liberty Bay Flat #1452',12,7,14000,0,1,2,14,0,0),(1453,0,0,0,0,0,'Liberty Bay Flat #1453',12,23,31000,0,2,2,31,0,0),(1454,0,0,0,0,0,'Liberty Bay Flat #1454',12,8,14000,0,1,2,14,0,0),(1455,0,0,0,0,0,'Liberty Bay Flat #1455',12,7,14000,0,1,2,14,0,0),(1456,0,0,0,0,0,'Liberty Bay Flat #1456',12,15,31000,0,1,10,31,0,0),(1457,0,0,0,0,0,'Liberty Bay Flat #1457',12,20,30000,0,2,2,30,0,0),(1458,0,0,0,0,0,'Liberty Bay Flat #1458',12,4,10000,0,1,2,10,0,0),(1459,0,0,0,0,0,'Liberty Bay Flat #1459',12,5,11000,0,1,2,11,0,0),(1460,0,0,0,0,0,'Liberty Bay Flat #1460',12,9,15000,0,1,2,15,0,0),(1461,0,0,0,0,0,'Liberty Bay Flat #1461',12,18,25000,0,2,4,25,0,0),(1462,0,0,0,0,0,'Liberty Bay Flat #1462',12,12,19000,0,1,4,19,0,0),(1463,0,0,0,0,0,'Liberty Bay Flat #1463',12,10,21000,0,1,2,21,0,0),(1464,0,0,0,0,0,'Liberty Bay Flat #1464',12,13,26000,0,1,2,26,0,0),(1465,0,0,0,0,0,'Liberty Bay Flat #1465',12,7,14000,0,1,2,14,0,0),(1466,0,0,0,0,0,'Liberty Bay Flat #1466',12,6,13000,0,1,4,13,0,0),(1467,0,0,0,0,0,'Liberty Bay Flat #1467',12,8,14000,0,1,2,14,0,0),(1468,0,0,0,0,0,'Liberty Bay Flat #1468',12,291,402000,0,12,62,402,0,0),(1469,0,0,0,0,0,'Liberty Bay Flat #1469',12,107,158000,0,5,4,158,0,0),(1578,0,0,0,0,0,'Cormaya House 2',14,4,4000,0,0,0,4,0,0),(1579,0,0,0,0,0,'Cormaya House 3',14,7,13000,0,1,2,13,0,0),(1580,0,0,0,0,0,'Cormaya House 4',14,11,21000,0,1,4,21,0,0),(1582,0,0,0,0,0,'Cormaya House 6',14,7,13000,0,1,2,13,0,0),(1583,0,0,0,0,0,'Cormaya House 7',14,11,21000,0,1,4,21,0,0),(1585,0,0,0,0,0,'Cormaya House 9',14,32,40000,0,1,4,40,0,0),(1587,0,0,0,0,0,'Cormaya House 11',14,0,8000,0,0,0,8,0,0),(1588,0,0,0,0,0,'Cormaya House 12',14,3,9000,0,0,2,9,0,0),(1589,0,0,0,0,0,'Cormaya House 13',14,3,6000,0,0,2,6,0,0),(1590,0,0,0,0,0,'Cormaya House 14',14,10,18000,0,1,2,18,0,0),(1591,0,0,0,0,0,'Cormaya House 15',14,57,85000,0,2,2,85,0,0),(1592,0,0,0,0,0,'Cormaya House 16',14,73,106000,0,2,6,106,0,0),(1593,0,0,0,0,0,'Cormaya House 17',14,38,43000,0,1,4,43,0,0),(1594,0,0,0,0,0,'Cormaya House 18',14,157,263000,0,6,16,263,0,0),(1595,0,0,0,0,0,'Cormaya House 19',14,454,708000,0,16,38,708,0,0),(1596,0,0,0,0,0,'Cormaya House 20',14,3,3000,0,0,0,3,0,0),(1597,0,0,0,0,0,'Cormaya House 21',14,7,13000,0,1,2,13,0,0),(1598,0,0,0,0,0,'Cormaya House 22',14,11,19000,0,1,4,19,0,0),(1600,0,0,0,0,0,'Cormaya House 24',14,7,11000,0,1,2,11,0,0),(1601,0,0,0,0,0,'Cormaya House 25',14,11,22000,0,1,4,22,0,0),(1602,0,0,0,0,0,'Thais Guildhouse 6',5,167,256000,0,9,24,256,0,0),(1603,0,0,0,0,0,'Kazordoon Guild House 2',4,295,352000,0,18,32,352,0,0),(1604,0,0,0,0,0,'Thais 64',5,17,20000,0,1,0,20,0,0),(1605,0,0,0,0,0,'Thais 65',5,21,25000,0,1,0,25,0,0),(1606,0,0,0,0,0,'Darashia Flat #1606',7,101,194000,0,11,6,194,0,0),(1607,0,0,0,0,0,'Darashia Flat #1607',7,14,33000,0,2,4,33,0,0),(1608,0,0,0,0,0,'Darashia Flat #1608',7,68,135000,0,7,4,135,0,0),(1609,0,0,0,0,0,'Darashia Flat #1609',7,54,83000,0,1,2,83,0,0),(1610,0,0,0,0,0,'Darashia Flat #1610',7,48,78000,0,1,4,78,0,0),(1611,0,0,0,0,0,'Darashia Flat #1611',7,68,103000,0,2,4,103,0,0),(1613,0,0,0,0,0,'Darashia Flat #1613',7,95,148000,0,5,4,148,0,0),(1615,0,0,0,0,0,'Darashia Flat #1615',7,56,87000,0,1,4,87,0,0),(1616,0,0,0,0,0,'Darashia Flat #1616',7,20,39000,0,1,4,39,0,0),(1617,0,0,0,0,0,'Darashia Flat #1617',7,22,38000,0,1,2,38,0,0),(1618,0,0,0,0,0,'Darashia Flat #1618',7,52,88000,0,3,6,88,0,0),(1619,0,0,0,0,0,'Darashia Flat #1619',7,23,35000,0,1,2,35,0,0),(1620,0,0,0,0,0,'Darashia Flat #1620',7,22,35000,0,1,2,35,0,0),(1621,0,0,0,0,0,'Darashia Flat #1621',7,22,38000,0,1,2,38,0,0),(1622,0,0,0,0,0,'Darashia Flat #1622',7,23,35000,0,1,2,35,0,0),(1623,0,0,0,0,0,'Darashia Flat #1623',7,36,63000,0,2,6,63,0,0),(1624,0,0,0,0,0,'Darashia Flat #1624',7,24,39000,0,1,0,39,0,0),(1625,0,0,0,0,0,'Darashia Flat #1625',7,40,60000,0,2,2,60,0,0),(1626,0,0,0,0,0,'Darashia Flat #1626',7,23,35000,0,1,2,35,0,0),(1627,0,0,0,0,0,'Darashia Flat #1627',7,23,38000,0,1,2,38,0,0),(1628,0,0,0,0,0,'Darashia Flat #1628',7,34,58000,0,2,4,58,0,0),(1629,0,0,0,0,0,'Darashia Flat #1629',7,22,35000,0,1,2,35,0,0),(1630,0,0,0,0,0,'Darashia Flat #1630',7,33,55000,0,2,4,55,0,0),(1631,0,0,0,0,0,'Darashia Flat #1631',7,69,109000,0,2,4,109,0,0),(1632,0,0,0,0,0,'Darashia Flat #1632',7,61,102000,0,3,4,102,0,0),(1633,0,0,0,0,0,'Darashia Flat #1633',7,207,397000,0,15,32,397,0,0),(1634,0,0,0,0,0,'Darashia Flat #1634',7,177,331000,0,16,20,331,0,0),(1635,0,0,0,0,0,'Darashia Flat #1635',7,20,35000,0,1,4,35,0,0),(1636,0,0,0,0,0,'Darashia Flat #1636',7,22,38000,0,1,2,38,0,0),(1637,0,0,0,0,0,'Darashia Flat #1637',7,33,61000,0,2,4,61,0,0),(1638,0,0,0,0,0,'Darashia Flat #1638',7,20,38000,0,1,4,38,0,0),(1639,0,0,0,0,0,'Darashia Flat #1639',7,34,58000,0,2,4,58,0,0),(1640,0,0,0,0,0,'Darashia Flat #1640',7,22,38000,0,1,2,38,0,0),(1641,0,0,0,0,0,'Darashia Flat #1641',7,22,35000,0,1,2,35,0,0),(1642,0,0,0,0,0,'Darashia Flat #1642',7,23,35000,0,1,2,35,0,0),(1643,0,0,0,0,0,'Darashia Flat #1643',7,10,23000,0,1,2,23,0,0),(1644,0,0,0,0,0,'Darashia Flat #1644',7,25,43000,0,1,4,43,0,0),(1645,0,0,0,0,0,'Darashia Flat #1645',7,10,20000,0,1,2,20,0,0),(1646,0,0,0,0,0,'Darashia Flat #1646',7,26,40000,0,1,2,40,0,0),(1647,0,0,0,0,0,'Darashia Flat #1647',7,21,38000,0,1,4,38,0,0),(1648,0,0,0,0,0,'Darashia Flat #1648',7,21,35000,0,1,4,35,0,0),(1649,0,0,0,0,0,'Darashia Flat #1649',7,22,38000,0,1,2,38,0,0),(1650,0,0,0,0,0,'Darashia Flat #1650',7,56,85000,0,2,4,85,0,0),(1651,0,0,0,0,0,'Darashia Flat #1651',7,22,35000,0,1,2,35,0,0),(1652,0,0,0,0,0,'Darashia Flat #1652',7,40,62000,0,2,2,62,0,0),(1653,0,0,0,0,0,'Darashia Flat #1653',7,54,88000,0,3,4,88,0,0),(1654,0,0,0,0,0,'Darashia Flat #1654',7,37,60000,0,2,4,60,0,0),(1655,0,0,0,0,0,'Darashia Flat #1655',7,22,36000,0,1,2,36,0,0),(1656,0,0,0,0,0,'Darashia Flat #1656',7,26,40000,0,1,2,40,0,0),(1657,0,0,0,0,0,'Darashia Flat #1657',7,10,20000,0,1,2,20,0,0),(1658,0,0,0,0,0,'Darashia Flat #1658',7,25,40000,0,1,4,40,0,0),(1659,0,0,0,0,0,'Darashia Flat #1659',7,14,28000,0,1,2,28,0,0),(1660,0,0,0,0,0,'Darashia Flat #1660',7,22,36000,0,1,2,36,0,0),(1661,0,0,0,0,0,'Darashia Flat #1661',7,14,28000,0,1,2,28,0,0),(1662,0,0,0,0,0,'Darashia Flat #1662',7,22,37000,0,1,2,37,0,0),(1663,0,0,0,0,0,'Darashia Flat #1663',7,10,20000,0,1,2,20,0,0),(1664,0,0,0,0,0,'Darashia Flat #1664',7,44,80000,0,3,8,80,0,0),(1665,0,0,0,0,0,'Darashia Flat #1665',7,23,35000,0,1,2,35,0,0),(1666,0,0,0,0,0,'Darashia Flat #1666',7,47,82000,0,3,6,82,0,0),(1667,0,0,0,0,0,'Darashia Flat #1667',7,21,38000,0,1,4,38,0,0),(1668,0,0,0,0,0,'Darashia Flat #1668',7,36,60000,0,2,4,60,0,0),(1669,0,0,0,0,0,'Darashia Flat #1669',7,32,55000,0,2,4,55,0,0),(1670,0,0,0,0,0,'Darashia Flat #1670',7,37,62000,0,2,4,62,0,0),(1671,0,0,0,0,0,'Darashia Flat #1671',7,34,59000,0,2,4,59,0,0),(1673,0,0,0,0,0,'Darashia Flat #1673',7,52,91000,0,3,4,91,0,0),(1674,0,0,0,0,0,'Darashia Flat #1674',7,22,38000,0,1,2,38,0,0),(1675,0,0,0,0,0,'Darashia Flat #1675',7,37,62000,0,2,4,62,0,0),(1676,0,0,0,0,0,'Darashia Flat #1676',7,38,66000,0,2,4,66,0,0),(1677,0,0,0,0,0,'Darashia Flat #1677',7,50,85000,0,3,8,85,0,0),(1678,0,0,0,0,0,'Darashia Flat #1678',7,23,38000,0,1,2,38,0,0),(1679,0,0,0,0,0,'Darashia Flat #1679',7,48,92000,0,3,10,92,0,0),(1680,0,0,0,0,0,'Darashia Flat #1680',7,22,30000,0,1,2,30,0,0),(1681,0,0,0,0,0,'Darashia Flat #1681',7,37,63000,0,2,4,63,0,0),(1683,0,0,0,0,0,'Darashia Flat #1683',7,32,55000,0,2,4,55,0,0),(1684,0,0,0,0,0,'Darashia Flat #1684',7,34,58000,0,2,4,58,0,0),(1685,0,0,0,0,0,'Darashia Flat #1685',7,38,60000,0,2,4,60,0,0),(1686,0,0,0,0,0,'Ankrahmun Flat #1686',8,17,30000,0,1,2,30,0,0),(1687,0,0,0,0,0,'Ankrahmun Flat #1687',8,13,29000,0,1,2,29,0,0),(1688,0,0,0,0,0,'Ankrahmun Flat #1688',8,18,33000,0,1,2,33,0,0),(1689,0,0,0,0,0,'Ankrahmun Flat #1689',8,20,36000,0,1,4,36,0,0),(1690,0,0,0,0,0,'Ankrahmun Flat #1690',8,31,56000,0,3,6,56,0,0),(1691,0,0,0,0,0,'Ankrahmun Flat #1691',8,14,25000,0,1,2,25,0,0),(1692,0,0,0,0,0,'Ankrahmun Flat #1692',8,21,35000,0,1,4,35,0,0),(1693,0,0,0,0,0,'Ankrahmun Flat #1693',8,31,49000,0,1,4,49,0,0),(1694,0,0,0,0,0,'Ankrahmun Flat #1694',8,99,176000,0,6,20,176,0,0),(1695,0,0,0,0,0,'Ankrahmun Flat #1695',8,8,18000,0,1,2,18,0,0),(1696,0,0,0,0,0,'Ankrahmun Flat #1696',8,8,20000,0,1,2,20,0,0),(1697,0,0,0,0,0,'Ankrahmun Flat #1697',8,8,21000,0,1,2,21,0,0),(1698,0,0,0,0,0,'Ankrahmun Flat #1698',8,8,18000,0,1,2,18,0,0),(1699,0,0,0,0,0,'Ankrahmun Flat #1699',8,13,25000,0,1,2,25,0,0),(1700,0,0,0,0,0,'Ankrahmun Flat #1700',8,25,42000,0,1,4,42,0,0),(1701,0,0,0,0,0,'Ankrahmun Flat #1701',8,21,43000,0,2,4,43,0,0),(1702,0,0,0,0,0,'Ankrahmun Flat #1702',8,41,78000,0,3,6,78,0,0),(1703,0,0,0,0,0,'Ankrahmun Flat #1703',8,6,12000,0,1,2,12,0,0),(1704,0,0,0,0,0,'Ankrahmun Flat #1704',8,6,18000,0,1,2,18,0,0),(1705,0,0,0,0,0,'Ankrahmun Flat #1705',8,4,15000,0,1,2,15,0,0),(1706,0,0,0,0,0,'Ankrahmun Flat #1706',8,5,15000,0,1,2,15,0,0),(1708,0,0,0,0,0,'Ankrahmun Flat #1708',8,34,62000,0,3,8,62,0,0),(1710,0,0,0,0,0,'Ankrahmun Flat #1710',8,32,54000,0,2,6,54,0,0),(1711,0,0,0,0,0,'Ankrahmun Flat #1711',8,43,78000,0,4,8,78,0,0),(1712,0,0,0,0,0,'Ankrahmun Flat #1712',8,51,86000,0,4,6,86,0,0),(1713,0,0,0,0,0,'Ankrahmun Flat #1713',8,27,40000,0,1,4,40,0,0),(1714,0,0,0,0,0,'Ankrahmun Flat #1714',8,27,42000,0,1,4,42,0,0),(1715,0,0,0,0,0,'Ankrahmun Flat #1715',8,19,30000,0,1,2,30,0,0),(1716,0,0,0,0,0,'Ankrahmun Flat #1716',8,18,33000,0,1,2,33,0,0),(1717,0,0,0,0,0,'Ankrahmun Flat #1717',8,22,36000,0,1,4,36,0,0),(1718,0,0,0,0,0,'Ankrahmun Flat #1718',8,17,33000,0,1,4,33,0,0),(1719,0,0,0,0,0,'Ankrahmun Flat #1719',8,17,27000,0,1,2,27,0,0),(1720,0,0,0,0,0,'Ankrahmun Flat #1720',8,0,3000,0,0,0,3,0,0),(1721,0,0,0,0,0,'Ankrahmun Flat #1721',8,13,24000,0,1,2,24,0,0),(1722,0,0,0,0,0,'Ankrahmun Flat #1722',8,24,39000,0,1,0,39,0,0),(1723,0,0,0,0,0,'Ankrahmun Flat #1723',8,21,39000,0,1,6,39,0,0),(1724,0,0,0,0,0,'Ankrahmun Flat #1724',8,30,52000,0,1,6,52,0,0),(1725,0,0,0,0,0,'Ankrahmun Flat #1725',8,32,49000,0,1,4,49,0,0),(1726,0,0,0,0,0,'Ankrahmun Flat #1726',8,33,49000,0,1,2,49,0,0),(1727,0,0,0,0,0,'Ankrahmun Flat #1727',8,33,49000,0,1,4,49,0,0),(1728,0,0,0,0,0,'Ankrahmun Flat #1728',8,22,36000,0,1,2,36,0,0),(1729,0,0,0,0,0,'Ankrahmun Flat #1729',8,21,36000,0,1,4,36,0,0),(1730,0,0,0,0,0,'Ankrahmun Flat #1730',8,14,28000,0,1,2,28,0,0),(1731,0,0,0,0,0,'Ankrahmun Flat #1731',8,31,50000,0,1,4,50,0,0),(1732,0,0,0,0,0,'Ankrahmun Flat #1732',8,15,25000,0,1,2,25,0,0),(1733,0,0,0,0,0,'Ankrahmun Flat #1733',8,22,39000,0,1,4,39,0,0),(1734,0,0,0,0,0,'Ankrahmun Flat #1734',8,14,25000,0,1,2,25,0,0),(1735,0,0,0,0,0,'Ankrahmun Flat #1735',8,14,25000,0,1,2,25,0,0),(1736,0,0,0,0,0,'Ankrahmun Flat #1736',8,13,23000,0,1,4,23,0,0),(1737,0,0,0,0,0,'Ankrahmun Flat #1737',8,12,30000,0,1,4,30,0,0),(1738,0,0,0,0,0,'Ankrahmun Flat #1738',8,17,33000,0,1,2,33,0,0),(1739,0,0,0,0,0,'Ankrahmun Flat #1739',8,17,30000,0,1,4,30,0,0),(1740,0,0,0,0,0,'Ankrahmun Flat #1740',8,31,46000,0,2,0,46,0,0),(1741,0,0,0,0,0,'Ankrahmun Flat #1741',8,13,31000,0,1,6,31,0,0),(1742,0,0,0,0,0,'Ankrahmun Flat #1742',8,14,25000,0,1,2,25,0,0),(1743,0,0,0,0,0,'Ankrahmun Flat #1743',8,28,48000,0,2,4,48,0,0),(1744,0,0,0,0,0,'Ankrahmun Flat #1744',8,15,25000,0,1,2,25,0,0),(1745,0,0,0,0,0,'Ankrahmun Flat #1745',8,76,129000,0,3,16,129,0,0),(1746,0,0,0,0,0,'Ankrahmun Flat #1746',8,25,49000,0,2,4,49,0,0),(1747,0,0,0,0,0,'Ankrahmun Flat #1747',8,15,28000,0,1,2,28,0,0),(1748,0,0,0,0,0,'Ankrahmun Flat #1748',8,23,52000,0,3,4,52,0,0),(1749,0,0,0,0,0,'Ankrahmun Flat #1749',8,7,19000,0,1,2,19,0,0),(1750,0,0,0,0,0,'Ankrahmun Flat #1750',8,7,16000,0,1,2,16,0,0),(1751,0,0,0,0,0,'Ankrahmun Flat #1751',8,16,27000,0,2,2,27,0,0),(1752,0,0,0,0,0,'Ankrahmun Flat #1752',8,25,42000,0,1,4,42,0,0),(1753,0,0,0,0,0,'Ankrahmun Flat #1753',8,21,36000,0,1,4,36,0,0),(1754,0,0,0,0,0,'Ankrahmun Flat #1754',8,32,53000,0,1,4,53,0,0),(1756,0,0,0,0,0,'Ankrahmun Flat #1756',8,25,45000,0,1,4,45,0,0),(1757,0,0,0,0,0,'Ankrahmun Flat #1757',8,26,42000,0,1,4,42,0,0),(1758,0,0,0,0,0,'Ankrahmun Flat #1758',8,27,52000,0,2,4,52,0,0),(1759,0,0,0,0,0,'Ankrahmun Flat #1759',8,50,78000,0,2,6,78,0,0),(1760,0,0,0,0,0,'Ankrahmun Flat #1760',8,83,182000,0,5,32,182,0,0),(1761,0,0,0,0,0,'Ankrahmun Flat #1761',8,27,52000,0,2,4,52,0,0),(1762,0,0,0,0,0,'Ankrahmun Flat #1762',8,24,52000,0,3,4,52,0,0),(1763,0,0,0,0,0,'Ankrahmun Flat #1763',8,33,52000,0,1,2,52,0,0),(1764,0,0,0,0,0,'Ankrahmun Flat #1764',8,25,48000,0,2,6,48,0,0),(1765,0,0,0,0,0,'Ankrahmun Flat #1765',8,25,45000,0,1,4,45,0,0),(1766,0,0,0,0,0,'Ankrahmun Flat #1766',8,36,59000,0,1,6,59,0,0),(1767,0,0,0,0,0,'Ankrahmun Flat #1767',8,63,97000,0,3,6,97,0,0),(1768,0,0,0,0,0,'Ankrahmun Flat #1768',8,13,26000,0,1,4,26,0,0),(1769,0,0,0,0,0,'Ankrahmun Flat #1769',8,13,28000,0,1,2,28,0,0),(1770,0,0,0,0,0,'Ankrahmun Flat #1770',8,13,25000,0,1,2,25,0,0),(1771,0,0,0,0,0,'Ankrahmun Flat #1771',8,14,25000,0,1,2,25,0,0),(1772,0,0,0,0,0,'Ankrahmun Flat #1772',8,13,25000,0,1,2,25,0,0),(1773,0,0,0,0,0,'Ankrahmun Flat #1773',8,13,25000,0,1,2,25,0,0),(1774,0,0,0,0,0,'Ankrahmun Flat #1774',8,13,28000,0,1,2,28,0,0),(1775,0,0,0,0,0,'Ankrahmun Flat #1775',8,13,25000,0,1,2,25,0,0),(1776,0,0,0,0,0,'Ankrahmun Flat #1776',8,47,87000,0,3,6,87,0,0),(1777,0,0,0,0,0,'Ankrahmun Flat #1777',8,170,266000,0,5,32,266,0,0),(1778,0,0,0,0,0,'Ankrahmun Flat #1778',8,7,19000,0,1,2,19,0,0),(1779,0,0,0,0,0,'Ankrahmun Flat #1779',8,4,15000,0,1,2,15,0,0),(1780,0,0,0,0,0,'Ankrahmun Flat #1780',8,4,12000,0,1,2,12,0,0),(1781,0,0,0,0,0,'Ankrahmun Flat #1781',8,22,36000,0,1,2,36,0,0),(1782,0,0,0,0,0,'Ankrahmun Flat #1782',8,21,39000,0,1,4,39,0,0),(1783,0,0,0,0,0,'Ankrahmun Flat #1783',8,22,39000,0,1,2,39,0,0),(1784,0,0,0,0,0,'Ankrahmun Flat #1784',8,29,53000,0,2,4,53,0,0),(1786,0,0,0,0,0,'Ankrahmun Flat #1786',8,28,54000,0,2,4,54,0,0),(1787,0,0,0,0,0,'Ankrahmun Flat #1787',8,25,48000,0,3,4,48,0,0),(1788,0,0,0,0,0,'Ankrahmun Flat #1788',8,35,56000,0,3,6,56,0,0),(1789,0,0,0,0,0,'Ankrahmun Flat #1789',8,27,55000,0,2,4,55,0,0),(1790,0,0,0,0,0,'Ankrahmun Flat #1790',8,5,12000,0,1,2,12,0,0),(1791,0,0,0,0,0,'Ankrahmun Flat #1791',8,18,33000,0,1,2,33,0,0),(1792,0,0,0,0,0,'Ankrahmun Flat #1792',8,21,28000,0,1,4,28,0,0),(1793,0,0,0,0,0,'Ankrahmun Flat #1793',8,18,30000,0,1,2,30,0,0),(1794,0,0,0,0,0,'Ankrahmun Flat #1794',8,15,25000,0,1,2,25,0,0),(1795,0,0,0,0,0,'Ankrahmun Flat #1795',8,14,25000,0,1,2,25,0,0),(1796,0,0,0,0,0,'Ankrahmun Flat #1796',8,18,36000,0,2,4,36,0,0),(1797,0,0,0,0,0,'Ankrahmun Flat #1797',8,24,51000,0,2,4,51,0,0),(1798,0,0,0,0,0,'Ankrahmun Flat #1798',8,49,83000,0,3,6,83,0,0),(1799,0,0,0,0,0,'Venore House #1799',6,69,114000,0,3,4,114,0,0),(1801,0,0,0,0,0,'Venore House #1801',6,93,164000,0,5,6,164,0,0),(1803,0,0,0,0,0,'Venore House #1803',6,96,167000,0,7,6,167,0,0),(1804,0,0,0,0,0,'Venore House #1804',6,119,195000,0,5,8,195,0,0),(1805,0,0,0,0,0,'Venore House #1805',6,87,153000,0,7,6,153,0,0),(1806,0,0,0,0,0,'Venore House #1806',6,52,99000,0,4,6,99,0,0),(1807,0,0,0,0,0,'Venore House #1807',6,59,99000,0,2,4,99,0,0),(1808,0,0,0,0,0,'Venore House #1808',6,98,168000,0,5,10,168,0,0),(1810,0,0,0,0,0,'Venore House #1810',6,63,114000,0,4,4,114,0,0),(1812,0,0,0,0,0,'Venore House #1812',6,41,79000,0,2,2,79,0,0),(1813,0,0,0,0,0,'Venore House #1813',6,40,64000,0,1,2,64,0,0),(1814,0,0,0,0,0,'Venore House #1814',6,54,96000,0,2,2,96,0,0),(1815,0,0,0,0,0,'Venore House #1815',6,171,334000,0,12,20,334,0,0),(1816,0,0,0,0,0,'Venore House #1816',6,60,108000,0,2,8,108,0,0),(1817,0,0,0,0,0,'Venore House #1817',6,61,108000,0,2,8,108,0,0),(1821,0,0,0,0,0,'Venore House #1821',6,184,316000,0,12,24,316,0,0),(1824,0,0,0,0,0,'Venore House #1824',6,218,390000,0,10,26,390,0,0),(1826,0,0,0,0,0,'Venore House #1826',6,53,73000,0,2,4,73,0,0),(1827,0,0,0,0,0,'Venore House #1827',6,128,243000,0,8,18,243,0,0),(1828,0,0,0,0,0,'Venore House #1828',6,81,154000,0,6,4,154,0,0),(1829,0,0,0,0,0,'Venore House #1829',6,8,23000,0,1,4,23,0,0),(1830,0,0,0,0,0,'Venore House #1830',6,4,12000,0,1,2,12,0,0),(1831,0,0,0,0,0,'Venore House #1831',6,8,16000,0,1,2,16,0,0),(1832,0,0,0,0,0,'Venore House #1832',6,10,23000,0,1,2,23,0,0),(1833,0,0,0,0,0,'Venore House #1833',6,11,23000,0,1,2,23,0,0),(1834,0,0,0,0,0,'Venore House #1834',6,7,16000,0,1,2,16,0,0),(1835,0,0,0,0,0,'Venore House #1835',6,8,16000,0,1,2,16,0,0),(1836,0,0,0,0,0,'Venore House #1836',6,4,12000,0,1,2,12,0,0),(1837,0,0,0,0,0,'Venore House #1837',6,113,205000,0,6,8,205,0,0),(1839,0,0,0,0,0,'Venore House #1839',6,75,127000,0,2,4,127,0,0),(1840,0,0,0,0,0,'Venore House #1840',6,77,123000,0,2,4,123,0,0),(1841,0,0,0,0,0,'Venore House #1841',6,261,424000,0,15,18,424,0,0),(1842,0,0,0,0,0,'Venore House #1842',6,4,10000,0,1,2,10,0,0),(1843,0,0,0,0,0,'Venore House #1843',6,7,11000,0,1,2,11,0,0),(1844,0,0,0,0,0,'Venore House #1844',6,7,15000,0,1,2,15,0,0),(1845,0,0,0,0,0,'Venore House #1845',6,8,13000,0,1,2,13,0,0),(1846,0,0,0,0,0,'Venore House #1846',6,5,11000,0,1,2,11,0,0),(1847,0,0,0,0,0,'Venore House #1847',6,9,23000,0,1,4,23,0,0),(1848,0,0,0,0,0,'Venore House #1848',6,11,23000,0,1,2,23,0,0),(1849,0,0,0,0,0,'Venore House #1849',6,11,23000,0,1,2,23,0,0),(1850,0,0,0,0,0,'Venore House #1850',6,30,54000,0,2,4,54,0,0),(1851,0,0,0,0,0,'Venore House #1851',6,17,39000,0,2,4,39,0,0),(1852,0,0,0,0,0,'Venore House #1852',6,14,28000,0,2,2,28,0,0),(1853,0,0,0,0,0,'Venore House #1853',6,17,28000,0,1,2,28,0,0),(1854,0,0,0,0,0,'Venore House #1854',6,7,16000,0,1,2,16,0,0),(1855,0,0,0,0,0,'Venore House #1855',6,4,12000,0,1,2,12,0,0),(1856,0,0,0,0,0,'Venore House #1856',6,8,16000,0,1,2,16,0,0),(1857,0,0,0,0,0,'Venore House #1857',6,8,23000,0,1,4,23,0,0),(1858,0,0,0,0,0,'Venore House #1858',6,8,19000,0,1,2,19,0,0),(1859,0,0,0,0,0,'Venore House #1859',6,6,15000,0,1,2,15,0,0),(1860,0,0,0,0,0,'Venore House #1860',6,7,15000,0,1,2,15,0,0),(1861,0,0,0,0,0,'Venore House #1861',6,44,81000,0,3,4,81,0,0),(1862,0,0,0,0,0,'Venore House #1862',6,64,117000,0,4,4,117,0,0),(1863,0,0,0,0,0,'Venore House #1863',6,51,90000,0,2,4,90,0,0),(1864,0,0,0,0,0,'Venore House #1864',6,51,93000,0,1,4,93,0,0),(1865,0,0,0,0,0,'Venore House #1865',6,51,73000,0,2,4,73,0,0),(1866,0,0,0,0,0,'Venore House #1866',6,51,90000,0,2,4,90,0,0),(1867,0,0,0,0,0,'Venore House #1867',6,52,96000,0,1,6,96,0,0),(1868,0,0,0,0,0,'Venore House #1868',6,101,161000,0,6,4,161,0,0),(1869,0,0,0,0,0,'Venore House #1869',6,50,99000,0,4,6,99,0,0),(1870,0,0,0,0,0,'Venore House #1870',6,66,129000,0,5,8,129,0,0),(1871,0,0,0,0,0,'Venore House #1871',6,134,206000,0,5,6,206,0,0),(1872,0,0,0,0,0,'Venore House #1872',6,74,121000,0,1,4,121,0,0),(1873,0,0,0,0,0,'Svargrond House 50',13,73,96000,0,3,6,96,0,0),(1874,0,0,0,0,0,'Fibula 10',5,334,462000,0,7,30,462,0,0),(1879,0,0,0,0,0,'Carlin 88',2,26,43000,0,1,4,43,0,0),(1880,0,0,0,0,0,'Carlin 89',2,23,34000,0,1,2,34,0,0),(1882,0,0,0,0,0,'Nautic Observer',2,144,170000,0,4,8,170,0,0),(1883,0,0,0,0,0,'Outlaw Camp 1',4,159,234000,0,11,18,234,0,0),(1884,0,0,0,0,0,'Outlaw Camp 2',4,4,10000,0,1,2,10,0,0),(1885,0,0,0,0,0,'Outlaw Camp 3',4,3,6000,0,1,2,6,0,0),(1886,0,0,0,0,0,'Outlaw Camp 4',4,3,6000,0,1,2,6,0,0),(1887,0,0,0,0,0,'Outlaw Camp 5',4,2,5000,0,0,2,5,0,0),(1888,0,0,0,0,0,'Outlaw Camp 6',4,37,44000,0,1,4,44,0,0),(1889,0,0,0,0,0,'Outlaw Camp 7',4,11,20000,0,1,4,20,0,0),(1890,0,0,0,0,0,'Outlaw Camp 8',4,15,17000,0,0,0,17,0,0),(1891,0,0,0,0,0,'Outlaw Camp 9',4,7,8000,0,0,0,8,0,0),(1892,0,0,0,0,0,'Outlaw Camp 10',4,6,8000,0,0,0,8,0,0),(1893,0,0,0,0,0,'Outlaw Camp 11',4,6,7000,0,0,0,7,0,0),(1894,0,0,0,0,0,'Outlaw Camp 12',4,12,22000,0,1,4,22,0,0),(1895,0,0,0,0,0,'Outlaw Camp 13',4,4,10000,0,1,2,10,0,0),(1896,0,0,0,0,0,'Outlaw Camp 14',4,2,7000,0,1,2,7,0,0),(1897,0,0,0,0,0,'Outlaw Camp 15',4,2,7000,0,1,2,7,0,0),(1898,0,0,0,0,0,'Outlaw Camp 16',4,2,7000,0,1,2,7,0,0),(1899,0,0,0,0,0,'Port Hope Flat #1899',10,8,17000,0,1,4,17,0,0),(1900,0,0,0,0,0,'Ab\'dendriel Guild House 3',3,338,476000,0,14,36,476,0,0),(1901,0,0,0,0,0,'The Tibianic',5,450,588000,0,8,43,588,0,0),(1902,0,0,0,0,0,'Greenshore 10',5,23,43000,0,5,2,43,0,0),(1903,0,0,0,0,0,'Fibula 11',5,130,265000,0,12,20,265,0,0),(1904,0,0,0,0,0,'Fibula 12',5,62,102000,0,3,4,102,0,0),(1905,0,0,0,0,0,'Liberty Bay Flat #1905',12,100,159000,0,5,4,159,0,0),(1906,0,0,0,0,0,'Ankrahmun Flat #1906',8,32,46000,0,1,4,46,0,0),(1907,0,0,0,0,0,'Ankrahmun Flat #1907',8,4,9000,0,1,2,9,0,0),(1908,0,0,0,0,0,'Ankrahmun Flat #1908',8,7,14000,0,1,2,14,0,0),(1909,0,0,0,0,0,'Ankrahmun Flat #1909',8,4,9000,0,1,2,9,0,0),(1910,0,0,0,0,0,'Ankrahmun Flat #1910',8,21,33000,0,1,4,33,0,0),(1911,0,0,0,0,0,'Ankrahmun Flat #1911',8,8,14000,0,1,2,14,0,0),(1912,0,0,0,0,0,'Ankrahmun Flat #1912',8,16,25000,0,1,2,25,0,0),(1913,0,0,0,0,0,'Ankrahmun Flat #1913',8,14,23000,0,1,2,23,0,0),(1914,0,0,0,0,0,'Ankrahmun Flat #1914',8,20,33000,0,1,4,33,0,0),(1915,0,0,0,0,0,'Ankrahmun Flat #1915',8,20,32000,0,1,4,32,0,0),(1916,0,0,0,0,0,'Ankrahmun Flat #1916',8,14,23000,0,1,2,23,0,0),(1917,0,0,0,0,0,'Ankrahmun Flat #1917',8,14,23000,0,1,2,23,0,0),(1919,0,0,0,0,0,'Ankrahmun Flat #1919',8,10,18000,0,0,2,18,0,0),(1920,0,0,0,0,0,'Ankrahmun Flat #1920',8,10,19000,0,0,2,19,0,0),(1921,0,0,0,0,0,'Ankrahmun Flat #1921',8,10,14000,0,0,2,14,0,0),(1922,0,0,0,0,0,'Ankrahmun Flat #1922',8,10,13000,0,0,2,13,0,0),(1923,0,0,0,0,0,'Thais 97',5,17,27000,0,2,0,27,0,0),(1924,0,0,0,0,0,'Kazordoon Guild House 4',4,190,304000,0,8,30,304,0,0),(1925,0,0,0,0,0,'Carlin 1',2,13,20000,0,2,0,20,0,0),(1926,0,0,0,0,0,'Carlin 2',2,13,18000,0,2,0,18,0,0),(1927,0,0,0,0,0,'Carlin 3',2,48,82000,0,1,4,82,0,0),(1928,0,0,0,0,0,'Carlin 4',2,88,125000,0,2,4,125,0,0),(1929,0,0,0,0,0,'Carlin 5',2,35,56000,0,1,4,56,0,0),(1930,0,0,0,0,0,'Carlin 6',2,11,17000,0,1,4,17,0,0),(1931,0,0,0,0,0,'Carlin 7',2,3,5000,0,1,2,5,0,0),(1932,0,0,0,0,0,'Carlin 8',2,11,17000,0,1,4,17,0,0),(1933,0,0,0,0,0,'Carlin 9',2,11,16000,0,1,4,16,0,0),(1934,0,0,0,0,0,'Carlin 10',2,2,5000,0,1,2,5,0,0),(1935,0,0,0,0,0,'Carlin 11',2,11,17000,0,1,4,17,0,0),(1936,0,0,0,0,0,'Carlin 12',2,19,29000,0,2,0,29,0,0),(1937,0,0,0,0,0,'Carlin 13',2,21,27000,0,1,4,27,0,0),(1938,0,0,0,0,0,'Carlin 14',2,19,26000,0,1,6,26,0,0),(1939,0,0,0,0,0,'Carlin 15',2,8,12000,0,0,0,12,0,0),(1940,0,0,0,0,0,'Carlin 16',2,8,12000,0,0,0,12,0,0),(1941,0,0,0,0,0,'Carlin 17',2,8,12000,0,0,0,12,0,0),(1942,0,0,0,0,0,'Carlin 18',2,4,8000,0,1,2,8,0,0),(1943,0,0,0,0,0,'Carlin 19',2,6,10000,0,1,2,10,0,0),(1944,0,0,0,0,0,'Carlin 20',2,6,10000,0,1,2,10,0,0),(1945,0,0,0,0,0,'Carlin 21',2,7,9000,0,1,2,9,0,0),(1946,0,0,0,0,0,'Carlin 22',2,8,13000,0,1,2,13,0,0),(1947,0,0,0,0,0,'Carlin 23',2,6,9000,0,1,2,9,0,0),(1948,0,0,0,0,0,'Carlin 24',2,6,9000,0,1,2,9,0,0),(1949,0,0,0,0,0,'Carlin 25',2,6,9000,0,1,2,9,0,0),(1950,0,0,0,0,0,'Carlin 26',2,8,12000,0,1,2,12,0,0),(1951,0,0,0,0,0,'Carlin 27',2,6,9000,0,1,2,9,0,0),(1952,0,0,0,0,0,'Carlin 28',2,6,9000,0,1,2,9,0,0),(1953,0,0,0,0,0,'Carlin 29',2,8,13000,0,1,2,13,0,0),(1954,0,0,0,0,0,'Carlin 30',2,16,26000,0,2,4,26,0,0),(1955,0,0,0,0,0,'Carlin 31',2,16,28000,0,2,4,28,0,0),(1956,0,0,0,0,0,'Carlin 32',2,20,28000,0,1,4,28,0,0),(1957,0,0,0,0,0,'Carlin 33',2,20,29000,0,0,4,29,0,0),(1958,0,0,0,0,0,'Carlin 35',2,20,25000,0,0,4,25,0,0),(1959,0,0,0,0,0,'Carlin 36',2,10,14000,0,1,2,14,0,0),(1960,0,0,0,0,0,'Carlin 37',2,10,15000,0,1,2,15,0,0),(1961,0,0,0,0,0,'Carlin 38',2,24,31000,0,1,4,31,0,0),(1962,0,0,0,0,0,'Carlin 39',2,36,53000,0,2,2,53,0,0),(1963,0,0,0,0,0,'Carlin 40',2,14,21000,0,1,4,21,0,0),(1964,0,0,0,0,0,'Carlin 41',2,17,23000,0,1,4,23,0,0),(1965,0,0,0,0,0,'Carlin 42',2,14,21000,0,1,4,21,0,0),(1966,0,0,0,0,0,'Carlin 43',2,7,13000,0,1,4,13,0,0),(1967,0,0,0,0,0,'Carlin 44',2,6,9000,0,1,2,9,0,0),(1968,0,0,0,0,0,'Carlin 45',2,8,14000,0,1,4,14,0,0),(1969,0,0,0,0,0,'Carlin 46',2,7,11000,0,1,2,11,0,0),(1970,0,0,0,0,0,'Carlin 47',2,15,22000,0,1,4,22,0,0),(1971,0,0,0,0,0,'Carlin 48',2,15,21000,0,1,4,21,0,0),(1972,0,0,0,0,0,'Carlin 49',2,7,10000,0,1,2,10,0,0),(1973,0,0,0,0,0,'Carlin 50',2,4,8000,0,1,2,8,0,0),(1974,0,0,0,0,0,'Carlin 51',2,7,12000,0,1,2,12,0,0),(1975,0,0,0,0,0,'Carlin 52',2,7,12000,0,1,2,12,0,0),(1976,0,0,0,0,0,'Carlin Clanhall',2,163,265000,0,6,20,265,0,0),(1977,0,0,0,0,0,'Carlin 54',2,40,54000,0,1,8,54,0,0),(1978,0,0,0,0,0,'Carlin 55',2,21,27000,0,1,4,27,0,0),(1979,0,0,0,0,0,'Suntower',2,201,325000,0,13,18,325,0,0),(1980,0,0,0,0,0,'Carlin 57',2,77,93000,0,1,6,93,0,0),(1981,0,0,0,0,0,'Carlin 58',2,10,15000,0,1,2,15,0,0),(1982,0,0,0,0,0,'Carlin 59',2,10,15000,0,1,2,15,0,0),(1983,0,0,0,0,0,'Carlin 60',2,6,9000,0,1,2,9,0,0),(1984,0,0,0,0,0,'Carlin 61',2,6,10000,0,1,2,10,0,0),(1985,0,0,0,0,0,'Carlin 62',2,7,12000,0,1,2,12,0,0),(1986,0,0,0,0,0,'Carlin 63',2,7,12000,0,1,2,12,0,0),(1987,0,0,0,0,0,'Carlin 64',2,7,10000,0,1,2,10,0,0),(1988,0,0,0,0,0,'Carlin 65',2,7,10000,0,1,2,10,0,0),(1989,0,0,0,0,0,'Carlin 66',2,7,12000,0,1,2,12,0,0),(1990,0,0,0,0,0,'Carlin 67',2,14,21000,0,1,4,21,0,0),(1991,0,0,0,0,0,'Carlin 68',2,17,24000,0,1,4,24,0,0),(1992,0,0,0,0,0,'Carlin 69',2,34,41000,0,1,4,41,0,0),(1993,0,0,0,0,0,'Carlin 70',2,41,48000,0,1,4,48,0,0),(1994,0,0,0,0,0,'Carlin 71',2,11,18000,0,1,4,18,0,0),(1995,0,0,0,0,0,'Carlin 72',2,13,17000,0,1,4,17,0,0),(1996,0,0,0,0,0,'Carlin 73',2,11,16000,0,1,4,16,0,0),(1997,0,0,0,0,0,'Carlin 74',2,16,22000,0,1,4,22,0,0),(1998,0,0,0,0,0,'Carlin 75',2,16,22000,0,1,4,22,0,0),(1999,0,0,0,0,0,'Lonely Sea Side Hostel',2,198,345000,0,4,16,345,0,0),(2000,0,0,0,0,0,'Carlin 77',2,7,12000,0,1,2,12,0,0),(2001,0,0,0,0,0,'Carlin 78',2,7,10000,0,1,2,10,0,0),(2002,0,0,0,0,0,'Carlin 79',2,8,13000,0,1,2,13,0,0),(2003,0,0,0,0,0,'Carlin 80',2,7,10000,0,1,2,10,0,0),(2005,0,0,0,0,0,'Edron 34',9,7,10000,0,1,2,10,0,0),(2006,0,0,0,0,0,'Edron 80',9,13,23000,0,1,2,23,0,0),(2007,0,0,0,0,0,'Edron 81',9,13,19000,0,1,2,19,0,0),(2008,0,0,0,0,0,'Edron 82',9,16,22000,0,1,4,22,0,0),(2009,0,0,0,0,0,'Edron 83',9,21,27000,0,1,4,27,0,0),(2010,0,0,0,0,0,'Edron 84',9,14,18000,0,1,2,18,0,0),(2011,0,0,0,0,0,'Edron 86',9,160,257000,0,15,20,257,0,0),(2012,0,0,0,0,0,'Edron 87',9,22,29000,0,1,4,29,0,0),(2013,0,0,0,0,0,'Edron 88',9,26,41000,0,1,4,41,0,0),(2014,0,0,0,0,0,'Edron 89',9,22,30000,0,1,2,30,0,0),(2053,0,0,0,0,0,'Edron 90',9,32,45000,0,0,4,45,0,0),(2054,0,0,0,0,0,'Edron 91',9,26,33000,0,1,4,33,0,0),(2055,0,0,0,0,0,'Edron 92',9,29,46000,0,1,4,46,0,0),(2056,0,0,0,0,0,'Edron 93',9,32,42000,0,1,4,42,0,0),(2057,0,0,0,0,0,'Edron 94',9,53,69000,0,0,6,69,0,0),(2058,0,0,0,0,0,'Gengia 1',15,36,58000,0,2,6,58,0,0),(2059,0,0,0,0,0,'Gengia 2',15,36,65000,0,2,6,65,0,0),(2060,0,0,0,0,0,'Gengia 3',15,36,60000,0,2,6,60,0,0),(2061,0,0,0,0,0,'Gengia 4',15,12,17000,0,0,0,17,0,0),(2062,0,0,0,0,0,'Gengia 5',15,65,109000,0,6,11,109,0,0),(2063,0,0,0,0,0,'Gengia 6',15,32,48000,0,2,0,48,0,0),(2064,0,0,0,0,0,'Gengia 7',15,61,99000,0,3,6,99,0,0),(2065,0,0,0,0,0,'Gengia 8',15,30,36000,0,1,2,36,0,0),(2066,0,0,0,0,0,'Gengia 9',15,8,16000,0,1,2,16,0,0),(2067,0,0,0,0,0,'Gengia 10',15,10,19000,0,1,2,19,0,0),(2071,0,0,0,0,0,'Gengia 14',15,8,20000,0,1,2,20,0,0),(2072,0,0,0,0,0,'Gengia 15',15,8,15000,0,1,2,15,0,0),(2073,0,0,0,0,0,'Gengia 16',15,10,15000,0,1,2,15,0,0),(2074,0,0,0,0,0,'Gengia 17',15,13,21000,0,1,2,21,0,0),(2075,0,0,0,0,0,'Gengia 18',15,10,16000,0,1,2,16,0,0),(2077,0,0,0,0,0,'Carlin Guildhouse 1',2,266,531000,0,13,32,531,0,0),(2078,0,0,0,0,0,'Carlin Guildhouse 3',2,338,618000,0,14,32,618,0,0),(2079,0,0,0,0,0,'Unnamed House #2079',11,39,61000,0,1,0,61,0,0),(2080,0,0,0,0,0,'Unnamed House #2080',11,92,140000,0,3,0,140,0,0),(2081,0,0,0,0,0,'Unnamed House #2081',11,33,53000,0,1,0,53,0,0),(2082,0,0,0,0,0,'Unnamed House #2082',11,25,45000,0,2,0,45,0,0),(2083,0,0,0,0,0,'Unnamed House #2083',11,21,36000,0,2,0,36,0,0),(2084,0,0,0,0,0,'Unnamed House #2084',11,44,75000,0,2,0,75,0,0),(2085,0,0,0,0,0,'Unnamed House #2085',11,73,99000,0,3,0,99,0,0),(2086,0,0,0,0,0,'Unnamed House #2086',11,60,88000,0,3,0,88,0,0),(2087,0,0,0,0,0,'Unnamed House #2087',11,53,72000,0,2,0,72,0,0),(2088,0,0,0,0,0,'Unnamed House #2088',11,56,91000,0,3,0,91,0,0),(2089,0,0,0,0,0,'Unnamed House #2089',11,51,71000,0,1,0,71,0,0),(2090,0,0,0,0,0,'Unnamed House #2090',11,81,124000,0,5,0,124,0,0),(2091,0,0,0,0,0,'Unnamed House #2091',11,48,65000,0,2,0,65,0,0),(2092,0,0,0,0,0,'Unnamed House #2092',11,22,40000,0,2,0,40,0,0),(2093,0,0,0,0,0,'Unnamed House #2093',11,72,93000,0,3,0,93,0,0),(2094,0,0,0,0,0,'Unnamed House #2094',11,42,74000,0,3,0,74,0,0),(2095,0,0,0,0,0,'Unnamed House #2095',11,23,40000,0,2,0,40,0,0),(2096,0,0,0,0,0,'Liberty Bay Flat #2096',12,68,112000,0,3,4,112,0,0),(2097,0,0,0,0,0,'Liberty Bay #2097',12,72,114000,0,5,4,114,0,0),(2098,0,0,0,0,0,'Liberty Bay Flat #2098',12,11,20000,0,1,2,20,0,0),(2099,0,0,0,0,0,'Thais 98',5,16,36000,0,2,0,36,0,0),(2100,0,0,0,0,0,'Carlin 90',2,3,12000,0,0,0,12,0,0),(2101,0,0,0,0,0,'kazordoon 69',4,20,39000,0,1,6,39,0,0),(2102,0,0,0,0,0,'Kazordoon 70',4,10,25000,0,1,4,25,0,0),(2103,0,0,0,0,0,'Kazordoon 71',4,10,22000,0,1,4,22,0,0),(2104,0,0,0,0,0,'Kazordoon 72',4,11,25000,0,1,4,25,0,0),(2105,0,0,0,0,0,'Kazordoon 73',4,11,24000,0,1,4,24,0,0),(2133,0,0,0,0,0,'Unnamed House #2133',19,26,27000,0,2,1,37,0,0),(2134,0,0,0,0,0,'Unnamed House #2134',19,14,15000,0,1,1,27,0,0),(2135,0,0,0,0,0,'Unnamed House #2135',19,24,24000,0,2,0,32,0,0),(2136,0,0,0,0,0,'Unnamed House #2136',19,25,26000,0,3,1,35,0,0),(2137,0,0,0,0,0,'Unnamed House #2137',19,27,27000,0,1,0,32,0,0),(2138,0,0,0,0,0,'Unnamed House #2138',19,21,22000,0,2,1,30,0,0),(2139,0,0,0,0,0,'Unnamed House #2139',19,22,23000,0,1,1,28,0,0),(2140,0,0,0,0,0,'Unnamed House #2140',19,20,21000,0,1,1,26,0,0),(2141,0,0,0,0,0,'Unnamed House #2141',19,24,24000,0,1,0,26,0,0),(2142,0,0,0,0,0,'Unnamed House #2142',19,17,18000,0,2,1,26,0,0),(2143,0,0,0,0,0,'Unnamed House #2143',19,18,19000,0,3,1,27,0,0),(2144,0,0,0,0,0,'Unnamed House #2144',19,13,14000,0,3,1,25,0,0),(2145,0,0,0,0,0,'Unnamed House #2145',19,22,23000,0,1,1,29,0,0),(2146,0,0,0,0,0,'Unnamed House #2146',19,14,15000,0,1,1,19,0,0),(2147,0,0,0,0,0,'Unnamed House #2147',19,19,20000,0,2,1,24,0,0),(2148,0,0,0,0,0,'Unnamed House #2148',19,22,23000,0,1,1,26,0,0),(2149,0,0,0,0,0,'Unnamed House #2149',19,22,24000,0,1,2,28,0,0),(2150,0,0,0,0,0,'Unnamed House #2150',19,15,16000,0,1,1,20,0,0),(2151,0,0,0,0,0,'Unnamed House #2151',19,32,34000,0,2,2,41,0,0),(2152,0,0,0,0,0,'Unnamed House #2152',19,21,22000,0,1,1,27,0,0),(2153,0,0,0,0,0,'Unnamed House #2153',19,36,38000,0,1,2,47,0,0),(2154,0,0,0,0,0,'Unnamed House #2154',19,23,25000,0,1,2,33,0,0),(2155,0,0,0,0,0,'Unnamed House #2155',19,9,10000,0,2,1,20,0,0),(2156,0,0,0,0,0,'Unnamed House #2156',19,22,24000,0,2,2,35,0,0),(2157,0,0,0,0,0,'Unnamed House #2157',19,25,27000,0,2,2,36,0,0),(2158,0,0,0,0,0,'Unnamed House #2158',19,9,10000,0,1,1,14,0,0),(2159,0,0,0,0,0,'Unnamed House #2159',19,7,8000,0,1,1,11,0,0),(2160,0,0,0,0,0,'Unnamed House #2160',19,16,18000,0,1,2,23,0,0),(2161,0,0,0,0,0,'Unnamed House #2161',19,10,11000,0,1,1,14,0,0),(2162,0,0,0,0,0,'Unnamed House #2162',19,12,13000,0,2,1,22,0,0),(2163,0,0,0,0,0,'Unnamed House #2163',19,13,14000,0,2,1,23,0,0),(2164,0,0,0,0,0,'Unnamed House #2164',19,18,19000,0,2,1,28,0,0),(2165,0,0,0,0,0,'Unnamed House #2165',19,17,19000,0,2,2,27,0,0),(2166,0,0,0,0,0,'Unnamed House #2166',19,14,15000,0,2,1,23,0,0),(2167,0,0,0,0,0,'Unnamed House #2167',19,13,14000,0,3,1,28,0,0),(2168,0,0,0,0,0,'Unnamed House #2168',19,15,16000,0,2,1,23,0,0),(2169,0,0,0,0,0,'Unnamed House #2169',19,92,96000,0,13,4,149,0,0),(2170,0,0,0,0,0,'Unnamed House #2170',19,32,34000,0,5,2,54,0,0),(2171,0,0,0,0,0,'Unnamed House #2171',19,60,65000,0,7,5,101,0,0),(2172,0,0,0,0,0,'Unnamed House #2172',19,9,9000,0,1,0,12,0,0),(2173,0,0,0,0,0,'Unnamed House #2173',19,7,8000,0,2,1,15,0,0),(2174,0,0,0,0,0,'Unnamed House #2174',19,12,14000,0,1,2,19,0,0),(2175,0,0,0,0,0,'Unnamed House #2175',19,15,15000,0,2,0,21,0,0),(2176,0,0,0,0,0,'Unnamed House #2176',19,20,20000,0,2,0,27,0,0),(2177,0,0,0,0,0,'Unnamed House #2177',19,15,15000,0,2,0,20,0,0),(2178,0,0,0,0,0,'Unnamed House #2178',19,24,24000,0,2,0,30,0,0),(2179,0,0,0,0,0,'Unnamed House #2179',19,22,24000,0,3,2,37,0,0),(2180,0,0,0,0,0,'Unnamed House #2180',19,24,25000,0,3,1,34,0,0),(2181,0,0,0,0,0,'Unnamed House #2181',19,116,124000,0,12,8,195,0,0),(2182,0,0,0,0,0,'Unnamed House #2182',19,13,14000,0,2,1,24,0,0),(2183,0,0,0,0,0,'Unnamed House #2183',19,13,14000,0,2,1,25,0,0),(2184,0,0,0,0,0,'Unnamed House #2184',19,10,11000,0,2,1,17,0,0),(2185,0,0,0,0,0,'Unnamed House #2185',19,13,14000,0,2,1,20,0,0),(2186,0,0,0,0,0,'Unnamed House #2186',19,12,13000,0,1,1,23,0,0),(2187,0,0,0,0,0,'Unnamed House #2187',19,14,15000,0,2,1,24,0,0),(2188,0,0,0,0,0,'Unnamed House #2188',20,6,6000,0,1,0,12,0,0),(2189,0,0,0,0,0,'Unnamed House #2189',20,26,26000,0,2,0,53,0,0),(2190,0,0,0,0,0,'Unnamed House #2190',20,17,17000,0,1,0,27,0,0),(2191,0,0,0,0,0,'Unnamed House #2191',20,15,15000,0,1,0,17,0,0),(2192,0,0,0,0,0,'Unnamed House #2192',20,67,67000,0,1,0,120,0,0),(2193,0,0,0,0,0,'Unnamed House #2193',20,169,169000,0,2,0,208,0,0),(2194,0,0,0,0,0,'Unnamed House #2194',20,12,13000,0,1,1,17,0,0),(2195,0,0,0,0,0,'Unnamed House #2195',20,70,70000,0,3,0,83,0,0),(2196,0,0,0,0,0,'Unnamed House #2196',20,54,54000,0,1,0,61,0,0),(2197,0,0,0,0,0,'Unnamed House #2197',20,26,26000,0,3,0,33,0,0),(2199,0,0,0,0,0,'Unnamed House #2199',1,28,29000,0,2,1,44,0,0),(2200,0,0,0,0,0,'Unnamed House #2200',1,25,26000,0,3,1,48,0,0),(2201,0,0,0,0,0,'Unnamed House #2201',1,28,29000,0,3,1,43,0,0),(2202,0,0,0,0,0,'Unnamed House #2202',1,17,18000,0,2,1,29,0,0),(2203,0,0,0,0,0,'Unnamed House #2203',1,15,16000,0,1,1,23,0,0),(2204,0,0,0,0,0,'Unnamed House #2204',1,10,11000,0,1,1,16,0,0),(2205,0,0,0,0,0,'Unnamed House #2205',1,10,11000,0,1,1,20,0,0),(2206,0,0,0,0,0,'Unnamed House #2206',1,10,11000,0,1,1,21,0,0),(2207,0,0,0,0,0,'Unnamed House #2207',1,10,11000,0,1,1,20,0,0),(2208,0,0,0,0,0,'Unnamed House #2208',1,8,9000,0,1,1,17,0,0),(2209,0,0,0,0,0,'Unnamed House #2209',22,41,43000,0,1,2,63,0,0),(2210,0,0,0,0,0,'Unnamed House #2210',22,41,43000,0,1,2,59,0,0),(2211,0,0,0,0,0,'Unnamed House #2211',22,56,59000,0,3,3,78,0,0),(2212,0,0,0,0,0,'Unnamed House #2212',22,66,68000,0,4,2,101,0,0),(2213,0,0,0,0,0,'Unnamed House #2213',22,29,31000,0,1,2,43,0,0),(2214,0,0,0,0,0,'Unnamed House #2214',22,26,28000,0,3,2,42,0,0),(2215,0,0,0,0,0,'Unnamed House #2215',22,26,28000,0,3,2,43,0,0),(2216,0,0,0,0,0,'Unnamed House #2216',23,4,5000,0,1,1,12,0,0),(2217,0,0,0,0,0,'Unnamed House #2217',23,6,7000,0,1,1,15,0,0),(2218,0,0,0,0,0,'Unnamed House #2218',23,4,5000,0,2,1,12,0,0),(2219,0,0,0,0,0,'Unnamed House #2219',23,10,11000,0,2,1,21,0,0),(2220,0,0,0,0,0,'Unnamed House #2220',23,7,8000,0,1,1,16,0,0),(2221,0,0,0,0,0,'Unnamed House #2221',23,10,11000,0,2,1,20,0,0),(2222,0,0,0,0,0,'Unnamed House #2222',23,10,11000,0,2,1,21,0,0),(2223,0,0,0,0,0,'Unnamed House #2223',23,4,5000,0,1,1,12,0,0),(2224,0,0,0,0,0,'Unnamed House #2224',23,7,8000,0,1,1,16,0,0),(2225,0,0,0,0,0,'Unnamed House #2225',23,7,8000,0,2,1,17,0,0),(2226,0,0,0,0,0,'Unnamed House #2226',23,7,8000,0,2,1,16,0,0),(2227,0,0,0,0,0,'Unnamed House #2227',23,11,12000,0,1,1,20,0,0),(2228,0,0,0,0,0,'Unnamed House #2228',23,6,7000,0,1,1,16,0,0),(2229,0,0,0,0,0,'Unnamed House #2229',23,4,5000,0,2,1,13,0,0),(2230,0,0,0,0,0,'Unnamed House #2230',23,8,9000,0,3,1,19,0,0),(2231,0,0,0,0,0,'Unnamed House #2231',23,13,14000,0,2,1,25,0,0),(2232,0,0,0,0,0,'Unnamed House #2232',23,10,11000,0,1,1,20,0,0),(2233,0,0,0,0,0,'Unnamed House #2233',23,10,11000,0,2,1,21,0,0),(2234,0,0,0,0,0,'Unnamed House #2234',23,14,15000,0,3,1,24,0,0),(2235,0,0,0,0,0,'Unnamed House #2235',23,14,15000,0,2,1,24,0,0),(2236,0,0,0,0,0,'Unnamed House #2236',23,6,7000,0,3,1,16,0,0),(2237,0,0,0,0,0,'Unnamed House #2237',23,10,11000,0,2,1,21,0,0),(2238,0,0,0,0,0,'Unnamed House #2238',23,7,8000,0,2,1,16,0,0),(2239,0,0,0,0,0,'Unnamed House #2239',23,10,11000,0,2,1,21,0,0),(2240,0,0,0,0,0,'Unnamed House #2240',1,14,15000,0,1,1,26,0,0),(2241,0,0,0,0,0,'Unnamed House #2241',1,14,15000,0,1,1,25,0,0),(2242,0,0,0,0,0,'Unnamed House #2242',1,13,14000,0,1,1,25,0,0),(2243,0,0,0,0,0,'Unnamed House #2243',1,22,23000,0,1,1,40,0,0),(2244,0,0,0,0,0,'Unnamed House #2244',1,9,9000,0,2,0,16,0,0),(2245,0,0,0,0,0,'Unnamed House #2245',1,6,7000,0,1,1,15,0,0),(2246,0,0,0,0,0,'Unnamed House #2246',1,6,7000,0,2,1,15,0,0),(2247,0,0,0,0,0,'Unnamed House #2247',1,6,7000,0,1,1,15,0,0),(2248,0,0,0,0,0,'Unnamed House #2248',1,6,7000,0,2,1,16,0,0),(2249,0,0,0,0,0,'Unnamed House #2249',1,6,7000,0,1,1,15,0,0),(2250,0,0,0,0,0,'Unnamed House #2250',1,6,7000,0,2,1,15,0,0),(2251,0,0,0,0,0,'Unnamed House #2251',1,6,7000,0,1,1,16,0,0),(2252,0,0,0,0,0,'Unnamed House #2252',1,6,7000,0,2,1,16,0,0),(2253,0,0,0,0,0,'Unnamed House #2253',1,22,24000,0,2,2,40,0,0),(2254,0,0,0,0,0,'Unnamed House #2254',1,18,19000,0,2,1,30,0,0),(2255,0,0,0,0,0,'Unnamed House #2255',1,6,7000,0,1,1,15,0,0),(2256,0,0,0,0,0,'Unnamed House #2256',1,6,7000,0,1,1,12,0,0),(2257,0,0,0,0,0,'Unnamed House #2257',1,8,9000,0,3,1,19,0,0),(2258,0,0,0,0,0,'Unnamed House #2258',1,14,15000,0,2,1,30,0,0),(2259,0,0,0,0,0,'Unnamed House #2259',1,8,8000,0,2,0,15,0,0),(2260,0,0,0,0,0,'Unnamed House #2260',1,16,16000,0,2,0,29,0,0);
/*!40000 ALTER TABLE `houses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `killers`
--

DROP TABLE IF EXISTS `killers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `killers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `death_id` int(11) NOT NULL,
  `final_hit` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `unjustified` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `war` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `death_id` (`death_id`),
  CONSTRAINT `killers_ibfk_1` FOREIGN KEY (`death_id`) REFERENCES `player_deaths` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `killers`
--

LOCK TABLES `killers` WRITE;
/*!40000 ALTER TABLE `killers` DISABLE KEYS */;
/*!40000 ALTER TABLE `killers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `login_history`
--

DROP TABLE IF EXISTS `login_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `login_history` (
  `account_id` int(11) NOT NULL DEFAULT '0',
  `player_id` int(11) NOT NULL DEFAULT '0',
  `type` tinyint(1) NOT NULL DEFAULT '0',
  `login` tinyint(1) NOT NULL DEFAULT '0',
  `ip` int(11) NOT NULL DEFAULT '0',
  `date` int(11) NOT NULL DEFAULT '0',
  KEY `player_id` (`player_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `login_history`
--

LOCK TABLES `login_history` WRITE;
/*!40000 ALTER TABLE `login_history` DISABLE KEYS */;
INSERT INTO `login_history` VALUES (5976562,8,1,1,16777343,1396139937),(5976562,8,1,0,16777343,1396139960),(5976562,8,1,1,16777343,1396139977),(5976562,8,1,0,16777343,1396140181),(5976562,8,1,1,16777343,1396140291),(5976562,8,1,0,16777343,1396140301),(5976562,8,1,1,16777343,1396141282),(5976562,8,1,0,16777343,1396141285),(5976562,9,1,1,16777343,1396141286),(5976562,9,1,0,16777343,1396141397),(5976562,9,1,1,16777343,1396141399),(5976562,9,1,0,16777343,1396141412),(5976562,8,1,1,16777343,1396141413),(5976562,8,1,0,16777343,1396141448),(5976562,9,1,1,16777343,1396141450),(5976562,9,1,0,16777343,1396141961),(5976562,9,1,1,16777343,1396141966),(5976562,9,1,0,16777343,1396142016),(5976562,9,1,1,16777343,1396142386),(5976562,9,1,0,16777343,1396142898),(5976562,9,1,1,16777343,1396142901),(5976562,9,1,0,16777343,1396143288),(5976562,9,1,1,16777343,1396143288),(5976562,9,1,0,16777343,1396143430),(5976562,9,1,1,16777343,1396143430),(5976562,9,1,0,16777343,1396143606),(5976562,9,1,1,16777343,1396143612),(5976562,9,1,0,16777343,1396143979),(5976562,9,1,1,16777343,1396143986),(5976562,9,1,0,16777343,1396144621),(5976562,9,1,1,16777343,1396144680),(5976562,9,1,0,16777343,1396145175),(5976562,8,1,1,16777343,1396145177),(5976562,8,1,0,16777343,1396148749),(5976562,9,1,1,16777343,1396148751),(5976562,9,1,0,16777343,1396148788),(5976562,8,1,1,16777343,1396148791),(5976562,8,1,0,16777343,1396149082),(5976562,9,1,1,16777343,1396152223),(5976562,9,1,0,16777343,1396153206),(5976562,9,1,1,16777343,1396153342),(5976562,9,1,0,16777343,1396154663),(5976562,9,1,1,16777343,1396156473),(5976562,9,1,0,16777343,1396156476),(5976562,8,1,1,16777343,1396156477),(5976562,8,1,0,16777343,1396157568),(5976562,9,1,1,16777343,1396157586),(5976562,9,1,0,16777343,1396157588),(5976562,8,1,1,16777343,1396157589);
/*!40000 ALTER TABLE `login_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `market_history`
--

DROP TABLE IF EXISTS `market_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `market_history` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `world_id` tinyint(4) unsigned NOT NULL DEFAULT '0',
  `player_id` int(11) NOT NULL,
  `sale` tinyint(1) NOT NULL DEFAULT '0',
  `itemtype` int(10) unsigned NOT NULL,
  `amount` smallint(5) unsigned NOT NULL,
  `price` int(10) unsigned NOT NULL DEFAULT '0',
  `expires_at` bigint(20) unsigned NOT NULL,
  `inserted` bigint(20) unsigned NOT NULL,
  `state` tinyint(1) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `player_id` (`player_id`,`sale`),
  CONSTRAINT `market_history_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `market_history`
--

LOCK TABLES `market_history` WRITE;
/*!40000 ALTER TABLE `market_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `market_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `market_offers`
--

DROP TABLE IF EXISTS `market_offers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `market_offers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `world_id` tinyint(4) unsigned NOT NULL DEFAULT '0',
  `player_id` int(11) NOT NULL,
  `sale` tinyint(1) NOT NULL DEFAULT '0',
  `itemtype` int(10) unsigned NOT NULL,
  `amount` smallint(5) unsigned NOT NULL,
  `created` bigint(20) unsigned NOT NULL,
  `anonymous` tinyint(1) NOT NULL DEFAULT '0',
  `price` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `sale` (`sale`,`itemtype`),
  KEY `created` (`created`),
  KEY `player_id` (`player_id`),
  CONSTRAINT `market_offers_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `market_offers`
--

LOCK TABLES `market_offers` WRITE;
/*!40000 ALTER TABLE `market_offers` DISABLE KEYS */;
/*!40000 ALTER TABLE `market_offers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_advances`
--

DROP TABLE IF EXISTS `player_advances`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_advances` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cid` int(11) DEFAULT NULL,
  `skill` int(11) DEFAULT NULL,
  `oldlevel` int(11) DEFAULT NULL,
  `newlevel` int(11) DEFAULT NULL,
  `time` int(11) DEFAULT NULL,
  UNIQUE KEY `id` (`id`),
  KEY `cid` (`cid`),
  CONSTRAINT `player_advances_ibfk_1` FOREIGN KEY (`cid`) REFERENCES `players` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_advances`
--

LOCK TABLES `player_advances` WRITE;
/*!40000 ALTER TABLE `player_advances` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_advances` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_autoloot`
--

DROP TABLE IF EXISTS `player_autoloot`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_autoloot` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_id` int(11) NOT NULL,
  `autoloot_list` blob,
  `autoloot_status` int(11) NOT NULL,
  `automoney_status` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_autoloot`
--

LOCK TABLES `player_autoloot` WRITE;
/*!40000 ALTER TABLE `player_autoloot` DISABLE KEYS */;
INSERT INTO `player_autoloot` VALUES (7,16,'dhp',1,1);
/*!40000 ALTER TABLE `player_autoloot` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_deaths`
--

DROP TABLE IF EXISTS `player_deaths`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_deaths` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_id` int(11) NOT NULL,
  `time` int(11) unsigned NOT NULL DEFAULT '0',
  `date` bigint(20) unsigned NOT NULL,
  `level` int(10) unsigned NOT NULL,
  `killed_by` varchar(255) NOT NULL DEFAULT '',
  `altkilled_by` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `date` (`date`),
  KEY `player_id` (`player_id`),
  CONSTRAINT `player_deaths_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_deaths`
--

LOCK TABLES `player_deaths` WRITE;
/*!40000 ALTER TABLE `player_deaths` DISABLE KEYS */;
INSERT INTO `player_deaths` VALUES (9,16,1785438790,0,10,'a creature',''),(10,16,1785439113,0,10,'a creature','');
/*!40000 ALTER TABLE `player_deaths` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_depotitems`
--

DROP TABLE IF EXISTS `player_depotitems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_depotitems` (
  `player_id` int(11) NOT NULL,
  `sid` int(11) NOT NULL COMMENT 'any given range, eg. 0-100 is reserved for depot lockers and all above 100 will be normal items inside depots',
  `pid` int(11) NOT NULL DEFAULT '0',
  `itemtype` int(11) NOT NULL,
  `count` int(11) NOT NULL DEFAULT '0',
  `attributes` blob NOT NULL,
  UNIQUE KEY `player_id_2` (`player_id`,`sid`),
  KEY `player_id` (`player_id`),
  CONSTRAINT `player_depotitems_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_depotitems`
--

LOCK TABLES `player_depotitems` WRITE;
/*!40000 ALTER TABLE `player_depotitems` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_depotitems` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_inboxitems`
--

DROP TABLE IF EXISTS `player_inboxitems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_inboxitems` (
  `player_id` int(11) NOT NULL,
  `sid` int(11) NOT NULL,
  `pid` int(11) NOT NULL DEFAULT '0',
  `itemtype` smallint(6) NOT NULL,
  `count` smallint(5) NOT NULL DEFAULT '0',
  `attributes` blob NOT NULL,
  UNIQUE KEY `player_id_2` (`player_id`,`sid`),
  KEY `player_id` (`player_id`),
  CONSTRAINT `player_inboxitems_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_inboxitems`
--

LOCK TABLES `player_inboxitems` WRITE;
/*!40000 ALTER TABLE `player_inboxitems` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_inboxitems` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_items`
--

DROP TABLE IF EXISTS `player_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_items` (
  `player_id` int(11) NOT NULL,
  `pid` int(11) NOT NULL DEFAULT '0',
  `sid` int(11) NOT NULL DEFAULT '0',
  `itemtype` int(11) NOT NULL DEFAULT '0',
  `count` int(11) NOT NULL DEFAULT '0',
  `attributes` blob NOT NULL,
  UNIQUE KEY `player_id_2` (`player_id`,`sid`),
  KEY `player_id` (`player_id`),
  CONSTRAINT `player_items_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_items`
--

LOCK TABLES `player_items` WRITE;
/*!40000 ALTER TABLE `player_items` DISABLE KEYS */;
INSERT INTO `player_items` VALUES (16,3,101,1988,1,''),(16,10,102,2120,1,''),(16,101,103,2168,1,''),(16,101,104,2650,1,''),(16,101,105,2554,1,''),(16,101,106,2160,5,'');
/*!40000 ALTER TABLE `player_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_killers`
--

DROP TABLE IF EXISTS `player_killers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_killers` (
  `kill_id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  KEY `kill_id` (`kill_id`),
  KEY `player_id` (`player_id`),
  CONSTRAINT `player_killers_ibfk_1` FOREIGN KEY (`kill_id`) REFERENCES `killers` (`id`) ON DELETE CASCADE,
  CONSTRAINT `player_killers_ibfk_2` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_killers`
--

LOCK TABLES `player_killers` WRITE;
/*!40000 ALTER TABLE `player_killers` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_killers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_namelocks`
--

DROP TABLE IF EXISTS `player_namelocks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_namelocks` (
  `player_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `new_name` varchar(255) NOT NULL,
  `date` bigint(20) NOT NULL DEFAULT '0',
  KEY `player_id` (`player_id`),
  CONSTRAINT `player_namelocks_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_namelocks`
--

LOCK TABLES `player_namelocks` WRITE;
/*!40000 ALTER TABLE `player_namelocks` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_namelocks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_skills`
--

DROP TABLE IF EXISTS `player_skills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_skills` (
  `player_id` int(11) NOT NULL,
  `skillid` tinyint(2) NOT NULL DEFAULT '0',
  `value` int(10) unsigned NOT NULL DEFAULT '0',
  `count` int(10) unsigned NOT NULL DEFAULT '0',
  UNIQUE KEY `player_id_2` (`player_id`,`skillid`),
  KEY `player_id` (`player_id`),
  CONSTRAINT `player_skills_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_skills`
--

LOCK TABLES `player_skills` WRITE;
/*!40000 ALTER TABLE `player_skills` DISABLE KEYS */;
INSERT INTO `player_skills` VALUES (16,0,15,68),(16,1,10,0),(16,2,10,0),(16,3,10,0),(16,4,10,0),(16,5,10,0),(16,6,10,0);
/*!40000 ALTER TABLE `player_skills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_spells`
--

DROP TABLE IF EXISTS `player_spells`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_spells` (
  `player_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  UNIQUE KEY `player_id_2` (`player_id`,`name`),
  KEY `player_id` (`player_id`),
  CONSTRAINT `player_spells_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_spells`
--

LOCK TABLES `player_spells` WRITE;
/*!40000 ALTER TABLE `player_spells` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_spells` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_statements`
--

DROP TABLE IF EXISTS `player_statements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_statements` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_id` int(11) NOT NULL,
  `channel_id` int(11) NOT NULL DEFAULT '0',
  `text` varchar(255) NOT NULL,
  `date` bigint(20) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `player_id` (`player_id`),
  KEY `channel_id` (`channel_id`),
  CONSTRAINT `player_statements_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=86 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_statements`
--

LOCK TABLES `player_statements` WRITE;
/*!40000 ALTER TABLE `player_statements` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_statements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_storage`
--

DROP TABLE IF EXISTS `player_storage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_storage` (
  `player_id` int(11) NOT NULL,
  `key` varchar(32) NOT NULL DEFAULT '0',
  `value` text NOT NULL,
  UNIQUE KEY `player_id_2` (`player_id`,`key`),
  KEY `player_id` (`player_id`),
  CONSTRAINT `player_storage_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_storage`
--

LOCK TABLES `player_storage` WRITE;
/*!40000 ALTER TABLE `player_storage` DISABLE KEYS */;
INSERT INTO `player_storage` VALUES (16,'30001','1'),(16,'42300','0'),(16,'42301','0'),(16,'42302','0'),(16,'42303','0'),(16,'42304','0'),(16,'42305','0'),(16,'42306','0'),(16,'42307','0'),(16,'42308','0'),(16,'42309','0'),(16,'42310','0'),(16,'42311','0'),(16,'42312','0'),(16,'42313','0'),(16,'42314','0'),(16,'42315','0'),(16,'42316','0'),(16,'42317','0'),(16,'42318','0'),(16,'42319','0'),(16,'42320','0'),(16,'42321','0'),(16,'42322','0'),(16,'42323','0'),(16,'42324','0'),(16,'42325','0'),(16,'42326','0'),(16,'42327','0'),(16,'42328','0'),(16,'42329','0'),(16,'42350','0'),(16,'42352','0'),(16,'42355','0');
/*!40000 ALTER TABLE `player_storage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_viplist`
--

DROP TABLE IF EXISTS `player_viplist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `player_viplist` (
  `player_id` int(11) NOT NULL,
  `vip_id` int(11) NOT NULL,
  `description` varchar(128) NOT NULL,
  `icon` int(11) unsigned NOT NULL,
  `notify` tinyint(1) NOT NULL,
  UNIQUE KEY `player_id_2` (`player_id`,`vip_id`),
  KEY `player_id` (`player_id`),
  KEY `vip_id` (`vip_id`),
  CONSTRAINT `player_viplist_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE,
  CONSTRAINT `player_viplist_ibfk_2` FOREIGN KEY (`vip_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_viplist`
--

LOCK TABLES `player_viplist` WRITE;
/*!40000 ALTER TABLE `player_viplist` DISABLE KEYS */;
/*!40000 ALTER TABLE `player_viplist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `players`
--

DROP TABLE IF EXISTS `players`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `players` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `world_id` tinyint(4) unsigned NOT NULL DEFAULT '0',
  `group_id` int(11) NOT NULL DEFAULT '1',
  `account_id` int(11) NOT NULL DEFAULT '0',
  `level` int(11) NOT NULL DEFAULT '1',
  `vocation` int(11) NOT NULL DEFAULT '0',
  `health` int(11) NOT NULL DEFAULT '150',
  `healthmax` int(11) NOT NULL DEFAULT '150',
  `experience` bigint(20) unsigned NOT NULL DEFAULT '0',
  `lookbody` int(11) NOT NULL DEFAULT '0',
  `lookfeet` int(11) NOT NULL DEFAULT '0',
  `lookhead` int(11) NOT NULL DEFAULT '0',
  `looklegs` int(11) NOT NULL DEFAULT '0',
  `looktype` int(11) NOT NULL DEFAULT '136',
  `lookaddons` int(11) NOT NULL DEFAULT '0',
  `lookmount` int(11) NOT NULL DEFAULT '0',
  `maglevel` int(11) NOT NULL DEFAULT '0',
  `mana` int(11) NOT NULL DEFAULT '0',
  `manamax` int(11) NOT NULL DEFAULT '0',
  `manaspent` bigint(20) unsigned NOT NULL DEFAULT '0',
  `soul` int(10) unsigned NOT NULL DEFAULT '0',
  `town_id` int(11) NOT NULL DEFAULT '0',
  `posx` int(11) NOT NULL DEFAULT '0',
  `posy` int(11) NOT NULL DEFAULT '0',
  `posz` int(11) NOT NULL DEFAULT '0',
  `conditions` blob NOT NULL,
  `cap` int(11) NOT NULL DEFAULT '0',
  `sex` int(11) NOT NULL DEFAULT '0',
  `lastlogin` bigint(20) unsigned NOT NULL DEFAULT '0',
  `lastip` int(10) unsigned NOT NULL DEFAULT '0',
  `save` tinyint(1) NOT NULL DEFAULT '1',
  `skull` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `skulltime` int(11) NOT NULL DEFAULT '0',
  `rank_id` int(11) NOT NULL DEFAULT '0',
  `guildnick` varchar(255) NOT NULL DEFAULT '',
  `lastlogout` bigint(20) unsigned NOT NULL DEFAULT '0',
  `blessings` tinyint(2) NOT NULL DEFAULT '0',
  `pvp_blessing` tinyint(1) NOT NULL DEFAULT '0',
  `balance` bigint(20) unsigned NOT NULL DEFAULT '0',
  `stamina` bigint(20) unsigned NOT NULL DEFAULT '151200000' COMMENT 'stored in miliseconds',
  `direction` int(11) NOT NULL DEFAULT '2',
  `loss_experience` int(11) NOT NULL DEFAULT '100',
  `loss_mana` int(11) NOT NULL DEFAULT '100',
  `loss_skills` int(11) NOT NULL DEFAULT '100',
  `loss_containers` int(11) NOT NULL DEFAULT '100',
  `loss_items` int(11) NOT NULL DEFAULT '100',
  `premend` int(11) NOT NULL DEFAULT '0' COMMENT 'NOT IN USE BY THE SERVER',
  `online` tinyint(1) NOT NULL DEFAULT '0',
  `marriage` int(10) unsigned NOT NULL DEFAULT '0',
  `promotion` int(11) NOT NULL DEFAULT '0',
  `deleted` int(11) NOT NULL DEFAULT '0',
  `description` varchar(255) NOT NULL DEFAULT '',
  `ip` varchar(17) NOT NULL DEFAULT '0',
  `created` int(11) NOT NULL DEFAULT '0',
  `nick_verify` int(11) NOT NULL DEFAULT '0',
  `old_name` varchar(255) NOT NULL DEFAULT '',
  `hide_char` int(11) NOT NULL DEFAULT '0',
  `worldtransfer` int(11) NOT NULL DEFAULT '0',
  `comment` text NOT NULL,
  `show_outfit` tinyint(4) NOT NULL DEFAULT '1',
  `show_eq` tinyint(4) NOT NULL DEFAULT '1',
  `show_bars` tinyint(4) NOT NULL DEFAULT '1',
  `show_skills` tinyint(4) NOT NULL DEFAULT '1',
  `show_quests` tinyint(4) NOT NULL DEFAULT '1',
  `offlinetraining_time` smallint(5) unsigned NOT NULL DEFAULT '43200',
  `offlinetraining_skill` int(11) NOT NULL DEFAULT '-1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`,`deleted`),
  KEY `account_id` (`account_id`),
  KEY `group_id` (`group_id`),
  KEY `online` (`online`),
  KEY `deleted` (`deleted`),
  CONSTRAINT `players_ibfk_1` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `players`
--

LOCK TABLES `players` WRITE;
/*!40000 ALTER TABLE `players` DISABLE KEYS */;
INSERT INTO `players` VALUES (16,'Akane',0,1,7663270,10,1,195,195,11029,68,76,78,58,128,0,0,0,325,325,0,0,2,159,387,6,'',490,1,1785438906,16777343,1,0,0,0,'',1785438039,0,0,9,151200000,0,50,10,10,100,100,0,1,0,0,0,'','0',0,0,'',0,0,'',1,1,1,1,1,43200,-1);
/*!40000 ALTER TABLE `players` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`127.0.0.1`*/ /*!50003 TRIGGER `oncreate_players` AFTER INSERT ON `players`
 FOR EACH ROW BEGIN
	INSERT INTO `player_skills` (`player_id`, `skillid`, `value`) VALUES (NEW.`id`, 0, 10);
	INSERT INTO `player_skills` (`player_id`, `skillid`, `value`) VALUES (NEW.`id`, 1, 10);
	INSERT INTO `player_skills` (`player_id`, `skillid`, `value`) VALUES (NEW.`id`, 2, 10);
	INSERT INTO `player_skills` (`player_id`, `skillid`, `value`) VALUES (NEW.`id`, 3, 10);
	INSERT INTO `player_skills` (`player_id`, `skillid`, `value`) VALUES (NEW.`id`, 4, 10);
	INSERT INTO `player_skills` (`player_id`, `skillid`, `value`) VALUES (NEW.`id`, 5, 10);
	INSERT INTO `player_skills` (`player_id`, `skillid`, `value`) VALUES (NEW.`id`, 6, 10);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`127.0.0.1`*/ /*!50003 TRIGGER `ondelete_players` BEFORE DELETE ON `players`
 FOR EACH ROW BEGIN
	DELETE FROM `bans` WHERE `type` IN (2, 5) AND `value` = OLD.`id`;
	UPDATE `houses` SET `owner` = 0 WHERE `owner` = OLD.`id`;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `server_config`
--

DROP TABLE IF EXISTS `server_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `server_config` (
  `config` varchar(35) NOT NULL DEFAULT '',
  `value` varchar(255) NOT NULL DEFAULT '',
  UNIQUE KEY `config` (`config`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `server_config`
--

LOCK TABLES `server_config` WRITE;
/*!40000 ALTER TABLE `server_config` DISABLE KEYS */;
INSERT INTO `server_config` VALUES ('db_version','41'),('encryption','2'),('vahash_key','2Z72-T2I8-MC6B-4BY3');
/*!40000 ALTER TABLE `server_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `server_motd`
--

DROP TABLE IF EXISTS `server_motd`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `server_motd` (
  `id` int(10) unsigned NOT NULL,
  `world_id` tinyint(4) unsigned NOT NULL DEFAULT '0',
  `text` text NOT NULL,
  UNIQUE KEY `id` (`id`,`world_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `server_motd`
--

LOCK TABLES `server_motd` WRITE;
/*!40000 ALTER TABLE `server_motd` DISABLE KEYS */;
INSERT INTO `server_motd` VALUES (1,0,'Welcome to The OTX Server!'),(2,0,'Welcome to the OTX Server!'),(3,0,'Welcome to the maya Server!'),(4,0,'*Bem Vindo ao Orion-OTServ.*'),(5,0,'Welcome to TFS 0.4 Remaster');
/*!40000 ALTER TABLE `server_motd` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `server_record`
--

DROP TABLE IF EXISTS `server_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `server_record` (
  `record` int(11) NOT NULL,
  `world_id` tinyint(4) unsigned NOT NULL DEFAULT '0',
  `timestamp` bigint(20) NOT NULL,
  UNIQUE KEY `record` (`record`,`world_id`,`timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `server_record`
--

LOCK TABLES `server_record` WRITE;
/*!40000 ALTER TABLE `server_record` DISABLE KEYS */;
INSERT INTO `server_record` VALUES (0,0,0),(1,0,1396139937),(2,0,1551145102),(3,0,1551145135);
/*!40000 ALTER TABLE `server_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `server_reports`
--

DROP TABLE IF EXISTS `server_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `server_reports` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `world_id` tinyint(4) unsigned NOT NULL DEFAULT '0',
  `player_id` int(11) NOT NULL DEFAULT '1',
  `posx` int(11) NOT NULL DEFAULT '0',
  `posy` int(11) NOT NULL DEFAULT '0',
  `posz` int(11) NOT NULL DEFAULT '0',
  `timestamp` bigint(20) NOT NULL DEFAULT '0',
  `report` text NOT NULL,
  `reads` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `world_id` (`world_id`),
  KEY `reads` (`reads`),
  KEY `player_id` (`player_id`),
  CONSTRAINT `server_reports_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `server_reports`
--

LOCK TABLES `server_reports` WRITE;
/*!40000 ALTER TABLE `server_reports` DISABLE KEYS */;
/*!40000 ALTER TABLE `server_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tile_items`
--

DROP TABLE IF EXISTS `tile_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tile_items` (
  `tile_id` int(10) unsigned NOT NULL,
  `world_id` tinyint(4) unsigned NOT NULL DEFAULT '0',
  `sid` int(11) NOT NULL,
  `pid` int(11) NOT NULL DEFAULT '0',
  `itemtype` int(11) NOT NULL,
  `count` int(11) NOT NULL DEFAULT '0',
  `attributes` blob NOT NULL,
  UNIQUE KEY `tile_id` (`tile_id`,`world_id`,`sid`),
  KEY `sid` (`sid`),
  CONSTRAINT `tile_items_ibfk_1` FOREIGN KEY (`tile_id`) REFERENCES `tiles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tile_items`
--

LOCK TABLES `tile_items` WRITE;
/*!40000 ALTER TABLE `tile_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `tile_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tile_store`
--

DROP TABLE IF EXISTS `tile_store`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tile_store` (
  `house_id` int(10) unsigned NOT NULL,
  `world_id` tinyint(4) unsigned NOT NULL DEFAULT '0',
  `data` longblob NOT NULL,
  KEY `house_id` (`house_id`),
  CONSTRAINT `tile_store_ibfk_1` FOREIGN KEY (`house_id`) REFERENCES `houses` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tile_store`
--

LOCK TABLES `tile_store` WRITE;
/*!40000 ALTER TABLE `tile_store` DISABLE KEYS */;
/*!40000 ALTER TABLE `tile_store` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tiles`
--

DROP TABLE IF EXISTS `tiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tiles` (
  `id` int(10) unsigned NOT NULL,
  `world_id` tinyint(4) unsigned NOT NULL DEFAULT '0',
  `house_id` int(10) unsigned NOT NULL,
  `x` int(5) unsigned NOT NULL,
  `y` int(5) unsigned NOT NULL,
  `z` tinyint(2) unsigned NOT NULL,
  UNIQUE KEY `id` (`id`,`world_id`),
  KEY `x` (`x`,`y`,`z`),
  KEY `house_id` (`house_id`,`world_id`),
  CONSTRAINT `tiles_ibfk_1` FOREIGN KEY (`house_id`, `world_id`) REFERENCES `houses` (`id`, `world_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tiles`
--

LOCK TABLES `tiles` WRITE;
/*!40000 ALTER TABLE `tiles` DISABLE KEYS */;
/*!40000 ALTER TABLE `tiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `z_bug_tracker`
--

DROP TABLE IF EXISTS `z_bug_tracker`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `z_bug_tracker` (
  `account` varchar(255) NOT NULL,
  `type` int(11) NOT NULL,
  `status` int(11) NOT NULL,
  `text` text NOT NULL,
  `id` int(11) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `priority` int(11) NOT NULL,
  `reply` int(11) NOT NULL,
  `who` int(11) NOT NULL,
  `uid` int(11) NOT NULL AUTO_INCREMENT,
  `tag` int(11) NOT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `z_bug_tracker`
--

LOCK TABLES `z_bug_tracker` WRITE;
/*!40000 ALTER TABLE `z_bug_tracker` DISABLE KEYS */;
/*!40000 ALTER TABLE `z_bug_tracker` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `z_changelog`
--

DROP TABLE IF EXISTS `z_changelog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `z_changelog` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(255) NOT NULL DEFAULT '',
  `where` varchar(255) NOT NULL DEFAULT '',
  `date` int(11) NOT NULL DEFAULT '0',
  `description` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `z_changelog`
--

LOCK TABLES `z_changelog` WRITE;
/*!40000 ALTER TABLE `z_changelog` DISABLE KEYS */;
/*!40000 ALTER TABLE `z_changelog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `z_forum`
--

DROP TABLE IF EXISTS `z_forum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `z_forum` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `sticky` tinyint(1) NOT NULL DEFAULT '0',
  `closed` tinyint(1) NOT NULL DEFAULT '0',
  `first_post` int(11) NOT NULL DEFAULT '0',
  `last_post` int(11) NOT NULL DEFAULT '0',
  `section` int(3) NOT NULL DEFAULT '0',
  `icon_id` int(3) NOT NULL DEFAULT '1',
  `replies` int(20) NOT NULL DEFAULT '0',
  `views` int(20) NOT NULL DEFAULT '0',
  `author_aid` int(20) NOT NULL DEFAULT '0',
  `author_guid` int(20) NOT NULL DEFAULT '0',
  `post_text` text NOT NULL,
  `post_topic` varchar(255) NOT NULL,
  `post_smile` tinyint(1) NOT NULL DEFAULT '0',
  `post_date` int(20) NOT NULL DEFAULT '0',
  `last_edit_aid` int(20) NOT NULL DEFAULT '0',
  `edit_date` int(20) NOT NULL DEFAULT '0',
  `post_ip` varchar(32) NOT NULL DEFAULT '0.0.0.0',
  PRIMARY KEY (`id`),
  KEY `section` (`section`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `z_forum`
--

LOCK TABLES `z_forum` WRITE;
/*!40000 ALTER TABLE `z_forum` DISABLE KEYS */;
INSERT INTO `z_forum` VALUES (1,0,0,1,1396134153,1,0,0,4,7391052,7,'somo geneail','Hola',0,1396134153,0,0,'127.0.0.1'),(2,0,0,2,1396201330,1,0,0,1,5976562,8,'hola','hola',0,1396201330,0,0,'127.0.0.1');
/*!40000 ALTER TABLE `z_forum` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `z_monsters`
--

DROP TABLE IF EXISTS `z_monsters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `z_monsters` (
  `hide_creature` tinyint(1) NOT NULL DEFAULT '0',
  `name` varchar(255) NOT NULL,
  `mana` int(11) NOT NULL,
  `exp` int(11) NOT NULL,
  `health` int(11) NOT NULL,
  `speed_lvl` int(11) NOT NULL DEFAULT '1',
  `use_haste` tinyint(1) NOT NULL,
  `voices` text NOT NULL,
  `immunities` varchar(255) NOT NULL,
  `summonable` tinyint(1) NOT NULL,
  `convinceable` tinyint(1) NOT NULL,
  `race` varchar(255) NOT NULL,
  `gfx_name` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `z_monsters`
--

LOCK TABLES `z_monsters` WRITE;
/*!40000 ALTER TABLE `z_monsters` DISABLE KEYS */;
/*!40000 ALTER TABLE `z_monsters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `z_news_tickers`
--

DROP TABLE IF EXISTS `z_news_tickers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `z_news_tickers` (
  `date` int(11) NOT NULL DEFAULT '1',
  `author` int(11) NOT NULL,
  `image_id` int(3) NOT NULL DEFAULT '0',
  `text` text NOT NULL,
  `hide_ticker` tinyint(1) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `z_news_tickers`
--

LOCK TABLES `z_news_tickers` WRITE;
/*!40000 ALTER TABLE `z_news_tickers` DISABLE KEYS */;
INSERT INTO `z_news_tickers` VALUES (1396132851,1,1,'Bem vindo ao Gesior 0.3.8 Edited by Natan Beckman!',1),(1396134209,7391052,0,'hola amigos como estan soy del equipo de bronson server y les mando un saludos a todos gracias por formar parte de esta gran familia',1),(1396148451,7391052,1,'problemas solucionado',1),(1396151826,7391052,0,'hola amigos',0),(1396202088,5976562,0,'bronson onlines de nuevo en linea',0);
/*!40000 ALTER TABLE `z_news_tickers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `z_ots_comunication`
--

DROP TABLE IF EXISTS `z_ots_comunication`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `z_ots_comunication` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL,
  `action` varchar(255) NOT NULL,
  `param1` varchar(255) NOT NULL,
  `param2` varchar(255) NOT NULL,
  `param3` varchar(255) NOT NULL,
  `param4` varchar(255) NOT NULL,
  `param5` varchar(255) NOT NULL,
  `param6` varchar(255) NOT NULL,
  `param7` varchar(255) NOT NULL,
  `delete_it` int(2) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=14 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `z_ots_comunication`
--

LOCK TABLES `z_ots_comunication` WRITE;
/*!40000 ALTER TABLE `z_ots_comunication` DISABLE KEYS */;
/*!40000 ALTER TABLE `z_ots_comunication` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `z_ots_guildcomunication`
--

DROP TABLE IF EXISTS `z_ots_guildcomunication`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `z_ots_guildcomunication` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL,
  `action` varchar(255) NOT NULL,
  `param1` varchar(255) NOT NULL,
  `param2` varchar(255) NOT NULL,
  `param3` varchar(255) NOT NULL,
  `param4` varchar(255) NOT NULL,
  `param5` varchar(255) NOT NULL,
  `param6` varchar(255) NOT NULL,
  `param7` varchar(255) NOT NULL,
  `delete_it` int(2) NOT NULL DEFAULT '1'
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `z_ots_guildcomunication`
--

LOCK TABLES `z_ots_guildcomunication` WRITE;
/*!40000 ALTER TABLE `z_ots_guildcomunication` DISABLE KEYS */;
/*!40000 ALTER TABLE `z_ots_guildcomunication` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `z_polls`
--

DROP TABLE IF EXISTS `z_polls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `z_polls` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `question` varchar(255) NOT NULL,
  `end` int(11) NOT NULL,
  `start` int(11) NOT NULL,
  `answers` int(11) NOT NULL,
  `votes_all` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `z_polls`
--

LOCK TABLES `z_polls` WRITE;
/*!40000 ALTER TABLE `z_polls` DISABLE KEYS */;
/*!40000 ALTER TABLE `z_polls` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `z_polls_answers`
--

DROP TABLE IF EXISTS `z_polls_answers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `z_polls_answers` (
  `poll_id` int(11) NOT NULL,
  `answer_id` int(11) NOT NULL,
  `answer` varchar(255) NOT NULL,
  `votes` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `z_polls_answers`
--

LOCK TABLES `z_polls_answers` WRITE;
/*!40000 ALTER TABLE `z_polls_answers` DISABLE KEYS */;
/*!40000 ALTER TABLE `z_polls_answers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `z_shop_history_item`
--

DROP TABLE IF EXISTS `z_shop_history_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `z_shop_history_item` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `to_name` varchar(255) NOT NULL DEFAULT '0',
  `to_account` int(11) NOT NULL DEFAULT '0',
  `from_nick` varchar(255) NOT NULL,
  `from_account` int(11) NOT NULL DEFAULT '0',
  `price` int(11) NOT NULL DEFAULT '0',
  `offer_id` int(11) NOT NULL DEFAULT '0',
  `trans_state` varchar(255) NOT NULL,
  `trans_start` int(11) NOT NULL DEFAULT '0',
  `trans_real` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=14 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `z_shop_history_item`
--

LOCK TABLES `z_shop_history_item` WRITE;
/*!40000 ALTER TABLE `z_shop_history_item` DISABLE KEYS */;
INSERT INTO `z_shop_history_item` VALUES (1,'Godmaya',5976562,'',5976562,20,0,'realized',1396142436,1396142436),(2,'Godmaya',5976562,'',5976562,20,0,'realized',1396143220,1396143493),(3,'Godmaya',5976562,'',5976562,20,0,'realized',1396143282,1396143514),(4,'Godmaya',5976562,'',5976562,5,0,'realized',1396143666,1396143666),(5,'Godmaya',5976562,'',5976562,5,0,'realized',1396143754,1396143754),(6,'Godmaya',5976562,'',5976562,20,0,'realized',1396148806,1396152238),(7,'Maya',5976562,'',5976562,20,0,'realized',1396148837,1396148837),(8,'Maya',5976562,'',5976562,5,0,'realized',1396322488,1396322488),(9,'Maya',5976562,'',5976562,5,0,'realized',1396322622,1396322622),(10,'Maya',5976562,'',5976562,5,0,'realized',1396365499,1396365499),(11,'Maya',5976562,'',5976562,5,0,'realized',1396365626,1396365626),(12,'Maya',5976562,'',5976562,5,0,'realized',1396365639,1396365639),(13,'Maya',5976562,'',5976562,20,0,'realized',1396365702,1396365702);
/*!40000 ALTER TABLE `z_shop_history_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `z_shop_history_pacc`
--

DROP TABLE IF EXISTS `z_shop_history_pacc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `z_shop_history_pacc` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `to_name` varchar(255) NOT NULL DEFAULT '0',
  `to_account` int(11) NOT NULL DEFAULT '0',
  `from_nick` varchar(255) NOT NULL,
  `from_account` int(11) NOT NULL DEFAULT '0',
  `price` int(11) NOT NULL DEFAULT '0',
  `pacc_days` int(11) NOT NULL DEFAULT '0',
  `trans_state` varchar(255) NOT NULL,
  `trans_start` int(11) NOT NULL DEFAULT '0',
  `trans_real` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `z_shop_history_pacc`
--

LOCK TABLES `z_shop_history_pacc` WRITE;
/*!40000 ALTER TABLE `z_shop_history_pacc` DISABLE KEYS */;
/*!40000 ALTER TABLE `z_shop_history_pacc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `z_shop_offer`
--

DROP TABLE IF EXISTS `z_shop_offer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `z_shop_offer` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `points` int(11) NOT NULL DEFAULT '0',
  `itemid1` int(11) NOT NULL DEFAULT '0',
  `count1` int(11) NOT NULL DEFAULT '0',
  `itemid2` int(11) NOT NULL DEFAULT '0',
  `count2` int(11) NOT NULL DEFAULT '0',
  `offer_type` varchar(255) DEFAULT NULL,
  `offer_description` text NOT NULL,
  `offer_name` varchar(255) NOT NULL,
  `pid` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `z_shop_offer`
--

LOCK TABLES `z_shop_offer` WRITE;
/*!40000 ALTER TABLE `z_shop_offer` DISABLE KEYS */;
INSERT INTO `z_shop_offer` VALUES (9,15,12649,1,0,0,'item','You see a donate sword (Atk:55 physical + 10 holy, Def:50 +2).\r\nIt can only be wielded properly by players of level 10 or higher.','donate sword',0),(2,20,18465,1,0,0,'item','comprame?','joder buena',0),(3,5,2160,100,0,0,'item','comprame ya','crystales',0),(4,5,2520,1,0,0,'item','','demon shield',0),(5,15,0,0,0,0,'changename','change name','change name',0),(6,15,0,0,0,0,'redskull','red skull off','red skull off',0),(7,15,0,0,0,0,'unban','ban off','ban off',0),(8,15,0,30,0,0,'pacc','premiun uplvl doble exp','premiun uplvl doble exp',0);
/*!40000 ALTER TABLE `z_shop_offer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `z_spells`
--

DROP TABLE IF EXISTS `z_spells`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `z_spells` (
  `name` varchar(255) NOT NULL,
  `spell` varchar(255) NOT NULL,
  `spell_type` varchar(255) NOT NULL,
  `mana` int(11) NOT NULL DEFAULT '0',
  `lvl` int(11) NOT NULL DEFAULT '0',
  `mlvl` int(11) NOT NULL DEFAULT '0',
  `soul` int(11) NOT NULL DEFAULT '0',
  `pacc` varchar(255) NOT NULL,
  `vocations` varchar(255) NOT NULL,
  `conj_count` int(11) NOT NULL DEFAULT '0',
  `hide_spell` int(11) NOT NULL DEFAULT '0'
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `z_spells`
--

LOCK TABLES `z_spells` WRITE;
/*!40000 ALTER TABLE `z_spells` DISABLE KEYS */;
/*!40000 ALTER TABLE `z_spells` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zaypay_payment`
--

DROP TABLE IF EXISTS `zaypay_payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `zaypay_payment` (
  `payID` bigint(30) NOT NULL,
  `account_id` int(20) NOT NULL,
  `status` varchar(255) NOT NULL,
  PRIMARY KEY (`payID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zaypay_payment`
--

LOCK TABLES `zaypay_payment` WRITE;
/*!40000 ALTER TABLE `zaypay_payment` DISABLE KEYS */;
/*!40000 ALTER TABLE `zaypay_payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `znote`
--

DROP TABLE IF EXISTS `znote`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `znote` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `version` varchar(30) NOT NULL COMMENT 'Znote AAC version',
  `installed` int(10) NOT NULL,
  `cached` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `znote`
--

LOCK TABLES `znote` WRITE;
/*!40000 ALTER TABLE `znote` DISABLE KEYS */;
INSERT INTO `znote` VALUES (2,'1.5_SVN',1431969633,NULL);
/*!40000 ALTER TABLE `znote` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `znote_accounts`
--

DROP TABLE IF EXISTS `znote_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `znote_accounts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `account_id` int(11) NOT NULL,
  `ip` int(10) NOT NULL,
  `created` int(10) NOT NULL,
  `points` int(10) DEFAULT '0',
  `cooldown` int(10) DEFAULT '0',
  `active` tinyint(4) NOT NULL DEFAULT '0',
  `activekey` int(11) NOT NULL,
  `flag` int(11) NOT NULL,
  `active_email` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `znote_accounts`
--

LOCK TABLES `znote_accounts` WRITE;
/*!40000 ALTER TABLE `znote_accounts` DISABLE KEYS */;
INSERT INTO `znote_accounts` VALUES (2,1,0,1431969633,0,0,0,0,0,0);
/*!40000 ALTER TABLE `znote_accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `znote_changelog`
--

DROP TABLE IF EXISTS `znote_changelog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `znote_changelog` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `text` varchar(255) NOT NULL,
  `time` int(11) NOT NULL,
  `report_id` int(11) NOT NULL,
  `status` tinyint(3) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `znote_changelog`
--

LOCK TABLES `znote_changelog` WRITE;
/*!40000 ALTER TABLE `znote_changelog` DISABLE KEYS */;
/*!40000 ALTER TABLE `znote_changelog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `znote_deleted_characters`
--

DROP TABLE IF EXISTS `znote_deleted_characters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `znote_deleted_characters` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `original_account_id` int(11) NOT NULL,
  `character_name` varchar(255) NOT NULL,
  `time` datetime NOT NULL,
  `done` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `znote_deleted_characters`
--

LOCK TABLES `znote_deleted_characters` WRITE;
/*!40000 ALTER TABLE `znote_deleted_characters` DISABLE KEYS */;
/*!40000 ALTER TABLE `znote_deleted_characters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `znote_forum`
--

DROP TABLE IF EXISTS `znote_forum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `znote_forum` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `access` tinyint(4) NOT NULL,
  `closed` tinyint(4) NOT NULL,
  `hidden` tinyint(4) NOT NULL,
  `guild_id` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `znote_forum`
--

LOCK TABLES `znote_forum` WRITE;
/*!40000 ALTER TABLE `znote_forum` DISABLE KEYS */;
INSERT INTO `znote_forum` VALUES (1,'Staff Board',4,0,0,0),(2,'Tutors Board',2,0,0,0),(3,'Discussion',1,0,0,0),(4,'Feedback',1,0,1,0);
/*!40000 ALTER TABLE `znote_forum` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `znote_forum_posts`
--

DROP TABLE IF EXISTS `znote_forum_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `znote_forum_posts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `thread_id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `player_name` varchar(50) NOT NULL,
  `text` text NOT NULL,
  `created` int(11) NOT NULL,
  `updated` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `znote_forum_posts`
--

LOCK TABLES `znote_forum_posts` WRITE;
/*!40000 ALTER TABLE `znote_forum_posts` DISABLE KEYS */;
/*!40000 ALTER TABLE `znote_forum_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `znote_forum_threads`
--

DROP TABLE IF EXISTS `znote_forum_threads`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `znote_forum_threads` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `forum_id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `player_name` varchar(50) NOT NULL,
  `title` varchar(50) NOT NULL,
  `text` text NOT NULL,
  `created` int(11) NOT NULL,
  `updated` int(11) NOT NULL,
  `sticky` tinyint(4) NOT NULL,
  `hidden` tinyint(4) NOT NULL,
  `closed` tinyint(4) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `znote_forum_threads`
--

LOCK TABLES `znote_forum_threads` WRITE;
/*!40000 ALTER TABLE `znote_forum_threads` DISABLE KEYS */;
/*!40000 ALTER TABLE `znote_forum_threads` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `znote_guild_wars`
--

DROP TABLE IF EXISTS `znote_guild_wars`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `znote_guild_wars` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `limit` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  CONSTRAINT `znote_guild_wars_ibfk_1` FOREIGN KEY (`id`) REFERENCES `guild_wars` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `znote_guild_wars`
--

LOCK TABLES `znote_guild_wars` WRITE;
/*!40000 ALTER TABLE `znote_guild_wars` DISABLE KEYS */;
/*!40000 ALTER TABLE `znote_guild_wars` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `znote_images`
--

DROP TABLE IF EXISTS `znote_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `znote_images` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(30) NOT NULL,
  `desc` text NOT NULL,
  `date` int(11) NOT NULL,
  `status` int(11) NOT NULL,
  `image` varchar(30) NOT NULL,
  `account_id` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `znote_images`
--

LOCK TABLES `znote_images` WRITE;
/*!40000 ALTER TABLE `znote_images` DISABLE KEYS */;
/*!40000 ALTER TABLE `znote_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `znote_news`
--

DROP TABLE IF EXISTS `znote_news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `znote_news` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(30) NOT NULL,
  `text` text NOT NULL,
  `date` int(11) NOT NULL,
  `pid` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `znote_news`
--

LOCK TABLES `znote_news` WRITE;
/*!40000 ALTER TABLE `znote_news` DISABLE KEYS */;
/*!40000 ALTER TABLE `znote_news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `znote_paygol`
--

DROP TABLE IF EXISTS `znote_paygol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `znote_paygol` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `account_id` int(11) NOT NULL,
  `price` int(11) NOT NULL,
  `points` int(11) NOT NULL,
  `message_id` varchar(255) NOT NULL,
  `service_id` varchar(255) NOT NULL,
  `shortcode` varchar(255) NOT NULL,
  `keyword` varchar(255) NOT NULL,
  `message` varchar(255) NOT NULL,
  `sender` varchar(255) NOT NULL,
  `operator` varchar(255) NOT NULL,
  `country` varchar(255) NOT NULL,
  `currency` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `znote_paygol`
--

LOCK TABLES `znote_paygol` WRITE;
/*!40000 ALTER TABLE `znote_paygol` DISABLE KEYS */;
/*!40000 ALTER TABLE `znote_paygol` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `znote_paypal`
--

DROP TABLE IF EXISTS `znote_paypal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `znote_paypal` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `txn_id` varchar(30) NOT NULL,
  `email` varchar(255) NOT NULL,
  `accid` int(11) NOT NULL,
  `price` int(11) NOT NULL,
  `points` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `znote_paypal`
--

LOCK TABLES `znote_paypal` WRITE;
/*!40000 ALTER TABLE `znote_paypal` DISABLE KEYS */;
/*!40000 ALTER TABLE `znote_paypal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `znote_player_reports`
--

DROP TABLE IF EXISTS `znote_player_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `znote_player_reports` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `posx` int(6) NOT NULL,
  `posy` int(6) NOT NULL,
  `posz` int(6) NOT NULL,
  `report_description` varchar(255) NOT NULL,
  `date` int(11) NOT NULL,
  `status` tinyint(3) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `znote_player_reports`
--

LOCK TABLES `znote_player_reports` WRITE;
/*!40000 ALTER TABLE `znote_player_reports` DISABLE KEYS */;
/*!40000 ALTER TABLE `znote_player_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `znote_players`
--

DROP TABLE IF EXISTS `znote_players`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `znote_players` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_id` int(11) NOT NULL,
  `created` int(11) NOT NULL,
  `hide_char` tinyint(4) NOT NULL,
  `comment` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `znote_players`
--

LOCK TABLES `znote_players` WRITE;
/*!40000 ALTER TABLE `znote_players` DISABLE KEYS */;
INSERT INTO `znote_players` VALUES (1,1,1431969633,0,'. . .'),(2,16,1785437888,0,'');
/*!40000 ALTER TABLE `znote_players` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `znote_shop`
--

DROP TABLE IF EXISTS `znote_shop`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `znote_shop` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` int(11) NOT NULL,
  `itemid` int(11) DEFAULT NULL,
  `count` int(11) NOT NULL DEFAULT '1',
  `description` varchar(255) NOT NULL,
  `points` int(11) NOT NULL DEFAULT '10',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `znote_shop`
--

LOCK TABLES `znote_shop` WRITE;
/*!40000 ALTER TABLE `znote_shop` DISABLE KEYS */;
/*!40000 ALTER TABLE `znote_shop` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `znote_shop_logs`
--

DROP TABLE IF EXISTS `znote_shop_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `znote_shop_logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `account_id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `type` int(11) NOT NULL,
  `itemid` int(11) NOT NULL,
  `count` int(11) NOT NULL,
  `points` int(11) NOT NULL,
  `time` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `znote_shop_logs`
--

LOCK TABLES `znote_shop_logs` WRITE;
/*!40000 ALTER TABLE `znote_shop_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `znote_shop_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `znote_shop_orders`
--

DROP TABLE IF EXISTS `znote_shop_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `znote_shop_orders` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `account_id` int(11) NOT NULL,
  `type` int(11) NOT NULL,
  `itemid` int(11) NOT NULL,
  `count` int(11) NOT NULL,
  `time` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `znote_shop_orders`
--

LOCK TABLES `znote_shop_orders` WRITE;
/*!40000 ALTER TABLE `znote_shop_orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `znote_shop_orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `znote_tickets`
--

DROP TABLE IF EXISTS `znote_tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `znote_tickets` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `owner` int(11) NOT NULL,
  `username` varchar(32) CHARACTER SET latin1 NOT NULL,
  `subject` text CHARACTER SET latin1 NOT NULL,
  `message` text CHARACTER SET latin1 NOT NULL,
  `ip` int(11) NOT NULL,
  `creation` int(11) NOT NULL,
  `status` varchar(20) CHARACTER SET latin1 NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `znote_tickets`
--

LOCK TABLES `znote_tickets` WRITE;
/*!40000 ALTER TABLE `znote_tickets` DISABLE KEYS */;
/*!40000 ALTER TABLE `znote_tickets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `znote_tickets_replies`
--

DROP TABLE IF EXISTS `znote_tickets_replies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `znote_tickets_replies` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tid` int(11) NOT NULL,
  `username` varchar(32) CHARACTER SET latin1 NOT NULL,
  `message` text CHARACTER SET latin1 NOT NULL,
  `created` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `znote_tickets_replies`
--

LOCK TABLES `znote_tickets_replies` WRITE;
/*!40000 ALTER TABLE `znote_tickets_replies` DISABLE KEYS */;
/*!40000 ALTER TABLE `znote_tickets_replies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `znote_visitors`
--

DROP TABLE IF EXISTS `znote_visitors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `znote_visitors` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ip` int(11) NOT NULL,
  `value` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `znote_visitors`
--

LOCK TABLES `znote_visitors` WRITE;
/*!40000 ALTER TABLE `znote_visitors` DISABLE KEYS */;
/*!40000 ALTER TABLE `znote_visitors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `znote_visitors_details`
--

DROP TABLE IF EXISTS `znote_visitors_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `znote_visitors_details` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ip` int(11) NOT NULL,
  `time` int(11) NOT NULL,
  `type` tinyint(4) NOT NULL,
  `account_id` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `znote_visitors_details`
--

LOCK TABLES `znote_visitors_details` WRITE;
/*!40000 ALTER TABLE `znote_visitors_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `znote_visitors_details` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-30 15:18:53
