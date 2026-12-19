-- View definers use the importing account; SQL SECURITY remains unchanged.
CREATE DATABASE  IF NOT EXISTS `login_` /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `login_`;
-- MySQL dump 10.13  Distrib 8.0.46, for macos15 (arm64)
--
-- Host: localhost    Database: login_
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `device_states`
--

DROP TABLE IF EXISTS `device_states`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `device_states` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `uuid` char(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
  `state` enum('logged_in','playing','logged_out','deleted') CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
  `SessionID` char(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
  `deviceId` char(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `TIME_` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `devices_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `state` (`state`),
  KEY `deviceId` (`deviceId`),
  KEY `time` (`TIME_`),
  KEY `sessionID` (`SessionID`),
  KEY `fk_devices_idx` (`devices_id`),
  CONSTRAINT `fk_devices` FOREIGN KEY (`devices_id`) REFERENCES `devices` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `device_states`
--

LOCK TABLES `device_states` WRITE;
/*!40000 ALTER TABLE `device_states` DISABLE KEYS */;
INSERT INTO `device_states` VALUES (1,'97c6fd76-ed90-11e9-871a-874ce8a992e2','logged_out','83A9238837B6468F64542650D6E9E2CA.worker1','A28A4152-3F11-44D0-A373-8795E51D47F4','2021-09-08 13:46:25',1),(2,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','P5g0pwGCYyM_YXDQ8YQS7pvpRVaobGfX7cv_vlnA','05014760511515148066737532','2021-10-23 17:56:32',2),(3,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','g9Svsdnr5Nt-yQliuWyDG6mLXN8_7wEFiPuw_RuP','rrczz97refub4x54xath7yqnrhsnam9fisnt','2021-10-09 18:15:39',3),(4,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','_688OnyprnQJsicU21ZEErDeY36xpxtWFjmmuhxY','xv7mirzwaf40c9updi4-0ytynhr5v50v2yt5','2021-10-09 19:53:17',4),(5,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','LkhO5YFupQ5hyOEzx7nJjz-RMJc1J-iAzIvK7tn9','wcugzd3g910913k2g11e9i20b3p1nbwy4r5h','2021-10-10 16:09:49',5),(6,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','DHXtYGqIYV9rG-WfbY60Lz-Zwyi11Sz-CRPxtvVR','3eaiqi36umdbhmm5xqb2i42qaqi85v0w9l4r','2021-10-10 16:14:45',6),(7,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','QUck52Q7l1xwp7ovZJmkIGrFzeNV3Oj999jg8cUS','o5cc307tnyxuiog2piozlcxyfbc2m9o1ewz4','2021-10-10 16:15:03',7),(8,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','Bc5Pztxli_hktsq3XOUAV7vy9ybgDsZyUfiCenEW','2501015753736940460671537365900144024','2021-10-10 16:43:39',8),(9,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','JGExtmB1zr-W5RD0vQECMMJ8edLYIkFtr8Gom4-M','ao3m6k5xoaky7fsqsxyqslmrtqal65vsdy-t','2021-10-10 18:10:44',9),(10,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','8CpUNdqT9KKSZMfVBgVf-9UR8dWaongSBiuZwWnu','m843srhm--apm3e3xltr180xv--nud74vfs3','2021-10-10 20:13:18',10),(11,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','XqdFSakZhK8gh0tkbCeP6Y6EOgloCOGfX2uKz-Dx','amim69r13apayl4bbq632v2-v6kqurrbyc29','2021-10-12 16:09:25',11),(12,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','c-E9DO0zzWCIn_HF1NXpPElni9auEDvFVAXwCXvn','exnae728ikvi0ro-6m7yzmznl00283xhiorl','2021-10-12 16:13:14',12),(13,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','I8Wrnc8zMyu2Erp-frGpgSwrEULivNMmqOmkkbFO','kgy343up5r9e7d2zbk5-a31vb2w3nwvsri0n','2021-10-12 16:15:59',13),(14,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','bpzr7s33YPrdZtfcZZC0hYe9cAbBDVafp2PRZV2d','tsq8q7967-k2u5yz9gi3blzhvo42qyotg0wm','2021-10-12 16:18:31',14),(15,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','3eML9_ab6oSQxnhOwnhtWEE9pCFvHIGUz0JJH_RJ','i43ed0ta8cspyxp6mcggxs75vrf9h4m3fcam','2021-10-12 16:37:02',15),(16,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','l47gpV7J0OtDdVq6AMb6QqGbEbe4zE5tdz0NRzrd','5onra7wno5h8mwqv76l-bxw4k58nulnznpw0','2021-10-12 16:37:22',16),(17,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','mDD9rHLK_jYI_0myzaG2RfvIYjzCilIP8UHEpAtI','088bxazsdy1yu3y6ysug9i5luqtpx-r67mdw','2021-10-12 16:38:20',17),(18,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','_86x0aXSShcMNoMEKUbMYdiie0ANDB__34RVXzv4','o-0ym2u37-mf6-bnw4saxrxi9mbteq1z5-f5','2021-10-12 16:42:27',18),(19,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','VXlrk4CpOkkFeS58gRnLfNulG45pppnXI16qQr1C','ood0h8gbt6xruz5odp868pyudu2qkbnyty5z','2021-10-12 16:43:21',19),(20,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','cReun1IWJatWusWLXB2McVGtZiqQhSayRqXJUUkz','c581afsuh2sy2z3b6p-dcllwqsk9typzw-bu','2021-10-12 16:44:34',20),(21,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','Uxvbcw9J4qUaeM0nxb95ZxJOs7VGFUcGF8Rtqj15','g-crbsa6suwn4yn2t6od30fkczaxv8lq7b8p','2021-10-12 16:57:12',21),(22,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','rojFtHve00H648kaXntNR2jffSDug5waFy0DAPg9','m91mplnwp07m-fhd9p1qd-rtmg5dccbi2dxz','2021-10-12 17:45:09',22),(23,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','rBNgPCVFEgSA28Q6Qfooytvt4nqi3prt6PQicEuZ','a1hnt9ia651buutbh2xu7fphlor1xnd-scsn','2021-10-12 18:52:41',23),(24,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','cmrV_yfW0edi8oEwe1UeuknWq4AE_HBHl2-amOhm','thhdy9xz6w7f-i6mwg1d4z1bkv5pspnzxk1u','2021-10-12 18:52:42',24),(25,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','VDkCdHBANb4hdd5AfGJIZiTQ2kK2w4RaJd-ignas','r32eo0e9elvhc-u6uagwy6ey1dxenit9hxir','2021-10-12 18:53:32',25),(26,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','4GcWkaM7y74jH9HUtq22We80S6jxnvwuocAT2oTT','kqpt901gmqr1zh7u9hcha9fsom8qw4t-otzx','2021-10-12 19:01:17',26),(27,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','u8WUrNyMdIRuw8dX_bmDwy85JVErT-afpr5CwcD5','n2ctih9eolg32ffvlzdn6d0tzzl8pvh1kimw','2021-10-12 19:01:18',27),(28,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','_KmUQQE-KjQlbn_0OxVj3zb9IdJ94bnVtoNT0PPo','crydq71b5n4wwrl23s5bfw7csy73461ylayf','2021-10-12 19:14:16',28),(29,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','VvegM0mb6hu6RNkj1DoV4CQC4mj9GDwmqAuPw7UZ','pmevuldv9tqwvgp71h0a2-5r41ey2nv9arg7','2021-10-12 19:14:17',29),(30,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','jYbrIWnwXvHCBbqfS4UxYA3QVS9PGDTAmG3ivNgX','-zqf-vd9728fu7c02dkr6vq-m5c0h-77bki9','2021-10-12 19:17:41',30),(31,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','gvIaIhxMeLGpWKQuZXvrleOQY39ctVM0igoDIjtZ','yu0to-gc8m89cuhvvzefsbf2tb397hwz-6u-','2021-10-12 19:36:11',31),(32,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','vLnNozak0rhhTEaX9maZEeVXkYNyNP1i1U1mBTTj','b2qs290kfpx8v6c9yaeokwzo1adyakxkb-6y','2021-10-12 20:45:40',32),(33,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','mKz-iRYe8ujHyBCDlBnwtnAFT_e93eSeByX6TA-i','oaop6iwd6c20zv914afifaelw6z-slmbtolx','2021-10-13 00:46:20',33),(34,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','yZnKz5_s0F5Sn38pG6cqgiMFM9PF9Q3_yrfz5_E1','ooo1glz042o9hnn32yt2ui1m32z8zbbd4p6-','2021-10-13 07:45:21',34),(35,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','HXtys9Q2nXxhbFJU-5qMJ6ypWDsyfJgCoHvjg7tk','y5mhq6t2eko7d75wlrbtlslkqvqxpex4zg4z','2021-10-13 09:28:48',35),(36,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','sXrYZ9dnwAZxXZX4y1kJ33DIour7Ux42nnVySme5','05015060511515148081237532','2021-10-17 10:29:34',36),(37,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','g_8ClpwlNe2Ex3fnItF3pyaU-j9zQv_aH12KSQG6','12345678','2021-10-21 13:28:01',37),(38,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','NXDTONlIqjFxr0hpVBojEqh8vmdiYgxjaKxxidhE','25010157537369604664110537365900144024','2021-12-24 12:02:18',38),(39,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','iE9o3ykxPvUgD46y82YJ-qGfm05_VxcV_r0WKl97','05015260511515148081237532','2022-11-23 10:34:15',39),(40,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','EW3zWkpWuLF8Jj_iEu7J1nUwOrIFR6KzwJOEncuH','2501015753736105000537365900144024','2022-09-21 09:18:47',40),(41,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','eBcBDZv959PLg25COPL7c7FfG8YL8nGq_w_wGyca','F5758198-49E6-4FE9-99E8-F43B14D56058','2022-11-27 19:09:24',41),(42,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','EgX_rmoJv7MWB3L0gHOOKkd5pgcAMdzTLHk06iCZ','250101576051151616051151982151224','2022-12-12 07:07:36',42),(43,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_in','-XPghDtLqnWIJjtOKj2t2ATRe4wsL4oxsKwUKIM6','E194BD96-7F89-4992-B0A6-C461E7284007','2022-12-13 11:26:17',43),(44,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','N1v7tOFMZcXy1aO13v1fbR00QyWxFA3ZyPbhUUZR','05016160511515148081237532','2022-12-13 11:42:47',44),(45,'10ddc6e8-40d6-11f1-a49a-9abc55cdc2c6','logged_out','F8RujqK_AVt-mjqj57LSZ4-QbNjtIZeHw3YbHB89','2501015753736147000537365982151230','2026-04-25 18:58:02',45),(46,'91bad4a7-40d6-11f1-a49a-9abc55cdc2c6','logged_out','F8RujqK_AVt-mjqj57LSZ4-QbNjtIZeHw3YbHB89','2501015753736147000537365982151230','2026-04-25 18:58:02',46),(47,'c81e3d44-40d8-11f1-a49a-9abc55cdc2c6','logged_out','dguGptvh9-kIbDEYqZIiJL0jiqjWYt7s8tC-EzsT','2501015753736147000537365982151230','2026-04-25 19:30:03',47),(48,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','xvSIdQfRG4ytoHohDTCTFY1HOa7UbCQ_WgKUl2Wm','2A05E83A-4814-4A17-8462-CA744F65E0D2','2026-05-07 16:54:09',48),(49,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','gcFtxO1hMwresnH98WbwzNeGHyIUJhw7n0ZNUGci','A7D0CBEA-B9CB-4108-8BE5-5202D380ACD8','2026-05-08 19:39:46',49),(50,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','7xL9iyjpiuQSZkAPiOyzY3u-ifwVG5z8aUpqbhdV','5D867154-A9C2-41A0-B3CE-6CC45E7A6A04','2026-05-24 06:19:09',50),(51,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','gI6p4nW17Tl7v7kDhO-VMA72HeJvDEyrI4k_dAlX','2501015753736148000537365982151230','2026-05-09 14:58:56',51),(52,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','4I9lKxaDDT1A_xzhHPHOfKTJqsqByMLp81bIMKbt','25018760511515148587440224','2026-05-09 06:29:52',52),(53,'97c6fd76-ed90-11e9-871a-874ce8a992e2','logged_out','pMblOa3_8KIPbkSKvkgjHuh7fd1XDYgs-VNBYG9E','25018760511515148587440224','2026-05-09 06:30:46',53),(54,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','Ay5odupuSIxRf8B7VMFdUaGXXfH4QJ2vqc29gigJ','25010157537361550005373651080192024','2026-10-09 22:49:42',54),(55,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','0icrqS0hO97cHUA_PONA72ZxQUfu9Ez2nmyyGSDJ','BDF498BB-C11C-4F8B-A26D-02654286F206','2026-10-25 16:33:47',55),(56,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','kVWmpqOdSzSu8R96Qcsn5w0T3XJwtZ563MFI9Htf','3AFCCAA5-209C-4CDF-A1AE-BAB984EF7D8A','2026-10-25 20:02:58',56),(57,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','jwqdAwIshUv_qWjHgn4q3aTCgQISZ8yGrGOVKdDS','6AABC07F-813F-47D9-969C-21216214CB4A','2026-12-12 11:11:48',57),(58,'97c6fd76-ed90-11e9-871a-874ce8a992e2','logged_in',NULL,'6AABC07F-813F-47D9-969C-21216214CB4A','2026-12-11 22:05:18',58);
/*!40000 ALTER TABLE `device_states` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `devices`
--

DROP TABLE IF EXISTS `devices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `devices` (
  `id` int NOT NULL AUTO_INCREMENT,
  `deviceId` char(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
  `uuid` char(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
  `TIME_` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `uuid` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `devices`
--

LOCK TABLES `devices` WRITE;
/*!40000 ALTER TABLE `devices` DISABLE KEYS */;
INSERT INTO `devices` VALUES (1,'A28A4152-3F11-44D0-A373-8795E51D47F4','97c6fd76-ed90-11e9-871a-874ce8a992e2','2021-09-08 13:14:54'),(2,'05014760511515148066737532','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-07 20:18:44'),(3,'rrczz97refub4x54xath7yqnrhsnam9fisnt','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-09 18:15:37'),(4,'xv7mirzwaf40c9updi4-0ytynhr5v50v2yt5','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-09 19:53:15'),(5,'wcugzd3g910913k2g11e9i20b3p1nbwy4r5h','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-09 20:56:03'),(6,'3eaiqi36umdbhmm5xqb2i42qaqi85v0w9l4r','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-09 21:00:59'),(7,'o5cc307tnyxuiog2piozlcxyfbc2m9o1ewz4','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-09 21:01:17'),(8,'2501015753736940460671537365900144024','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-10 16:11:45'),(9,'ao3m6k5xoaky7fsqsxyqslmrtqal65vsdy-t','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-10 16:43:35'),(10,'m843srhm--apm3e3xltr180xv--nud74vfs3','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-10 19:43:18'),(11,'amim69r13apayl4bbq632v2-v6kqurrbyc29','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 15:39:25'),(12,'exnae728ikvi0ro-6m7yzmznl00283xhiorl','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 15:43:14'),(13,'kgy343up5r9e7d2zbk5-a31vb2w3nwvsri0n','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 15:45:58'),(14,'tsq8q7967-k2u5yz9gi3blzhvo42qyotg0wm','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 15:48:30'),(15,'i43ed0ta8cspyxp6mcggxs75vrf9h4m3fcam','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 16:07:02'),(16,'5onra7wno5h8mwqv76l-bxw4k58nulnznpw0','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 16:07:22'),(17,'088bxazsdy1yu3y6ysug9i5luqtpx-r67mdw','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 16:08:19'),(18,'o-0ym2u37-mf6-bnw4saxrxi9mbteq1z5-f5','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 16:12:26'),(19,'ood0h8gbt6xruz5odp868pyudu2qkbnyty5z','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 16:13:20'),(20,'c581afsuh2sy2z3b6p-dcllwqsk9typzw-bu','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 16:14:33'),(21,'g-crbsa6suwn4yn2t6od30fkczaxv8lq7b8p','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 16:27:12'),(22,'m91mplnwp07m-fhd9p1qd-rtmg5dccbi2dxz','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 17:15:08'),(23,'a1hnt9ia651buutbh2xu7fphlor1xnd-scsn','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 17:22:27'),(24,'thhdy9xz6w7f-i6mwg1d4z1bkv5pspnzxk1u','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 17:22:28'),(25,'r32eo0e9elvhc-u6uagwy6ey1dxenit9hxir','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 17:23:17'),(26,'kqpt901gmqr1zh7u9hcha9fsom8qw4t-otzx','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 17:31:02'),(27,'n2ctih9eolg32ffvlzdn6d0tzzl8pvh1kimw','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 17:31:03'),(28,'crydq71b5n4wwrl23s5bfw7csy73461ylayf','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 17:44:02'),(29,'pmevuldv9tqwvgp71h0a2-5r41ey2nv9arg7','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 17:44:03'),(30,'-zqf-vd9728fu7c02dkr6vq-m5c0h-77bki9','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 17:47:26'),(31,'yu0to-gc8m89cuhvvzefsbf2tb397hwz-6u-','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 19:06:11'),(32,'b2qs290kfpx8v6c9yaeokwzo1adyakxkb-6y','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 19:16:15'),(33,'oaop6iwd6c20zv914afifaelw6z-slmbtolx','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 19:17:28'),(34,'ooo1glz042o9hnn32yt2ui1m32z8zbbd4p6-','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 19:19:12'),(35,'y5mhq6t2eko7d75wlrbtlslkqvqxpex4zg4z','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 19:25:48'),(36,'05015060511515148081237532','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-16 16:43:54'),(37,'12345678','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-21 11:37:04'),(38,'25010157537369604664110537365900144024','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-12-23 14:40:07'),(39,'05015260511515148081237532','65f63602-6ddf-11e5-8441-71caa0c5f788','2022-02-20 14:07:04'),(40,'2501015753736105000537365900144024','65f63602-6ddf-11e5-8441-71caa0c5f788','2022-09-21 07:22:48'),(41,'F5758198-49E6-4FE9-99E8-F43B14D56058','65f63602-6ddf-11e5-8441-71caa0c5f788','2022-09-21 09:05:02'),(42,'250101576051151616051151982151224','65f63602-6ddf-11e5-8441-71caa0c5f788','2022-12-11 21:43:09'),(43,'E194BD96-7F89-4992-B0A6-C461E7284007','65f63602-6ddf-11e5-8441-71caa0c5f788','2022-12-12 07:07:46'),(44,'05016160511515148081237532','65f63602-6ddf-11e5-8441-71caa0c5f788','2022-12-13 08:56:19'),(45,'2501015753736147000537365982151230','10ddc6e8-40d6-11f1-a49a-9abc55cdc2c6','2026-04-25 18:39:17'),(46,'2501015753736147000537365982151230','91bad4a7-40d6-11f1-a49a-9abc55cdc2c6','2026-04-25 18:42:53'),(47,'2501015753736147000537365982151230','c81e3d44-40d8-11f1-a49a-9abc55cdc2c6','2026-04-25 18:58:43'),(48,'2A05E83A-4814-4A17-8462-CA744F65E0D2','65f63602-6ddf-11e5-8441-71caa0c5f788','2026-05-07 16:21:58'),(49,'A7D0CBEA-B9CB-4108-8BE5-5202D380ACD8','65f63602-6ddf-11e5-8441-71caa0c5f788','2026-05-07 23:44:40'),(50,'5D867154-A9C2-41A0-B3CE-6CC45E7A6A04','65f63602-6ddf-11e5-8441-71caa0c5f788','2026-05-09 05:55:23'),(51,'2501015753736148000537365982151230','65f63602-6ddf-11e5-8441-71caa0c5f788','2026-05-09 06:26:00'),(52,'25018760511515148587440224','65f63602-6ddf-11e5-8441-71caa0c5f788','2026-05-09 06:27:15'),(53,'25018760511515148587440224','97c6fd76-ed90-11e9-871a-874ce8a992e2','2026-05-09 06:30:23'),(54,'25010157537361550005373651080192024','65f63602-6ddf-11e5-8441-71caa0c5f788','2026-10-09 21:47:54'),(55,'BDF498BB-C11C-4F8B-A26D-02654286F206','65f63602-6ddf-11e5-8441-71caa0c5f788','2026-10-10 20:45:58'),(56,'3AFCCAA5-209C-4CDF-A1AE-BAB984EF7D8A','65f63602-6ddf-11e5-8441-71caa0c5f788','2026-10-25 16:38:07'),(57,'6AABC07F-813F-47D9-969C-21216214CB4A','65f63602-6ddf-11e5-8441-71caa0c5f788','2026-10-25 19:26:53'),(58,'6AABC07F-813F-47D9-969C-21216214CB4A','97c6fd76-ed90-11e9-871a-874ce8a992e2','2026-12-11 22:05:18');
/*!40000 ALTER TABLE `devices` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `deviceId_uuid` AFTER INSERT ON `devices` FOR EACH ROW BEGIN
    DECLARE Id_ char(255);
    DECLARE deviceId_ char(255);
    DECLARE uuid_ char(255);
    SELECT id, deviceId, uuid INTO Id_, deviceId_, uuid_ FROM devices WHERE last_insert_id() = last_insert_id() ORDER BY ID DESC LIMIT 1;
    INSERT INTO device_states (deviceId, state, uuid, devices_id) VALUES (deviceId_, 'logged_in', uuid_, Id_);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `events`
--

DROP TABLE IF EXISTS `events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `events` (
  `id` int NOT NULL AUTO_INCREMENT,
  `movie` varchar(255) DEFAULT NULL,
  `date` varchar(255) DEFAULT NULL,
  `venue` varchar(255) DEFAULT NULL,
  `screeningId` varchar(255) DEFAULT NULL,
  `screeningDatesId` varchar(255) DEFAULT NULL,
  `createdAt` datetime(6) NOT NULL,
  `eventType` varchar(16) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `events`
--

LOCK TABLES `events` WRITE;
/*!40000 ALTER TABLE `events` DISABLE KEYS */;
INSERT INTO `events` VALUES (25,'Blood Diamond','2026-10-10 21:00:00.0','Művész Mozi','T2','2','2026-11-29 12:45:03.639889','updated'),(26,'The French Connection','2026-10-10 20:00:00.0','Corvin Mozi','T3','9','2026-11-29 18:12:42.134664','updated'),(27,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:12:57.187034','updated'),(28,'Casablanca','2021-02-02 20:40:00.0','Művész Mozi','T5','11','2026-11-29 18:13:29.706083','updated'),(29,'Snatch.','2027-02-18 20:00:00.0','Puskin Mozi','T13','68','2026-11-29 18:14:00.130628','updated'),(30,'Silver Linings Playbook','2027-02-28 20:30:00.0','Puskin Mozi','T18','80','2026-11-29 18:14:27.754844','updated'),(31,'All About Eve','2027-01-18 20:00:00.0','Szimpla Kertmozi','T27','111','2026-11-29 18:15:04.061632','updated'),(32,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:19:47.362342','updated'),(33,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:19:52.720554','updated'),(34,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:00.281782','updated'),(35,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:02.061246','updated'),(36,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:03.312100','updated'),(37,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:04.337438','updated'),(38,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:05.048376','updated'),(39,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:05.684535','updated'),(40,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:06.320110','updated'),(41,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:06.800938','updated'),(42,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:07.389352','updated'),(43,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:08.097115','updated'),(44,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:08.696198','updated'),(45,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:09.229454','updated'),(46,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:09.770004','updated'),(47,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:10.296927','updated'),(48,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:11.742174','updated'),(49,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:12.405262','updated'),(50,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:12.976607','updated'),(51,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:13.686584','updated'),(52,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:14.361809','updated'),(53,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:15.018650','updated'),(54,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:15.592073','updated'),(55,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:16.138669','updated'),(56,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:16.636488','updated'),(57,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:17.067782','updated'),(58,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:18.575787','updated'),(59,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:19.123211','updated'),(60,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:19.578238','updated'),(61,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:20.339869','updated'),(62,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:21.059148','updated'),(63,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:22.130887','updated');
/*!40000 ALTER TABLE `events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `events_states`
--

DROP TABLE IF EXISTS `events_states`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `events_states` (
  `id` int NOT NULL AUTO_INCREMENT,
  `events_id` int DEFAULT NULL,
  `logins_id` int DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK_EVENTS_STATES_ON_EVENTS` (`events_id`),
  KEY `FK_EVENTS_STATES_ON_LOGINS` (`logins_id`),
  CONSTRAINT `FK_EVENTS_STATES_ON_EVENTS` FOREIGN KEY (`events_id`) REFERENCES `events` (`id`),
  CONSTRAINT `FK_EVENTS_STATES_ON_LOGINS` FOREIGN KEY (`logins_id`) REFERENCES `logins` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `events_states`
--

LOCK TABLES `events_states` WRITE;
/*!40000 ALTER TABLE `events_states` DISABLE KEYS */;
INSERT INTO `events_states` VALUES (1,25,9,'read'),(2,26,9,'read'),(3,27,9,'read'),(4,28,9,'read'),(5,29,9,'read'),(6,30,9,'read'),(7,31,9,'read'),(8,32,9,'read'),(9,33,9,'read'),(10,34,9,'read'),(11,35,9,'read'),(12,36,9,'read'),(13,37,9,'read'),(14,38,9,'read'),(15,39,9,'read'),(16,40,9,'read'),(17,41,9,'read'),(18,42,9,'read'),(19,43,9,'read'),(20,44,9,'read'),(21,45,9,'read'),(22,46,9,'read'),(23,47,9,'read'),(24,48,9,'read'),(25,49,9,'read'),(26,50,9,'read'),(27,51,9,'read'),(28,52,9,'read'),(29,53,9,'read'),(30,54,9,'read'),(31,55,9,'read'),(32,56,9,'read'),(33,57,9,'read'),(34,58,9,'read'),(35,59,9,'read'),(36,60,9,'read'),(37,61,9,'read'),(38,62,9,'read'),(39,63,9,'read');
/*!40000 ALTER TABLE `events_states` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forgotpsw`
--

DROP TABLE IF EXISTS `forgotpsw`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `forgotpsw` (
  `id` int NOT NULL AUTO_INCREMENT,
  `forgotUserEmail` char(255) NOT NULL,
  `forgotRequestToken` char(255) DEFAULT NULL,
  `forgotRequestTime` char(255) DEFAULT NULL,
  `isValid` tinyint(1) DEFAULT NULL,
  `TIME_` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `forgotUserEmail_UNIQUE` (`forgotUserEmail`),
  UNIQUE KEY `forgotRequestToken_UNIQUE` (`forgotRequestToken`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forgotpsw`
--

LOCK TABLES `forgotpsw` WRITE;
/*!40000 ALTER TABLE `forgotpsw` DISABLE KEYS */;
INSERT INTO `forgotpsw` VALUES (1,'ga@ga.com','0.20107192378590993','1491772273707',0,'2017-04-09 21:11:23'),(2,'gi@gi.com','0.8017910614626399','1490129614313',0,'2017-03-21 20:55:32'),(3,'igeorge1982@gmail.com','0.465508008809302','1620060210506',0,'2021-05-03 16:46:24');
/*!40000 ALTER TABLE `forgotpsw` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `forgotPsw_BEFORE_INSERT` BEFORE INSERT ON `forgotpsw` FOR EACH ROW BEGIN
    SET NEW.forgotRequestToken = RAND();
    SET NEW.isValid = 1;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `forgotPsw_BEFORE_UPDATE` BEFORE UPDATE ON `forgotpsw` FOR EACH ROW BEGIN
    SET NEW.forgotRequestToken = RAND();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `last_seen`
--

DROP TABLE IF EXISTS `last_seen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `last_seen` (
  `id` int NOT NULL AUTO_INCREMENT,
  `deviceId` char(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL DEFAULT '0000',
  `Session_` mediumtext CHARACTER SET utf8mb3 COLLATE utf8mb3_bin,
  `TIME_` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `devices_id` int DEFAULT NULL,
  PRIMARY KEY (`id`,`deviceId`),
  KEY `deviceId` (`deviceId`),
  KEY `fk_devices_idx` (`devices_id`),
  CONSTRAINT `fk_devices2` FOREIGN KEY (`devices_id`) REFERENCES `devices` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `last_seen`
--

LOCK TABLES `last_seen` WRITE;
/*!40000 ALTER TABLE `last_seen` DISABLE KEYS */;
INSERT INTO `last_seen` VALUES (1,'A28A4152-3F11-44D0-A373-8795E51D47F4','1631106894317','2021-09-08 13:14:54',1),(2,'05014760511515148066737532','1635009989555','2021-10-23 17:26:29',2),(3,'rrczz97refub4x54xath7yqnrhsnam9fisnt','1633803337124','2021-10-09 18:15:37',3),(4,'xv7mirzwaf40c9updi4-0ytynhr5v50v2yt5','1633809195937','2021-10-09 19:53:15',4),(5,'wcugzd3g910913k2g11e9i20b3p1nbwy4r5h','1633812963729','2021-10-09 20:56:03',5),(6,'3eaiqi36umdbhmm5xqb2i42qaqi85v0w9l4r','1633813259905','2021-10-09 21:00:59',6),(7,'o5cc307tnyxuiog2piozlcxyfbc2m9o1ewz4','1633813277687','2021-10-09 21:01:17',7),(8,'2501015753736940460671537365900144024','1633882305043','2021-10-10 16:11:45',8),(9,'ao3m6k5xoaky7fsqsxyqslmrtqal65vsdy-t','1633884215454','2021-10-10 16:43:35',9),(10,'m843srhm--apm3e3xltr180xv--nud74vfs3','1633894998208','2021-10-10 19:43:18',10),(11,'amim69r13apayl4bbq632v2-v6kqurrbyc29','1634053165069','2021-10-12 15:39:25',11),(12,'exnae728ikvi0ro-6m7yzmznl00283xhiorl','1634053394083','2021-10-12 15:43:14',12),(13,'kgy343up5r9e7d2zbk5-a31vb2w3nwvsri0n','1634053558653','2021-10-12 15:45:58',13),(14,'tsq8q7967-k2u5yz9gi3blzhvo42qyotg0wm','1634053710744','2021-10-12 15:48:30',14),(15,'i43ed0ta8cspyxp6mcggxs75vrf9h4m3fcam','1634054822005','2021-10-12 16:07:02',15),(16,'5onra7wno5h8mwqv76l-bxw4k58nulnznpw0','1634054842049','2021-10-12 16:07:22',16),(17,'088bxazsdy1yu3y6ysug9i5luqtpx-r67mdw','1634054899794','2021-10-12 16:08:19',17),(18,'o-0ym2u37-mf6-bnw4saxrxi9mbteq1z5-f5','1634055146845','2021-10-12 16:12:26',18),(19,'ood0h8gbt6xruz5odp868pyudu2qkbnyty5z','1634055200423','2021-10-12 16:13:20',19),(20,'c581afsuh2sy2z3b6p-dcllwqsk9typzw-bu','1634055273967','2021-10-12 16:14:33',20),(21,'g-crbsa6suwn4yn2t6od30fkczaxv8lq7b8p','1634056032356','2021-10-12 16:27:12',21),(22,'m91mplnwp07m-fhd9p1qd-rtmg5dccbi2dxz','1634058908507','2021-10-12 17:15:08',22),(23,'a1hnt9ia651buutbh2xu7fphlor1xnd-scsn','1634059347677','2021-10-12 17:22:27',23),(24,'thhdy9xz6w7f-i6mwg1d4z1bkv5pspnzxk1u','1634059348723','2021-10-12 17:22:28',24),(25,'r32eo0e9elvhc-u6uagwy6ey1dxenit9hxir','1634059397958','2021-10-12 17:23:17',25),(26,'kqpt901gmqr1zh7u9hcha9fsom8qw4t-otzx','1634059862857','2021-10-12 17:31:02',26),(27,'n2ctih9eolg32ffvlzdn6d0tzzl8pvh1kimw','1634059863782','2021-10-12 17:31:03',27),(28,'crydq71b5n4wwrl23s5bfw7csy73461ylayf','1634060642245','2021-10-12 17:44:02',28),(29,'pmevuldv9tqwvgp71h0a2-5r41ey2nv9arg7','1634060643187','2021-10-12 17:44:03',29),(30,'-zqf-vd9728fu7c02dkr6vq-m5c0h-77bki9','1634060846734','2021-10-12 17:47:26',30),(31,'yu0to-gc8m89cuhvvzefsbf2tb397hwz-6u-','1634065571261','2021-10-12 19:06:11',31),(32,'b2qs290kfpx8v6c9yaeokwzo1adyakxkb-6y','1634066175704','2021-10-12 19:16:15',32),(33,'oaop6iwd6c20zv914afifaelw6z-slmbtolx','1634066247992','2021-10-12 19:17:28',33),(34,'ooo1glz042o9hnn32yt2ui1m32z8zbbd4p6-','1634066352196','2021-10-12 19:19:12',34),(35,'y5mhq6t2eko7d75wlrbtlslkqvqxpex4zg4z','1634066748363','2021-10-12 19:25:48',35),(36,'05015060511515148081237532','1634464770748','2021-10-17 09:59:30',36),(37,'12345678','1634821081387','2021-10-21 12:58:01',37),(38,'25010157537369604664110537365900144024','1640270407023','2021-12-23 14:40:07',38),(39,'05015260511515148081237532','1669197844204','2022-11-23 10:04:04',39),(40,'2501015753736105000537365900144024','1663750127281','2022-09-21 08:48:47',40),(41,'F5758198-49E6-4FE9-99E8-F43B14D56058','1669574364173','2022-11-27 18:39:24',41),(42,'250101576051151616051151982151224','1670794989850','2022-12-11 21:43:09',42),(43,'E194BD96-7F89-4992-B0A6-C461E7284007','1670930777254','2022-12-13 11:26:17',43),(44,'05016160511515148081237532','1670929859492','2022-12-13 11:10:59',44),(45,'2501015753736147000537365982151230','1777143523950','2026-04-25 18:58:43',45),(46,'2A05E83A-4814-4A17-8462-CA744F65E0D2','1778170918031','2026-05-07 16:21:58',48),(47,'A7D0CBEA-B9CB-4108-8BE5-5202D380ACD8','1778267336383','2026-05-08 19:08:56',49),(48,'5D867154-A9C2-41A0-B3CE-6CC45E7A6A04','1779601719679','2026-05-24 05:48:39',50),(49,'2501015753736148000537365982151230','1778307960731','2026-05-09 06:26:00',51),(50,'25018760511515148587440224','1778308223878','2026-05-09 06:30:23',52),(51,'25010157537361550005373651080192024','1791584908902','2026-10-09 22:28:28',54),(52,'BDF498BB-C11C-4F8B-A26D-02654286F206','1792944227197','2026-10-25 16:03:47',55),(53,'3AFCCAA5-209C-4CDF-A1AE-BAB984EF7D8A','1792956104817','2026-10-25 19:21:44',56),(54,'6AABC07F-813F-47D9-969C-21216214CB4A','1797072095989','2026-12-12 10:41:36',57);
/*!40000 ALTER TABLE `last_seen` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `tokens` AFTER INSERT ON `last_seen` FOR EACH ROW BEGIN
    DECLARE deviceId_ char(255);
    DECLARE id_ char(255);
    SELECT id, deviceId INTO id_, deviceId_ FROM last_seen WHERE last_insert_id() = last_insert_id() ORDER BY id DESC LIMIT 1;
    INSERT INTO tokens (deviceId, devices_id) VALUES (deviceId_, id_);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `Last_seen_AFTER_UPDATE` AFTER UPDATE ON `last_seen` FOR EACH ROW BEGIN
    DECLARE deviceId_ char(255);
    SELECT deviceId INTO deviceId_ FROM last_seen WHERE last_insert_id() = last_insert_id() ORDER BY Session_ DESC LIMIT 1;
    UPDATE tokens SET tokens.deviceId = deviceId_ WHERE tokens.deviceId = deviceId_;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `logins`
--

DROP TABLE IF EXISTS `logins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `logins` (
  `id` int NOT NULL AUTO_INCREMENT,
  `hash_` char(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `user` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
  `uuid` char(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
  `email` char(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
  `TIME_` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `profilePicture` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email_UNIQUE` (`email`),
  UNIQUE KEY `uuid` (`uuid`),
  UNIQUE KEY `user_UNIQUE` (`user`),
  KEY `user` (`user`),
  KEY `hash_` (`hash_`),
  FULLTEXT KEY `user_2` (`user`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `logins`
--

LOCK TABLES `logins` WRITE;
/*!40000 ALTER TABLE `logins` DISABLE KEYS */;
INSERT INTO `logins` VALUES (2,'52fa80662e64c128f8389c9ea6c73d4c02368004bf4463491900d11aaadca39d47de1b01361f207c512cfa79f0f92c3395c67ff7928e3f5ce3e3c852b392f976','GI','97c6fd76-ed90-11e9-871a-874ce8a992e2','ildiko.gaspar.911@gmail.com','2019-10-13 08:09:41',NULL),(5,'52fa80662e64c128f8389c9ea6c73d4c02368004bf4463491900d11aaadca39d47de1b01361f207c512cfa79f0f92c3395c67ff7928e3f5ce3e3c852b392f976','Milo','f73b72c4-1071-11ea-9359-551258859352','igeorge1982@yahoo.com','2019-11-26 17:27:05',NULL),(9,'318672fb86ed60eb2a230a782d53f93c243d199f6f6972fee17a0ce8591ec803f0abf83335b2777b1c44792f98cf66567109c843a1c0deaa2a26b85825ca5ee7','GG','65f63602-6ddf-11e5-8441-71caa0c5f788','igeorge1982@gmail.com','2021-05-03 16:46:24',NULL),(10,'52fa80662e64c128f8389c9ea6c73d4c02368004bf4463491900d11aaadca39d47de1b01361f207c512cfa79f0f92c3395c67ff7928e3f5ce3e3c852b392f976','Georgie','a169e3e2-a8cb-11ea-8911-07c8d9e7f826','igeorge0902@hotmail.com','2020-09-24 14:39:01',NULL),(11,'52fa80662e64c128f8389c9ea6c73d4c02368004bf4463491900d11aaadca39d47de1b01361f207c512cfa79f0f92c3395c67ff7928e3f5ce3e3c852b392f976','Lilla','d686f5da-fe73-11ea-9233-14886e8c76ac','igeorge1982@hotmail.com','2020-09-24 14:40:06',NULL),(14,'52fa80662e64c128f8389c9ea6c73d4c02368004bf4463491900d11aaadca39d47de1b01361f207c512cfa79f0f92c3395c67ff7928e3f5ce3e3c852b392f976','Elle','c81e3d44-40d8-11f1-a49a-9abc55cdc2c6','ez@gmail.com','2026-04-25 18:58:43',NULL);
/*!40000 ALTER TABLE `logins` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `insert_guid` BEFORE INSERT ON `logins` FOR EACH ROW BEGIN
    SET NEW.uuid = UUID();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `vouchers_trigger` AFTER INSERT ON `logins` FOR EACH ROW BEGIN
    DECLARE uuid_ char(255);
    SELECT uuid INTO uuid_ FROM logins WHERE last_insert_id() = last_insert_id() ORDER BY ID DESC LIMIT 1;
    INSERT INTO vouchers (uuid) VALUES (uuid_);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `news_settings`
--

DROP TABLE IF EXISTS `news_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `news_settings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `newsScreening` varchar(255) DEFAULT NULL,
  `logins_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_NEWS_SETTINGS_LOGINS_ID` (`logins_id`),
  KEY `FK_NEWS_SETTINGS_ON_LOGINS` (`logins_id`),
  CONSTRAINT `FK_NEWS_SETTINGS_ON_LOGINS` FOREIGN KEY (`logins_id`) REFERENCES `logins` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news_settings`
--

LOCK TABLES `news_settings` WRITE;
/*!40000 ALTER TABLE `news_settings` DISABLE KEYS */;
INSERT INTO `news_settings` VALUES (1,'yes',9);
/*!40000 ALTER TABLE `news_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tokens`
--

DROP TABLE IF EXISTS `tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tokens` (
  `id` int NOT NULL AUTO_INCREMENT,
  `deviceId` char(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
  `token1` char(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
  `token2` char(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
  `TIME_` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `devices_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `token1` (`token1`),
  UNIQUE KEY `token2` (`token2`),
  KEY `token2_2` (`token2`),
  KEY `fk_devices3_idx` (`devices_id`),
  CONSTRAINT `fk_devices3` FOREIGN KEY (`devices_id`) REFERENCES `devices` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tokens`
--

LOCK TABLES `tokens` WRITE;
/*!40000 ALTER TABLE `tokens` DISABLE KEYS */;
INSERT INTO `tokens` VALUES (1,'A28A4152-3F11-44D0-A373-8795E51D47F4','292d86c4-10ab-11ec-87cb-7d1d182368a0','0.7173129932184825','2021-09-08 13:46:25',1),(2,'05014760511515148066737532','8e52d3ae-342a-11ec-969d-b5090c259373','0.8171357659782617','2021-10-23 17:56:32',2),(3,'rrczz97refub4x54xath7yqnrhsnam9fisnt','e81b1242-292c-11ec-bfca-b1a31eab030a','0.042694563085860164','2021-10-09 18:15:39',3),(4,'xv7mirzwaf40c9updi4-0ytynhr5v50v2yt5','8bc04d10-293a-11ec-bfca-b1a31eab030a','0.15214010435355838','2021-10-09 19:53:17',4),(5,'wcugzd3g910913k2g11e9i20b3p1nbwy4r5h','7e914e1e-29e4-11ec-bfca-b1a31eab030a','0.7646648229702048','2021-10-10 16:09:49',5),(6,'3eaiqi36umdbhmm5xqb2i42qaqi85v0w9l4r','2ef46868-29e5-11ec-bfca-b1a31eab030a','0.11893213923921077','2021-10-10 16:14:45',6),(7,'o5cc307tnyxuiog2piozlcxyfbc2m9o1ewz4','398d3d4a-29e5-11ec-bfca-b1a31eab030a','0.12804426451031517','2021-10-10 16:15:03',7),(8,'2501015753736940460671537365900144024','389d8e40-29e9-11ec-bfca-b1a31eab030a','0.9942542491427196','2021-10-10 16:43:39',8),(9,'ao3m6k5xoaky7fsqsxyqslmrtqal65vsdy-t','62d0e3e0-29f5-11ec-bfca-b1a31eab030a','0.7144842461817751','2021-10-10 18:10:44',9),(10,'m843srhm--apm3e3xltr180xv--nud74vfs3','828a87ac-2a06-11ec-bfca-b1a31eab030a','0.6582614422387084','2021-10-10 20:13:18',10),(11,'amim69r13apayl4bbq632v2-v6kqurrbyc29','c52daf46-2b76-11ec-bfca-b1a31eab030a','0.26793297218897655','2021-10-12 16:09:25',11),(12,'exnae728ikvi0ro-6m7yzmznl00283xhiorl','4daf4f1e-2b77-11ec-bfca-b1a31eab030a','0.41634159201415405','2021-10-12 16:13:14',12),(13,'kgy343up5r9e7d2zbk5-a31vb2w3nwvsri0n','afc5928a-2b77-11ec-bfca-b1a31eab030a','0.6619211590494226','2021-10-12 16:15:59',13),(14,'tsq8q7967-k2u5yz9gi3blzhvo42qyotg0wm','0a6dcbc6-2b78-11ec-bfca-b1a31eab030a','0.418208163621098','2021-10-12 16:18:31',14),(15,'i43ed0ta8cspyxp6mcggxs75vrf9h4m3fcam','a0c9f4ee-2b7a-11ec-bfca-b1a31eab030a','0.6698005894849083','2021-10-12 16:37:02',15),(16,'5onra7wno5h8mwqv76l-bxw4k58nulnznpw0','acbbee1a-2b7a-11ec-bfca-b1a31eab030a','0.08598555911889817','2021-10-12 16:37:22',16),(17,'088bxazsdy1yu3y6ysug9i5luqtpx-r67mdw','cf380348-2b7a-11ec-bfca-b1a31eab030a','0.8887620008445922','2021-10-12 16:38:20',17),(18,'o-0ym2u37-mf6-bnw4saxrxi9mbteq1z5-f5','62680e9c-2b7b-11ec-bfca-b1a31eab030a','0.11263164981513438','2021-10-12 16:42:27',18),(19,'ood0h8gbt6xruz5odp868pyudu2qkbnyty5z','8264fb42-2b7b-11ec-bfca-b1a31eab030a','0.3280865366832228','2021-10-12 16:43:21',19),(20,'c581afsuh2sy2z3b6p-dcllwqsk9typzw-bu','ae2dd5e6-2b7b-11ec-bfca-b1a31eab030a','0.5498040072152428','2021-10-12 16:44:34',20),(21,'g-crbsa6suwn4yn2t6od30fkczaxv8lq7b8p','7243ed02-2b7d-11ec-bfca-b1a31eab030a','0.5880635823943313','2021-10-12 16:57:12',21),(22,'m91mplnwp07m-fhd9p1qd-rtmg5dccbi2dxz','249071d2-2b84-11ec-bfca-b1a31eab030a','0.7027174920800305','2021-10-12 17:45:09',22),(23,'a1hnt9ia651buutbh2xu7fphlor1xnd-scsn','94445864-2b8d-11ec-bfca-b1a31eab030a','0.8048537707001472','2021-10-12 18:52:41',23),(24,'thhdy9xz6w7f-i6mwg1d4z1bkv5pspnzxk1u','94e3d66e-2b8d-11ec-bfca-b1a31eab030a','0.2748472199541025','2021-10-12 18:52:42',24),(25,'r32eo0e9elvhc-u6uagwy6ey1dxenit9hxir','b23c7626-2b8d-11ec-bfca-b1a31eab030a','0.20195412747743924','2021-10-12 18:53:32',25),(26,'kqpt901gmqr1zh7u9hcha9fsom8qw4t-otzx','c7569662-2b8e-11ec-bfca-b1a31eab030a','0.32703446906715117','2021-10-12 19:01:17',26),(27,'n2ctih9eolg32ffvlzdn6d0tzzl8pvh1kimw','c7e38b8a-2b8e-11ec-bfca-b1a31eab030a','0.9298567780571587','2021-10-12 19:01:18',27),(28,'crydq71b5n4wwrl23s5bfw7csy73461ylayf','97e5106e-2b90-11ec-bfca-b1a31eab030a','0.10121173234769304','2021-10-12 19:14:16',28),(29,'pmevuldv9tqwvgp71h0a2-5r41ey2nv9arg7','987399e2-2b90-11ec-bfca-b1a31eab030a','0.5807238803996927','2021-10-12 19:14:17',29),(30,'-zqf-vd9728fu7c02dkr6vq-m5c0h-77bki9','11c638f4-2b91-11ec-bfca-b1a31eab030a','0.504618617244641','2021-10-12 19:17:41',30),(31,'yu0to-gc8m89cuhvvzefsbf2tb397hwz-6u-','a7db53e0-2b93-11ec-bfca-b1a31eab030a','0.04510711789606802','2021-10-12 19:36:11',31),(32,'b2qs290kfpx8v6c9yaeokwzo1adyakxkb-6y','5c59f840-2b9d-11ec-bfca-b1a31eab030a','0.7715303774657942','2021-10-12 20:45:40',32),(33,'oaop6iwd6c20zv914afifaelw6z-slmbtolx','fb73f130-2bbe-11ec-bfca-b1a31eab030a','0.7383023088223323','2021-10-13 00:46:20',33),(34,'ooo1glz042o9hnn32yt2ui1m32z8zbbd4p6-','84d23a24-2bf9-11ec-bfca-b1a31eab030a','0.1662910433172165','2021-10-13 07:45:21',34),(35,'y5mhq6t2eko7d75wlrbtlslkqvqxpex4zg4z','f861abe2-2c07-11ec-bfca-b1a31eab030a','0.25877552224209116','2021-10-13 09:28:48',35),(36,'05015060511515148081237532','1eee3e94-2f35-11ec-bfca-b1a31eab030a','0.8322698388549218','2021-10-17 10:29:34',36),(37,'12345678','b6f9125a-3272-11ec-969d-b5090c259373','0.9327848022177674','2021-10-21 13:28:01',37),(38,'25010157537369604664110537365900144024','57b724dc-64b1-11ec-8542-fd9d1db7411f','0.5673642638766805','2021-12-24 12:02:18',38),(39,'05015260511515148081237532','60a751e6-6b1a-11ed-a257-b44d630800e8','0.3732454184193587','2022-11-23 10:34:15',39),(40,'2501015753736105000537365900144024','66077ca0-398e-11ed-8ad7-c2ee61195b7f','0.3049466659361','2022-09-21 09:18:47',40),(41,'F5758198-49E6-4FE9-99E8-F43B14D56058','01cdfdf8-6e87-11ed-a257-b44d630800e8','0.7648165326237832','2022-11-27 19:09:24',41),(42,'250101576051151616051151982151224','a7f48afc-79eb-11ed-b232-9d80a8cafe97','0.14253093874317682','2022-12-12 07:07:36',42),(43,'E194BD96-7F89-4992-B0A6-C461E7284007','f5c5a58e-7ad8-11ed-b232-9d80a8cafe97','0.8011343458677962','2022-12-13 09:58:32',43),(44,'05016160511515148081237532','43e21368-7adb-11ed-b232-9d80a8cafe97','0.41403447037007146','2022-12-13 11:42:47',44),(45,'2501015753736147000537365982151230','2883a961-40dd-11f1-a49a-9abc55cdc2c6','0.4154644491294999','2026-04-25 19:30:03',45),(46,'2A05E83A-4814-4A17-8462-CA744F65E0D2','5dd0bf8a-4a35-11f1-982e-f20929f9b9de','0.4281355798506509','2026-05-07 16:54:09',46),(47,'A7D0CBEA-B9CB-4108-8BE5-5202D380ACD8','ab5efdaf-4b15-11f1-bab5-3a43e440fbcd','0.01986075473936345','2026-05-08 19:39:46',47),(48,'5D867154-A9C2-41A0-B3CE-6CC45E7A6A04','797bcfb3-5738-11f1-8aac-060bb1737b2f','0.9716427921984743','2026-05-24 06:19:09',48),(49,'2501015753736148000537365982151230','9a26fe78-4bb7-11f1-bab5-3a43e440fbcd','0.4343179468385111','2026-05-09 14:58:56',49),(50,'25018760511515148587440224','9cddbf73-4b70-11f1-bab5-3a43e440fbcd','0.012878654536678134','2026-05-09 06:30:46',50),(51,'25010157537361550005373651080192024','b768327c-c433-11f1-bf41-b10811400c7d','0.07431752148486442','2026-10-09 22:49:42',51),(52,'BDF498BB-C11C-4F8B-A26D-02654286F206','da28b902-d091-11f1-9b0a-487b926c64b1','0.9323073541115107','2026-10-25 16:33:47',52),(53,'3AFCCAA5-209C-4CDF-A1AE-BAB984EF7D8A','13753164-d0af-11f1-9b0a-487b926c64b1','0.9723993148397648','2026-10-25 20:02:58',53),(54,'6AABC07F-813F-47D9-969C-21216214CB4A','d313aba8-f61c-11f1-b792-ea23f0499b2d','0.44678383827841267','2026-12-12 11:11:48',54);
/*!40000 ALTER TABLE `tokens` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `Tokens_BEFORE_INSERT` BEFORE INSERT ON `tokens` FOR EACH ROW BEGIN
    SET NEW.token1 = UUID();
    SET NEW.token2 = RAND();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `Tokens_BEFORE_UPDATE` BEFORE UPDATE ON `tokens` FOR EACH ROW BEGIN
    SET NEW.token1 = UUID();
    SET NEW.token2 = RAND();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary view structure for view `user_on_devices`
--

DROP TABLE IF EXISTS `user_on_devices`;
/*!50001 DROP VIEW IF EXISTS `user_on_devices`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `user_on_devices` AS SELECT 
 1 AS `user`,
 1 AS `uuid`,
 1 AS `email`,
 1 AS `voucher`,
 1 AS `deviceId`,
 1 AS `state`,
 1 AS `sessionID`,
 1 AS `Time`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `voucher_states`
--

DROP TABLE IF EXISTS `voucher_states`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `voucher_states` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `state` enum('free','processing','registered','expired') DEFAULT NULL,
  `voucher_` char(255) DEFAULT NULL,
  `duration_in_seconds` int unsigned DEFAULT NULL,
  `toBeActivated` tinyint(1) DEFAULT NULL,
  `isActivated` tinyint(1) NOT NULL,
  `TIME_` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `activation_token` char(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `voucher_` (`voucher_`),
  KEY `state` (`state`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `voucher_states`
--

LOCK TABLES `voucher_states` WRITE;
/*!40000 ALTER TABLE `voucher_states` DISABLE KEYS */;
INSERT INTO `voucher_states` VALUES (8,'registered','12345',NULL,0,1,'2020-06-07 14:31:52','0.5890404531630132'),(9,'registered','12346',NULL,0,1,'2019-10-13 08:08:08','0.21622941476873067'),(10,'free','12347',NULL,0,0,'2026-04-25 15:31:05',''),(11,'registered','12348',NULL,0,1,'2019-12-14 17:34:51','0.1513986430609586'),(12,'registered','12349',NULL,0,1,'2026-04-25 15:22:23',NULL),(13,'free','12350',NULL,0,0,'2026-04-25 15:31:05',NULL),(14,'free','12351',NULL,0,0,'2026-04-25 15:31:05',NULL),(15,'registered','12352',NULL,1,0,'2019-11-26 17:27:05','0.3084171948101532'),(16,'registered','12353',NULL,0,1,'2020-12-18 12:10:02','0.955926410812816'),(17,'registered','12354',NULL,1,0,'2026-04-25 18:58:43','0.8110498095034154'),(18,'free','12355',NULL,1,0,'2019-03-05 00:04:28',''),(19,'free','12356',NULL,1,0,'2019-03-05 00:04:28',''),(20,'free','12357',NULL,0,0,'2026-04-25 15:31:05',NULL);
/*!40000 ALTER TABLE `voucher_states` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vouchers`
--

DROP TABLE IF EXISTS `vouchers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vouchers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `voucherUuid` char(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `voucher_` char(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `uuid` char(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
  `TIME_` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uuid` (`uuid`),
  UNIQUE KEY `voucherUuid_UNIQUE` (`voucherUuid`),
  UNIQUE KEY `voucher__UNIQUE` (`voucher_`),
  KEY `uuid_2` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vouchers`
--

LOCK TABLES `vouchers` WRITE;
/*!40000 ALTER TABLE `vouchers` DISABLE KEYS */;
INSERT INTO `vouchers` VALUES (9,'97c76dc4-ed90-11e9-871a-874ce8a992e2','12346','97c6fd76-ed90-11e9-871a-874ce8a992e2','2019-10-13 08:08:08'),(12,'f73b7e0e-1071-11ea-9359-551258859352','12352','f73b72c4-1071-11ea-9359-551258859352','2019-11-26 17:27:05'),(14,'65f63602-6ddf-11e5-8441-71caa0c5f788','12349','65f63602-6ddf-11e5-8441-71caa0c5f788','2020-05-08 09:45:54'),(15,'a16aa5a2-a8cb-11ea-8911-07c8d9e7f826','12345','a169e3e2-a8cb-11ea-8911-07c8d9e7f826','2020-06-07 14:31:52'),(16,'d687839c-fe73-11ea-9233-14886e8c76ac','12353','d686f5da-fe73-11ea-9233-14886e8c76ac','2020-09-24 14:40:06'),(19,'c81e53f9-40d8-11f1-a49a-9abc55cdc2c6','12354','c81e3d44-40d8-11f1-a49a-9abc55cdc2c6','2026-04-25 18:58:43');
/*!40000 ALTER TABLE `vouchers` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `insert_voucher` BEFORE INSERT ON `vouchers` FOR EACH ROW BEGIN
    SET NEW.voucherUuid = UUID();
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Dumping events for database 'login_'
--

--
-- Dumping routines for database 'login_'
--
/*!50003 DROP PROCEDURE IF EXISTS `activate_voucher` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `activate_voucher`(IN user char(255))
BEGIN
  DECLARE activationCode char(255);
  SELECT activation_Token INTO activationCode FROM login_.voucher_states
    JOIN login_.vouchers ON vouchers.voucher_ = voucher_states.voucher_
    JOIN login_.logins ON logins.uuid = vouchers.uuid
    WHERE login_.logins.user = user;
  UPDATE login_.voucher_states
    SET login_.voucher_states.isActivated = 1,
        login_.voucher_states.toBeActivated = 0
    WHERE login_.voucher_states.activation_Token = activationCode;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `check_voucher` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `check_voucher`(IN voucher_ char(255))
BEGIN
  SELECT voucher_ FROM login_.voucher_states
  WHERE login_.voucher_states.voucher_ = voucher_
    AND login_.voucher_states.state = 'registered';
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `copy_token2` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `copy_token2`(IN voucher_ char(255))
BEGIN
  DECLARE token2_ char(255);
  SELECT login_.tokens.token2 INTO token2_
    FROM login_.devices
    JOIN login_.vouchers ON login_.devices.uuid = login_.vouchers.uuid
    JOIN login_.tokens ON login_.tokens.deviceId = login_.devices.deviceId
    JOIN login_.voucher_states ON login_.voucher_states.voucher_ = vouchers.voucher_
    WHERE login_.vouchers.voucher_ = voucher_
    ORDER BY login_.tokens.TIME_ DESC LIMIT 1;
  UPDATE login_.voucher_states
    SET login_.voucher_states.activation_token = token2_
    WHERE login_.voucher_states.voucher_ = voucher_;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `delete_user` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `delete_user`(IN user_ char(255))
BEGIN
  DECLARE uuid_ char(255);
  DECLARE voucher char(255);
  SELECT uuid INTO uuid_ FROM logins WHERE logins.user = user_;
  SELECT login_.vouchers.voucher_ INTO voucher
    FROM login_.logins
    JOIN login_.vouchers ON login_.logins.uuid = login_.vouchers.uuid
    WHERE login_.vouchers.uuid = uuid_;
  UPDATE login_.voucher_states
    SET login_.voucher_states.state = 'free',
        login_.voucher_states.activation_token = null
    WHERE login_.voucher_states.voucher_ = voucher
      AND (login_.voucher_states.state = 'registered' OR login_.voucher_states.state = 'processing');
  DELETE FROM login_.logins WHERE login_.logins.uuid = uuid_;
  DELETE FROM login_.vouchers WHERE login_.vouchers.uuid = uuid_;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `find_email` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `find_email`(IN email char(255))
BEGIN
  SELECT email FROM login_.logins WHERE login_.logins.email = email;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `find_email2` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `find_email2`(IN email char(255))
BEGIN
  DECLARE email_ char(255);
  SELECT email INTO email_ FROM login_.logins WHERE login_.logins.email = email;
  SELECT forgotRequestToken, forgotRequestTime FROM login_.forgotpsw
    WHERE login_.forgotpsw.forgotUserEmail = email_
      AND login_.forgotpsw.isValid = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `forgot_password` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `forgot_password`(IN email char(255), IN time char(255))
BEGIN
  DECLARE forgotRequestToken_ char(255);
  DECLARE id_ int;
  SELECT id, forgotRequestToken INTO id_, forgotRequestToken_ FROM forgotpsw WHERE forgotUserEmail = email;
  IF forgotRequestToken_ IS NULL THEN
    INSERT INTO forgotpsw (forgotUserEmail, forgotRequestTime) VALUES (email, time);
  ELSE
    UPDATE forgotpsw
    SET forgotpsw.forgotUserEmail = email, forgotpsw.forgotRequestTime = time, forgotpsw.isValid = 1
    WHERE id = id_;
  END IF;
  SELECT forgotRequestToken FROM forgotpsw WHERE forgotUserEmail = email;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_activation_vocher` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_activation_vocher`(IN user char(255))
BEGIN
  SELECT voucher_states.activation_token, logins.email FROM voucher_states
  JOIN vouchers ON vouchers.voucher_ = voucher_states.voucher_
  JOIN logins ON vouchers.uuid = logins.uuid
  WHERE logins.user = user;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_hash` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_hash`(IN hash_ char(255), IN user_ char(255))
BEGIN
  SELECT hash_ FROM login_.logins
  WHERE login_.logins.hash_ = hash_ AND login_.logins.user = user_;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_processing_voucher` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_processing_voucher`(IN voucher_ char(255))
BEGIN
  SELECT voucher_ FROM login_.voucher_states
  WHERE login_.voucher_states.voucher_ = voucher_
    AND login_.voucher_states.state = 'processing';
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_token` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_token`(IN deviceId_ char(255))
BEGIN
  SELECT token1 FROM tokens WHERE deviceId = deviceId_ ORDER BY TIME_ DESC LIMIT 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_token2` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_token2`(IN deviceId_ char(255))
BEGIN
  SELECT tokens.token2, last_seen.Session_ FROM tokens
  JOIN last_seen ON tokens.deviceId = last_seen.deviceId
  WHERE tokens.deviceId = deviceId_ ORDER BY tokens.TIME_ DESC LIMIT 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_uuid` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_uuid`(IN user_ char(255))
BEGIN
  SELECT uuid FROM logins WHERE user = user_;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_voucher` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_voucher`(IN voucher_ char(255))
BEGIN
  SELECT voucher_ FROM login_.voucher_states
  WHERE login_.voucher_states.voucher_ = voucher_
    AND login_.voucher_states.state = 'free';
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_device` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_device`(IN deviceId_ char(255), IN user_ varchar(255))
BEGIN
  DECLARE uuid_ char(255);
  SELECT uuid INTO uuid_ FROM logins WHERE logins.user = user_;
  INSERT INTO devices (deviceId, uuid) VALUES (deviceId_, uuid_);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_device_` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_device_`(IN deviceId_ char(255), IN user_ varchar(255))
BEGIN
  DECLARE uuid_ char(255);
  DECLARE devices_ char(255);
  SELECT uuid INTO uuid_ FROM logins WHERE logins.user = user_;
  SELECT deviceId INTO devices_ FROM devices WHERE devices.deviceId = deviceId_ AND devices.uuid = uuid_;
  IF deviceId_ != devices_ OR devices_ IS NULL THEN
    INSERT INTO devices (deviceId, uuid) VALUES (deviceId_, uuid_);
  ELSE
    UPDATE device_states
    SET device_states.state = 'logged_in'
    WHERE device_states.deviceId = deviceId_
    AND device_states.uuid = uuid_;
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_sessionCreated` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_sessionCreated`(IN deviceId_ char(255), IN sessionCreated_ long, IN sessionID_ char(255))
BEGIN
  DECLARE devices_ char(255);
  DECLARE id_ int;
  DECLARE idS_ int;
  SELECT id, deviceId INTO id_, devices_ FROM last_seen WHERE deviceId = deviceId_;
  SELECT id INTO idS_ FROM device_states WHERE deviceId = deviceId_ ORDER BY TIME_ DESC LIMIT 1;
  IF deviceId_ != devices_ OR devices_ IS NULL THEN
    INSERT INTO last_seen (deviceId, Session_, devices_id) VALUES (deviceId_, sessionCreated_, idS_);
    UPDATE device_states SET SessionID = sessionID_ WHERE device_states.deviceId = deviceId_ AND device_states.id = idS_;
  ELSE
    UPDATE last_seen
    SET last_seen.Session_ = sessionCreated_
    WHERE last_seen.deviceId = deviceId_ AND last_seen.id = id_;
    UPDATE device_states SET SessionID = sessionID_
    WHERE device_states.deviceId = deviceId_ AND device_states.id = idS_;
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_voucher` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `insert_voucher`(IN voucher char(255), IN user_ varchar(255), IN pass char(255))
BEGIN
  DECLARE uuid_ char(255);
  SELECT uuid INTO uuid_ FROM logins
  WHERE logins.user = user_ AND logins.hash_ = pass;
  UPDATE vouchers
  JOIN logins ON vouchers.uuid = logins.uuid
  SET vouchers.voucher_ = voucher
  WHERE vouchers.uuid = uuid_;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `isActivated` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `isActivated`(IN user_ varchar(255))
BEGIN
  SELECT a.isActivated AS state
  FROM voucher_states a
  LEFT JOIN vouchers b ON a.voucher_ = b.voucher_
  LEFT JOIN logins c ON c.uuid = b.uuid
  WHERE c.user = user_;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `logout_device` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `logout_device`(IN sessionID_ char(255))
BEGIN
  DECLARE deviceId_ char(255);
  UPDATE device_states
  SET device_states.state = 'logged_out'
  WHERE device_states.sessionID = sessionID_;
  SELECT deviceId INTO deviceId_ FROM device_states
  WHERE device_states.sessionID = sessionID_;
  UPDATE tokens
  SET tokens.token1 = 0 AND tokens.token2 = 0
  WHERE tokens.deviceId = deviceId_;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `register_voucher` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `register_voucher`(IN voucher_ char(255))
BEGIN
  UPDATE login_.voucher_states
    SET login_.voucher_states.state = 'registered'
    WHERE login_.voucher_states.voucher_ = voucher_
      AND login_.voucher_states.state = 'processing';
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `reset_voucher` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `reset_voucher`(IN voucher_ char(255), IN user_ char(255))
BEGIN
  UPDATE login_.voucher_states
    SET login_.voucher_states.state = 'free'
    WHERE login_.voucher_states.voucher_ = voucher_
      AND (login_.voucher_states.state = 'registered' OR login_.voucher_states.state = 'processing');
  DELETE FROM login_.logins WHERE login_.logins.user = user_;
  DELETE FROM login_.vouchers WHERE login_.vouchers.voucher_ = voucher_;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `set_voucher` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `set_voucher`(IN voucher_ char(255))
BEGIN
  UPDATE login_.voucher_states
    SET login_.voucher_states.state = 'processing'
    WHERE login_.voucher_states.voucher_ = voucher_
      AND login_.voucher_states.state = 'free';
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `update_password` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `update_password`(IN pass_ char(255), IN email_ char(255))
BEGIN
  DECLARE id_ int;
  SELECT id INTO id_ FROM login_.logins WHERE login_.logins.email = email_;
  UPDATE login_.logins SET login_.logins.hash_ = pass_ WHERE login_.logins.id = id_;
  UPDATE login_.forgotpsw SET login_.forgotpsw.isValid = 0 WHERE login_.forgotpsw.forgotUserEmail = email_;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `user_on_devices`
--

/*!50001 DROP VIEW IF EXISTS `user_on_devices`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb3 */;
/*!50001 SET character_set_results     = utf8mb3 */;
/*!50001 SET collation_connection      = utf8mb3_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013  SQL SECURITY DEFINER */
/*!50001 VIEW `user_on_devices` AS select `logins`.`user` AS `user`,`logins`.`uuid` AS `uuid`,`logins`.`email` AS `email`,`vouchers`.`voucher_` AS `voucher`,`device_states`.`deviceId` AS `deviceId`,`device_states`.`state` AS `state`,`device_states`.`SessionID` AS `sessionID`,`device_states`.`TIME_` AS `Time` from ((`logins` join `vouchers` on((`logins`.`uuid` = `vouchers`.`uuid`))) join `device_states` on((`logins`.`uuid` = `device_states`.`uuid`))) */;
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

-- Dump completed on 2026-12-15 21:24:35
