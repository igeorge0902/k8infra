-- MySQL dump 10.13  Distrib 8.0.45, for macos15 (arm64)
--
-- Host: 127.0.0.1    Database: login_
-- ------------------------------------------------------
-- Server version	8.0.45

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `login_`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `login_` /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `login_`;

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
INSERT INTO `device_states` VALUES (1,'97c6fd76-ed90-11e9-871a-874ce8a992e2','logged_out','83A9238837B6468F64542650D6E9E2CA.worker1','A28A4152-3F11-44D0-A373-8795E51D47F4','2021-09-08 13:46:25',1);
INSERT INTO `device_states` VALUES (2,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','P5g0pwGCYyM_YXDQ8YQS7pvpRVaobGfX7cv_vlnA','05014760511515148066737532','2021-10-23 17:56:32',2);
INSERT INTO `device_states` VALUES (3,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','g9Svsdnr5Nt-yQliuWyDG6mLXN8_7wEFiPuw_RuP','rrczz97refub4x54xath7yqnrhsnam9fisnt','2021-10-09 18:15:39',3);
INSERT INTO `device_states` VALUES (4,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','_688OnyprnQJsicU21ZEErDeY36xpxtWFjmmuhxY','xv7mirzwaf40c9updi4-0ytynhr5v50v2yt5','2021-10-09 19:53:17',4);
INSERT INTO `device_states` VALUES (5,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','LkhO5YFupQ5hyOEzx7nJjz-RMJc1J-iAzIvK7tn9','wcugzd3g910913k2g11e9i20b3p1nbwy4r5h','2021-10-10 16:09:49',5);
INSERT INTO `device_states` VALUES (6,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','DHXtYGqIYV9rG-WfbY60Lz-Zwyi11Sz-CRPxtvVR','3eaiqi36umdbhmm5xqb2i42qaqi85v0w9l4r','2021-10-10 16:14:45',6);
INSERT INTO `device_states` VALUES (7,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','QUck52Q7l1xwp7ovZJmkIGrFzeNV3Oj999jg8cUS','o5cc307tnyxuiog2piozlcxyfbc2m9o1ewz4','2021-10-10 16:15:03',7);
INSERT INTO `device_states` VALUES (8,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','Bc5Pztxli_hktsq3XOUAV7vy9ybgDsZyUfiCenEW','2501015753736940460671537365900144024','2021-10-10 16:43:39',8);
INSERT INTO `device_states` VALUES (9,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','JGExtmB1zr-W5RD0vQECMMJ8edLYIkFtr8Gom4-M','ao3m6k5xoaky7fsqsxyqslmrtqal65vsdy-t','2021-10-10 18:10:44',9);
INSERT INTO `device_states` VALUES (10,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','8CpUNdqT9KKSZMfVBgVf-9UR8dWaongSBiuZwWnu','m843srhm--apm3e3xltr180xv--nud74vfs3','2021-10-10 20:13:18',10);
INSERT INTO `device_states` VALUES (11,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','XqdFSakZhK8gh0tkbCeP6Y6EOgloCOGfX2uKz-Dx','amim69r13apayl4bbq632v2-v6kqurrbyc29','2021-10-12 16:09:25',11);
INSERT INTO `device_states` VALUES (12,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','c-E9DO0zzWCIn_HF1NXpPElni9auEDvFVAXwCXvn','exnae728ikvi0ro-6m7yzmznl00283xhiorl','2021-10-12 16:13:14',12);
INSERT INTO `device_states` VALUES (13,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','I8Wrnc8zMyu2Erp-frGpgSwrEULivNMmqOmkkbFO','kgy343up5r9e7d2zbk5-a31vb2w3nwvsri0n','2021-10-12 16:15:59',13);
INSERT INTO `device_states` VALUES (14,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','bpzr7s33YPrdZtfcZZC0hYe9cAbBDVafp2PRZV2d','tsq8q7967-k2u5yz9gi3blzhvo42qyotg0wm','2021-10-12 16:18:31',14);
INSERT INTO `device_states` VALUES (15,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','3eML9_ab6oSQxnhOwnhtWEE9pCFvHIGUz0JJH_RJ','i43ed0ta8cspyxp6mcggxs75vrf9h4m3fcam','2021-10-12 16:37:02',15);
INSERT INTO `device_states` VALUES (16,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','l47gpV7J0OtDdVq6AMb6QqGbEbe4zE5tdz0NRzrd','5onra7wno5h8mwqv76l-bxw4k58nulnznpw0','2021-10-12 16:37:22',16);
INSERT INTO `device_states` VALUES (17,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','mDD9rHLK_jYI_0myzaG2RfvIYjzCilIP8UHEpAtI','088bxazsdy1yu3y6ysug9i5luqtpx-r67mdw','2021-10-12 16:38:20',17);
INSERT INTO `device_states` VALUES (18,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','_86x0aXSShcMNoMEKUbMYdiie0ANDB__34RVXzv4','o-0ym2u37-mf6-bnw4saxrxi9mbteq1z5-f5','2021-10-12 16:42:27',18);
INSERT INTO `device_states` VALUES (19,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','VXlrk4CpOkkFeS58gRnLfNulG45pppnXI16qQr1C','ood0h8gbt6xruz5odp868pyudu2qkbnyty5z','2021-10-12 16:43:21',19);
INSERT INTO `device_states` VALUES (20,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','cReun1IWJatWusWLXB2McVGtZiqQhSayRqXJUUkz','c581afsuh2sy2z3b6p-dcllwqsk9typzw-bu','2021-10-12 16:44:34',20);
INSERT INTO `device_states` VALUES (21,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','Uxvbcw9J4qUaeM0nxb95ZxJOs7VGFUcGF8Rtqj15','g-crbsa6suwn4yn2t6od30fkczaxv8lq7b8p','2021-10-12 16:57:12',21);
INSERT INTO `device_states` VALUES (22,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','rojFtHve00H648kaXntNR2jffSDug5waFy0DAPg9','m91mplnwp07m-fhd9p1qd-rtmg5dccbi2dxz','2021-10-12 17:45:09',22);
INSERT INTO `device_states` VALUES (23,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','rBNgPCVFEgSA28Q6Qfooytvt4nqi3prt6PQicEuZ','a1hnt9ia651buutbh2xu7fphlor1xnd-scsn','2021-10-12 18:52:41',23);
INSERT INTO `device_states` VALUES (24,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','cmrV_yfW0edi8oEwe1UeuknWq4AE_HBHl2-amOhm','thhdy9xz6w7f-i6mwg1d4z1bkv5pspnzxk1u','2021-10-12 18:52:42',24);
INSERT INTO `device_states` VALUES (25,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','VDkCdHBANb4hdd5AfGJIZiTQ2kK2w4RaJd-ignas','r32eo0e9elvhc-u6uagwy6ey1dxenit9hxir','2021-10-12 18:53:32',25);
INSERT INTO `device_states` VALUES (26,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','4GcWkaM7y74jH9HUtq22We80S6jxnvwuocAT2oTT','kqpt901gmqr1zh7u9hcha9fsom8qw4t-otzx','2021-10-12 19:01:17',26);
INSERT INTO `device_states` VALUES (27,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','u8WUrNyMdIRuw8dX_bmDwy85JVErT-afpr5CwcD5','n2ctih9eolg32ffvlzdn6d0tzzl8pvh1kimw','2021-10-12 19:01:18',27);
INSERT INTO `device_states` VALUES (28,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','_KmUQQE-KjQlbn_0OxVj3zb9IdJ94bnVtoNT0PPo','crydq71b5n4wwrl23s5bfw7csy73461ylayf','2021-10-12 19:14:16',28);
INSERT INTO `device_states` VALUES (29,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','VvegM0mb6hu6RNkj1DoV4CQC4mj9GDwmqAuPw7UZ','pmevuldv9tqwvgp71h0a2-5r41ey2nv9arg7','2021-10-12 19:14:17',29);
INSERT INTO `device_states` VALUES (30,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','jYbrIWnwXvHCBbqfS4UxYA3QVS9PGDTAmG3ivNgX','-zqf-vd9728fu7c02dkr6vq-m5c0h-77bki9','2021-10-12 19:17:41',30);
INSERT INTO `device_states` VALUES (31,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','gvIaIhxMeLGpWKQuZXvrleOQY39ctVM0igoDIjtZ','yu0to-gc8m89cuhvvzefsbf2tb397hwz-6u-','2021-10-12 19:36:11',31);
INSERT INTO `device_states` VALUES (32,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','vLnNozak0rhhTEaX9maZEeVXkYNyNP1i1U1mBTTj','b2qs290kfpx8v6c9yaeokwzo1adyakxkb-6y','2021-10-12 20:45:40',32);
INSERT INTO `device_states` VALUES (33,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','mKz-iRYe8ujHyBCDlBnwtnAFT_e93eSeByX6TA-i','oaop6iwd6c20zv914afifaelw6z-slmbtolx','2021-10-13 00:46:20',33);
INSERT INTO `device_states` VALUES (34,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','yZnKz5_s0F5Sn38pG6cqgiMFM9PF9Q3_yrfz5_E1','ooo1glz042o9hnn32yt2ui1m32z8zbbd4p6-','2021-10-13 07:45:21',34);
INSERT INTO `device_states` VALUES (35,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','HXtys9Q2nXxhbFJU-5qMJ6ypWDsyfJgCoHvjg7tk','y5mhq6t2eko7d75wlrbtlslkqvqxpex4zg4z','2021-10-13 09:28:48',35);
INSERT INTO `device_states` VALUES (36,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','sXrYZ9dnwAZxXZX4y1kJ33DIour7Ux42nnVySme5','05015060511515148081237532','2021-10-17 10:29:34',36);
INSERT INTO `device_states` VALUES (37,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','g_8ClpwlNe2Ex3fnItF3pyaU-j9zQv_aH12KSQG6','12345678','2021-10-21 13:28:01',37);
INSERT INTO `device_states` VALUES (38,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','NXDTONlIqjFxr0hpVBojEqh8vmdiYgxjaKxxidhE','25010157537369604664110537365900144024','2021-12-24 12:02:18',38);
INSERT INTO `device_states` VALUES (39,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','iE9o3ykxPvUgD46y82YJ-qGfm05_VxcV_r0WKl97','05015260511515148081237532','2022-11-23 10:34:15',39);
INSERT INTO `device_states` VALUES (40,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','EW3zWkpWuLF8Jj_iEu7J1nUwOrIFR6KzwJOEncuH','2501015753736105000537365900144024','2022-09-21 09:18:47',40);
INSERT INTO `device_states` VALUES (41,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','eBcBDZv959PLg25COPL7c7FfG8YL8nGq_w_wGyca','F5758198-49E6-4FE9-99E8-F43B14D56058','2022-11-27 19:09:24',41);
INSERT INTO `device_states` VALUES (42,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','EgX_rmoJv7MWB3L0gHOOKkd5pgcAMdzTLHk06iCZ','250101576051151616051151982151224','2022-12-12 07:07:36',42);
INSERT INTO `device_states` VALUES (43,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_in','-XPghDtLqnWIJjtOKj2t2ATRe4wsL4oxsKwUKIM6','E194BD96-7F89-4992-B0A6-C461E7284007','2022-12-13 11:26:17',43);
INSERT INTO `device_states` VALUES (44,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','N1v7tOFMZcXy1aO13v1fbR00QyWxFA3ZyPbhUUZR','05016160511515148081237532','2022-12-13 11:42:47',44);
INSERT INTO `device_states` VALUES (45,'10ddc6e8-40d6-11f1-a49a-9abc55cdc2c6','logged_out','F8RujqK_AVt-mjqj57LSZ4-QbNjtIZeHw3YbHB89','2501015753736147000537365982151230','2026-04-25 18:58:02',45);
INSERT INTO `device_states` VALUES (46,'91bad4a7-40d6-11f1-a49a-9abc55cdc2c6','logged_out','F8RujqK_AVt-mjqj57LSZ4-QbNjtIZeHw3YbHB89','2501015753736147000537365982151230','2026-04-25 18:58:02',46);
INSERT INTO `device_states` VALUES (47,'c81e3d44-40d8-11f1-a49a-9abc55cdc2c6','logged_out','dguGptvh9-kIbDEYqZIiJL0jiqjWYt7s8tC-EzsT','2501015753736147000537365982151230','2026-04-25 19:30:03',47);
INSERT INTO `device_states` VALUES (48,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','xvSIdQfRG4ytoHohDTCTFY1HOa7UbCQ_WgKUl2Wm','2A05E83A-4814-4A17-8462-CA744F65E0D2','2026-05-07 16:54:09',48);
INSERT INTO `device_states` VALUES (49,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','gcFtxO1hMwresnH98WbwzNeGHyIUJhw7n0ZNUGci','A7D0CBEA-B9CB-4108-8BE5-5202D380ACD8','2026-05-08 19:39:46',49);
INSERT INTO `device_states` VALUES (50,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','7xL9iyjpiuQSZkAPiOyzY3u-ifwVG5z8aUpqbhdV','5D867154-A9C2-41A0-B3CE-6CC45E7A6A04','2026-05-24 06:19:09',50);
INSERT INTO `device_states` VALUES (51,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','gI6p4nW17Tl7v7kDhO-VMA72HeJvDEyrI4k_dAlX','2501015753736148000537365982151230','2026-05-09 14:58:56',51);
INSERT INTO `device_states` VALUES (52,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','4I9lKxaDDT1A_xzhHPHOfKTJqsqByMLp81bIMKbt','25018760511515148587440224','2026-05-09 06:29:52',52);
INSERT INTO `device_states` VALUES (53,'97c6fd76-ed90-11e9-871a-874ce8a992e2','logged_out','pMblOa3_8KIPbkSKvkgjHuh7fd1XDYgs-VNBYG9E','25018760511515148587440224','2026-05-09 06:30:46',53);
INSERT INTO `device_states` VALUES (54,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','Ay5odupuSIxRf8B7VMFdUaGXXfH4QJ2vqc29gigJ','25010157537361550005373651080192024','2026-10-09 22:49:42',54);
INSERT INTO `device_states` VALUES (55,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','0icrqS0hO97cHUA_PONA72ZxQUfu9Ez2nmyyGSDJ','BDF498BB-C11C-4F8B-A26D-02654286F206','2026-10-25 16:33:47',55);
INSERT INTO `device_states` VALUES (56,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','kVWmpqOdSzSu8R96Qcsn5w0T3XJwtZ563MFI9Htf','3AFCCAA5-209C-4CDF-A1AE-BAB984EF7D8A','2026-10-25 20:02:58',56);
INSERT INTO `device_states` VALUES (57,'65f63602-6ddf-11e5-8441-71caa0c5f788','logged_out','jwqdAwIshUv_qWjHgn4q3aTCgQISZ8yGrGOVKdDS','6AABC07F-813F-47D9-969C-21216214CB4A','2026-12-12 11:11:48',57);
INSERT INTO `device_states` VALUES (58,'97c6fd76-ed90-11e9-871a-874ce8a992e2','logged_in',NULL,'6AABC07F-813F-47D9-969C-21216214CB4A','2026-12-11 22:05:18',58);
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
INSERT INTO `devices` VALUES (1,'A28A4152-3F11-44D0-A373-8795E51D47F4','97c6fd76-ed90-11e9-871a-874ce8a992e2','2021-09-08 13:14:54');
INSERT INTO `devices` VALUES (2,'05014760511515148066737532','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-07 20:18:44');
INSERT INTO `devices` VALUES (3,'rrczz97refub4x54xath7yqnrhsnam9fisnt','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-09 18:15:37');
INSERT INTO `devices` VALUES (4,'xv7mirzwaf40c9updi4-0ytynhr5v50v2yt5','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-09 19:53:15');
INSERT INTO `devices` VALUES (5,'wcugzd3g910913k2g11e9i20b3p1nbwy4r5h','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-09 20:56:03');
INSERT INTO `devices` VALUES (6,'3eaiqi36umdbhmm5xqb2i42qaqi85v0w9l4r','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-09 21:00:59');
INSERT INTO `devices` VALUES (7,'o5cc307tnyxuiog2piozlcxyfbc2m9o1ewz4','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-09 21:01:17');
INSERT INTO `devices` VALUES (8,'2501015753736940460671537365900144024','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-10 16:11:45');
INSERT INTO `devices` VALUES (9,'ao3m6k5xoaky7fsqsxyqslmrtqal65vsdy-t','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-10 16:43:35');
INSERT INTO `devices` VALUES (10,'m843srhm--apm3e3xltr180xv--nud74vfs3','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-10 19:43:18');
INSERT INTO `devices` VALUES (11,'amim69r13apayl4bbq632v2-v6kqurrbyc29','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 15:39:25');
INSERT INTO `devices` VALUES (12,'exnae728ikvi0ro-6m7yzmznl00283xhiorl','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 15:43:14');
INSERT INTO `devices` VALUES (13,'kgy343up5r9e7d2zbk5-a31vb2w3nwvsri0n','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 15:45:58');
INSERT INTO `devices` VALUES (14,'tsq8q7967-k2u5yz9gi3blzhvo42qyotg0wm','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 15:48:30');
INSERT INTO `devices` VALUES (15,'i43ed0ta8cspyxp6mcggxs75vrf9h4m3fcam','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 16:07:02');
INSERT INTO `devices` VALUES (16,'5onra7wno5h8mwqv76l-bxw4k58nulnznpw0','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 16:07:22');
INSERT INTO `devices` VALUES (17,'088bxazsdy1yu3y6ysug9i5luqtpx-r67mdw','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 16:08:19');
INSERT INTO `devices` VALUES (18,'o-0ym2u37-mf6-bnw4saxrxi9mbteq1z5-f5','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 16:12:26');
INSERT INTO `devices` VALUES (19,'ood0h8gbt6xruz5odp868pyudu2qkbnyty5z','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 16:13:20');
INSERT INTO `devices` VALUES (20,'c581afsuh2sy2z3b6p-dcllwqsk9typzw-bu','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 16:14:33');
INSERT INTO `devices` VALUES (21,'g-crbsa6suwn4yn2t6od30fkczaxv8lq7b8p','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 16:27:12');
INSERT INTO `devices` VALUES (22,'m91mplnwp07m-fhd9p1qd-rtmg5dccbi2dxz','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 17:15:08');
INSERT INTO `devices` VALUES (23,'a1hnt9ia651buutbh2xu7fphlor1xnd-scsn','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 17:22:27');
INSERT INTO `devices` VALUES (24,'thhdy9xz6w7f-i6mwg1d4z1bkv5pspnzxk1u','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 17:22:28');
INSERT INTO `devices` VALUES (25,'r32eo0e9elvhc-u6uagwy6ey1dxenit9hxir','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 17:23:17');
INSERT INTO `devices` VALUES (26,'kqpt901gmqr1zh7u9hcha9fsom8qw4t-otzx','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 17:31:02');
INSERT INTO `devices` VALUES (27,'n2ctih9eolg32ffvlzdn6d0tzzl8pvh1kimw','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 17:31:03');
INSERT INTO `devices` VALUES (28,'crydq71b5n4wwrl23s5bfw7csy73461ylayf','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 17:44:02');
INSERT INTO `devices` VALUES (29,'pmevuldv9tqwvgp71h0a2-5r41ey2nv9arg7','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 17:44:03');
INSERT INTO `devices` VALUES (30,'-zqf-vd9728fu7c02dkr6vq-m5c0h-77bki9','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 17:47:26');
INSERT INTO `devices` VALUES (31,'yu0to-gc8m89cuhvvzefsbf2tb397hwz-6u-','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 19:06:11');
INSERT INTO `devices` VALUES (32,'b2qs290kfpx8v6c9yaeokwzo1adyakxkb-6y','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 19:16:15');
INSERT INTO `devices` VALUES (33,'oaop6iwd6c20zv914afifaelw6z-slmbtolx','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 19:17:28');
INSERT INTO `devices` VALUES (34,'ooo1glz042o9hnn32yt2ui1m32z8zbbd4p6-','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 19:19:12');
INSERT INTO `devices` VALUES (35,'y5mhq6t2eko7d75wlrbtlslkqvqxpex4zg4z','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-12 19:25:48');
INSERT INTO `devices` VALUES (36,'05015060511515148081237532','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-16 16:43:54');
INSERT INTO `devices` VALUES (37,'12345678','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-10-21 11:37:04');
INSERT INTO `devices` VALUES (38,'25010157537369604664110537365900144024','65f63602-6ddf-11e5-8441-71caa0c5f788','2021-12-23 14:40:07');
INSERT INTO `devices` VALUES (39,'05015260511515148081237532','65f63602-6ddf-11e5-8441-71caa0c5f788','2022-02-20 14:07:04');
INSERT INTO `devices` VALUES (40,'2501015753736105000537365900144024','65f63602-6ddf-11e5-8441-71caa0c5f788','2022-09-21 07:22:48');
INSERT INTO `devices` VALUES (41,'F5758198-49E6-4FE9-99E8-F43B14D56058','65f63602-6ddf-11e5-8441-71caa0c5f788','2022-09-21 09:05:02');
INSERT INTO `devices` VALUES (42,'250101576051151616051151982151224','65f63602-6ddf-11e5-8441-71caa0c5f788','2022-12-11 21:43:09');
INSERT INTO `devices` VALUES (43,'E194BD96-7F89-4992-B0A6-C461E7284007','65f63602-6ddf-11e5-8441-71caa0c5f788','2022-12-12 07:07:46');
INSERT INTO `devices` VALUES (44,'05016160511515148081237532','65f63602-6ddf-11e5-8441-71caa0c5f788','2022-12-13 08:56:19');
INSERT INTO `devices` VALUES (45,'2501015753736147000537365982151230','10ddc6e8-40d6-11f1-a49a-9abc55cdc2c6','2026-04-25 18:39:17');
INSERT INTO `devices` VALUES (46,'2501015753736147000537365982151230','91bad4a7-40d6-11f1-a49a-9abc55cdc2c6','2026-04-25 18:42:53');
INSERT INTO `devices` VALUES (47,'2501015753736147000537365982151230','c81e3d44-40d8-11f1-a49a-9abc55cdc2c6','2026-04-25 18:58:43');
INSERT INTO `devices` VALUES (48,'2A05E83A-4814-4A17-8462-CA744F65E0D2','65f63602-6ddf-11e5-8441-71caa0c5f788','2026-05-07 16:21:58');
INSERT INTO `devices` VALUES (49,'A7D0CBEA-B9CB-4108-8BE5-5202D380ACD8','65f63602-6ddf-11e5-8441-71caa0c5f788','2026-05-07 23:44:40');
INSERT INTO `devices` VALUES (50,'5D867154-A9C2-41A0-B3CE-6CC45E7A6A04','65f63602-6ddf-11e5-8441-71caa0c5f788','2026-05-09 05:55:23');
INSERT INTO `devices` VALUES (51,'2501015753736148000537365982151230','65f63602-6ddf-11e5-8441-71caa0c5f788','2026-05-09 06:26:00');
INSERT INTO `devices` VALUES (52,'25018760511515148587440224','65f63602-6ddf-11e5-8441-71caa0c5f788','2026-05-09 06:27:15');
INSERT INTO `devices` VALUES (53,'25018760511515148587440224','97c6fd76-ed90-11e9-871a-874ce8a992e2','2026-05-09 06:30:23');
INSERT INTO `devices` VALUES (54,'25010157537361550005373651080192024','65f63602-6ddf-11e5-8441-71caa0c5f788','2026-10-09 21:47:54');
INSERT INTO `devices` VALUES (55,'BDF498BB-C11C-4F8B-A26D-02654286F206','65f63602-6ddf-11e5-8441-71caa0c5f788','2026-10-10 20:45:58');
INSERT INTO `devices` VALUES (56,'3AFCCAA5-209C-4CDF-A1AE-BAB984EF7D8A','65f63602-6ddf-11e5-8441-71caa0c5f788','2026-10-25 16:38:07');
INSERT INTO `devices` VALUES (57,'6AABC07F-813F-47D9-969C-21216214CB4A','65f63602-6ddf-11e5-8441-71caa0c5f788','2026-10-25 19:26:53');
INSERT INTO `devices` VALUES (58,'6AABC07F-813F-47D9-969C-21216214CB4A','97c6fd76-ed90-11e9-871a-874ce8a992e2','2026-12-11 22:05:18');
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
INSERT INTO `events` VALUES (25,'Blood Diamond','2026-10-10 21:00:00.0','Művész Mozi','T2','2','2026-11-29 12:45:03.639889','updated');
INSERT INTO `events` VALUES (26,'The French Connection','2026-10-10 20:00:00.0','Corvin Mozi','T3','9','2026-11-29 18:12:42.134664','updated');
INSERT INTO `events` VALUES (27,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:12:57.187034','updated');
INSERT INTO `events` VALUES (28,'Casablanca','2021-02-02 20:40:00.0','Művész Mozi','T5','11','2026-11-29 18:13:29.706083','updated');
INSERT INTO `events` VALUES (29,'Snatch.','2027-02-18 20:00:00.0','Puskin Mozi','T13','68','2026-11-29 18:14:00.130628','updated');
INSERT INTO `events` VALUES (30,'Silver Linings Playbook','2027-02-28 20:30:00.0','Puskin Mozi','T18','80','2026-11-29 18:14:27.754844','updated');
INSERT INTO `events` VALUES (31,'All About Eve','2027-01-18 20:00:00.0','Szimpla Kertmozi','T27','111','2026-11-29 18:15:04.061632','updated');
INSERT INTO `events` VALUES (32,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:19:47.362342','updated');
INSERT INTO `events` VALUES (33,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:19:52.720554','updated');
INSERT INTO `events` VALUES (34,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:00.281782','updated');
INSERT INTO `events` VALUES (35,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:02.061246','updated');
INSERT INTO `events` VALUES (36,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:03.312100','updated');
INSERT INTO `events` VALUES (37,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:04.337438','updated');
INSERT INTO `events` VALUES (38,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:05.048376','updated');
INSERT INTO `events` VALUES (39,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:05.684535','updated');
INSERT INTO `events` VALUES (40,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:06.320110','updated');
INSERT INTO `events` VALUES (41,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:06.800938','updated');
INSERT INTO `events` VALUES (42,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:07.389352','updated');
INSERT INTO `events` VALUES (43,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:08.097115','updated');
INSERT INTO `events` VALUES (44,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:08.696198','updated');
INSERT INTO `events` VALUES (45,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:09.229454','updated');
INSERT INTO `events` VALUES (46,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:09.770004','updated');
INSERT INTO `events` VALUES (47,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:10.296927','updated');
INSERT INTO `events` VALUES (48,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:11.742174','updated');
INSERT INTO `events` VALUES (49,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:12.405262','updated');
INSERT INTO `events` VALUES (50,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:12.976607','updated');
INSERT INTO `events` VALUES (51,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:13.686584','updated');
INSERT INTO `events` VALUES (52,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:14.361809','updated');
INSERT INTO `events` VALUES (53,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:15.018650','updated');
INSERT INTO `events` VALUES (54,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:15.592073','updated');
INSERT INTO `events` VALUES (55,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:16.138669','updated');
INSERT INTO `events` VALUES (56,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:16.636488','updated');
INSERT INTO `events` VALUES (57,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:17.067782','updated');
INSERT INTO `events` VALUES (58,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:18.575787','updated');
INSERT INTO `events` VALUES (59,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:19.123211','updated');
INSERT INTO `events` VALUES (60,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:19.578238','updated');
INSERT INTO `events` VALUES (61,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:20.339869','updated');
INSERT INTO `events` VALUES (62,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:21.059148','updated');
INSERT INTO `events` VALUES (63,'The Ghost Writer','2026-10-11 21:40:00.0','Cinema City Allee','T4','10','2026-11-29 18:20:22.130887','updated');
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
INSERT INTO `events_states` VALUES (1,25,9,'read');
INSERT INTO `events_states` VALUES (2,26,9,'read');
INSERT INTO `events_states` VALUES (3,27,9,'read');
INSERT INTO `events_states` VALUES (4,28,9,'read');
INSERT INTO `events_states` VALUES (5,29,9,'read');
INSERT INTO `events_states` VALUES (6,30,9,'read');
INSERT INTO `events_states` VALUES (7,31,9,'read');
INSERT INTO `events_states` VALUES (8,32,9,'read');
INSERT INTO `events_states` VALUES (9,33,9,'read');
INSERT INTO `events_states` VALUES (10,34,9,'read');
INSERT INTO `events_states` VALUES (11,35,9,'read');
INSERT INTO `events_states` VALUES (12,36,9,'read');
INSERT INTO `events_states` VALUES (13,37,9,'read');
INSERT INTO `events_states` VALUES (14,38,9,'read');
INSERT INTO `events_states` VALUES (15,39,9,'read');
INSERT INTO `events_states` VALUES (16,40,9,'read');
INSERT INTO `events_states` VALUES (17,41,9,'read');
INSERT INTO `events_states` VALUES (18,42,9,'read');
INSERT INTO `events_states` VALUES (19,43,9,'read');
INSERT INTO `events_states` VALUES (20,44,9,'read');
INSERT INTO `events_states` VALUES (21,45,9,'read');
INSERT INTO `events_states` VALUES (22,46,9,'read');
INSERT INTO `events_states` VALUES (23,47,9,'read');
INSERT INTO `events_states` VALUES (24,48,9,'read');
INSERT INTO `events_states` VALUES (25,49,9,'read');
INSERT INTO `events_states` VALUES (26,50,9,'read');
INSERT INTO `events_states` VALUES (27,51,9,'read');
INSERT INTO `events_states` VALUES (28,52,9,'read');
INSERT INTO `events_states` VALUES (29,53,9,'read');
INSERT INTO `events_states` VALUES (30,54,9,'read');
INSERT INTO `events_states` VALUES (31,55,9,'read');
INSERT INTO `events_states` VALUES (32,56,9,'read');
INSERT INTO `events_states` VALUES (33,57,9,'read');
INSERT INTO `events_states` VALUES (34,58,9,'read');
INSERT INTO `events_states` VALUES (35,59,9,'read');
INSERT INTO `events_states` VALUES (36,60,9,'read');
INSERT INTO `events_states` VALUES (37,61,9,'read');
INSERT INTO `events_states` VALUES (38,62,9,'read');
INSERT INTO `events_states` VALUES (39,63,9,'read');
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
INSERT INTO `forgotpsw` VALUES (1,'ga@ga.com','0.20107192378590993','1491772273707',0,'2017-04-09 21:11:23');
INSERT INTO `forgotpsw` VALUES (2,'gi@gi.com','0.8017910614626399','1490129614313',0,'2017-03-21 20:55:32');
INSERT INTO `forgotpsw` VALUES (3,'igeorge1982@gmail.com','0.465508008809302','1620060210506',0,'2021-05-03 16:46:24');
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
INSERT INTO `last_seen` VALUES (1,'A28A4152-3F11-44D0-A373-8795E51D47F4','1631106894317','2021-09-08 13:14:54',1);
INSERT INTO `last_seen` VALUES (2,'05014760511515148066737532','1635009989555','2021-10-23 17:26:29',2);
INSERT INTO `last_seen` VALUES (3,'rrczz97refub4x54xath7yqnrhsnam9fisnt','1633803337124','2021-10-09 18:15:37',3);
INSERT INTO `last_seen` VALUES (4,'xv7mirzwaf40c9updi4-0ytynhr5v50v2yt5','1633809195937','2021-10-09 19:53:15',4);
INSERT INTO `last_seen` VALUES (5,'wcugzd3g910913k2g11e9i20b3p1nbwy4r5h','1633812963729','2021-10-09 20:56:03',5);
INSERT INTO `last_seen` VALUES (6,'3eaiqi36umdbhmm5xqb2i42qaqi85v0w9l4r','1633813259905','2021-10-09 21:00:59',6);
INSERT INTO `last_seen` VALUES (7,'o5cc307tnyxuiog2piozlcxyfbc2m9o1ewz4','1633813277687','2021-10-09 21:01:17',7);
INSERT INTO `last_seen` VALUES (8,'2501015753736940460671537365900144024','1633882305043','2021-10-10 16:11:45',8);
INSERT INTO `last_seen` VALUES (9,'ao3m6k5xoaky7fsqsxyqslmrtqal65vsdy-t','1633884215454','2021-10-10 16:43:35',9);
INSERT INTO `last_seen` VALUES (10,'m843srhm--apm3e3xltr180xv--nud74vfs3','1633894998208','2021-10-10 19:43:18',10);
INSERT INTO `last_seen` VALUES (11,'amim69r13apayl4bbq632v2-v6kqurrbyc29','1634053165069','2021-10-12 15:39:25',11);
INSERT INTO `last_seen` VALUES (12,'exnae728ikvi0ro-6m7yzmznl00283xhiorl','1634053394083','2021-10-12 15:43:14',12);
INSERT INTO `last_seen` VALUES (13,'kgy343up5r9e7d2zbk5-a31vb2w3nwvsri0n','1634053558653','2021-10-12 15:45:58',13);
INSERT INTO `last_seen` VALUES (14,'tsq8q7967-k2u5yz9gi3blzhvo42qyotg0wm','1634053710744','2021-10-12 15:48:30',14);
INSERT INTO `last_seen` VALUES (15,'i43ed0ta8cspyxp6mcggxs75vrf9h4m3fcam','1634054822005','2021-10-12 16:07:02',15);
INSERT INTO `last_seen` VALUES (16,'5onra7wno5h8mwqv76l-bxw4k58nulnznpw0','1634054842049','2021-10-12 16:07:22',16);
INSERT INTO `last_seen` VALUES (17,'088bxazsdy1yu3y6ysug9i5luqtpx-r67mdw','1634054899794','2021-10-12 16:08:19',17);
INSERT INTO `last_seen` VALUES (18,'o-0ym2u37-mf6-bnw4saxrxi9mbteq1z5-f5','1634055146845','2021-10-12 16:12:26',18);
INSERT INTO `last_seen` VALUES (19,'ood0h8gbt6xruz5odp868pyudu2qkbnyty5z','1634055200423','2021-10-12 16:13:20',19);
INSERT INTO `last_seen` VALUES (20,'c581afsuh2sy2z3b6p-dcllwqsk9typzw-bu','1634055273967','2021-10-12 16:14:33',20);
INSERT INTO `last_seen` VALUES (21,'g-crbsa6suwn4yn2t6od30fkczaxv8lq7b8p','1634056032356','2021-10-12 16:27:12',21);
INSERT INTO `last_seen` VALUES (22,'m91mplnwp07m-fhd9p1qd-rtmg5dccbi2dxz','1634058908507','2021-10-12 17:15:08',22);
INSERT INTO `last_seen` VALUES (23,'a1hnt9ia651buutbh2xu7fphlor1xnd-scsn','1634059347677','2021-10-12 17:22:27',23);
INSERT INTO `last_seen` VALUES (24,'thhdy9xz6w7f-i6mwg1d4z1bkv5pspnzxk1u','1634059348723','2021-10-12 17:22:28',24);
INSERT INTO `last_seen` VALUES (25,'r32eo0e9elvhc-u6uagwy6ey1dxenit9hxir','1634059397958','2021-10-12 17:23:17',25);
INSERT INTO `last_seen` VALUES (26,'kqpt901gmqr1zh7u9hcha9fsom8qw4t-otzx','1634059862857','2021-10-12 17:31:02',26);
INSERT INTO `last_seen` VALUES (27,'n2ctih9eolg32ffvlzdn6d0tzzl8pvh1kimw','1634059863782','2021-10-12 17:31:03',27);
INSERT INTO `last_seen` VALUES (28,'crydq71b5n4wwrl23s5bfw7csy73461ylayf','1634060642245','2021-10-12 17:44:02',28);
INSERT INTO `last_seen` VALUES (29,'pmevuldv9tqwvgp71h0a2-5r41ey2nv9arg7','1634060643187','2021-10-12 17:44:03',29);
INSERT INTO `last_seen` VALUES (30,'-zqf-vd9728fu7c02dkr6vq-m5c0h-77bki9','1634060846734','2021-10-12 17:47:26',30);
INSERT INTO `last_seen` VALUES (31,'yu0to-gc8m89cuhvvzefsbf2tb397hwz-6u-','1634065571261','2021-10-12 19:06:11',31);
INSERT INTO `last_seen` VALUES (32,'b2qs290kfpx8v6c9yaeokwzo1adyakxkb-6y','1634066175704','2021-10-12 19:16:15',32);
INSERT INTO `last_seen` VALUES (33,'oaop6iwd6c20zv914afifaelw6z-slmbtolx','1634066247992','2021-10-12 19:17:28',33);
INSERT INTO `last_seen` VALUES (34,'ooo1glz042o9hnn32yt2ui1m32z8zbbd4p6-','1634066352196','2021-10-12 19:19:12',34);
INSERT INTO `last_seen` VALUES (35,'y5mhq6t2eko7d75wlrbtlslkqvqxpex4zg4z','1634066748363','2021-10-12 19:25:48',35);
INSERT INTO `last_seen` VALUES (36,'05015060511515148081237532','1634464770748','2021-10-17 09:59:30',36);
INSERT INTO `last_seen` VALUES (37,'12345678','1634821081387','2021-10-21 12:58:01',37);
INSERT INTO `last_seen` VALUES (38,'25010157537369604664110537365900144024','1640270407023','2021-12-23 14:40:07',38);
INSERT INTO `last_seen` VALUES (39,'05015260511515148081237532','1669197844204','2022-11-23 10:04:04',39);
INSERT INTO `last_seen` VALUES (40,'2501015753736105000537365900144024','1663750127281','2022-09-21 08:48:47',40);
INSERT INTO `last_seen` VALUES (41,'F5758198-49E6-4FE9-99E8-F43B14D56058','1669574364173','2022-11-27 18:39:24',41);
INSERT INTO `last_seen` VALUES (42,'250101576051151616051151982151224','1670794989850','2022-12-11 21:43:09',42);
INSERT INTO `last_seen` VALUES (43,'E194BD96-7F89-4992-B0A6-C461E7284007','1670930777254','2022-12-13 11:26:17',43);
INSERT INTO `last_seen` VALUES (44,'05016160511515148081237532','1670929859492','2022-12-13 11:10:59',44);
INSERT INTO `last_seen` VALUES (45,'2501015753736147000537365982151230','1777143523950','2026-04-25 18:58:43',45);
INSERT INTO `last_seen` VALUES (46,'2A05E83A-4814-4A17-8462-CA744F65E0D2','1778170918031','2026-05-07 16:21:58',48);
INSERT INTO `last_seen` VALUES (47,'A7D0CBEA-B9CB-4108-8BE5-5202D380ACD8','1778267336383','2026-05-08 19:08:56',49);
INSERT INTO `last_seen` VALUES (48,'5D867154-A9C2-41A0-B3CE-6CC45E7A6A04','1779601719679','2026-05-24 05:48:39',50);
INSERT INTO `last_seen` VALUES (49,'2501015753736148000537365982151230','1778307960731','2026-05-09 06:26:00',51);
INSERT INTO `last_seen` VALUES (50,'25018760511515148587440224','1778308223878','2026-05-09 06:30:23',52);
INSERT INTO `last_seen` VALUES (51,'25010157537361550005373651080192024','1791584908902','2026-10-09 22:28:28',54);
INSERT INTO `last_seen` VALUES (52,'BDF498BB-C11C-4F8B-A26D-02654286F206','1792944227197','2026-10-25 16:03:47',55);
INSERT INTO `last_seen` VALUES (53,'3AFCCAA5-209C-4CDF-A1AE-BAB984EF7D8A','1792956104817','2026-10-25 19:21:44',56);
INSERT INTO `last_seen` VALUES (54,'6AABC07F-813F-47D9-969C-21216214CB4A','1797072095989','2026-12-12 10:41:36',57);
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
    SELECT id, deviceId INTO id_, deviceId_ FROM Last_seen WHERE last_insert_id() = last_insert_id() ORDER BY id DESC LIMIT 1;
    INSERT INTO Tokens (deviceId, devices_id) VALUES (deviceId_, id_);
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
    SELECT deviceId INTO deviceId_ FROM Last_seen WHERE last_insert_id() = last_insert_id() ORDER BY Session_ DESC LIMIT 1;
    UPDATE Tokens SET Tokens.deviceId = deviceId_ WHERE Tokens.deviceId = deviceId_;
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
INSERT INTO `logins` VALUES (2,'52fa80662e64c128f8389c9ea6c73d4c02368004bf4463491900d11aaadca39d47de1b01361f207c512cfa79f0f92c3395c67ff7928e3f5ce3e3c852b392f976','GI','97c6fd76-ed90-11e9-871a-874ce8a992e2','ildiko.gaspar.911@gmail.com','2019-10-13 08:09:41',NULL);
INSERT INTO `logins` VALUES (5,'52fa80662e64c128f8389c9ea6c73d4c02368004bf4463491900d11aaadca39d47de1b01361f207c512cfa79f0f92c3395c67ff7928e3f5ce3e3c852b392f976','Milo','f73b72c4-1071-11ea-9359-551258859352','igeorge1982@yahoo.com','2019-11-26 17:27:05',NULL);
INSERT INTO `logins` VALUES (9,'318672fb86ed60eb2a230a782d53f93c243d199f6f6972fee17a0ce8591ec803f0abf83335b2777b1c44792f98cf66567109c843a1c0deaa2a26b85825ca5ee7','GG','65f63602-6ddf-11e5-8441-71caa0c5f788','igeorge1982@gmail.com','2021-05-03 16:46:24',NULL);
INSERT INTO `logins` VALUES (10,'52fa80662e64c128f8389c9ea6c73d4c02368004bf4463491900d11aaadca39d47de1b01361f207c512cfa79f0f92c3395c67ff7928e3f5ce3e3c852b392f976','Georgie','a169e3e2-a8cb-11ea-8911-07c8d9e7f826','igeorge0902@hotmail.com','2020-09-24 14:39:01',NULL);
INSERT INTO `logins` VALUES (11,'52fa80662e64c128f8389c9ea6c73d4c02368004bf4463491900d11aaadca39d47de1b01361f207c512cfa79f0f92c3395c67ff7928e3f5ce3e3c852b392f976','Lilla','d686f5da-fe73-11ea-9233-14886e8c76ac','igeorge1982@hotmail.com','2020-09-24 14:40:06',NULL);
INSERT INTO `logins` VALUES (14,'52fa80662e64c128f8389c9ea6c73d4c02368004bf4463491900d11aaadca39d47de1b01361f207c512cfa79f0f92c3395c67ff7928e3f5ce3e3c852b392f976','Elle','c81e3d44-40d8-11f1-a49a-9abc55cdc2c6','ez@gmail.com','2026-04-25 18:58:43',NULL);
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
INSERT INTO `tokens` VALUES (1,'A28A4152-3F11-44D0-A373-8795E51D47F4','292d86c4-10ab-11ec-87cb-7d1d182368a0','0.7173129932184825','2021-09-08 13:46:25',1);
INSERT INTO `tokens` VALUES (2,'05014760511515148066737532','8e52d3ae-342a-11ec-969d-b5090c259373','0.8171357659782617','2021-10-23 17:56:32',2);
INSERT INTO `tokens` VALUES (3,'rrczz97refub4x54xath7yqnrhsnam9fisnt','e81b1242-292c-11ec-bfca-b1a31eab030a','0.042694563085860164','2021-10-09 18:15:39',3);
INSERT INTO `tokens` VALUES (4,'xv7mirzwaf40c9updi4-0ytynhr5v50v2yt5','8bc04d10-293a-11ec-bfca-b1a31eab030a','0.15214010435355838','2021-10-09 19:53:17',4);
INSERT INTO `tokens` VALUES (5,'wcugzd3g910913k2g11e9i20b3p1nbwy4r5h','7e914e1e-29e4-11ec-bfca-b1a31eab030a','0.7646648229702048','2021-10-10 16:09:49',5);
INSERT INTO `tokens` VALUES (6,'3eaiqi36umdbhmm5xqb2i42qaqi85v0w9l4r','2ef46868-29e5-11ec-bfca-b1a31eab030a','0.11893213923921077','2021-10-10 16:14:45',6);
INSERT INTO `tokens` VALUES (7,'o5cc307tnyxuiog2piozlcxyfbc2m9o1ewz4','398d3d4a-29e5-11ec-bfca-b1a31eab030a','0.12804426451031517','2021-10-10 16:15:03',7);
INSERT INTO `tokens` VALUES (8,'2501015753736940460671537365900144024','389d8e40-29e9-11ec-bfca-b1a31eab030a','0.9942542491427196','2021-10-10 16:43:39',8);
INSERT INTO `tokens` VALUES (9,'ao3m6k5xoaky7fsqsxyqslmrtqal65vsdy-t','62d0e3e0-29f5-11ec-bfca-b1a31eab030a','0.7144842461817751','2021-10-10 18:10:44',9);
INSERT INTO `tokens` VALUES (10,'m843srhm--apm3e3xltr180xv--nud74vfs3','828a87ac-2a06-11ec-bfca-b1a31eab030a','0.6582614422387084','2021-10-10 20:13:18',10);
INSERT INTO `tokens` VALUES (11,'amim69r13apayl4bbq632v2-v6kqurrbyc29','c52daf46-2b76-11ec-bfca-b1a31eab030a','0.26793297218897655','2021-10-12 16:09:25',11);
INSERT INTO `tokens` VALUES (12,'exnae728ikvi0ro-6m7yzmznl00283xhiorl','4daf4f1e-2b77-11ec-bfca-b1a31eab030a','0.41634159201415405','2021-10-12 16:13:14',12);
INSERT INTO `tokens` VALUES (13,'kgy343up5r9e7d2zbk5-a31vb2w3nwvsri0n','afc5928a-2b77-11ec-bfca-b1a31eab030a','0.6619211590494226','2021-10-12 16:15:59',13);
INSERT INTO `tokens` VALUES (14,'tsq8q7967-k2u5yz9gi3blzhvo42qyotg0wm','0a6dcbc6-2b78-11ec-bfca-b1a31eab030a','0.418208163621098','2021-10-12 16:18:31',14);
INSERT INTO `tokens` VALUES (15,'i43ed0ta8cspyxp6mcggxs75vrf9h4m3fcam','a0c9f4ee-2b7a-11ec-bfca-b1a31eab030a','0.6698005894849083','2021-10-12 16:37:02',15);
INSERT INTO `tokens` VALUES (16,'5onra7wno5h8mwqv76l-bxw4k58nulnznpw0','acbbee1a-2b7a-11ec-bfca-b1a31eab030a','0.08598555911889817','2021-10-12 16:37:22',16);
INSERT INTO `tokens` VALUES (17,'088bxazsdy1yu3y6ysug9i5luqtpx-r67mdw','cf380348-2b7a-11ec-bfca-b1a31eab030a','0.8887620008445922','2021-10-12 16:38:20',17);
INSERT INTO `tokens` VALUES (18,'o-0ym2u37-mf6-bnw4saxrxi9mbteq1z5-f5','62680e9c-2b7b-11ec-bfca-b1a31eab030a','0.11263164981513438','2021-10-12 16:42:27',18);
INSERT INTO `tokens` VALUES (19,'ood0h8gbt6xruz5odp868pyudu2qkbnyty5z','8264fb42-2b7b-11ec-bfca-b1a31eab030a','0.3280865366832228','2021-10-12 16:43:21',19);
INSERT INTO `tokens` VALUES (20,'c581afsuh2sy2z3b6p-dcllwqsk9typzw-bu','ae2dd5e6-2b7b-11ec-bfca-b1a31eab030a','0.5498040072152428','2021-10-12 16:44:34',20);
INSERT INTO `tokens` VALUES (21,'g-crbsa6suwn4yn2t6od30fkczaxv8lq7b8p','7243ed02-2b7d-11ec-bfca-b1a31eab030a','0.5880635823943313','2021-10-12 16:57:12',21);
INSERT INTO `tokens` VALUES (22,'m91mplnwp07m-fhd9p1qd-rtmg5dccbi2dxz','249071d2-2b84-11ec-bfca-b1a31eab030a','0.7027174920800305','2021-10-12 17:45:09',22);
INSERT INTO `tokens` VALUES (23,'a1hnt9ia651buutbh2xu7fphlor1xnd-scsn','94445864-2b8d-11ec-bfca-b1a31eab030a','0.8048537707001472','2021-10-12 18:52:41',23);
INSERT INTO `tokens` VALUES (24,'thhdy9xz6w7f-i6mwg1d4z1bkv5pspnzxk1u','94e3d66e-2b8d-11ec-bfca-b1a31eab030a','0.2748472199541025','2021-10-12 18:52:42',24);
INSERT INTO `tokens` VALUES (25,'r32eo0e9elvhc-u6uagwy6ey1dxenit9hxir','b23c7626-2b8d-11ec-bfca-b1a31eab030a','0.20195412747743924','2021-10-12 18:53:32',25);
INSERT INTO `tokens` VALUES (26,'kqpt901gmqr1zh7u9hcha9fsom8qw4t-otzx','c7569662-2b8e-11ec-bfca-b1a31eab030a','0.32703446906715117','2021-10-12 19:01:17',26);
INSERT INTO `tokens` VALUES (27,'n2ctih9eolg32ffvlzdn6d0tzzl8pvh1kimw','c7e38b8a-2b8e-11ec-bfca-b1a31eab030a','0.9298567780571587','2021-10-12 19:01:18',27);
INSERT INTO `tokens` VALUES (28,'crydq71b5n4wwrl23s5bfw7csy73461ylayf','97e5106e-2b90-11ec-bfca-b1a31eab030a','0.10121173234769304','2021-10-12 19:14:16',28);
INSERT INTO `tokens` VALUES (29,'pmevuldv9tqwvgp71h0a2-5r41ey2nv9arg7','987399e2-2b90-11ec-bfca-b1a31eab030a','0.5807238803996927','2021-10-12 19:14:17',29);
INSERT INTO `tokens` VALUES (30,'-zqf-vd9728fu7c02dkr6vq-m5c0h-77bki9','11c638f4-2b91-11ec-bfca-b1a31eab030a','0.504618617244641','2021-10-12 19:17:41',30);
INSERT INTO `tokens` VALUES (31,'yu0to-gc8m89cuhvvzefsbf2tb397hwz-6u-','a7db53e0-2b93-11ec-bfca-b1a31eab030a','0.04510711789606802','2021-10-12 19:36:11',31);
INSERT INTO `tokens` VALUES (32,'b2qs290kfpx8v6c9yaeokwzo1adyakxkb-6y','5c59f840-2b9d-11ec-bfca-b1a31eab030a','0.7715303774657942','2021-10-12 20:45:40',32);
INSERT INTO `tokens` VALUES (33,'oaop6iwd6c20zv914afifaelw6z-slmbtolx','fb73f130-2bbe-11ec-bfca-b1a31eab030a','0.7383023088223323','2021-10-13 00:46:20',33);
INSERT INTO `tokens` VALUES (34,'ooo1glz042o9hnn32yt2ui1m32z8zbbd4p6-','84d23a24-2bf9-11ec-bfca-b1a31eab030a','0.1662910433172165','2021-10-13 07:45:21',34);
INSERT INTO `tokens` VALUES (35,'y5mhq6t2eko7d75wlrbtlslkqvqxpex4zg4z','f861abe2-2c07-11ec-bfca-b1a31eab030a','0.25877552224209116','2021-10-13 09:28:48',35);
INSERT INTO `tokens` VALUES (36,'05015060511515148081237532','1eee3e94-2f35-11ec-bfca-b1a31eab030a','0.8322698388549218','2021-10-17 10:29:34',36);
INSERT INTO `tokens` VALUES (37,'12345678','b6f9125a-3272-11ec-969d-b5090c259373','0.9327848022177674','2021-10-21 13:28:01',37);
INSERT INTO `tokens` VALUES (38,'25010157537369604664110537365900144024','57b724dc-64b1-11ec-8542-fd9d1db7411f','0.5673642638766805','2021-12-24 12:02:18',38);
INSERT INTO `tokens` VALUES (39,'05015260511515148081237532','60a751e6-6b1a-11ed-a257-b44d630800e8','0.3732454184193587','2022-11-23 10:34:15',39);
INSERT INTO `tokens` VALUES (40,'2501015753736105000537365900144024','66077ca0-398e-11ed-8ad7-c2ee61195b7f','0.3049466659361','2022-09-21 09:18:47',40);
INSERT INTO `tokens` VALUES (41,'F5758198-49E6-4FE9-99E8-F43B14D56058','01cdfdf8-6e87-11ed-a257-b44d630800e8','0.7648165326237832','2022-11-27 19:09:24',41);
INSERT INTO `tokens` VALUES (42,'250101576051151616051151982151224','a7f48afc-79eb-11ed-b232-9d80a8cafe97','0.14253093874317682','2022-12-12 07:07:36',42);
INSERT INTO `tokens` VALUES (43,'E194BD96-7F89-4992-B0A6-C461E7284007','f5c5a58e-7ad8-11ed-b232-9d80a8cafe97','0.8011343458677962','2022-12-13 09:58:32',43);
INSERT INTO `tokens` VALUES (44,'05016160511515148081237532','43e21368-7adb-11ed-b232-9d80a8cafe97','0.41403447037007146','2022-12-13 11:42:47',44);
INSERT INTO `tokens` VALUES (45,'2501015753736147000537365982151230','2883a961-40dd-11f1-a49a-9abc55cdc2c6','0.4154644491294999','2026-04-25 19:30:03',45);
INSERT INTO `tokens` VALUES (46,'2A05E83A-4814-4A17-8462-CA744F65E0D2','5dd0bf8a-4a35-11f1-982e-f20929f9b9de','0.4281355798506509','2026-05-07 16:54:09',46);
INSERT INTO `tokens` VALUES (47,'A7D0CBEA-B9CB-4108-8BE5-5202D380ACD8','ab5efdaf-4b15-11f1-bab5-3a43e440fbcd','0.01986075473936345','2026-05-08 19:39:46',47);
INSERT INTO `tokens` VALUES (48,'5D867154-A9C2-41A0-B3CE-6CC45E7A6A04','797bcfb3-5738-11f1-8aac-060bb1737b2f','0.9716427921984743','2026-05-24 06:19:09',48);
INSERT INTO `tokens` VALUES (49,'2501015753736148000537365982151230','9a26fe78-4bb7-11f1-bab5-3a43e440fbcd','0.4343179468385111','2026-05-09 14:58:56',49);
INSERT INTO `tokens` VALUES (50,'25018760511515148587440224','9cddbf73-4b70-11f1-bab5-3a43e440fbcd','0.012878654536678134','2026-05-09 06:30:46',50);
INSERT INTO `tokens` VALUES (51,'25010157537361550005373651080192024','b768327c-c433-11f1-bf41-b10811400c7d','0.07431752148486442','2026-10-09 22:49:42',51);
INSERT INTO `tokens` VALUES (52,'BDF498BB-C11C-4F8B-A26D-02654286F206','da28b902-d091-11f1-9b0a-487b926c64b1','0.9323073541115107','2026-10-25 16:33:47',52);
INSERT INTO `tokens` VALUES (53,'3AFCCAA5-209C-4CDF-A1AE-BAB984EF7D8A','13753164-d0af-11f1-9b0a-487b926c64b1','0.9723993148397648','2026-10-25 20:02:58',53);
INSERT INTO `tokens` VALUES (54,'6AABC07F-813F-47D9-969C-21216214CB4A','d313aba8-f61c-11f1-b792-ea23f0499b2d','0.44678383827841267','2026-12-12 11:11:48',54);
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
INSERT INTO `voucher_states` VALUES (8,'registered','12345',NULL,0,1,'2020-06-07 14:31:52','0.5890404531630132');
INSERT INTO `voucher_states` VALUES (9,'registered','12346',NULL,0,1,'2019-10-13 08:08:08','0.21622941476873067');
INSERT INTO `voucher_states` VALUES (10,'free','12347',NULL,0,0,'2026-04-25 15:31:05','');
INSERT INTO `voucher_states` VALUES (11,'registered','12348',NULL,0,1,'2019-12-14 17:34:51','0.1513986430609586');
INSERT INTO `voucher_states` VALUES (12,'registered','12349',NULL,0,1,'2026-04-25 15:22:23',NULL);
INSERT INTO `voucher_states` VALUES (13,'free','12350',NULL,0,0,'2026-04-25 15:31:05',NULL);
INSERT INTO `voucher_states` VALUES (14,'free','12351',NULL,0,0,'2026-04-25 15:31:05',NULL);
INSERT INTO `voucher_states` VALUES (15,'registered','12352',NULL,1,0,'2019-11-26 17:27:05','0.3084171948101532');
INSERT INTO `voucher_states` VALUES (16,'registered','12353',NULL,0,1,'2020-12-18 12:10:02','0.955926410812816');
INSERT INTO `voucher_states` VALUES (17,'registered','12354',NULL,1,0,'2026-04-25 18:58:43','0.8110498095034154');
INSERT INTO `voucher_states` VALUES (18,'free','12355',NULL,1,0,'2019-03-05 00:04:28','');
INSERT INTO `voucher_states` VALUES (19,'free','12356',NULL,1,0,'2019-03-05 00:04:28','');
INSERT INTO `voucher_states` VALUES (20,'free','12357',NULL,0,0,'2026-04-25 15:31:05',NULL);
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
INSERT INTO `vouchers` VALUES (9,'97c76dc4-ed90-11e9-871a-874ce8a992e2','12346','97c6fd76-ed90-11e9-871a-874ce8a992e2','2019-10-13 08:08:08');
INSERT INTO `vouchers` VALUES (12,'f73b7e0e-1071-11ea-9359-551258859352','12352','f73b72c4-1071-11ea-9359-551258859352','2019-11-26 17:27:05');
INSERT INTO `vouchers` VALUES (14,'65f63602-6ddf-11e5-8441-71caa0c5f788','12349','65f63602-6ddf-11e5-8441-71caa0c5f788','2020-05-08 09:45:54');
INSERT INTO `vouchers` VALUES (15,'a16aa5a2-a8cb-11ea-8911-07c8d9e7f826','12345','a169e3e2-a8cb-11ea-8911-07c8d9e7f826','2020-06-07 14:31:52');
INSERT INTO `vouchers` VALUES (16,'d687839c-fe73-11ea-9233-14886e8c76ac','12353','d686f5da-fe73-11ea-9233-14886e8c76ac','2020-09-24 14:40:06');
INSERT INTO `vouchers` VALUES (19,'c81e53f9-40d8-11f1-a49a-9abc55cdc2c6','12354','c81e3d44-40d8-11f1-a49a-9abc55cdc2c6','2026-04-25 18:58:43');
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
  SELECT login_.Tokens.token2 INTO token2_
    FROM login_.devices
    JOIN login_.vouchers ON login_.devices.uuid = login_.vouchers.uuid
    JOIN login_.Tokens ON login_.Tokens.deviceId = login_.devices.deviceId
    JOIN login_.voucher_states ON login_.voucher_states.voucher_ = vouchers.voucher_
    WHERE login_.vouchers.voucher_ = voucher_
    ORDER BY login_.Tokens.TIME_ DESC LIMIT 1;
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
  SELECT forgotRequestToken, forgotRequestTime FROM login_.forgotPsw
    WHERE login_.forgotPsw.forgotUserEmail = email_
      AND login_.forgotPsw.isValid = 1;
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
  SELECT id, forgotRequestToken INTO id_, forgotRequestToken_ FROM forgotPsw WHERE forgotUserEmail = email;
  IF forgotRequestToken_ IS NULL THEN
    INSERT INTO forgotPsw (forgotUserEmail, forgotRequestTime) VALUES (email, time);
  ELSE
    UPDATE forgotPsw
    SET forgotPsw.forgotUserEmail = email, forgotPsw.forgotRequestTime = time, forgotPsw.isValid = 1
    WHERE id = id_;
  END IF;
  SELECT forgotRequestToken FROM forgotPsw WHERE forgotUserEmail = email;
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
  SELECT token1 FROM Tokens WHERE deviceId = deviceId_ ORDER BY TIME_ DESC LIMIT 1;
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
  SELECT Tokens.token2, Last_seen.Session_ FROM Tokens
  JOIN Last_seen ON Tokens.deviceId = Last_seen.deviceId
  WHERE Tokens.deviceId = deviceId_ ORDER BY Tokens.TIME_ DESC LIMIT 1;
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
  SELECT id, deviceId INTO id_, devices_ FROM Last_seen WHERE deviceId = deviceId_;
  SELECT id INTO idS_ FROM device_states WHERE deviceId = deviceId_ ORDER BY TIME_ DESC LIMIT 1;
  IF deviceId_ != devices_ OR devices_ IS NULL THEN
    INSERT INTO Last_seen (deviceId, Session_, devices_id) VALUES (deviceId_, sessionCreated_, idS_);
    UPDATE device_states SET SessionID = sessionID_ WHERE device_states.deviceId = deviceId_ AND device_states.id = idS_;
  ELSE
    UPDATE Last_seen
    SET Last_seen.Session_ = sessionCreated_
    WHERE Last_seen.deviceId = deviceId_ AND Last_seen.id = id_;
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
  UPDATE Tokens
  SET Tokens.token1 = 0 AND Tokens.token2 = 0
  WHERE Tokens.deviceId = deviceId_;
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
  UPDATE login_.forgotPsw SET login_.forgotPsw.isValid = 0 WHERE login_.forgotPsw.forgotUserEmail = email_;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `book`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `book` /*!40100 DEFAULT CHARACTER SET utf8mb3 COLLATE utf8mb3_hungarian_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `book`;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `idcategories` int(11) unsigned zerofill NOT NULL AUTO_INCREMENT,
  `categories` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`idcategories`),
  UNIQUE KEY `idcategories_UNIQUE` (`idcategories`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (00000000001,'Troll');
INSERT INTO `categories` VALUES (00000000002,'Drama');
INSERT INTO `categories` VALUES (00000000003,'Romance');
INSERT INTO `categories` VALUES (00000000004,'Action');
INSERT INTO `categories` VALUES (00000000005,'Crime');
INSERT INTO `categories` VALUES (00000000006,'Adventure');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Fetches`
--

DROP TABLE IF EXISTS `Fetches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Fetches` (
  `fetchesId` int NOT NULL AUTO_INCREMENT,
  `urlToFetch` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_hungarian_ci DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_hungarian_ci DEFAULT NULL COMMENT 'To be filled by an hourly job on da server',
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_hungarian_ci DEFAULT NULL COMMENT 'To be filled by an hourly job on da server',
  `topic` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_hungarian_ci DEFAULT NULL,
  `isSubscrible` tinyint(1) DEFAULT NULL,
  `TIME_` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Use it wisely',
  PRIMARY KEY (`fetchesId`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_hungarian_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Fetches`
--

LOCK TABLES `Fetches` WRITE;
/*!40000 ALTER TABLE `Fetches` DISABLE KEYS */;
INSERT INTO `Fetches` VALUES (1,'https://editorial.rottentomatoes.com/article/rank-goldie-hawns-10-best-movies/','Rank Goldie Hawn\'s 10 Best Movies','When Goldie Hawn returns to theaters in this weekend’s Snatched alongside Amy Schumer, it’ll mark her first film release in 15 years — an unaccountably lengthy layoff, and one we’re happy to see come to an end. To demonstrate our affection for the ...','acting',0,'2017-05-16 15:54:28');
INSERT INTO `Fetches` VALUES (2,'https://editorial.rottentomatoes.com/article/rank-kurt-russells-10-best-movies/','Rank Kurt Russell\'s 10 Best Movies','When he strolls on the screen this weekend as Ego the Living Planet in Guardians of the Galaxy Vol. 2, Kurt Russell will be bringing one of Marvel’s wackiest characters to life in the MCU — and adding another big hit to a filmography that already ...','acting',1,'2017-05-16 15:54:28');
/*!40000 ALTER TABLE `Fetches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `location`
--

DROP TABLE IF EXISTS `location`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `location` (
  `locationId` int NOT NULL AUTO_INCREMENT,
  `formatted_address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_hungarian_ci DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_hungarian_ci DEFAULT NULL,
  `latitude` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_hungarian_ci DEFAULT NULL,
  `longitude` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_hungarian_ci DEFAULT NULL,
  `time` timestamp NULL DEFAULT NULL,
  `thumbnail` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_hungarian_ci DEFAULT NULL,
  PRIMARY KEY (`locationId`),
  UNIQUE KEY `locationId_UNIQUE` (`locationId`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_hungarian_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `location`
--

LOCK TABLES `location` WRITE;
/*!40000 ALTER TABLE `location` DISABLE KEYS */;
INSERT INTO `location` VALUES (1,'Budapest, Alkotás u. 53, Magyarország','Cinema City Mom Park','47.4909131','19.0241229','2016-07-03 23:03:28','/images/venues/MOM-mozi.jpg');
INSERT INTO `location` VALUES (2,'Budapest, Rákóczi út 21, 1088 Magyarország','Uránia Filmszínház','47.4953832','19.0651162','2016-07-03 23:03:28','/images/venues/urania_mozi.jpg');
INSERT INTO `location` VALUES (3,'Budapest, Corvin köz 1, 1082 Magyarország','Corvin Mozi','47.4861873','19.0713004','2016-07-03 23:03:28','/images/venues/corvin2_med.jpg');
INSERT INTO `location` VALUES (4,'Budapest, Balassi Bálint u. 15-17, 1055 Magyarország','Cirko-Gejzír Filmszínház','47.51110320000001','19.0473337','2016-07-03 23:03:28','');
INSERT INTO `location` VALUES (5,'Budapest, Kossuth Lajos u. 18, 1053 Magyarország','Puskin Mozi','47.49404209999999','19.0583964','2016-07-03 23:03:28','/images/venues/puskin_mozi.jpg');
INSERT INTO `location` VALUES (6,'Budapest, Teréz krt. 30, 1066 Magyarország','Művész Mozi','47.5065963','19.0611456','2016-07-03 23:03:28','/images/venues/muvesz_mozi.jpg');
INSERT INTO `location` VALUES (7,'Budapest, Nagytétényi út 37-43, 1225 Magyarország','Cinema City Campona','47.4075062','19.0183425','2016-07-03 23:03:28','/images/venues/campona-mozi.jpg');
INSERT INTO `location` VALUES (8,'Budapest, Váci út 22-24, 1132 Magyarország','I.T. Magyar Cinema Kft.','47.51413579999999','19.05828959999999','2016-07-03 23:03:28',NULL);
INSERT INTO `location` VALUES (9,'Budapest, Lövőház u. 2-6, 1024 Magyarország','Palace Mammut','47.50859999999999','19.0258','2016-07-03 23:03:28','/images/venues/mammut-mozi.jpg');
INSERT INTO `location` VALUES (10,'Budapest, Allee bevásárlóközpont, Október huszonharmadika u. 8-10, 1117 Magyarország','Cinema City Allee','47.4754174','19.0488664','2016-07-03 23:03:28','/images/venues/cinemacity03.jpg');
INSERT INTO `location` VALUES (11,'Budapest, Kazinczy u. 14, 1075 Magyarország','Szimpla Kertmozi','47.496889','19.0632701','2016-07-03 23:03:28','/images/venues/szimpla_mozi.jpg');
INSERT INTO `location` VALUES (12,'Budapest, Erzsébet krt. 39, 1074 Magyarország','Örökmozgó Filmmúzeum','47.5018675','19.0675644','2016-07-03 23:03:28','');
INSERT INTO `location` VALUES (13,'Budapest, Hollán Ernő u. 7., 1136 Magyarország','Odeon Lloyd Mozi','47.5137753','19.0498709','2016-07-03 23:03:28',NULL);
/*!40000 ALTER TABLE `location` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Movie`
--

DROP TABLE IF EXISTS `Movie`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Movie` (
  `movieId` int NOT NULL AUTO_INCREMENT,
  `detail` mediumtext CHARACTER SET utf8mb3 COLLATE utf8mb3_hungarian_ci,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_hungarian_ci DEFAULT NULL,
  `thumbnail_picture` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_hungarian_ci DEFAULT NULL,
  `large_picture` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_hungarian_ci DEFAULT NULL,
  `iMDB_url` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `category` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_hungarian_ci DEFAULT NULL,
  PRIMARY KEY (`movieId`),
  UNIQUE KEY `movieId_UNIQUE` (`movieId`)
) ENGINE=InnoDB AUTO_INCREMENT=1108 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_hungarian_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Movie`
--

LOCK TABLES `Movie` WRITE;
/*!40000 ALTER TABLE `Movie` DISABLE KEYS */;
INSERT INTO `Movie` VALUES (1002,'A fisherman, a smuggler, and a syndicate of businessmen match wits over the possession of a priceless diamond.','Blood Diamond','/images/movies/blood-diamond.jpg','/images/movies/blood-diamond.jpg','http://www.imdb.com/title/tt0450259','Drama');
INSERT INTO `Movie` VALUES (1003,'A private detective hired to expose an adulterer finds himself caught up in a web of deceit, corruption and murder.','Chinatown',NULL,'/images/movies/chinatown.jpg','http://www.imdb.com/title/tt0071315','Crime');
INSERT INTO `Movie` VALUES (1006,'Two boys growing up in a violent neighborhood of Rio de Janeiro take different paths: one becomes a photographer, the other a drug dealer.','City of God','NULL','/images/movies/city-of-god.jpg','http://www.imdb.com/title/tt0317248','none');
INSERT INTO `Movie` VALUES (1007,'A silent movie star meets a young dancer, but the arrival of talking pictures sends their careers in opposite directions.','The Artist','NULL','/images/movies/TheArtistMovie.jpg','http://www.imdb.com/title/tt1655442','none');
INSERT INTO `Movie` VALUES (1008,'Set in Depression-era Franklin County, Virginia, a trio of bootlegging brothers are threatened by a new special deputy and other authorities angling for a cut of their profits.','Lawless','NULL','/images/movies/thelawless.jpg','http://www.imdb.com/title/tt1212450','none');
INSERT INTO `Movie` VALUES (1009,'With the help of a German bounty hunter, a freed slave sets out to rescue his wife from a brutal Mississippi plantation owner.','Django Unchained','NULL','/images/movies/django.jpg','http://www.imdb.com/title/tt1853728','none');
INSERT INTO `Movie` VALUES (1010,'Bond\'s loyalty to M is tested when her past comes back to haunt her. Whilst MI6 comes under attack, 007 must track down and destroy the threat, no matter how personal the cost.','Skyfall','NULL','/images/movies/skyfall.jpg','http://www.imdb.com/title/tt1074638','Action');
INSERT INTO `Movie` VALUES (1012,'A criminal pleads insanity after getting into trouble again and once in the mental institution rebels against the oppressive nurse and rallies up the scared patients.','One Flew Over the Cuckoo\'s Nest','NULL','/images/movies/one-flew-over-the-cuckoos-nest.jpg','http://www.imdb.com/title/tt0073486','none');
INSERT INTO `Movie` VALUES (1013,'An insane general triggers a path to nuclear holocaust that a war room full of politicians and generals frantically try to stop.','Dr. Strangelove or: How I Learned to Stop Worrying and Love the Bomb','NULL','/images/movies/dr-strangelove.jpg','http://www.imdb.com/title/tt0057012','Drama');
INSERT INTO `Movie` VALUES (1014,'A retired legal counselor writes a novel hoping to find closure for one of his past unresolved homicide cases and for his unreciprocated love with his superior - both of which still haunt him decades later.','The Secret in Their Eyes','NULL','/images/movies/el_secreto.jpg','http://www.imdb.com/title/tt1305806','none');
INSERT INTO `Movie` VALUES (1015,'The boss of a major crime syndicate orders his lieutenant to bring a rogue gang of drug traffickers in line, a job that gets passed on to his long-suffering subordinate.','Emésztő harag','NULL','/images/movies/Outrage-Beyond.jpg','http://www.imdb.com/title/tt1462667','none');
INSERT INTO `Movie` VALUES (1016,'After being kidnapped and imprisoned for 15 years, Oh Dae-Su is released, only to find that he must find his captor in 5 days.','Oldboy','NULL','/images/movies/oldboy.jpg','http://www.imdb.com/title/tt0364569','none');
INSERT INTO `Movie` VALUES (1017,'A U.S Marshal investigates the disappearance of a murderess who escaped from a hospital for the criminally insane.','Shutter Island','NULL','/images/movies/shutter-island.jpg','http://www.imdb.com/title/tt1130884','none');
INSERT INTO `Movie` VALUES (1018,'An exceptionally adept Florida lawyer is offered a job to work in New York City for a high-end law firm with a high-end boss - the biggest opportunity of his career to date.','The Devil\'s Advocate','NULL','/images/movies/the-devils-advocate.jpg','http://www.imdb.com/title/tt0118971','Drama');
INSERT INTO `Movie` VALUES (1019,'A ghostwriter hired to complete the memoirs of a former British prime minister uncovers secrets that put his own life in jeopardy.','The Ghost Writer','NULL','/images/movies/Ghostwriter.jpg','http://www.imdb.com/title/tt1139328','Drama');
INSERT INTO `Movie` VALUES (1020,'A look at four seasons in the lives of a happily married couple and their relationships with their family and friends.','Another Year','NULL','/images/movies/another_year.jpg','http://www.imdb.com/title/tt1431181','none');
INSERT INTO `Movie` VALUES (1021,'A Phoenix secretary steals $40,000 from her employer\'s client, goes on the run and checks into a remote motel run by a young man under the domination of his mother.','Psycho','NULL','/images/movies/psycho.jpg','http://www.imdb.com/title/tt0054215','none');
INSERT INTO `Movie` VALUES (1022,'Following the death of a publishing tycoon, news reporters scramble to discover the meaning of his final utterance.','Citizen Kane','NULL','/images/movies/Citizen-Kane.jpg','http://www.imdb.com/title/tt0033467','none');
INSERT INTO `Movie` VALUES (1023,'French filmmaker Rene Clement presents Alan Delon as a petty criminal on the run from the underground. On the Rivera, he seeks refuge in a flophouse whose soup line is served by Jane Fonda ... See full summary »','Joy House','NULL','/images/movies/joy-house.jpg','http://www.imdb.com/title/tt0058123','none');
INSERT INTO `Movie` VALUES (1024,'Inspired by the modern classic, Wings of Desire, City involves an angel (Cage) who is spotted by a doctor in an operating room. Franz plays Cage\'s buddy who somehow knows a lot about angels.','Angyalok városa','NULL','/images/movies/city_of_angels.jpg','http://www.imdb.com/title/tt0120632','none');
INSERT INTO `Movie` VALUES (1025,'A spoiled heiress, running away from her family, is helped by a man who is actually a reporter in need of a story.','It Happened One Night','NULL','/images/movies/It-Happened-One-Night.jpg','http://www.imdb.com/title/tt0025316','Romance');
INSERT INTO `Movie` VALUES (1026,'Angie Rossini is an innocent (Italian Catholic) Macy\'s salesgirl, who discovers she\'s pregnant from a fling with Rocky, a musician. Angie finds Rocky (who doesn\'t remember her at first) to ... See full summary »','Love with the Proper Stranger','NULL','/images/movies/love-with-the-proper-stranger.jpg','http://www.imdb.com/title/tt0057263','Romance');
INSERT INTO `Movie` VALUES (1027,'After a stint in a mental institution, former teacher Pat Solitano moves back in with his parents and tries to reconcile with his ex-wife. Things get more challenging when Pat meets Tiffany, a mysterious girl with problems of her own.','Silver Linings Playbook','NULL','/images/movies/silver-linings-playbook.jpg','http://www.imdb.com/title/tt1045658','Romance');
INSERT INTO `Movie` VALUES (1028,'After he becomes a quadriplegic from a paragliding accident, an aristocrat hires a young man from the projects to be his caregiver.','The Intouchables','NULL','/images/movies/intouchables.jpg','http://www.imdb.com/title/tt1675434','none');
INSERT INTO `Movie` VALUES (1029,'After India\'s father dies, her Uncle Charlie, who she never knew existed, comes to live with her and her unstable mother. She comes to suspect this mysterious, charming man has ulterior motives and becomes increasingly infatuated with him.','Stoker','NULL','/images/movies/stoker.jpg','http://www.imdb.com/title/tt1682180','none');
INSERT INTO `Movie` VALUES (1030,'In Hamburg, German-Greek chef Zinos unknowingly disturbs the peace in his locals-only restaurant by hiring a more talented chef.','Soul Kitchen','NULL','/images/movies/Soul-Kitchen.jpg','http://www.imdb.com/title/tt1244668','none');
INSERT INTO `Movie` VALUES (1031,'24 hours in the lives of three young men in the French suburbs the day after a violent riot.','La Haine','NULL','/images/movies/le-haine.jpg','http://www.imdb.com/title/tt0113247','Drama');
INSERT INTO `Movie` VALUES (1032,'Renton, deeply immersed in the Edinburgh drug scene, tries to clean up and get out, despite the allure of the drugs and influence of friends.','Trainspotting','NULL','/images/movies/trainspotting.jpg','http://www.imdb.com/title/tt0117951','none');
INSERT INTO `Movie` VALUES (1033,'In 1970s America, a detective works to bring down the drug empire of Frank Lucas, a heroin kingpin from Manhattan, who is smuggling the drug into the country from the Far East.','American Gangster','NULL','/images/movies/American_Gangster.jpg','http://www.imdb.com/title/tt0765429','Troll');
INSERT INTO `Movie` VALUES (1034,'An industrial worker who hasn\'t slept in a year begins to doubt his own sanity.','The Machinist','NULL','/images/movies/the-machinist.jpg','http://www.imdb.com/title/tt0361862','none');
INSERT INTO `Movie` VALUES (1035,'Tragedy strikes a married couple on vacation in the Moroccan desert, touching off an interlocking story involving four different families.','Bábel','NULL','/images/movies/babel.jpg','http://www.imdb.com/title/tt0449467','none');
INSERT INTO `Movie` VALUES (1036,'An east European girl goes to America with her young son, expecting it to be like a Hollywood film.','Táncos a sötétben','NULL','/images/movies/dancer-in-the-dark.jpg','http://www.imdb.com/title/tt0168629','none');
INSERT INTO `Movie` VALUES (1037,'Based on the true story of Jordan Belfort, from his rise to a wealthy stock-broker living the high life to his fall involving crime, corruption and the federal government.','The Wolf of Wall Street','NULL','/images/movies/the-wolf-of-wall-street.jpg','http://www.imdb.com/title/tt0993846','none');
INSERT INTO `Movie` VALUES (1038,'In the antebellum United States, Solomon Northup, a free black man from upstate New York, is abducted and sold into slavery.','12 Years a Slave','NULL','/images/movies/12years.jpg','http://www.imdb.com/title/tt2024544','Crime');
INSERT INTO `Movie` VALUES (1039,'A con man, Irving Rosenfeld, along with his seductive partner Sydney Prosser, is forced to work for a wild FBI agent, Richie DiMaso, who pushes them into a world of Jersey powerbrokers and mafia.','American Hustle','NULL','/images/movies/american-hustle.jpg','http://www.imdb.com/title/tt1800241','Crime');
INSERT INTO `Movie` VALUES (1040,'A lonely writer develops an unlikely relationship with his newly purchased operating system that\'s designed to meet his every need.','Her','NULL','/images/movies/her.jpg','http://www.imdb.com/title/tt1798709','none');
INSERT INTO `Movie` VALUES (1041,'A Russian teenager living in London who dies during childbirth leaves clues to a midwife in her journal that could tie her child to a rape involving a violent Russian mob family.','Eastern Promises','NULL','/images/movies/eastern-promises.png','http://www.imdb.com/title/tt0765443','none');
INSERT INTO `Movie` VALUES (1042,'A jury holdout attempts to prevent a miscarriage of justice by forcing his colleagues to reconsider the evidence.','12 Angry Men','NULL','/images/movies/12-angry-men.jpg','http://www.imdb.com/title/tt0050083','Drama');
INSERT INTO `Movie` VALUES (1043,'A Mumbai teen reflects on his upbringing in the slums when he is accused of cheating on the Indian Version of Who Wants to be a Millionaire?\"\"','Slumdog Millionaire','NULL','/images/movies/slumdog-millionaire.jpg','http://www.imdb.com/title/tt1010048','none');
INSERT INTO `Movie` VALUES (1044,'An undercover cop and a mole in the police attempt to identify each other while infiltrating an Irish gang in South Boston.','The Departed','NULL','/images/movies/the-departed.jpg','http://www.imdb.com/title/tt0407887','none');
INSERT INTO `Movie` VALUES (1045,'Los Angeles citizens with vastly separate lives collide in interweaving stories of race, loss and redemption.','Ütközések','NULL','/images/movies/Crash.jpg','http://www.imdb.com/title/tt0375679','none');
INSERT INTO `Movie` VALUES (1046,'After John Nash, a brilliant but asocial mathematician, accepts secret work in cryptography, his life takes a turn for the nightmarish.','A Beautiful Mind','NULL','/images/movies/a-beautiful-mind.jpg','http://www.imdb.com/title/tt0268978','Drama');
INSERT INTO `Movie` VALUES (1047,'A determined woman works with a hardened boxing trainer to become a professional.','Million Dollar Baby','NULL','/images/movies/million-dollar-baby.jpg','http://www.imdb.com/title/tt0405159','none');
INSERT INTO `Movie` VALUES (1048,'A sexually frustrated suburban father has a mid-life crisis after becoming infatuated with his daughter\'s best friend.','American Beauty','NULL','/images/movies/american-beauty.jpg','http://www.imdb.com/title/tt0169547','none');
INSERT INTO `Movie` VALUES (1049,'When a Roman general is betrayed and his family murdered by an emperor\'s corrupt son, he comes to Rome as a gladiator to seek revenge.','Gladiator','NULL','/images/movies/gladiator.jpg','http://www.imdb.com/title/tt0172495','none');
INSERT INTO `Movie` VALUES (1050,'In Poland during World War II, Oskar Schindler gradually becomes concerned for his Jewish workforce after witnessing their persecution by the Nazis.','Schindler\'s List','NULL','/images/movies/schindlers_list.jpg','http://www.imdb.com/title/tt0108052','none');
INSERT INTO `Movie` VALUES (1051,'Forrest Gump, while not intelligent, has accidentally been present at many historic moments, but his true love, Jenny Curran, eludes him.','Forrest Gump','NULL','/images/movies/forrest-gump.jpg','http://www.imdb.com/title/tt0109830','none');
INSERT INTO `Movie` VALUES (1052,'When his secret bride is executed for assaulting an English soldier who tried to rape her, William Wallace begins a revolt against King Edward I of England.','Braveheart','NULL','/images/movies/braveheart.jpg','http://www.imdb.com/title/tt0112573','none');
INSERT INTO `Movie` VALUES (1053,'At the close of WWII, a young nurse tends to a badly-burned plane crash victim. His past is shown in flashbacks, revealing an involvement in a fateful love affair.','The English Patient','NULL','/images/movies/english-patient.jpg','http://www.imdb.com/title/tt0116209','none');
INSERT INTO `Movie` VALUES (1054,'A young F.B.I. cadet must confide in an incarcerated and manipulative killer to receive his help on catching another serial killer who skins his victims.','The Silence of the Lambs','NULL','/images/movies/silence-of-the-lambs.jpg','http://www.imdb.com/title/tt0102926','none');
INSERT INTO `Movie` VALUES (1055,'An old Jewish woman and her African-American chauffeur in the American South have a relationship that grows and improves over the years.','Driving Miss Daisy','NULL','/images/movies/driving-miss-daisy.jpg','http://www.imdb.com/title/tt0097239','none');
INSERT INTO `Movie` VALUES (1056,'The story of the final Emperor of China.','Az utolsó császár','NULL','/images/movies/The-Last-Emperor.jpg','http://www.imdb.com/title/tt0093389','none');
INSERT INTO `Movie` VALUES (1057,'A pair of NYC cops in the Narcotics Bureau stumble onto a drug smuggling job with a French connection.','The French Connection','NULL','/images/movies/the-french-connection.jpg','http://www.imdb.com/title/tt0067116','Crime');
INSERT INTO `Movie` VALUES (1058,'The aging patriarch of an organized crime dynasty transfers control of his clandestine empire to his reluctant son.','The Godfather','NULL','/images/movies/the-godfather.jpg','http://www.imdb.com/title/tt0068646','Troll');
INSERT INTO `Movie` VALUES (1059,'The story of TE Lawrence, the English officer who successfully united and lead the diverse, often warring, Arab tribes during World War 1 in order to fight the Turks.','Lawrence of Arabia','NULL','/images/movies/Lawrence-of-Arabia.jpg','http://www.imdb.com/title/tt0056172','none');
INSERT INTO `Movie` VALUES (1060,'In Casablanca, Morocco during the early days of World War II, an American expatriate meets a former lover, with unforeseen complications.','Casablanca','NULL','/images/movies/casablanca.jpg','http://www.imdb.com/title/tt0034583','Drama');
INSERT INTO `Movie` VALUES (1061,'A manipulative Southern belle carries on a turbulent affair with a blockade runner during the American Civil War.','Gone with the Wind','NULL','/images/movies/gone-with-the-wind.jpg','http://www.imdb.com/title/tt0031381','none');
INSERT INTO `Movie` VALUES (1062,'A Victorian Englishman bets that with the new steamships and railways he can do what the title says.','Around the World in Eighty Days','NULL','/images/movies/around-the-world-in-80-days.jpg','http://www.imdb.com/title/tt0048960','none');
INSERT INTO `Movie` VALUES (1063,'After settling his differences with a Japanese PoW camp commander, a British colonel co-operates to oversee his men\'s construction of a railway bridge for their captors - while oblivious to a plan by the Allies to destroy it.','The Bridge on the River Kwai','NULL','/images/movies/bridge-over-the-river-kwai.jpg','http://www.imdb.com/title/tt0050212','none');
INSERT INTO `Movie` VALUES (1064,'Two youngsters from rival New York City gangs fall in love, but tensions between their respective friends build toward tragedy.','West Side Story','NULL','/images/movies/West-Side-Story.jpg','http://www.imdb.com/title/tt0055614','none');
INSERT INTO `Movie` VALUES (1065,'A misogynistic and snobbish phonetics professor agrees to a wager that he can take a flower girl and make her presentable in high society.','My Fair Lady','NULL','/images/movies/my_fair_lady.jpg','http://www.imdb.com/title/tt0058385','Romance');
INSERT INTO `Movie` VALUES (1066,'Ted Kramer\'s wife leaves her husband, allowing for a lost bond to be rediscovered between Ted and his son, Billy. But a heated custody battle ensues over the divorced couple\'s son, deepening the wounds left by the separation.','Kramer vs. Kramer','NULL','/images/movies/Kramer-vs-Kramer.jpg','http://www.imdb.com/title/tt0079417','none');
INSERT INTO `Movie` VALUES (1067,'A young recruit in Vietnam faces a moral crisis when confronted with the horrors of war and the duality of man.','Platoon','NULL','/images/movies/platoon.jpg','http://www.imdb.com/title/tt0091763','none');
INSERT INTO `Movie` VALUES (1068,'Lt. John Dunbar, exiled to a remote western Civil War outpost, befriends wolves and Indians, making him an intolerable aberration in the military.','Dances with Wolves','NULL','/images/movies/Dances_with_Wolves.jpg','http://www.imdb.com/title/tt0099348','none');
INSERT INTO `Movie` VALUES (1069,'The early life and career of Vito Corleone in 1920s New York is portrayed while his son, Michael, expands and tightens his grip on his crime syndicate stretching from Lake Tahoe, Nevada to pre-revolution 1958 Cuba.','The Godfather: Part II','NULL','/images/movies/the-godfather-2.jpg','http://www.imdb.com/title/tt0071562','none');
INSERT INTO `Movie` VALUES (1070,'Two counterculture bikers travel from Los Angeles to New Orleans in search of America.','Easy Rider','NULL','/images/movies/easyriders.jpg','http://www.imdb.com/title/tt0064276','Romance');
INSERT INTO `Movie` VALUES (1071,'Two Navy men are ordered to bring a young offender to prison but decide to show him one last good time along the way.','The Last Detail','NULL','/images/movies/last-detail.jpg','http://www.imdb.com/title/tt0070290','Drama');
INSERT INTO `Movie` VALUES (1072,'Emma left Russia to live with her husband in Italy. Now a member of a powerful industrial family, she is the respected mother of three, but feels unfulfilled. One day, Antonio, a talented chef and her son\'s friend, makes her senses kindle.','Szerelmes lettem','NULL','/images/movies/Io-sono-l-amore.jpg','http://www.imdb.com/title/tt1226236','none');
INSERT INTO `Movie` VALUES (1073,'In Nazi-occupied France during World War II, a plan to assassinate Nazi leaders by a group of Jewish U.S. soldiers coincides with a theatre owner\'s vengeful plans for the same.','Inglourious Basterds','NULL','/images/movies/inglourious-basterds.jpg','http://www.imdb.com/title/tt0361748','none');
INSERT INTO `Movie` VALUES (1074,'Unscrupulous boxing promoters, violent bookmakers, a Russian gangster, incompetent amateur robbers, and supposedly Jewish jewelers fight to track down a priceless stolen diamond.','Snatch.','NULL','/images/movies/snatch.jpg','http://www.imdb.com/title/tt0208092','none');
INSERT INTO `Movie` VALUES (1075,'An ingenue insinuates herself in to the company of an established but aging stage actress and her circle of theater friends.','All About Eve','NULL','/images/movies/all-about-eve.jpg','http://www.imdb.com/title/tt0042192','none');
INSERT INTO `Movie` VALUES (1076,'The adventures of Gustave H, a legendary concierge at a famous hotel from the fictional Republic of Zubrowka between the first and second World Wars, and Zero Moustafa, the lobby boy who becomes his most trusted friend.','The Grand Budapest Hotel','NULL','/images/movies/The-Grand-Budapest.png','http://www.imdb.com/title/tt2278388','none');
INSERT INTO `Movie` VALUES (1077,'In a social context deteriorated by a countrywide economic crisis, the life of several people will be turned upside down after they meet Cecile, a character who symbolizes desire.','Q - Érzékek birodalma','NULL','/images/movies/Q.jpg','http://www.imdb.com/title/tt1879030','none');
INSERT INTO `Movie` VALUES (1078,'A neo-nazi sentenced to community service at a church clashes with the blindly devotional priest.','Adam\'s Apples','NULL','/images/movies/adams-apple.jpg','http://www.imdb.com/title/tt0418455','none');
INSERT INTO `Movie` VALUES (1079,'The rich man Domenico and Filumena, a penniless prostitute, share great part of their lives in the immediate post WWII Italy.','Marriage Italian Style','NULL','/images/movies/marriage-italian-style.jpg','http://www.imdb.com/title/tt0058335','none');
INSERT INTO `Movie` VALUES (1080,'An epic portrait of late Sixties America, as seen through the portrayal of two of its children: anthropology student Daria (who\'s helping a property developer build a village in the Los ... See full summary »','Zabriskie Point','NULL','/images/movies/Zabriskie-Point.jpg','http://www.imdb.com/title/tt0066601','Drama');
INSERT INTO `Movie` VALUES (1081,'Comic caper movie about a plan to steal a gold shipment from the streets of Turin by creating a traffic jam.','The Italian Job','NULL','/images/movies/the-italian-job.jpg','http://www.imdb.com/title/tt0064505','none');
INSERT INTO `Movie` VALUES (1082,'A young, ambitious mobster plans an elaborate diamond heist while seducing the daughter of a ruthless mob patriarch as a determined police commissioner closes in on all of them.','The Sicilian Clan','NULL','/images/movies/the-sicilian-clan.jpg','http://www.imdb.com/title/tt0064169','Crime');
INSERT INTO `Movie` VALUES (1083,'Two neighbors, a persecuted journalist and a resigned housewife, meet during Hitler\'s visit in Italy in 1938.','A Special Day','NULL','/images/movies/a-special-day.jpg','http://www.imdb.com/title/tt0076085','none');
INSERT INTO `Movie` VALUES (1084,'An Italian woman conducts a desperate search for her husband, a soldier considered missing in action in Russia - like fifty thousand others during WWII.','Napraforgó','NULL','/images/movies/sunflower.jpg','http://www.imdb.com/title/tt0065782','none');
INSERT INTO `Movie` VALUES (1085,'A disillusioned college graduate finds himself torn between his older lover and her daughter.','The Graduate','NULL','/images/movies/the_graduate.jpg','http://www.imdb.com/title/tt0061722','none');
INSERT INTO `Movie` VALUES (1086,'A mysterious Hollywood stuntman and mechanic moonlights as a getaway driver and finds himself trouble when he helps out his neighbor.','Drive','NULL','/images/movies/drive.jpg','http://www.imdb.com/title/tt0780504','none');
INSERT INTO `Movie` VALUES (1087,'Mick Haller is a defense lawyer who works out of his Lincoln. When a wealthy Realtor is accused of assaulting a prostitute, Haller is asked to defend him. The man claims that the woman is ... See full summary »','The Lincoln Lawyer','NULL','/images/movies/lincoln-lawyer.jpg','http://www.imdb.com/title/tt1189340','none');
INSERT INTO `Movie` VALUES (1088,'As the extremely withdrawn Don Johnston is dumped by his latest woman, he receives an anonymous letter from a former lover informing him that he has a son who may be looking for him. A freelance sleuth neighbor moves Don to embark on a cross-country search for his old flames in search of answers.','Broken Flowers','NULL','/images/movies/broken-flowers.jpg','http://www.imdb.com/title/tt0412019','none');
INSERT INTO `Movie` VALUES (1089,'In 1945, in the World War II in Germany, the tough Sergeant Don \'Wardaddy\' Collier commands a tank and survives to a German attack with his veteran crew composed of Boyd \'Bible\' Swan, Trini... See full summary »','Fury','NULL','/images/movies/fury.jpg','http://www.imdb.com/title/tt2713180','none');
INSERT INTO `Movie` VALUES (1090,'A young woman\'s world unravels when a drug prescribed by her psychiatrist has unexpected side effects.','Side Effects','NULL','/images/movies/side-effects.jpg','http://www.imdb.com/title/tt2053463','none');
INSERT INTO `Movie` VALUES (1091,'A trip to Lisbon helps a nerdy guy who is quickly approaching 30 finally get his mojo back.','VAN valami furcsa és megmagyarázhatatlan','NULL','/images/movies/van-valami.jpg','http://www.imdb.com/title/tt3496334','none');
INSERT INTO `Movie` VALUES (1092,'A team of explorers travel through a wormhole in space in an attempt to ensure humanity\'s survival.','Interstellar','NULL','/images/movies/interstellar.jpg','http://www.imdb.com/title/tt0816692','none');
INSERT INTO `Movie` VALUES (1093,'An American adventurer investigates the past of mysterious tycoon Arkadin...placing himself in grave danger.','Confidential Report','NULL','/images/movies/Confidential-report.jpg','http://www.imdb.com/title/tt0048393','none');
INSERT INTO `Movie` VALUES (1094,'A vengeful fairy is driven to curse an infant princess, only to discover that the child may be the one person who can restore peace to their troubled land.','Maleficent','NULL','/images/movies/maleficent.jpg','http://www.imdb.com/title/tt1587310','none');
INSERT INTO `Movie` VALUES (1095,'Violence and mayhem ensue after a hunter stumbles upon a drug deal gone wrong and more than two million dollars in cash near the Rio Grande.','No Country for Old Men','NULL','/images/movies/no-country-for-old-men.jpg','http://www.imdb.com/title/tt0477348','none');
INSERT INTO `Movie` VALUES (1096,'A shy young heiress marries a charming gentleman, and soon begins to suspect he is planning to murder her.','Suspicion','NULL','/images/movies/suspicion.jpg','http://www.imdb.com/title/tt0034248','none');
INSERT INTO `Movie` VALUES (1097,'Katniss Everdeen is in District 13 after she shatters the games forever. Under the leadership of President Coin and the advice of her trusted friends, Katniss spreads her wings as she fights to save Peeta and a nation moved by her courage.','The Hunger Games: Mockingjay - Part 1','NULL','/images/movies/the-hunger-games-mockingjay-part-1.jpg','http://www.imdb.com/title/tt1951265','none');
INSERT INTO `Movie` VALUES (1098,'A loser of a crook and his wife strike it rich when a botched bank job\'s cover business becomes a spectacular success.','Small Time Crooks','NULL','/images/movies/small-time-crooks.jpg','http://www.imdb.com/title/tt0196216','none');
INSERT INTO `Movie` VALUES (1099,'When a shy groom practices his wedding vows in the inadvertent presence of a deceased young woman, she rises from the grave assuming he has married her.','Corpse Bride','NULL','/images/movies/corpse-bride.jpg','http://www.imdb.com/title/tt0121164','Drama');
INSERT INTO `Movie` VALUES (1100,'A medical engineer and an astronaut work together to survive after an accident leaves them adrift in space.','Gravity','NULL','/images/movies/gravity.jpg','http://www.imdb.com/title/tt1454468','none');
INSERT INTO `Movie` VALUES (1101,'Set in 1930s Paris, an orphan who lives in the walls of a train station is wrapped up in a mystery involving his late father and an automaton.','Hugo','NULL','/images/movies/hugo_clock.jpg','http://www.imdb.com/title/tt0970179','none');
INSERT INTO `Movie` VALUES (1102,'A scheming widow and her manipulative ex-lover make a bet regarding the corruption of a recently married woman.','Dangerous Liaisons','NULL','/images/movies/dangerous-liaisons.jpg','http://www.imdb.com/title/tt0094947','none');
INSERT INTO `Movie` VALUES (1103,'An ex-Marine turned teacher struggles to connect with her students in an inner city school.','Dangerous Minds','NULL','/images/movies/Dangerous_Minds.jpg','http://www.imdb.com/title/tt0112792','Drama');
INSERT INTO `Movie` VALUES (1104,'A mentally handicapped man fights for custody of his 7-year-old daughter, and in the process teaches his cold hearted lawyer the value of love and family.','I Am Sam','NULL','/images/movies/i_am_sam.jpg','http://www.imdb.com/title/tt0277027','none');
INSERT INTO `Movie` VALUES (1105,'A tale of nineteenth-century New York high society in which a young lawyer falls in love with a woman separated from her husband, while he is engaged to the woman\'s cousin.','The Age of Innocence','NULL','/images/movies/the-age-of-innocence.jpg','http://www.imdb.com/title/tt0106226','none');
INSERT INTO `Movie` VALUES (1106,'A lawyer becomes targeted by a corrupt politician and his N.S.A. goons when he accidentally receives key evidence to a politically motivated crime.','Enemy of the State','','/images/movies/enemy_of_the_state.jpg','https://www.imdb.com/title/tt0120660','Action');
INSERT INTO `Movie` VALUES (1107,'A small-time thief steals a car and impulsively murders a motorcycle policeman. Wanted by the authorities, he reunites with a hip American journalism student and attempts to persuade her to run away with him to Italy.','Breathless',NULL,'/images/movies/breathless.jpg','http://www.imdb.com/title/tt0053472','Drama');
/*!40000 ALTER TABLE `Movie` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Purchase`
--

DROP TABLE IF EXISTS `Purchase`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Purchase` (
  `purchaseId` int NOT NULL AUTO_INCREMENT,
  `uuid` char(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_hungarian_ci NOT NULL,
  `TIME_` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `orderId` char(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_hungarian_ci DEFAULT NULL,
  `braintree_customerId` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_hungarian_ci DEFAULT NULL,
  PRIMARY KEY (`purchaseId`)
) ENGINE=InnoDB AUTO_INCREMENT=208 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_hungarian_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Purchase`
--

LOCK TABLES `Purchase` WRITE;
/*!40000 ALTER TABLE `Purchase` DISABLE KEYS */;
INSERT INTO `Purchase` VALUES (172,'97c6fd76-ed90-11e9-871a-874ce8a992e2','2020-10-07 15:22:11','1602083992623',NULL);
INSERT INTO `Purchase` VALUES (174,'65f63602-6ddf-11e5-8441-71caa0c5f788','2020-10-07 16:06:50','1602086671305',NULL);
INSERT INTO `Purchase` VALUES (175,'65f63602-6ddf-11e5-8441-71caa0c5f788','2020-10-07 16:35:31','1602088392759',NULL);
INSERT INTO `Purchase` VALUES (176,'65f63602-6ddf-11e5-8441-71caa0c5f788','2020-10-07 16:55:21','1602089582658',NULL);
INSERT INTO `Purchase` VALUES (191,'65f63602-6ddf-11e5-8441-71caa0c5f788','2020-10-07 17:58:25','1602093363350',NULL);
INSERT INTO `Purchase` VALUES (192,'65f63602-6ddf-11e5-8441-71caa0c5f788','2020-10-07 18:02:30','1602093606665',NULL);
INSERT INTO `Purchase` VALUES (193,'65f63602-6ddf-11e5-8441-71caa0c5f788','2020-10-07 18:05:20','1602093776707',NULL);
INSERT INTO `Purchase` VALUES (194,'65f63602-6ddf-11e5-8441-71caa0c5f788','2020-10-07 18:07:24','1602093905021',NULL);
INSERT INTO `Purchase` VALUES (196,'65f63602-6ddf-11e5-8441-71caa0c5f788','2020-10-07 18:21:57','1602094778514',NULL);
INSERT INTO `Purchase` VALUES (197,'65f63602-6ddf-11e5-8441-71caa0c5f788','2020-10-07 18:28:10','1602095150887',NULL);
INSERT INTO `Purchase` VALUES (200,'65f63602-6ddf-11e5-8441-71caa0c5f788','2020-12-18 19:08:38','1608318347016',NULL);
INSERT INTO `Purchase` VALUES (201,'d686f5da-fe73-11ea-9233-14886e8c76ac','2020-12-21 13:44:33','1608558101164',NULL);
INSERT INTO `Purchase` VALUES (202,'97c6fd76-ed90-11e9-871a-874ce8a992e2','2021-08-23 11:36:06','1629718288508',NULL);
INSERT INTO `Purchase` VALUES (204,'97c6fd76-ed90-11e9-871a-874ce8a992e2','2021-09-08 12:13:00','1631102773370',NULL);
INSERT INTO `Purchase` VALUES (205,'97c6fd76-ed90-11e9-871a-874ce8a992e2','2021-09-08 13:15:30','1631106643551',NULL);
INSERT INTO `Purchase` VALUES (206,'65f63602-6ddf-11e5-8441-71caa0c5f788','2022-12-13 09:22:08','1670922092658',NULL);
INSERT INTO `Purchase` VALUES (207,'65f63602-6ddf-11e5-8441-71caa0c5f788','2022-12-13 10:38:04','1670923712065',NULL);
/*!40000 ALTER TABLE `Purchase` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Screen`
--

DROP TABLE IF EXISTS `Screen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Screen` (
  `screenId` varchar(255) NOT NULL,
  `seats` int NOT NULL COMMENT 'It can hold the calculated nr of seats for a screen.',
  `movie_movieId` int DEFAULT NULL,
  `screeningdates_screeningDatesId` int DEFAULT NULL,
  PRIMARY KEY (`screenId`),
  KEY `screeningDatesId_FK_idx` (`screeningdates_screeningDatesId`),
  KEY `movieId_FK_idx` (`movie_movieId`),
  CONSTRAINT `movieId_FK` FOREIGN KEY (`movie_movieId`) REFERENCES `Movie` (`movieId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `screeningDatesId_FK` FOREIGN KEY (`screeningdates_screeningDatesId`) REFERENCES `ScreeningDates` (`screeningDatesId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Screen`
--

LOCK TABLES `Screen` WRITE;
/*!40000 ALTER TABLE `Screen` DISABLE KEYS */;
INSERT INTO `Screen` VALUES ('0',0,NULL,NULL);
INSERT INTO `Screen` VALUES ('T10',30,1106,26);
INSERT INTO `Screen` VALUES ('T11',30,1082,27);
INSERT INTO `Screen` VALUES ('T12',30,1039,31);
INSERT INTO `Screen` VALUES ('T13',30,1074,68);
INSERT INTO `Screen` VALUES ('T14',30,1074,74);
INSERT INTO `Screen` VALUES ('T15',30,1025,76);
INSERT INTO `Screen` VALUES ('T16',30,1099,78);
INSERT INTO `Screen` VALUES ('T17',30,1074,79);
INSERT INTO `Screen` VALUES ('T18',30,1027,80);
INSERT INTO `Screen` VALUES ('T19',30,1027,83);
INSERT INTO `Screen` VALUES ('T2',10,1002,2);
INSERT INTO `Screen` VALUES ('T20',30,1027,84);
INSERT INTO `Screen` VALUES ('T21',30,1099,85);
INSERT INTO `Screen` VALUES ('T23',30,1048,88);
INSERT INTO `Screen` VALUES ('T24',30,1027,89);
INSERT INTO `Screen` VALUES ('T27',30,1075,111);
INSERT INTO `Screen` VALUES ('T28',30,1075,112);
INSERT INTO `Screen` VALUES ('T29',30,1083,113);
INSERT INTO `Screen` VALUES ('T3',30,1057,9);
INSERT INTO `Screen` VALUES ('T30',30,1083,116);
INSERT INTO `Screen` VALUES ('T31',30,1083,117);
INSERT INTO `Screen` VALUES ('T32',30,1083,118);
INSERT INTO `Screen` VALUES ('T33',30,1048,144);
INSERT INTO `Screen` VALUES ('T34',30,1048,145);
INSERT INTO `Screen` VALUES ('T35',30,1075,146);
INSERT INTO `Screen` VALUES ('T39',30,1033,148);
INSERT INTO `Screen` VALUES ('T4',30,1019,10);
INSERT INTO `Screen` VALUES ('T40',30,1058,149);
INSERT INTO `Screen` VALUES ('T41',30,1058,150);
INSERT INTO `Screen` VALUES ('T42',30,1102,151);
INSERT INTO `Screen` VALUES ('T45',30,1077,154);
INSERT INTO `Screen` VALUES ('T46',30,1077,155);
INSERT INTO `Screen` VALUES ('T47',30,1102,157);
INSERT INTO `Screen` VALUES ('T48',30,1065,161);
INSERT INTO `Screen` VALUES ('T49',30,1070,183);
INSERT INTO `Screen` VALUES ('T5',30,1060,11);
INSERT INTO `Screen` VALUES ('T50',30,1013,184);
INSERT INTO `Screen` VALUES ('T51',30,1070,185);
INSERT INTO `Screen` VALUES ('T52',30,1082,213);
INSERT INTO `Screen` VALUES ('T53',30,1082,214);
INSERT INTO `Screen` VALUES ('T54',30,1042,215);
INSERT INTO `Screen` VALUES ('T57',30,1038,218);
INSERT INTO `Screen` VALUES ('T58',30,1065,257);
INSERT INTO `Screen` VALUES ('T59',30,1065,261);
INSERT INTO `Screen` VALUES ('T6',30,1062,21);
INSERT INTO `Screen` VALUES ('T60',30,1103,262);
INSERT INTO `Screen` VALUES ('T61',30,1103,263);
INSERT INTO `Screen` VALUES ('T62',30,1103,264);
INSERT INTO `Screen` VALUES ('T63',30,1103,266);
INSERT INTO `Screen` VALUES ('T64',30,1103,268);
INSERT INTO `Screen` VALUES ('T65',30,1107,269);
INSERT INTO `Screen` VALUES ('T7',30,1026,22);
INSERT INTO `Screen` VALUES ('T8',30,1067,24);
INSERT INTO `Screen` VALUES ('T9',30,1067,25);
/*!40000 ALTER TABLE `Screen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ScreeningDates`
--

DROP TABLE IF EXISTS `ScreeningDates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ScreeningDates` (
  `screeningDatesId` int NOT NULL AUTO_INCREMENT,
  `screeningDate` datetime DEFAULT NULL,
  `venues_venuesId` int DEFAULT NULL,
  `movieId` int DEFAULT NULL,
  PRIMARY KEY (`screeningDatesId`),
  UNIQUE KEY `screeningDatesId_UNIQUE` (`screeningDatesId`),
  UNIQUE KEY `venues_venuesId_UNIQUE` (`venues_venuesId`),
  KEY `screeningDatesId_INDEX` (`screeningDatesId`),
  KEY `screeningDate_INDEX` (`screeningDate`),
  KEY `venues_venuesId_INDEX` (`venues_venuesId`),
  CONSTRAINT `venues_FK` FOREIGN KEY (`venues_venuesId`) REFERENCES `Venues` (`venuesId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=270 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ScreeningDates`
--

LOCK TABLES `ScreeningDates` WRITE;
/*!40000 ALTER TABLE `ScreeningDates` DISABLE KEYS */;
INSERT INTO `ScreeningDates` VALUES (2,'2026-10-10 21:00:00',2,1002);
INSERT INTO `ScreeningDates` VALUES (9,'2026-10-10 20:00:00',10,1057);
INSERT INTO `ScreeningDates` VALUES (10,'2026-10-11 21:40:00',11,1019);
INSERT INTO `ScreeningDates` VALUES (11,'2021-02-02 20:40:00',12,1060);
INSERT INTO `ScreeningDates` VALUES (21,'2021-02-04 20:33:25',21,1062);
INSERT INTO `ScreeningDates` VALUES (22,'2021-02-06 20:33:25',22,1026);
INSERT INTO `ScreeningDates` VALUES (24,'2021-02-08 20:30:00',24,1067);
INSERT INTO `ScreeningDates` VALUES (25,'2021-02-10 20:33:25',25,1067);
INSERT INTO `ScreeningDates` VALUES (26,'2021-02-12 20:33:25',26,1106);
INSERT INTO `ScreeningDates` VALUES (27,'2021-02-14 20:31:00',27,1082);
INSERT INTO `ScreeningDates` VALUES (31,'2021-02-16 20:33:25',32,1039);
INSERT INTO `ScreeningDates` VALUES (68,'2027-02-18 20:00:00',72,1074);
INSERT INTO `ScreeningDates` VALUES (74,'2021-02-20 20:33:25',78,1074);
INSERT INTO `ScreeningDates` VALUES (76,'2021-02-22 20:33:25',80,1025);
INSERT INTO `ScreeningDates` VALUES (78,'2021-02-24 20:33:25',82,1099);
INSERT INTO `ScreeningDates` VALUES (79,'2021-02-26 20:33:25',84,1074);
INSERT INTO `ScreeningDates` VALUES (80,'2027-02-28 20:30:00',85,1027);
INSERT INTO `ScreeningDates` VALUES (83,'2021-03-02 20:33:25',88,1027);
INSERT INTO `ScreeningDates` VALUES (84,'2021-03-04 20:33:25',89,1027);
INSERT INTO `ScreeningDates` VALUES (85,'2021-03-06 20:33:25',90,1099);
INSERT INTO `ScreeningDates` VALUES (88,'2021-03-10 20:33:25',93,1048);
INSERT INTO `ScreeningDates` VALUES (89,'2021-03-12 20:33:25',94,1027);
INSERT INTO `ScreeningDates` VALUES (111,'2027-01-18 20:00:00',116,1075);
INSERT INTO `ScreeningDates` VALUES (112,'2021-03-20 20:33:25',117,1075);
INSERT INTO `ScreeningDates` VALUES (113,'2021-03-22 20:33:25',118,1083);
INSERT INTO `ScreeningDates` VALUES (116,'2021-03-24 20:33:25',121,1083);
INSERT INTO `ScreeningDates` VALUES (117,'2021-03-26 20:33:25',122,1083);
INSERT INTO `ScreeningDates` VALUES (118,'2021-03-28 20:33:25',123,1083);
INSERT INTO `ScreeningDates` VALUES (144,'2021-04-01 20:33:25',149,1048);
INSERT INTO `ScreeningDates` VALUES (145,'2021-04-03 20:33:25',150,1048);
INSERT INTO `ScreeningDates` VALUES (146,'2021-04-05 20:33:25',151,1075);
INSERT INTO `ScreeningDates` VALUES (148,'2021-02-24 19:45:00',153,1033);
INSERT INTO `ScreeningDates` VALUES (149,'2021-02-24 19:45:00',154,1058);
INSERT INTO `ScreeningDates` VALUES (150,'2021-02-24 19:45:00',155,1058);
INSERT INTO `ScreeningDates` VALUES (151,'2021-02-24 18:00:00',156,1102);
INSERT INTO `ScreeningDates` VALUES (154,'2021-02-06 20:00:00',159,1077);
INSERT INTO `ScreeningDates` VALUES (155,'2021-02-06 20:00:00',160,1077);
INSERT INTO `ScreeningDates` VALUES (157,'2021-02-06 21:30:00',162,1102);
INSERT INTO `ScreeningDates` VALUES (161,'2021-02-10 22:00:00',167,1065);
INSERT INTO `ScreeningDates` VALUES (183,'2021-06-30 20:25:00',204,1070);
INSERT INTO `ScreeningDates` VALUES (184,'2021-06-30 20:32:00',205,1013);
INSERT INTO `ScreeningDates` VALUES (185,'2021-06-30 20:25:00',206,1070);
INSERT INTO `ScreeningDates` VALUES (213,'2021-08-07 19:20:00',237,1082);
INSERT INTO `ScreeningDates` VALUES (214,'2021-08-07 17:30:00',238,1082);
INSERT INTO `ScreeningDates` VALUES (215,'2021-09-12 21:00:00',239,1042);
INSERT INTO `ScreeningDates` VALUES (218,'2021-07-04 22:55:00',242,1038);
INSERT INTO `ScreeningDates` VALUES (257,'2021-09-20 12:00:00',282,1065);
INSERT INTO `ScreeningDates` VALUES (261,'2021-09-30 12:00:00',286,1065);
INSERT INTO `ScreeningDates` VALUES (262,'2021-02-10 22:00:00',287,1103);
INSERT INTO `ScreeningDates` VALUES (263,'2021-09-20 10:30:00',288,1103);
INSERT INTO `ScreeningDates` VALUES (264,'2021-10-06 09:42:00',289,1103);
INSERT INTO `ScreeningDates` VALUES (266,'2021-02-10 22:00:00',291,1103);
INSERT INTO `ScreeningDates` VALUES (268,'2021-10-06 09:42:00',293,1103);
INSERT INTO `ScreeningDates` VALUES (269,'2021-09-08 15:14:41',294,1107);
/*!40000 ALTER TABLE `ScreeningDates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Seats`
--

DROP TABLE IF EXISTS `Seats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Seats` (
  `seatId` int NOT NULL AUTO_INCREMENT,
  `seatNumber` varchar(45) DEFAULT NULL,
  `seatRow` varchar(45) DEFAULT NULL,
  `isReserved` varchar(1) DEFAULT NULL,
  `screen_screenId` varchar(255) DEFAULT NULL,
  `price` varchar(45) NOT NULL,
  `tax` varchar(45) NOT NULL,
  PRIMARY KEY (`seatId`),
  UNIQUE KEY `seatId_UNIQUE` (`seatId`),
  KEY `seatNumber_INDEX` (`seatNumber`),
  KEY `screen_screenId_INDEX` (`screen_screenId`),
  CONSTRAINT `screenId_In_Seats_FK` FOREIGN KEY (`screen_screenId`) REFERENCES `Screen` (`screenId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10978 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Seats`
--

LOCK TABLES `Seats` WRITE;
/*!40000 ALTER TABLE `Seats` DISABLE KEYS */;
INSERT INTO `Seats` VALUES (4,'A1','1','1','T2','3','1.25');
INSERT INTO `Seats` VALUES (5,'A2','1','1','T2','3','1.25');
INSERT INTO `Seats` VALUES (6,'A3','1','1','T2','3','1.25');
INSERT INTO `Seats` VALUES (7,'A4','1','1','T2','3','1.25');
INSERT INTO `Seats` VALUES (8,'A5','1','0','T2','3','1.25');
INSERT INTO `Seats` VALUES (9,'B1','2','1','T2','3','1.25');
INSERT INTO `Seats` VALUES (10,'B2','2','1','T2','3','1.25');
INSERT INTO `Seats` VALUES (11,'B3','2','0','T2','3','1.25');
INSERT INTO `Seats` VALUES (12,'B4','2','0','T2','3','1.25');
INSERT INTO `Seats` VALUES (13,'B5','2','0','T2','3','1.25');
INSERT INTO `Seats` VALUES (24,'C1','3','0','T2','3','1.33');
INSERT INTO `Seats` VALUES (25,'C2','3','0','T2','3','1.33');
INSERT INTO `Seats` VALUES (26,'C3','3','0','T2','3','1.33');
INSERT INTO `Seats` VALUES (27,'C4','3','0','T2','3','1.33');
INSERT INTO `Seats` VALUES (28,'C5','3','0','T2','3','1.33');
INSERT INTO `Seats` VALUES (29,'D1','4','0','T2','3','1.33');
INSERT INTO `Seats` VALUES (30,'D2','4','0','T2','3','1.33');
INSERT INTO `Seats` VALUES (31,'D3','4','0','T2','3','1.33');
INSERT INTO `Seats` VALUES (32,'D4','4','0','T2','3','1.33');
INSERT INTO `Seats` VALUES (33,'D5','4','0','T2','3','1.33');
INSERT INTO `Seats` VALUES (34,'A1','1','0','T4','3','1.33');
INSERT INTO `Seats` VALUES (35,'A2','1','0','T4','3','1.33');
INSERT INTO `Seats` VALUES (36,'A3','1','0','T4','3','1.33');
INSERT INTO `Seats` VALUES (37,'A4','1','0','T4','3','1.33');
INSERT INTO `Seats` VALUES (38,'A5','1','0','T4','3','1.33');
INSERT INTO `Seats` VALUES (39,'B1','2','0','T4','3','1.33');
INSERT INTO `Seats` VALUES (40,'B2','2','0','T4','3','1.33');
INSERT INTO `Seats` VALUES (41,'B3','2','0','T4','3','1.33');
INSERT INTO `Seats` VALUES (42,'B4','2','0','T4','3','1.33');
INSERT INTO `Seats` VALUES (43,'B5','2','0','T4','3','1.33');
INSERT INTO `Seats` VALUES (44,'A1','1','0','T5','3','1.33');
INSERT INTO `Seats` VALUES (45,'A2','1','0','T5','3','1.33');
INSERT INTO `Seats` VALUES (46,'A3','1','0','T5','3','1.33');
INSERT INTO `Seats` VALUES (47,'A4','1','0','T5','3','1.33');
INSERT INTO `Seats` VALUES (48,'A5','1','0','T5','3','1.33');
INSERT INTO `Seats` VALUES (49,'B1','2','0','T5','3','1.33');
INSERT INTO `Seats` VALUES (50,'B2','2','0','T5','3','1.33');
INSERT INTO `Seats` VALUES (51,'B3','2','0','T5','3','1.33');
INSERT INTO `Seats` VALUES (52,'B4','2','0','T5','3','1.33');
INSERT INTO `Seats` VALUES (53,'B5','2','0','T5','3','1.33');
INSERT INTO `Seats` VALUES (54,'C1','3','0','T5','3','1.33');
INSERT INTO `Seats` VALUES (55,'C2','3','0','T5','3','1.33');
INSERT INTO `Seats` VALUES (56,'C3','3','0','T5','3','1.33');
INSERT INTO `Seats` VALUES (57,'C4','3','0','T5','3','1.33');
INSERT INTO `Seats` VALUES (58,'C5','3','0','T5','3','1.33');
INSERT INTO `Seats` VALUES (59,'D1','4','0','T5','3','1.33');
INSERT INTO `Seats` VALUES (60,'D2','4','0','T5','3','1.33');
INSERT INTO `Seats` VALUES (61,'D3','4','0','T5','3','1.33');
INSERT INTO `Seats` VALUES (62,'D4','4','0','T5','3','1.33');
INSERT INTO `Seats` VALUES (63,'D5','4','0','T5','3','1.33');
INSERT INTO `Seats` VALUES (74,'A1','1','0','T3','3','1.33');
INSERT INTO `Seats` VALUES (75,'A2','1','0','T3','3','1.33');
INSERT INTO `Seats` VALUES (76,'A3','1','0','T3','3','1.33');
INSERT INTO `Seats` VALUES (77,'A4','1','0','T3','3','1.33');
INSERT INTO `Seats` VALUES (78,'A5','1','0','T3','3','1.33');
INSERT INTO `Seats` VALUES (79,'B1','2','0','T3','3','1.33');
INSERT INTO `Seats` VALUES (80,'B2','2','0','T3','3','1.33');
INSERT INTO `Seats` VALUES (81,'B3','2','0','T3','3','1.33');
INSERT INTO `Seats` VALUES (82,'B4','2','0','T3','3','1.33');
INSERT INTO `Seats` VALUES (83,'B5','2','0','T3','3','1.33');
INSERT INTO `Seats` VALUES (84,'C1','3','0','T4','3','1.33');
INSERT INTO `Seats` VALUES (85,'C2','3','0','T4','3','1.33');
INSERT INTO `Seats` VALUES (86,'C3','3','0','T4','3','1.33');
INSERT INTO `Seats` VALUES (87,'C4','3','0','T4','3','1.33');
INSERT INTO `Seats` VALUES (88,'C5','3','0','T4','3','1.33');
INSERT INTO `Seats` VALUES (89,'D1','4','0','T4','3','1.33');
INSERT INTO `Seats` VALUES (90,'D2','4','0','T4','3','1.33');
INSERT INTO `Seats` VALUES (91,'D3','4','0','T4','3','1.33');
INSERT INTO `Seats` VALUES (92,'D4','4','0','T4','3','1.33');
INSERT INTO `Seats` VALUES (93,'D5','4','0','T4','3','1.33');
INSERT INTO `Seats` VALUES (94,'A1','1','0','T6','3','1.33');
INSERT INTO `Seats` VALUES (95,'A2','1','0','T6','3','1.33');
INSERT INTO `Seats` VALUES (96,'A3','1','0','T6','3','1.33');
INSERT INTO `Seats` VALUES (97,'A4','1','0','T6','3','1.33');
INSERT INTO `Seats` VALUES (98,'A5','1','0','T6','3','1.33');
INSERT INTO `Seats` VALUES (99,'B1','2','0','T6','3','1.33');
INSERT INTO `Seats` VALUES (100,'B2','2','0','T6','3','1.33');
INSERT INTO `Seats` VALUES (101,'B3','2','0','T6','3','1.33');
INSERT INTO `Seats` VALUES (102,'B4','2','0','T6','3','1.33');
INSERT INTO `Seats` VALUES (103,'B5','2','0','T6','3','1.33');
INSERT INTO `Seats` VALUES (104,'A1','1','0','T7','3','1.33');
INSERT INTO `Seats` VALUES (105,'A2','1','0','T7','3','1.33');
INSERT INTO `Seats` VALUES (106,'A3','1','0','T7','3','1.33');
INSERT INTO `Seats` VALUES (107,'A4','1','0','T7','3','1.33');
INSERT INTO `Seats` VALUES (108,'A5','1','0','T7','3','1.33');
INSERT INTO `Seats` VALUES (109,'B1','2','0','T7','3','1.33');
INSERT INTO `Seats` VALUES (110,'B2','2','0','T7','3','1.33');
INSERT INTO `Seats` VALUES (111,'B3','2','0','T7','3','1.33');
INSERT INTO `Seats` VALUES (112,'B4','2','0','T7','3','1.33');
INSERT INTO `Seats` VALUES (113,'B5','2','0','T7','3','1.33');
INSERT INTO `Seats` VALUES (114,'C1','1','0','T7','3','1.33');
INSERT INTO `Seats` VALUES (115,'C2','1','0','T7','3','1.33');
INSERT INTO `Seats` VALUES (116,'C3','1','0','T7','3','1.33');
INSERT INTO `Seats` VALUES (117,'C4','1','0','T7','3','1.33');
INSERT INTO `Seats` VALUES (118,'C5','1','0','T7','3','1.33');
INSERT INTO `Seats` VALUES (129,'A1','1','0','T8','3','1.33');
INSERT INTO `Seats` VALUES (130,'A2','1','0','T8','3','1.33');
INSERT INTO `Seats` VALUES (131,'A3','1','0','T8','3','1.33');
INSERT INTO `Seats` VALUES (132,'A4','1','0','T8','3','1.33');
INSERT INTO `Seats` VALUES (133,'A5','1','0','T8','3','1.33');
INSERT INTO `Seats` VALUES (134,'B1','2','0','T8','3','1.33');
INSERT INTO `Seats` VALUES (135,'B2','2','0','T8','3','1.33');
INSERT INTO `Seats` VALUES (136,'B3','2','0','T8','3','1.33');
INSERT INTO `Seats` VALUES (137,'B4','2','0','T8','3','1.33');
INSERT INTO `Seats` VALUES (138,'B5','2','0','T8','3','1.33');
INSERT INTO `Seats` VALUES (139,'A1','1','0','T9','3','1.33');
INSERT INTO `Seats` VALUES (140,'A2','1','0','T9','3','1.33');
INSERT INTO `Seats` VALUES (141,'A3','1','0','T9','3','1.33');
INSERT INTO `Seats` VALUES (142,'A4','1','0','T9','3','1.33');
INSERT INTO `Seats` VALUES (143,'A5','1','0','T9','3','1.33');
INSERT INTO `Seats` VALUES (144,'B1','2','0','T9','3','1.33');
INSERT INTO `Seats` VALUES (145,'B2','2','0','T9','3','1.33');
INSERT INTO `Seats` VALUES (146,'B3','2','0','T9','3','1.33');
INSERT INTO `Seats` VALUES (147,'B4','2','0','T9','3','1.33');
INSERT INTO `Seats` VALUES (148,'B5','2','0','T9','3','1.33');
INSERT INTO `Seats` VALUES (149,'A1','1','1','T10','3','1.33');
INSERT INTO `Seats` VALUES (150,'A2','1','1','T10','3','1.33');
INSERT INTO `Seats` VALUES (151,'A3','1','1','T10','3','1.33');
INSERT INTO `Seats` VALUES (152,'A4','1','1','T10','3','1.33');
INSERT INTO `Seats` VALUES (153,'A5','1','0','T10','3','1.33');
INSERT INTO `Seats` VALUES (154,'B1','2','0','T10','3','1.33');
INSERT INTO `Seats` VALUES (155,'B2','2','0','T10','3','1.33');
INSERT INTO `Seats` VALUES (156,'B3','2','0','T10','3','1.33');
INSERT INTO `Seats` VALUES (157,'B4','2','0','T10','3','1.33');
INSERT INTO `Seats` VALUES (158,'B5','2','0','T10','3','1.33');
INSERT INTO `Seats` VALUES (159,'A1','1','0','T11','3','1.33');
INSERT INTO `Seats` VALUES (160,'A2','1','0','T11','3','1.33');
INSERT INTO `Seats` VALUES (161,'A3','1','0','T11','3','1.33');
INSERT INTO `Seats` VALUES (162,'A4','1','0','T11','3','1.33');
INSERT INTO `Seats` VALUES (163,'A5','1','0','T11','3','1.33');
INSERT INTO `Seats` VALUES (164,'B1','2','1','T11','3','1.33');
INSERT INTO `Seats` VALUES (165,'B2','2','1','T11','3','1.33');
INSERT INTO `Seats` VALUES (166,'B3','2','0','T11','3','1.33');
INSERT INTO `Seats` VALUES (167,'B4','2','0','T11','3','1.33');
INSERT INTO `Seats` VALUES (168,'B5','2','0','T11','3','1.33');
INSERT INTO `Seats` VALUES (217,'B1','1','1','T12','3','1.33');
INSERT INTO `Seats` VALUES (218,'B2','1','1','T12','3','1.33');
INSERT INTO `Seats` VALUES (219,'B3','1','1','T12','3','1.33');
INSERT INTO `Seats` VALUES (220,'B4','1','1','T12','3','1.33');
INSERT INTO `Seats` VALUES (221,'B5','1','0','T12','3','1.33');
INSERT INTO `Seats` VALUES (222,'B6','1','0','T12','3','1.33');
INSERT INTO `Seats` VALUES (223,'B7','1','0','T12','3','1.33');
INSERT INTO `Seats` VALUES (224,'B8','1','0','T12','3','1.33');
INSERT INTO `Seats` VALUES (225,'B9','1','0','T12','3','1.33');
INSERT INTO `Seats` VALUES (226,'B10','1','0','T12','3','1.33');
INSERT INTO `Seats` VALUES (227,'C1','2','1','T12','3','1.33');
INSERT INTO `Seats` VALUES (228,'C2','2','1','T12','3','1.33');
INSERT INTO `Seats` VALUES (229,'C3','2','1','T12','3','1.33');
INSERT INTO `Seats` VALUES (230,'C4','2','1','T12','3','1.33');
INSERT INTO `Seats` VALUES (231,'C5','2','0','T12','3','1.33');
INSERT INTO `Seats` VALUES (232,'C6','2','0','T12','3','1.33');
INSERT INTO `Seats` VALUES (233,'C7','2','0','T12','3','1.33');
INSERT INTO `Seats` VALUES (234,'C8','2','0','T12','3','1.33');
INSERT INTO `Seats` VALUES (235,'C9','2','0','T12','3','1.33');
INSERT INTO `Seats` VALUES (236,'C10','2','0','T12','3','1.33');
INSERT INTO `Seats` VALUES (237,'D1','3','1','T12','3','1.33');
INSERT INTO `Seats` VALUES (238,'D2','3','1','T12','3','1.33');
INSERT INTO `Seats` VALUES (239,'D3','3','0','T12','3','1.33');
INSERT INTO `Seats` VALUES (240,'D4','3','0','T12','3','1.33');
INSERT INTO `Seats` VALUES (241,'D5','3','0','T12','3','1.33');
INSERT INTO `Seats` VALUES (242,'D6','3','0','T12','3','1.33');
INSERT INTO `Seats` VALUES (243,'D7','3','0','T12','3','1.33');
INSERT INTO `Seats` VALUES (244,'D8','3','0','T12','3','1.33');
INSERT INTO `Seats` VALUES (245,'D9','3','1','T12','3','1.33');
INSERT INTO `Seats` VALUES (246,'D10','3','1','T12','3','1.33');
INSERT INTO `Seats` VALUES (1287,'A1','0','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1288,'A2','0','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1289,'A3','0','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1290,'A4','0','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1291,'A5','0','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1292,'A6','0','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1293,'A7','0','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1294,'A8','0','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1295,'A9','0','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1296,'A10','0','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1297,'B1','1','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1298,'B2','1','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1299,'B3','1','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1300,'B4','1','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1301,'B5','1','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1302,'B6','1','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1303,'B7','1','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1304,'B8','1','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1305,'B9','1','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1306,'B10','1','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1307,'C1','2','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1308,'C2','2','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1309,'C3','2','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1310,'C4','2','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1311,'C5','2','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1312,'C6','2','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1313,'C7','2','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1314,'C8','2','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1315,'C9','2','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1316,'C10','2','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1317,'D1','3','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1318,'D2','3','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1319,'D3','3','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1320,'D4','3','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1321,'D5','3','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1322,'D6','3','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1323,'D7','3','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1324,'D8','3','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1325,'D9','3','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1326,'D10','3','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1327,'E1','4','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1328,'E2','4','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1329,'E3','4','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1330,'E4','4','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1331,'E5','4','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1332,'E6','4','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1333,'E7','4','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1334,'E8','4','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1335,'E9','4','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1336,'E10','4','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1337,'F1','5','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1338,'F2','5','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1339,'F3','5','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1340,'F4','5','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1341,'F5','5','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1342,'F6','5','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1343,'F7','5','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1344,'F8','5','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1345,'F9','5','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1346,'F10','5','0','T13','3','1.33');
INSERT INTO `Seats` VALUES (1587,'A1','0','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1588,'A2','0','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1589,'A3','0','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1590,'A4','0','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1591,'A5','0','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1592,'A6','0','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1593,'A7','0','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1594,'A8','0','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1595,'A9','0','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1596,'A10','0','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1597,'B1','1','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1598,'B2','1','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1599,'B3','1','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1600,'B4','1','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1601,'B5','1','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1602,'B6','1','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1603,'B7','1','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1604,'B8','1','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1605,'B9','1','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1606,'B10','1','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1607,'C1','2','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1608,'C2','2','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1609,'C3','2','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1610,'C4','2','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1611,'C5','2','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1612,'C6','2','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1613,'C7','2','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1614,'C8','2','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1615,'C9','2','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1616,'C10','2','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1617,'D1','3','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1618,'D2','3','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1619,'D3','3','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1620,'D4','3','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1621,'D5','3','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1622,'D6','3','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1623,'D7','3','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1624,'D8','3','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1625,'D9','3','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1626,'D10','3','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1627,'E1','4','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1628,'E2','4','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1629,'E3','4','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1630,'E4','4','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1631,'E5','4','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1632,'E6','4','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1633,'E7','4','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1634,'E8','4','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1635,'E9','4','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1636,'E10','4','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1637,'F1','5','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1638,'F2','5','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1639,'F3','5','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1640,'F4','5','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1641,'F5','5','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1642,'F6','5','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1643,'F7','5','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1644,'F8','5','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1645,'F9','5','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1646,'F10','5','0','T14','3','1.33');
INSERT INTO `Seats` VALUES (1707,'A1','0','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1708,'A2','0','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1709,'A3','0','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1710,'A4','0','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1711,'A5','0','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1712,'A6','0','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1713,'A7','0','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1714,'A8','0','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1715,'A9','0','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1716,'A10','0','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1717,'B1','1','1','T15','3','1.33');
INSERT INTO `Seats` VALUES (1718,'B2','1','1','T15','3','1.33');
INSERT INTO `Seats` VALUES (1719,'B3','1','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1720,'B4','1','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1721,'B5','1','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1722,'B6','1','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1723,'B7','1','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1724,'B8','1','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1725,'B9','1','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1726,'B10','1','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1727,'C1','2','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1728,'C2','2','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1729,'C3','2','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1730,'C4','2','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1731,'C5','2','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1732,'C6','2','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1733,'C7','2','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1734,'C8','2','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1735,'C9','2','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1736,'C10','2','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1737,'D1','3','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1738,'D2','3','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1739,'D3','3','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1740,'D4','3','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1741,'D5','3','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1742,'D6','3','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1743,'D7','3','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1744,'D8','3','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1745,'D9','3','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1746,'D10','3','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1747,'E1','4','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1748,'E2','4','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1749,'E3','4','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1750,'E4','4','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1751,'E5','4','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1752,'E6','4','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1753,'E7','4','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1754,'E8','4','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1755,'E9','4','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1756,'E10','4','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1757,'F1','5','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1758,'F2','5','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1759,'F3','5','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1760,'F4','5','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1761,'F5','5','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1762,'F6','5','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1763,'F7','5','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1764,'F8','5','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1765,'F9','5','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1766,'F10','5','0','T15','3','1.33');
INSERT INTO `Seats` VALUES (1817,'A1','0','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1818,'A2','0','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1819,'A3','0','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1820,'A4','0','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1821,'A5','0','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1822,'A6','0','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1823,'A7','0','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1824,'A8','0','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1825,'A9','0','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1826,'A10','0','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1827,'B1','1','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1828,'B2','1','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1829,'B3','1','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1830,'B4','1','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1831,'B5','1','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1832,'B6','1','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1833,'B7','1','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1834,'B8','1','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1835,'B9','1','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1836,'B10','1','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1837,'C1','2','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1838,'C2','2','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1839,'C3','2','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1840,'C4','2','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1841,'C5','2','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1842,'C6','2','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1843,'C7','2','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1844,'C8','2','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1845,'C9','2','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1846,'C10','2','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1847,'D1','3','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1848,'D2','3','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1849,'D3','3','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1850,'D4','3','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1851,'D5','3','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1852,'D6','3','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1853,'D7','3','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1854,'D8','3','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1855,'D9','3','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1856,'D10','3','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1857,'E1','4','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1858,'E2','4','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1859,'E3','4','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1860,'E4','4','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1861,'E5','4','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1862,'E6','4','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1863,'E7','4','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1864,'E8','4','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1865,'E9','4','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1866,'E10','4','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1867,'F1','5','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1868,'F2','5','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1869,'F3','5','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1870,'F4','5','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1871,'F5','5','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1872,'F6','5','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1873,'F7','5','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1874,'F8','5','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1875,'F9','5','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1876,'F10','5','0','T16','3','1.33');
INSERT INTO `Seats` VALUES (1877,'A1','0','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1878,'A2','0','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1879,'A3','0','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1880,'A4','0','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1881,'A5','0','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1882,'A6','0','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1883,'A7','0','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1884,'A8','0','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1885,'A9','0','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1886,'A10','0','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1887,'B1','1','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1888,'B2','1','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1889,'B3','1','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1890,'B4','1','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1891,'B5','1','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1892,'B6','1','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1893,'B7','1','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1894,'B8','1','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1895,'B9','1','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1896,'B10','1','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1897,'C1','2','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1898,'C2','2','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1899,'C3','2','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1900,'C4','2','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1901,'C5','2','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1902,'C6','2','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1903,'C7','2','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1904,'C8','2','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1905,'C9','2','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1906,'C10','2','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1907,'D1','3','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1908,'D2','3','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1909,'D3','3','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1910,'D4','3','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1911,'D5','3','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1912,'D6','3','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1913,'D7','3','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1914,'D8','3','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1915,'D9','3','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1916,'D10','3','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1917,'E1','4','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1918,'E2','4','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1919,'E3','4','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1920,'E4','4','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1921,'E5','4','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1922,'E6','4','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1923,'E7','4','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1924,'E8','4','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1925,'E9','4','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1926,'E10','4','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1927,'F1','5','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1928,'F2','5','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1929,'F3','5','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1930,'F4','5','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1931,'F5','5','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1932,'F6','5','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1933,'F7','5','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1934,'F8','5','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1935,'F9','5','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1936,'F10','5','0','T17','3','1.33');
INSERT INTO `Seats` VALUES (1937,'A1','0','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1938,'A2','0','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1939,'A3','0','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1940,'A4','0','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1941,'A5','0','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1942,'A6','0','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1943,'A7','0','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1944,'A8','0','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1945,'A9','0','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1946,'A10','0','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1947,'B1','1','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1948,'B2','1','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1949,'B3','1','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1950,'B4','1','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1951,'B5','1','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1952,'B6','1','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1953,'B7','1','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1954,'B8','1','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1955,'B9','1','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1956,'B10','1','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1957,'C1','2','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1958,'C2','2','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1959,'C3','2','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1960,'C4','2','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1961,'C5','2','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1962,'C6','2','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1963,'C7','2','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1964,'C8','2','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1965,'C9','2','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1966,'C10','2','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1967,'D1','3','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1968,'D2','3','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1969,'D3','3','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1970,'D4','3','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1971,'D5','3','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1972,'D6','3','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1973,'D7','3','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1974,'D8','3','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1975,'D9','3','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (1976,'D10','3','0','T18','3','1.33');
INSERT INTO `Seats` VALUES (2037,'A1','1','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2038,'A2','1','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2039,'A3','1','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2040,'A4','1','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2041,'A5','1','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2042,'A6','1','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2043,'A7','1','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2044,'A8','1','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2045,'A9','1','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2046,'A10','1','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2047,'B1','2','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2048,'B2','2','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2049,'B3','2','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2050,'B4','2','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2051,'B5','2','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2052,'B6','2','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2053,'B7','2','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2054,'B8','2','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2055,'B9','2','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2056,'B10','2','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2057,'C1','3','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2058,'C2','3','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2059,'C3','3','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2060,'C4','3','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2061,'C5','3','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2062,'C6','3','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2063,'C7','3','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2064,'C8','3','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2065,'C9','3','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2066,'C10','3','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2067,'D1','4','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2068,'D2','4','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2069,'D3','4','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2070,'D4','4','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2071,'D5','4','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2072,'D6','4','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2073,'D7','4','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2074,'D8','4','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2075,'D9','4','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2076,'D10','4','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2077,'E1','5','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2078,'E2','5','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2079,'E3','5','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2080,'E4','5','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2081,'E5','5','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2082,'E6','5','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2083,'E7','5','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2084,'E8','5','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2085,'E9','5','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2086,'E10','5','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2087,'F1','6','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2088,'F2','6','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2089,'F3','6','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2090,'F4','6','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2091,'F5','6','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2092,'F6','6','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2093,'F7','6','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2094,'F8','6','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2095,'F9','6','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2096,'F10','6','0','T19','3','1.33');
INSERT INTO `Seats` VALUES (2097,'A1','1','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2098,'A2','1','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2099,'A3','1','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2100,'A4','1','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2101,'A5','1','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2102,'A6','1','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2103,'A7','1','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2104,'A8','1','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2105,'A9','1','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2106,'A10','1','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2107,'B1','2','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2108,'B2','2','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2109,'B3','2','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2110,'B4','2','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2111,'B5','2','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2112,'B6','2','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2113,'B7','2','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2114,'B8','2','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2115,'B9','2','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2116,'B10','2','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2117,'C1','3','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2118,'C2','3','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2119,'C3','3','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2120,'C4','3','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2121,'C5','3','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2122,'C6','3','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2123,'C7','3','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2124,'C8','3','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2125,'C9','3','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2126,'C10','3','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2127,'D1','4','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2128,'D2','4','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2129,'D3','4','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2130,'D4','4','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2131,'D5','4','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2132,'D6','4','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2133,'D7','4','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2134,'D8','4','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2135,'D9','4','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2136,'D10','4','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2137,'E1','5','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2138,'E2','5','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2139,'E3','5','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2140,'E4','5','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2141,'E5','5','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2142,'E6','5','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2143,'E7','5','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2144,'E8','5','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2145,'E9','5','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2146,'E10','5','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2147,'F1','6','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2148,'F2','6','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2149,'F3','6','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2150,'F4','6','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2151,'F5','6','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2152,'F6','6','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2153,'F7','6','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2154,'F8','6','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2155,'F9','6','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2156,'F10','6','0','T20','3','1.33');
INSERT INTO `Seats` VALUES (2157,'A1','1','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2158,'A2','1','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2159,'A3','1','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2160,'A4','1','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2161,'A5','1','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2162,'A6','1','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2163,'A7','1','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2164,'A8','1','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2165,'A9','1','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2166,'A10','1','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2167,'B1','2','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2168,'B2','2','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2169,'B3','2','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2170,'B4','2','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2171,'B5','2','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2172,'B6','2','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2173,'B7','2','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2174,'B8','2','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2175,'B9','2','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2176,'B10','2','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2177,'C1','3','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2178,'C2','3','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2179,'C3','3','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2180,'C4','3','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2181,'C5','3','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2182,'C6','3','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2183,'C7','3','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2184,'C8','3','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2185,'C9','3','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2186,'C10','3','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2187,'D1','4','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2188,'D2','4','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2189,'D3','4','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2190,'D4','4','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2191,'D5','4','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2192,'D6','4','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2193,'D7','4','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2194,'D8','4','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2195,'D9','4','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2196,'D10','4','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2197,'E1','5','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2198,'E2','5','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2199,'E3','5','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2200,'E4','5','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2201,'E5','5','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2202,'E6','5','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2203,'E7','5','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2204,'E8','5','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2205,'E9','5','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2206,'E10','5','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2207,'F1','6','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2208,'F2','6','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2209,'F3','6','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2210,'F4','6','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2211,'F5','6','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2212,'F6','6','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2213,'F7','6','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2214,'F8','6','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2215,'F9','6','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2216,'F10','6','0','T21','3','1.33');
INSERT INTO `Seats` VALUES (2277,'A1','1','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2278,'A2','1','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2279,'A3','1','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2280,'A4','1','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2281,'A5','1','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2282,'A6','1','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2283,'A7','1','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2284,'A8','1','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2285,'A9','1','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2286,'A10','1','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2287,'B1','2','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2288,'B2','2','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2289,'B3','2','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2290,'B4','2','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2291,'B5','2','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2292,'B6','2','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2293,'B7','2','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2294,'B8','2','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2295,'B9','2','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2296,'B10','2','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2297,'C1','3','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2298,'C2','3','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2299,'C3','3','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2300,'C4','3','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2301,'C5','3','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2302,'C6','3','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2303,'C7','3','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2304,'C8','3','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2305,'C9','3','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2306,'C10','3','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2307,'D1','4','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2308,'D2','4','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2309,'D3','4','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2310,'D4','4','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2311,'D5','4','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2312,'D6','4','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2313,'D7','4','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2314,'D8','4','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2315,'D9','4','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2316,'D10','4','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2317,'E1','5','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2318,'E2','5','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2319,'E3','5','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2320,'E4','5','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2321,'E5','5','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2322,'E6','5','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2323,'E7','5','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2324,'E8','5','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2325,'E9','5','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2326,'E10','5','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2327,'F1','6','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2328,'F2','6','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2329,'F3','6','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2330,'F4','6','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2331,'F5','6','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2332,'F6','6','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2333,'F7','6','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2334,'F8','6','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2335,'F9','6','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2336,'F10','6','0','T23','3','1.33');
INSERT INTO `Seats` VALUES (2337,'A1','1','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2338,'A2','1','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2339,'A3','1','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2340,'A4','1','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2341,'A5','1','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2342,'A6','1','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2343,'A7','1','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2344,'A8','1','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2345,'A9','1','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2346,'A10','1','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2347,'B1','2','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2348,'B2','2','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2349,'B3','2','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2350,'B4','2','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2351,'B5','2','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2352,'B6','2','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2353,'B7','2','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2354,'B8','2','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2355,'B9','2','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2356,'B10','2','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2357,'C1','3','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2358,'C2','3','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2359,'C3','3','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2360,'C4','3','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2361,'C5','3','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2362,'C6','3','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2363,'C7','3','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2364,'C8','3','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2365,'C9','3','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2366,'C10','3','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2367,'D1','4','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2368,'D2','4','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2369,'D3','4','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2370,'D4','4','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2371,'D5','4','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2372,'D6','4','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2373,'D7','4','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2374,'D8','4','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2375,'D9','4','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2376,'D10','4','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2377,'E1','5','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2378,'E2','5','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2379,'E3','5','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2380,'E4','5','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2381,'E5','5','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2382,'E6','5','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2383,'E7','5','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2384,'E8','5','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2385,'E9','5','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2386,'E10','5','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2387,'F1','6','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2388,'F2','6','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2389,'F3','6','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2390,'F4','6','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2391,'F5','6','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2392,'F6','6','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2393,'F7','6','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2394,'F8','6','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2395,'F9','6','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2396,'F10','6','0','T24','3','1.33');
INSERT INTO `Seats` VALUES (2667,'A1','1','1','T27','3','1.33');
INSERT INTO `Seats` VALUES (2668,'A2','1','1','T27','3','1.33');
INSERT INTO `Seats` VALUES (2669,'A3','1','0','T27','3','1.33');
INSERT INTO `Seats` VALUES (2670,'A4','1','0','T27','3','1.33');
INSERT INTO `Seats` VALUES (2671,'A5','1','0','T27','3','1.33');
INSERT INTO `Seats` VALUES (2672,'A6','1','0','T27','3','1.33');
INSERT INTO `Seats` VALUES (2673,'A7','1','0','T27','3','1.33');
INSERT INTO `Seats` VALUES (2674,'B1','2','0','T27','3','1.33');
INSERT INTO `Seats` VALUES (2675,'B2','2','0','T27','3','1.33');
INSERT INTO `Seats` VALUES (2676,'B3','2','0','T27','3','1.33');
INSERT INTO `Seats` VALUES (2677,'B4','2','0','T27','3','1.33');
INSERT INTO `Seats` VALUES (2678,'B5','2','0','T27','3','1.33');
INSERT INTO `Seats` VALUES (2679,'B6','2','0','T27','3','1.33');
INSERT INTO `Seats` VALUES (2680,'B7','2','0','T27','3','1.33');
INSERT INTO `Seats` VALUES (2681,'C1','3','0','T27','3','1.33');
INSERT INTO `Seats` VALUES (2682,'C2','3','0','T27','3','1.33');
INSERT INTO `Seats` VALUES (2683,'C3','3','0','T27','3','1.33');
INSERT INTO `Seats` VALUES (2684,'C4','3','0','T27','3','1.33');
INSERT INTO `Seats` VALUES (2685,'C5','3','0','T27','3','1.33');
INSERT INTO `Seats` VALUES (2686,'C6','3','0','T27','3','1.33');
INSERT INTO `Seats` VALUES (2687,'C7','3','0','T27','3','1.33');
INSERT INTO `Seats` VALUES (2688,'A1','1','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2689,'A2','1','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2690,'A3','1','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2691,'A4','1','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2692,'A5','1','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2693,'A6','1','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2694,'A7','1','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2695,'B1','2','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2696,'B2','2','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2697,'B3','2','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2698,'B4','2','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2699,'B5','2','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2700,'B6','2','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2701,'B7','2','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2702,'C1','3','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2703,'C2','3','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2704,'C3','3','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2705,'C4','3','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2706,'C5','3','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2707,'C6','3','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2708,'C7','3','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2709,'D1','4','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2710,'D2','4','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2711,'D3','4','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2712,'D4','4','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2713,'D5','4','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2714,'D6','4','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2715,'D7','4','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2716,'E1','5','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2717,'E2','5','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2718,'E3','5','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2719,'E4','5','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2720,'E5','5','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2721,'E6','5','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2722,'E7','5','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2723,'F1','6','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2724,'F2','6','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2725,'F3','6','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2726,'F4','6','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2727,'F5','6','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2728,'F6','6','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2729,'F7','6','0','T28','3','1.33');
INSERT INTO `Seats` VALUES (2730,'A1','1','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2731,'A2','1','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2732,'A3','1','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2733,'A4','1','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2734,'A5','1','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2735,'A6','1','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2736,'A7','1','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2737,'B1','2','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2738,'B2','2','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2739,'B3','2','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2740,'B4','2','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2741,'B5','2','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2742,'B6','2','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2743,'B7','2','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2744,'C1','3','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2745,'C2','3','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2746,'C3','3','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2747,'C4','3','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2748,'C5','3','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2749,'C6','3','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2750,'C7','3','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2751,'D1','4','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2752,'D2','4','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2753,'D3','4','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2754,'D4','4','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2755,'D5','4','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2756,'D6','4','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2757,'D7','4','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2758,'E1','5','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2759,'E2','5','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2760,'E3','5','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2761,'E4','5','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2762,'E5','5','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2763,'E6','5','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2764,'E7','5','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2765,'F1','6','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2766,'F2','6','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2767,'F3','6','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2768,'F4','6','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2769,'F5','6','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2770,'F6','6','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2771,'F7','6','0','T29','3','1.33');
INSERT INTO `Seats` VALUES (2842,'A1','1','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2843,'A2','1','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2844,'A3','1','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2845,'A4','1','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2846,'A5','1','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2847,'A6','1','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2848,'A7','1','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2849,'A8','1','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2850,'A9','1','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2851,'A10','1','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2852,'B1','2','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2853,'B2','2','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2854,'B3','2','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2855,'B4','2','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2856,'B5','2','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2857,'B6','2','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2858,'B7','2','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2859,'B8','2','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2860,'B9','2','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2861,'B10','2','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2862,'C1','3','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2863,'C2','3','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2864,'C3','3','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2865,'C4','3','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2866,'C5','3','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2867,'C6','3','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2868,'C7','3','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2869,'C8','3','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2870,'C9','3','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2871,'C10','3','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2872,'D1','4','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2873,'D2','4','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2874,'D3','4','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2875,'D4','4','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2876,'D5','4','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2877,'D6','4','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2878,'D7','4','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2879,'D8','4','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2880,'D9','4','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2881,'D10','4','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2882,'E1','5','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2883,'E2','5','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2884,'E3','5','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2885,'E4','5','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2886,'E5','5','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2887,'E6','5','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2888,'E7','5','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2889,'E8','5','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2890,'E9','5','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2891,'E10','5','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2892,'F1','6','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2893,'F2','6','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2894,'F3','6','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2895,'F4','6','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2896,'F5','6','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2897,'F6','6','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2898,'F7','6','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2899,'F8','6','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2900,'F9','6','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2901,'F10','6','0','T30','3','1.33');
INSERT INTO `Seats` VALUES (2902,'A1','1','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2903,'A2','1','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2904,'A3','1','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2905,'A4','1','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2906,'A5','1','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2907,'A6','1','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2908,'A7','1','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2909,'A8','1','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2910,'A9','1','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2911,'A10','1','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2912,'B1','2','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2913,'B2','2','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2914,'B3','2','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2915,'B4','2','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2916,'B5','2','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2917,'B6','2','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2918,'B7','2','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2919,'B8','2','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2920,'B9','2','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2921,'B10','2','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2922,'C1','3','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2923,'C2','3','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2924,'C3','3','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2925,'C4','3','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2926,'C5','3','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2927,'C6','3','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2928,'C7','3','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2929,'C8','3','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2930,'C9','3','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2931,'C10','3','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2932,'D1','4','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2933,'D2','4','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2934,'D3','4','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2935,'D4','4','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2936,'D5','4','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2937,'D6','4','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2938,'D7','4','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2939,'D8','4','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2940,'D9','4','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2941,'D10','4','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2942,'E1','5','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2943,'E2','5','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2944,'E3','5','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2945,'E4','5','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2946,'E5','5','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2947,'E6','5','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2948,'E7','5','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2949,'E8','5','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2950,'E9','5','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2951,'E10','5','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2952,'F1','6','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2953,'F2','6','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2954,'F3','6','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2955,'F4','6','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2956,'F5','6','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2957,'F6','6','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2958,'F7','6','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2959,'F8','6','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2960,'F9','6','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2961,'F10','6','0','T31','3','1.33');
INSERT INTO `Seats` VALUES (2962,'A1','1','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2963,'A2','1','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2964,'A3','1','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2965,'A4','1','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2966,'A5','1','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2967,'A6','1','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2968,'A7','1','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2969,'A8','1','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2970,'A9','1','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2971,'A10','1','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2972,'B1','2','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2973,'B2','2','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2974,'B3','2','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2975,'B4','2','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2976,'B5','2','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2977,'B6','2','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2978,'B7','2','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2979,'B8','2','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2980,'B9','2','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2981,'B10','2','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2982,'C1','3','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2983,'C2','3','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2984,'C3','3','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2985,'C4','3','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2986,'C5','3','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2987,'C6','3','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2988,'C7','3','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2989,'C8','3','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2990,'C9','3','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2991,'C10','3','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2992,'D1','4','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2993,'D2','4','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2994,'D3','4','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2995,'D4','4','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2996,'D5','4','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2997,'D6','4','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2998,'D7','4','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (2999,'D8','4','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3000,'D9','4','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3001,'D10','4','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3002,'E1','5','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3003,'E2','5','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3004,'E3','5','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3005,'E4','5','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3006,'E5','5','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3007,'E6','5','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3008,'E7','5','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3009,'E8','5','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3010,'E9','5','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3011,'E10','5','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3012,'F1','6','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3013,'F2','6','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3014,'F3','6','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3015,'F4','6','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3016,'F5','6','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3017,'F6','6','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3018,'F7','6','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3019,'F8','6','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3020,'F9','6','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (3021,'F10','6','0','T32','3','1.33');
INSERT INTO `Seats` VALUES (5442,'A1','1','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5443,'A2','1','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5444,'A3','1','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5445,'A4','1','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5446,'A5','1','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5447,'A6','1','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5448,'A7','1','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5449,'A8','1','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5450,'A9','1','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5451,'A10','1','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5452,'A11','1','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5453,'A12','1','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5454,'A13','1','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5455,'A14','1','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5456,'A15','1','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5457,'A16','1','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5458,'A17','1','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5459,'A18','1','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5460,'A19','1','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5461,'A20','1','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5462,'B1','2','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5463,'B2','2','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5464,'B3','2','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5465,'B4','2','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5466,'B5','2','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5467,'B6','2','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5468,'B7','2','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5469,'B8','2','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5470,'B9','2','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5471,'B10','2','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5472,'B11','2','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5473,'B12','2','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5474,'B13','2','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5475,'B14','2','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5476,'B15','2','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5477,'B16','2','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5478,'B17','2','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5479,'B18','2','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5480,'B19','2','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5481,'B20','2','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5482,'C1','3','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5483,'C2','3','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5484,'C3','3','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5485,'C4','3','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5486,'C5','3','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5487,'C6','3','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5488,'C7','3','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5489,'C8','3','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5490,'C9','3','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5491,'C10','3','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5492,'C11','3','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5493,'C12','3','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5494,'C13','3','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5495,'C14','3','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5496,'C15','3','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5497,'C16','3','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5498,'C17','3','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5499,'C18','3','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5500,'C19','3','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5501,'C20','3','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5502,'D1','4','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5503,'D2','4','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5504,'D3','4','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5505,'D4','4','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5506,'D5','4','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5507,'D6','4','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5508,'D7','4','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5509,'D8','4','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5510,'D9','4','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5511,'D10','4','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5512,'D11','4','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5513,'D12','4','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5514,'D13','4','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5515,'D14','4','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5516,'D15','4','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5517,'D16','4','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5518,'D17','4','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5519,'D18','4','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5520,'D19','4','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5521,'D20','4','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5522,'E1','5','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5523,'E2','5','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5524,'E3','5','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5525,'E4','5','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5526,'E5','5','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5527,'E6','5','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5528,'E7','5','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5529,'E8','5','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5530,'E9','5','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5531,'E10','5','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5532,'E11','5','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5533,'E12','5','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5534,'E13','5','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5535,'E14','5','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5536,'E15','5','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5537,'E16','5','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5538,'E17','5','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5539,'E18','5','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5540,'E19','5','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5541,'E20','5','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5542,'F1','6','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5543,'F2','6','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5544,'F3','6','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5545,'F4','6','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5546,'F5','6','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5547,'F6','6','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5548,'F7','6','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5549,'F8','6','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5550,'F9','6','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5551,'F10','6','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5552,'F11','6','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5553,'F12','6','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5554,'F13','6','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5555,'F14','6','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5556,'F15','6','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5557,'F16','6','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5558,'F17','6','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5559,'F18','6','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5560,'F19','6','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5561,'F20','6','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5562,'G1','7','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5563,'G2','7','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5564,'G3','7','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5565,'G4','7','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5566,'G5','7','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5567,'G6','7','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5568,'G7','7','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5569,'G8','7','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5570,'G9','7','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5571,'G10','7','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5572,'G11','7','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5573,'G12','7','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5574,'G13','7','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5575,'G14','7','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5576,'G15','7','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5577,'G16','7','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5578,'G17','7','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5579,'G18','7','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5580,'G19','7','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5581,'G20','7','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5582,'H1','8','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5583,'H2','8','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5584,'H3','8','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5585,'H4','8','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5586,'H5','8','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5587,'H6','8','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5588,'H7','8','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5589,'H8','8','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5590,'H9','8','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5591,'H10','8','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5592,'H11','8','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5593,'H12','8','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5594,'H13','8','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5595,'H14','8','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5596,'H15','8','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5597,'H16','8','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5598,'H17','8','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5599,'H18','8','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5600,'H19','8','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5601,'H20','8','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5602,'I1','9','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5603,'I2','9','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5604,'I3','9','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5605,'I4','9','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5606,'I5','9','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5607,'I6','9','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5608,'I7','9','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5609,'I8','9','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5610,'I9','9','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5611,'I10','9','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5612,'I11','9','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5613,'I12','9','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5614,'I13','9','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5615,'I14','9','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5616,'I15','9','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5617,'I16','9','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5618,'I17','9','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5619,'I18','9','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5620,'I19','9','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5621,'I20','9','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5622,'J1','10','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5623,'J2','10','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5624,'J3','10','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5625,'J4','10','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5626,'J5','10','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5627,'J6','10','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5628,'J7','10','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5629,'J8','10','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5630,'J9','10','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5631,'J10','10','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5632,'J11','10','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5633,'J12','10','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5634,'J13','10','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5635,'J14','10','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5636,'J15','10','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5637,'J16','10','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5638,'J17','10','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5639,'J18','10','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5640,'J19','10','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5641,'J20','10','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5642,'K1','11','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5643,'K2','11','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5644,'K3','11','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5645,'K4','11','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5646,'K5','11','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5647,'K6','11','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5648,'K7','11','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5649,'K8','11','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5650,'K9','11','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5651,'K10','11','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5652,'K11','11','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5653,'K12','11','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5654,'K13','11','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5655,'K14','11','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5656,'K15','11','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5657,'K16','11','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5658,'K17','11','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5659,'K18','11','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5660,'K19','11','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5661,'K20','11','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5662,'L1','12','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5663,'L2','12','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5664,'L3','12','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5665,'L4','12','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5666,'L5','12','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5667,'L6','12','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5668,'L7','12','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5669,'L8','12','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5670,'L9','12','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5671,'L10','12','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5672,'L11','12','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5673,'L12','12','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5674,'L13','12','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5675,'L14','12','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5676,'L15','12','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5677,'L16','12','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5678,'L17','12','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5679,'L18','12','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5680,'L19','12','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5681,'L20','12','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5682,'M1','13','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5683,'M2','13','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5684,'M3','13','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5685,'M4','13','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5686,'M5','13','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5687,'M6','13','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5688,'M7','13','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5689,'M8','13','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5690,'M9','13','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5691,'M10','13','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5692,'M11','13','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5693,'M12','13','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5694,'M13','13','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5695,'M14','13','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5696,'M15','13','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5697,'M16','13','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5698,'M17','13','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5699,'M18','13','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5700,'M19','13','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5701,'M20','13','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5702,'N1','14','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5703,'N2','14','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5704,'N3','14','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5705,'N4','14','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5706,'N5','14','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5707,'N6','14','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5708,'N7','14','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5709,'N8','14','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5710,'N9','14','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5711,'N10','14','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5712,'N11','14','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5713,'N12','14','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5714,'N13','14','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5715,'N14','14','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5716,'N15','14','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5717,'N16','14','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5718,'N17','14','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5719,'N18','14','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5720,'N19','14','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5721,'N20','14','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5722,'O1','15','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5723,'O2','15','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5724,'O3','15','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5725,'O4','15','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5726,'O5','15','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5727,'O6','15','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5728,'O7','15','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5729,'O8','15','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5730,'O9','15','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5731,'O10','15','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5732,'O11','15','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5733,'O12','15','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5734,'O13','15','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5735,'O14','15','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5736,'O15','15','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5737,'O16','15','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5738,'O17','15','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5739,'O18','15','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5740,'O19','15','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5741,'O20','15','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5742,'P1','16','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5743,'P2','16','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5744,'P3','16','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5745,'P4','16','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5746,'P5','16','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5747,'P6','16','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5748,'P7','16','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5749,'P8','16','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5750,'P9','16','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5751,'P10','16','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5752,'P11','16','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5753,'P12','16','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5754,'P13','16','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5755,'P14','16','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5756,'P15','16','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5757,'P16','16','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5758,'P17','16','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5759,'P18','16','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5760,'P19','16','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5761,'P20','16','0','T33','3','1.33');
INSERT INTO `Seats` VALUES (5762,'A1','1','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5763,'A2','1','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5764,'A3','1','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5765,'A4','1','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5766,'A5','1','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5767,'A6','1','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5768,'A7','1','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5769,'A8','1','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5770,'A9','1','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5771,'A10','1','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5772,'A11','1','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5773,'A12','1','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5774,'A13','1','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5775,'A14','1','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5776,'A15','1','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5777,'A16','1','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5778,'A17','1','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5779,'A18','1','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5780,'A19','1','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5781,'A20','1','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5782,'B1','2','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5783,'B2','2','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5784,'B3','2','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5785,'B4','2','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5786,'B5','2','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5787,'B6','2','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5788,'B7','2','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5789,'B8','2','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5790,'B9','2','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5791,'B10','2','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5792,'B11','2','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5793,'B12','2','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5794,'B13','2','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5795,'B14','2','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5796,'B15','2','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5797,'B16','2','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5798,'B17','2','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5799,'B18','2','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5800,'B19','2','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5801,'B20','2','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5802,'C1','3','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5803,'C2','3','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5804,'C3','3','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5805,'C4','3','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5806,'C5','3','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5807,'C6','3','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5808,'C7','3','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5809,'C8','3','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5810,'C9','3','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5811,'C10','3','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5812,'C11','3','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5813,'C12','3','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5814,'C13','3','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5815,'C14','3','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5816,'C15','3','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5817,'C16','3','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5818,'C17','3','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5819,'C18','3','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5820,'C19','3','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5821,'C20','3','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5822,'D1','4','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5823,'D2','4','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5824,'D3','4','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5825,'D4','4','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5826,'D5','4','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5827,'D6','4','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5828,'D7','4','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5829,'D8','4','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5830,'D9','4','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5831,'D10','4','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5832,'D11','4','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5833,'D12','4','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5834,'D13','4','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5835,'D14','4','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5836,'D15','4','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5837,'D16','4','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5838,'D17','4','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5839,'D18','4','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5840,'D19','4','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5841,'D20','4','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5842,'E1','5','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5843,'E2','5','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5844,'E3','5','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5845,'E4','5','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5846,'E5','5','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5847,'E6','5','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5848,'E7','5','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5849,'E8','5','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5850,'E9','5','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5851,'E10','5','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5852,'E11','5','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5853,'E12','5','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5854,'E13','5','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5855,'E14','5','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5856,'E15','5','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5857,'E16','5','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5858,'E17','5','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5859,'E18','5','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5860,'E19','5','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5861,'E20','5','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5862,'F1','6','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5863,'F2','6','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5864,'F3','6','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5865,'F4','6','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5866,'F5','6','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5867,'F6','6','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5868,'F7','6','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5869,'F8','6','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5870,'F9','6','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5871,'F10','6','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5872,'F11','6','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5873,'F12','6','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5874,'F13','6','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5875,'F14','6','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5876,'F15','6','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5877,'F16','6','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5878,'F17','6','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5879,'F18','6','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5880,'F19','6','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5881,'F20','6','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5882,'G1','7','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5883,'G2','7','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5884,'G3','7','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5885,'G4','7','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5886,'G5','7','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5887,'G6','7','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5888,'G7','7','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5889,'G8','7','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5890,'G9','7','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5891,'G10','7','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5892,'G11','7','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5893,'G12','7','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5894,'G13','7','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5895,'G14','7','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5896,'G15','7','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5897,'G16','7','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5898,'G17','7','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5899,'G18','7','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5900,'G19','7','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5901,'G20','7','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5902,'H1','8','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5903,'H2','8','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5904,'H3','8','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5905,'H4','8','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5906,'H5','8','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5907,'H6','8','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5908,'H7','8','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5909,'H8','8','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5910,'H9','8','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5911,'H10','8','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5912,'H11','8','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5913,'H12','8','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5914,'H13','8','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5915,'H14','8','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5916,'H15','8','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5917,'H16','8','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5918,'H17','8','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5919,'H18','8','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5920,'H19','8','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5921,'H20','8','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5922,'I1','9','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5923,'I2','9','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5924,'I3','9','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5925,'I4','9','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5926,'I5','9','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5927,'I6','9','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5928,'I7','9','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5929,'I8','9','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5930,'I9','9','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5931,'I10','9','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5932,'I11','9','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5933,'I12','9','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5934,'I13','9','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5935,'I14','9','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5936,'I15','9','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5937,'I16','9','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5938,'I17','9','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5939,'I18','9','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5940,'I19','9','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5941,'I20','9','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5942,'J1','10','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5943,'J2','10','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5944,'J3','10','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5945,'J4','10','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5946,'J5','10','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5947,'J6','10','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5948,'J7','10','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5949,'J8','10','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5950,'J9','10','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5951,'J10','10','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5952,'J11','10','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5953,'J12','10','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5954,'J13','10','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5955,'J14','10','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5956,'J15','10','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5957,'J16','10','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5958,'J17','10','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5959,'J18','10','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5960,'J19','10','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5961,'J20','10','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5962,'K1','11','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5963,'K2','11','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5964,'K3','11','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5965,'K4','11','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5966,'K5','11','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5967,'K6','11','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5968,'K7','11','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5969,'K8','11','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5970,'K9','11','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5971,'K10','11','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5972,'K11','11','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5973,'K12','11','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5974,'K13','11','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5975,'K14','11','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5976,'K15','11','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5977,'K16','11','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5978,'K17','11','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5979,'K18','11','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5980,'K19','11','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5981,'K20','11','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5982,'L1','12','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5983,'L2','12','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5984,'L3','12','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5985,'L4','12','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5986,'L5','12','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5987,'L6','12','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5988,'L7','12','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5989,'L8','12','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5990,'L9','12','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5991,'L10','12','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5992,'L11','12','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5993,'L12','12','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5994,'L13','12','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5995,'L14','12','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5996,'L15','12','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5997,'L16','12','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5998,'L17','12','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (5999,'L18','12','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6000,'L19','12','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6001,'L20','12','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6002,'M1','13','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6003,'M2','13','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6004,'M3','13','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6005,'M4','13','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6006,'M5','13','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6007,'M6','13','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6008,'M7','13','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6009,'M8','13','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6010,'M9','13','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6011,'M10','13','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6012,'M11','13','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6013,'M12','13','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6014,'M13','13','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6015,'M14','13','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6016,'M15','13','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6017,'M16','13','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6018,'M17','13','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6019,'M18','13','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6020,'M19','13','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6021,'M20','13','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6022,'N1','14','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6023,'N2','14','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6024,'N3','14','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6025,'N4','14','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6026,'N5','14','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6027,'N6','14','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6028,'N7','14','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6029,'N8','14','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6030,'N9','14','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6031,'N10','14','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6032,'N11','14','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6033,'N12','14','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6034,'N13','14','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6035,'N14','14','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6036,'N15','14','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6037,'N16','14','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6038,'N17','14','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6039,'N18','14','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6040,'N19','14','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6041,'N20','14','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6042,'O1','15','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6043,'O2','15','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6044,'O3','15','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6045,'O4','15','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6046,'O5','15','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6047,'O6','15','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6048,'O7','15','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6049,'O8','15','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6050,'O9','15','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6051,'O10','15','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6052,'O11','15','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6053,'O12','15','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6054,'O13','15','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6055,'O14','15','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6056,'O15','15','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6057,'O16','15','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6058,'O17','15','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6059,'O18','15','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6060,'O19','15','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6061,'O20','15','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6062,'P1','16','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6063,'P2','16','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6064,'P3','16','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6065,'P4','16','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6066,'P5','16','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6067,'P6','16','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6068,'P7','16','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6069,'P8','16','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6070,'P9','16','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6071,'P10','16','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6072,'P11','16','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6073,'P12','16','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6074,'P13','16','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6075,'P14','16','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6076,'P15','16','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6077,'P16','16','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6078,'P17','16','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6079,'P18','16','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6080,'P19','16','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6081,'P20','16','0','T34','3','1.33');
INSERT INTO `Seats` VALUES (6082,'A1','1','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6083,'A2','1','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6084,'A3','1','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6085,'A4','1','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6086,'A5','1','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6087,'A6','1','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6088,'A7','1','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6089,'A8','1','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6090,'A9','1','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6091,'A10','1','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6092,'A11','1','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6093,'A12','1','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6094,'A13','1','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6095,'A14','1','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6096,'A15','1','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6097,'A16','1','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6098,'A17','1','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6099,'A18','1','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6100,'A19','1','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6101,'A20','1','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6102,'B1','2','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6103,'B2','2','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6104,'B3','2','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6105,'B4','2','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6106,'B5','2','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6107,'B6','2','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6108,'B7','2','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6109,'B8','2','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6110,'B9','2','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6111,'B10','2','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6112,'B11','2','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6113,'B12','2','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6114,'B13','2','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6115,'B14','2','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6116,'B15','2','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6117,'B16','2','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6118,'B17','2','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6119,'B18','2','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6120,'B19','2','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6121,'B20','2','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6122,'C1','3','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6123,'C2','3','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6124,'C3','3','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6125,'C4','3','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6126,'C5','3','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6127,'C6','3','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6128,'C7','3','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6129,'C8','3','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6130,'C9','3','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6131,'C10','3','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6132,'C11','3','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6133,'C12','3','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6134,'C13','3','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6135,'C14','3','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6136,'C15','3','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6137,'C16','3','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6138,'C17','3','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6139,'C18','3','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6140,'C19','3','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6141,'C20','3','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6142,'D1','4','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6143,'D2','4','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6144,'D3','4','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6145,'D4','4','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6146,'D5','4','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6147,'D6','4','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6148,'D7','4','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6149,'D8','4','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6150,'D9','4','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6151,'D10','4','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6152,'D11','4','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6153,'D12','4','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6154,'D13','4','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6155,'D14','4','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6156,'D15','4','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6157,'D16','4','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6158,'D17','4','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6159,'D18','4','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6160,'D19','4','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6161,'D20','4','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6162,'E1','5','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6163,'E2','5','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6164,'E3','5','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6165,'E4','5','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6166,'E5','5','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6167,'E6','5','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6168,'E7','5','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6169,'E8','5','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6170,'E9','5','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6171,'E10','5','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6172,'E11','5','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6173,'E12','5','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6174,'E13','5','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6175,'E14','5','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6176,'E15','5','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6177,'E16','5','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6178,'E17','5','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6179,'E18','5','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6180,'E19','5','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6181,'E20','5','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6182,'F1','6','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6183,'F2','6','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6184,'F3','6','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6185,'F4','6','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6186,'F5','6','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6187,'F6','6','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6188,'F7','6','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6189,'F8','6','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6190,'F9','6','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6191,'F10','6','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6192,'F11','6','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6193,'F12','6','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6194,'F13','6','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6195,'F14','6','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6196,'F15','6','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6197,'F16','6','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6198,'F17','6','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6199,'F18','6','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6200,'F19','6','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6201,'F20','6','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6202,'G1','7','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6203,'G2','7','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6204,'G3','7','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6205,'G4','7','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6206,'G5','7','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6207,'G6','7','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6208,'G7','7','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6209,'G8','7','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6210,'G9','7','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6211,'G10','7','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6212,'G11','7','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6213,'G12','7','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6214,'G13','7','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6215,'G14','7','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6216,'G15','7','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6217,'G16','7','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6218,'G17','7','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6219,'G18','7','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6220,'G19','7','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6221,'G20','7','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6222,'H1','8','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6223,'H2','8','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6224,'H3','8','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6225,'H4','8','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6226,'H5','8','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6227,'H6','8','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6228,'H7','8','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6229,'H8','8','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6230,'H9','8','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6231,'H10','8','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6232,'H11','8','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6233,'H12','8','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6234,'H13','8','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6235,'H14','8','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6236,'H15','8','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6237,'H16','8','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6238,'H17','8','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6239,'H18','8','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6240,'H19','8','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6241,'H20','8','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6242,'I1','9','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6243,'I2','9','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6244,'I3','9','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6245,'I4','9','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6246,'I5','9','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6247,'I6','9','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6248,'I7','9','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6249,'I8','9','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6250,'I9','9','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6251,'I10','9','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6252,'I11','9','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6253,'I12','9','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6254,'I13','9','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6255,'I14','9','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6256,'I15','9','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6257,'I16','9','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6258,'I17','9','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6259,'I18','9','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6260,'I19','9','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6261,'I20','9','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6262,'J1','10','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6263,'J2','10','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6264,'J3','10','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6265,'J4','10','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6266,'J5','10','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6267,'J6','10','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6268,'J7','10','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6269,'J8','10','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6270,'J9','10','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6271,'J10','10','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6272,'J11','10','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6273,'J12','10','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6274,'J13','10','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6275,'J14','10','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6276,'J15','10','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6277,'J16','10','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6278,'J17','10','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6279,'J18','10','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6280,'J19','10','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6281,'J20','10','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6282,'K1','11','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6283,'K2','11','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6284,'K3','11','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6285,'K4','11','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6286,'K5','11','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6287,'K6','11','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6288,'K7','11','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6289,'K8','11','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6290,'K9','11','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6291,'K10','11','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6292,'K11','11','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6293,'K12','11','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6294,'K13','11','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6295,'K14','11','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6296,'K15','11','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6297,'K16','11','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6298,'K17','11','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6299,'K18','11','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6300,'K19','11','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6301,'K20','11','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6302,'L1','12','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6303,'L2','12','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6304,'L3','12','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6305,'L4','12','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6306,'L5','12','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6307,'L6','12','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6308,'L7','12','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6309,'L8','12','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6310,'L9','12','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6311,'L10','12','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6312,'L11','12','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6313,'L12','12','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6314,'L13','12','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6315,'L14','12','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6316,'L15','12','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6317,'L16','12','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6318,'L17','12','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6319,'L18','12','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6320,'L19','12','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6321,'L20','12','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6322,'M1','13','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6323,'M2','13','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6324,'M3','13','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6325,'M4','13','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6326,'M5','13','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6327,'M6','13','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6328,'M7','13','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6329,'M8','13','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6330,'M9','13','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6331,'M10','13','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6332,'M11','13','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6333,'M12','13','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6334,'M13','13','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6335,'M14','13','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6336,'M15','13','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6337,'M16','13','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6338,'M17','13','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6339,'M18','13','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6340,'M19','13','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6341,'M20','13','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6342,'N1','14','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6343,'N2','14','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6344,'N3','14','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6345,'N4','14','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6346,'N5','14','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6347,'N6','14','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6348,'N7','14','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6349,'N8','14','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6350,'N9','14','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6351,'N10','14','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6352,'N11','14','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6353,'N12','14','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6354,'N13','14','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6355,'N14','14','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6356,'N15','14','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6357,'N16','14','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6358,'N17','14','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6359,'N18','14','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6360,'N19','14','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6361,'N20','14','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6362,'O1','15','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6363,'O2','15','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6364,'O3','15','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6365,'O4','15','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6366,'O5','15','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6367,'O6','15','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6368,'O7','15','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6369,'O8','15','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6370,'O9','15','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6371,'O10','15','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6372,'O11','15','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6373,'O12','15','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6374,'O13','15','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6375,'O14','15','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6376,'O15','15','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6377,'O16','15','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6378,'O17','15','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6379,'O18','15','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6380,'O19','15','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6381,'O20','15','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6382,'P1','16','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6383,'P2','16','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6384,'P3','16','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6385,'P4','16','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6386,'P5','16','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6387,'P6','16','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6388,'P7','16','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6389,'P8','16','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6390,'P9','16','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6391,'P10','16','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6392,'P11','16','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6393,'P12','16','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6394,'P13','16','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6395,'P14','16','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6396,'P15','16','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6397,'P16','16','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6398,'P17','16','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6399,'P18','16','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6400,'P19','16','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6401,'P20','16','0','T35','3','1.33');
INSERT INTO `Seats` VALUES (6512,'A1','1','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6513,'A2','1','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6514,'A3','1','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6515,'A4','1','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6516,'A5','1','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6517,'A6','1','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6518,'A7','1','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6519,'B1','2','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6520,'B2','2','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6521,'B3','2','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6522,'B4','2','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6523,'B5','2','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6524,'B6','2','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6525,'B7','2','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6526,'C1','3','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6527,'C2','3','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6528,'C3','3','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6529,'C4','3','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6530,'C5','3','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6531,'C6','3','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6532,'C7','3','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6533,'D1','4','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6534,'D2','4','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6535,'D3','4','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6536,'D4','4','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6537,'D5','4','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6538,'D6','4','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6539,'D7','4','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6540,'E1','5','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6541,'E2','5','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6542,'E3','5','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6543,'E4','5','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6544,'E5','5','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6545,'E6','5','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6546,'E7','5','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6547,'F1','6','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6548,'F2','6','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6549,'F3','6','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6550,'F4','6','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6551,'F5','6','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6552,'F6','6','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6553,'F7','6','0','T39','3','1.33');
INSERT INTO `Seats` VALUES (6554,'A1','1','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6555,'A2','1','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6556,'A3','1','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6557,'A4','1','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6558,'A5','1','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6559,'A6','1','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6560,'A7','1','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6561,'B1','2','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6562,'B2','2','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6563,'B3','2','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6564,'B4','2','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6565,'B5','2','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6566,'B6','2','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6567,'B7','2','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6568,'C1','3','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6569,'C2','3','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6570,'C3','3','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6571,'C4','3','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6572,'C5','3','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6573,'C6','3','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6574,'C7','3','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6575,'D1','4','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6576,'D2','4','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6577,'D3','4','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6578,'D4','4','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6579,'D5','4','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6580,'D6','4','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6581,'D7','4','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6582,'E1','5','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6583,'E2','5','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6584,'E3','5','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6585,'E4','5','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6586,'E5','5','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6587,'E6','5','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6588,'E7','5','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6589,'F1','6','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6590,'F2','6','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6591,'F3','6','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6592,'F4','6','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6593,'F5','6','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6594,'F6','6','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6595,'F7','6','0','T40','3','1.33');
INSERT INTO `Seats` VALUES (6596,'A1','1','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6597,'A2','1','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6598,'A3','1','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6599,'A4','1','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6600,'A5','1','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6601,'A6','1','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6602,'A7','1','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6603,'B1','2','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6604,'B2','2','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6605,'B3','2','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6606,'B4','2','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6607,'B5','2','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6608,'B6','2','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6609,'B7','2','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6610,'C1','3','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6611,'C2','3','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6612,'C3','3','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6613,'C4','3','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6614,'C5','3','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6615,'C6','3','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6616,'C7','3','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6617,'D1','4','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6618,'D2','4','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6619,'D3','4','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6620,'D4','4','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6621,'D5','4','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6622,'D6','4','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6623,'D7','4','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6624,'E1','5','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6625,'E2','5','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6626,'E3','5','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6627,'E4','5','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6628,'E5','5','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6629,'E6','5','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6630,'E7','5','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6631,'F1','6','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6632,'F2','6','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6633,'F3','6','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6634,'F4','6','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6635,'F5','6','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6636,'F6','6','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6637,'F7','6','0','T41','3','1.33');
INSERT INTO `Seats` VALUES (6638,'A1','1','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6639,'A2','1','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6640,'A3','1','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6641,'A4','1','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6642,'A5','1','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6643,'A6','1','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6644,'B1','2','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6645,'B2','2','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6646,'B3','2','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6647,'B4','2','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6648,'B5','2','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6649,'B6','2','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6650,'C1','3','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6651,'C2','3','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6652,'C3','3','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6653,'C4','3','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6654,'C5','3','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6655,'C6','3','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6656,'D1','4','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6657,'D2','4','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6658,'D3','4','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6659,'D4','4','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6660,'D5','4','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6661,'D6','4','0','T42','3','1.33');
INSERT INTO `Seats` VALUES (6746,'A1','1','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6747,'A2','1','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6748,'A3','1','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6749,'A4','1','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6750,'A5','1','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6751,'A6','1','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6752,'B1','2','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6753,'B2','2','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6754,'B3','2','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6755,'B4','2','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6756,'B5','2','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6757,'B6','2','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6758,'C1','3','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6759,'C2','3','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6760,'C3','3','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6761,'C4','3','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6762,'C5','3','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6763,'C6','3','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6764,'D1','4','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6765,'D2','4','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6766,'D3','4','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6767,'D4','4','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6768,'D5','4','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6769,'D6','4','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6770,'E1','5','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6771,'E2','5','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6772,'E3','5','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6773,'E4','5','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6774,'E5','5','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6775,'E6','5','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6776,'F1','6','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6777,'F2','6','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6778,'F3','6','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6779,'F4','6','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6780,'F5','6','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6781,'F6','6','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6782,'G1','7','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6783,'G2','7','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6784,'G3','7','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6785,'G4','7','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6786,'G5','7','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6787,'G6','7','0','T45','3','1.33');
INSERT INTO `Seats` VALUES (6788,'A1','1','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6789,'A2','1','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6790,'A3','1','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6791,'A4','1','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6792,'A5','1','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6793,'A6','1','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6794,'B1','2','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6795,'B2','2','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6796,'B3','2','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6797,'B4','2','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6798,'B5','2','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6799,'B6','2','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6800,'C1','3','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6801,'C2','3','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6802,'C3','3','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6803,'C4','3','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6804,'C5','3','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6805,'C6','3','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6806,'D1','4','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6807,'D2','4','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6808,'D3','4','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6809,'D4','4','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6810,'D5','4','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6811,'D6','4','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6812,'E1','5','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6813,'E2','5','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6814,'E3','5','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6815,'E4','5','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6816,'E5','5','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6817,'E6','5','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6818,'F1','6','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6819,'F2','6','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6820,'F3','6','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6821,'F4','6','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6822,'F5','6','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6823,'F6','6','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6824,'G1','7','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6825,'G2','7','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6826,'G3','7','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6827,'G4','7','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6828,'G5','7','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6829,'G6','7','0','T46','3','1.33');
INSERT INTO `Seats` VALUES (6830,'A1','1','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6831,'A2','1','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6832,'A3','1','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6833,'A4','1','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6834,'A5','1','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6835,'A6','1','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6836,'B1','2','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6837,'B2','2','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6838,'B3','2','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6839,'B4','2','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6840,'B5','2','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6841,'B6','2','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6842,'C1','3','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6843,'C2','3','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6844,'C3','3','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6845,'C4','3','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6846,'C5','3','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6847,'C6','3','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6848,'D1','4','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6849,'D2','4','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6850,'D3','4','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6851,'D4','4','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6852,'D5','4','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6853,'D6','4','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6854,'E1','5','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6855,'E2','5','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6856,'E3','5','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6857,'E4','5','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6858,'E5','5','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6859,'E6','5','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6860,'F1','6','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6861,'F2','6','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6862,'F3','6','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6863,'F4','6','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6864,'F5','6','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6865,'F6','6','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6866,'G1','7','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6867,'G2','7','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6868,'G3','7','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6869,'G4','7','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6870,'G5','7','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6871,'G6','7','0','T47','3','1.33');
INSERT INTO `Seats` VALUES (6872,'A1','1','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6873,'A2','1','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6874,'A3','1','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6875,'A4','1','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6876,'A5','1','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6877,'A6','1','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6878,'B1','2','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6879,'B2','2','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6880,'B3','2','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6881,'B4','2','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6882,'B5','2','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6883,'B6','2','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6884,'C1','3','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6885,'C2','3','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6886,'C3','3','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6887,'C4','3','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6888,'C5','3','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6889,'C6','3','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6890,'D1','4','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6891,'D2','4','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6892,'D3','4','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6893,'D4','4','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6894,'D5','4','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6895,'D6','4','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6896,'E1','5','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6897,'E2','5','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6898,'E3','5','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6899,'E4','5','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6900,'E5','5','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6901,'E6','5','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6902,'F1','6','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6903,'F2','6','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6904,'F3','6','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6905,'F4','6','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6906,'F5','6','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6907,'F6','6','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6908,'G1','7','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6909,'G2','7','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6910,'G3','7','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6911,'G4','7','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6912,'G5','7','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (6913,'G6','7','0','T48','3','1.33');
INSERT INTO `Seats` VALUES (8296,'A1','1','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8297,'A2','1','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8298,'A3','1','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8299,'A4','1','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8300,'A5','1','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8301,'B1','2','1','T49','3','1.33');
INSERT INTO `Seats` VALUES (8302,'B2','2','1','T49','3','1.33');
INSERT INTO `Seats` VALUES (8303,'B3','2','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8304,'B4','2','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8305,'B5','2','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8306,'C1','3','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8307,'C2','3','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8308,'C3','3','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8309,'C4','3','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8310,'C5','3','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8311,'D1','4','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8312,'D2','4','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8313,'D3','4','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8314,'D4','4','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8315,'D5','4','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8316,'E1','5','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8317,'E2','5','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8318,'E3','5','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8319,'E4','5','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8320,'E5','5','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8321,'F1','6','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8322,'F2','6','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8323,'F3','6','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8324,'F4','6','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8325,'F5','6','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8326,'G1','7','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8327,'G2','7','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8328,'G3','7','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8329,'G4','7','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8330,'G5','7','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8331,'H1','8','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8332,'H2','8','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8333,'H3','8','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8334,'H4','8','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8335,'H5','8','0','T49','3','1.33');
INSERT INTO `Seats` VALUES (8336,'A1','1','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8337,'A2','1','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8338,'A3','1','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8339,'A4','1','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8340,'A5','1','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8341,'A6','1','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8342,'A7','1','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8343,'B1','2','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8344,'B2','2','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8345,'B3','2','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8346,'B4','2','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8347,'B5','2','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8348,'B6','2','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8349,'B7','2','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8350,'C1','3','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8351,'C2','3','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8352,'C3','3','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8353,'C4','3','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8354,'C5','3','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8355,'C6','3','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8356,'C7','3','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8357,'D1','4','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8358,'D2','4','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8359,'D3','4','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8360,'D4','4','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8361,'D5','4','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8362,'D6','4','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8363,'D7','4','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8364,'E1','5','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8365,'E2','5','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8366,'E3','5','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8367,'E4','5','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8368,'E5','5','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8369,'E6','5','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8370,'E7','5','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8371,'F1','6','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8372,'F2','6','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8373,'F3','6','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8374,'F4','6','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8375,'F5','6','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8376,'F6','6','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8377,'F7','6','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8378,'G1','7','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8379,'G2','7','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8380,'G3','7','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8381,'G4','7','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8382,'G5','7','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8383,'G6','7','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8384,'G7','7','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8385,'H1','8','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8386,'H2','8','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8387,'H3','8','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8388,'H4','8','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8389,'H5','8','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8390,'H6','8','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8391,'H7','8','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8392,'I1','9','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8393,'I2','9','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8394,'I3','9','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8395,'I4','9','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8396,'I5','9','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8397,'I6','9','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8398,'I7','9','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8399,'J1','10','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8400,'J2','10','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8401,'J3','10','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8402,'J4','10','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8403,'J5','10','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8404,'J6','10','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8405,'J7','10','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8406,'K1','11','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8407,'K2','11','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8408,'K3','11','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8409,'K4','11','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8410,'K5','11','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8411,'K6','11','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8412,'K7','11','0','T50','3','1.33');
INSERT INTO `Seats` VALUES (8413,'A1','1','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8414,'A2','1','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8415,'A3','1','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8416,'A4','1','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8417,'A5','1','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8418,'B1','2','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8419,'B2','2','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8420,'B3','2','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8421,'B4','2','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8422,'B5','2','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8423,'C1','3','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8424,'C2','3','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8425,'C3','3','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8426,'C4','3','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8427,'C5','3','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8428,'D1','4','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8429,'D2','4','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8430,'D3','4','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8431,'D4','4','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8432,'D5','4','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8433,'E1','5','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8434,'E2','5','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8435,'E3','5','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8436,'E4','5','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8437,'E5','5','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8438,'F1','6','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8439,'F2','6','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8440,'F3','6','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8441,'F4','6','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8442,'F5','6','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8443,'G1','7','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8444,'G2','7','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8445,'G3','7','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8446,'G4','7','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8447,'G5','7','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8448,'H1','8','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8449,'H2','8','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8450,'H3','8','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8451,'H4','8','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (8452,'H5','8','0','T51','3','1.33');
INSERT INTO `Seats` VALUES (10308,'A1','1','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10309,'A2','1','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10310,'A3','1','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10311,'A4','1','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10312,'A5','1','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10313,'B1','2','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10314,'B2','2','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10315,'B3','2','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10316,'B4','2','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10317,'B5','2','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10318,'C1','3','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10319,'C2','3','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10320,'C3','3','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10321,'C4','3','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10322,'C5','3','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10323,'D1','4','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10324,'D2','4','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10325,'D3','4','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10326,'D4','4','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10327,'D5','4','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10328,'E1','5','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10329,'E2','5','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10330,'E3','5','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10331,'E4','5','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10332,'E5','5','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10333,'F1','6','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10334,'F2','6','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10335,'F3','6','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10336,'F4','6','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10337,'F5','6','0','T52','3','1.33');
INSERT INTO `Seats` VALUES (10338,'A1','1','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10339,'A2','1','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10340,'A3','1','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10341,'A4','1','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10342,'A5','1','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10343,'B1','2','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10344,'B2','2','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10345,'B3','2','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10346,'B4','2','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10347,'B5','2','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10348,'C1','3','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10349,'C2','3','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10350,'C3','3','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10351,'C4','3','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10352,'C5','3','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10353,'D1','4','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10354,'D2','4','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10355,'D3','4','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10356,'D4','4','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10357,'D5','4','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10358,'E1','5','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10359,'E2','5','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10360,'E3','5','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10361,'E4','5','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10362,'E5','5','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10363,'F1','6','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10364,'F2','6','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10365,'F3','6','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10366,'F4','6','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10367,'F5','6','0','T53','3','1.33');
INSERT INTO `Seats` VALUES (10368,'A1','1','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10369,'A2','1','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10370,'A3','1','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10371,'A4','1','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10372,'A5','1','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10373,'B1','2','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10374,'B2','2','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10375,'B3','2','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10376,'B4','2','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10377,'B5','2','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10378,'C1','3','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10379,'C2','3','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10380,'C3','3','1','T54','3','1.33');
INSERT INTO `Seats` VALUES (10381,'C4','3','1','T54','3','1.33');
INSERT INTO `Seats` VALUES (10382,'C5','3','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10383,'D1','4','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10384,'D2','4','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10385,'D3','4','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10386,'D4','4','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10387,'D5','4','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10388,'E1','5','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10389,'E2','5','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10390,'E3','5','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10391,'E4','5','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10392,'E5','5','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10393,'F1','6','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10394,'F2','6','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10395,'F3','6','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10396,'F4','6','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10397,'F5','6','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10398,'G1','7','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10399,'G2','7','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10400,'G3','7','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10401,'G4','7','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10402,'G5','7','0','T54','3','1.33');
INSERT INTO `Seats` VALUES (10445,'A1','1','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10446,'A2','1','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10447,'A3','1','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10448,'A4','1','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10449,'A5','1','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10450,'A6','1','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10451,'B1','2','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10452,'B2','2','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10453,'B3','2','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10454,'B4','2','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10455,'B5','2','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10456,'B6','2','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10457,'C1','3','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10458,'C2','3','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10459,'C3','3','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10460,'C4','3','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10461,'C5','3','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10462,'C6','3','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10463,'D1','4','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10464,'D2','4','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10465,'D3','4','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10466,'D4','4','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10467,'D5','4','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10468,'D6','4','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10469,'E1','5','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10470,'E2','5','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10471,'E3','5','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10472,'E4','5','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10473,'E5','5','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10474,'E6','5','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10475,'F1','6','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10476,'F2','6','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10477,'F3','6','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10478,'F4','6','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10479,'F5','6','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10480,'F6','6','0','T57','3','1.33');
INSERT INTO `Seats` VALUES (10551,'A1','1','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10552,'A2','1','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10553,'A3','1','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10554,'A4','1','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10555,'A5','1','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10556,'A6','1','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10557,'B1','2','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10558,'B2','2','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10559,'B3','2','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10560,'B4','2','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10561,'B5','2','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10562,'B6','2','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10563,'C1','3','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10564,'C2','3','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10565,'C3','3','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10566,'C4','3','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10567,'C5','3','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10568,'C6','3','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10569,'D1','4','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10570,'D2','4','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10571,'D3','4','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10572,'D4','4','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10573,'D5','4','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10574,'D6','4','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10575,'E1','5','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10576,'E2','5','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10577,'E3','5','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10578,'E4','5','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10579,'E5','5','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10580,'E6','5','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10581,'F1','6','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10582,'F2','6','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10583,'F3','6','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10584,'F4','6','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10585,'F5','6','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10586,'F6','6','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10587,'G1','7','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10588,'G2','7','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10589,'G3','7','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10590,'G4','7','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10591,'G5','7','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10592,'G6','7','0','T58','3','1.33');
INSERT INTO `Seats` VALUES (10647,'A1','1','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10648,'A2','1','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10649,'A3','1','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10650,'A4','1','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10651,'A5','1','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10652,'A6','1','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10653,'B1','2','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10654,'B2','2','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10655,'B3','2','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10656,'B4','2','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10657,'B5','2','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10658,'B6','2','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10659,'C1','3','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10660,'C2','3','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10661,'C3','3','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10662,'C4','3','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10663,'C5','3','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10664,'C6','3','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10665,'D1','4','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10666,'D2','4','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10667,'D3','4','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10668,'D4','4','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10669,'D5','4','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10670,'D6','4','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10671,'E1','5','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10672,'E2','5','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10673,'E3','5','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10674,'E4','5','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10675,'E5','5','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10676,'E6','5','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10677,'F1','6','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10678,'F2','6','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10679,'F3','6','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10680,'F4','6','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10681,'F5','6','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10682,'F6','6','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10683,'G1','7','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10684,'G2','7','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10685,'G3','7','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10686,'G4','7','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10687,'G5','7','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10688,'G6','7','0','T59','3','1.33');
INSERT INTO `Seats` VALUES (10689,'A1','1','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10690,'A2','1','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10691,'A3','1','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10692,'A4','1','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10693,'A5','1','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10694,'A6','1','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10695,'B1','2','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10696,'B2','2','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10697,'B3','2','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10698,'B4','2','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10699,'B5','2','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10700,'B6','2','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10701,'C1','3','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10702,'C2','3','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10703,'C3','3','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10704,'C4','3','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10705,'C5','3','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10706,'C6','3','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10707,'D1','4','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10708,'D2','4','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10709,'D3','4','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10710,'D4','4','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10711,'D5','4','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10712,'D6','4','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10713,'E1','5','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10714,'E2','5','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10715,'E3','5','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10716,'E4','5','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10717,'E5','5','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10718,'E6','5','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10719,'F1','6','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10720,'F2','6','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10721,'F3','6','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10722,'F4','6','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10723,'F5','6','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10724,'F6','6','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10725,'G1','7','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10726,'G2','7','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10727,'G3','7','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10728,'G4','7','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10729,'G5','7','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10730,'G6','7','0','T60','3','1.33');
INSERT INTO `Seats` VALUES (10731,'A1','1','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10732,'A2','1','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10733,'A3','1','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10734,'A4','1','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10735,'A5','1','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10736,'B1','2','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10737,'B2','2','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10738,'B3','2','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10739,'B4','2','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10740,'B5','2','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10741,'C1','3','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10742,'C2','3','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10743,'C3','3','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10744,'C4','3','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10745,'C5','3','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10746,'D1','4','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10747,'D2','4','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10748,'D3','4','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10749,'D4','4','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10750,'D5','4','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10751,'E1','5','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10752,'E2','5','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10753,'E3','5','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10754,'E4','5','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10755,'E5','5','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10756,'F1','6','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10757,'F2','6','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10758,'F3','6','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10759,'F4','6','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10760,'F5','6','0','T61','3','1.33');
INSERT INTO `Seats` VALUES (10761,'A1','1','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10762,'A2','1','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10763,'A3','1','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10764,'A4','1','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10765,'A5','1','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10766,'A6','1','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10767,'B1','2','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10768,'B2','2','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10769,'B3','2','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10770,'B4','2','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10771,'B5','2','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10772,'B6','2','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10773,'C1','3','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10774,'C2','3','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10775,'C3','3','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10776,'C4','3','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10777,'C5','3','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10778,'C6','3','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10779,'D1','4','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10780,'D2','4','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10781,'D3','4','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10782,'D4','4','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10783,'D5','4','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10784,'D6','4','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10785,'E1','5','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10786,'E2','5','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10787,'E3','5','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10788,'E4','5','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10789,'E5','5','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10790,'E6','5','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10791,'F1','6','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10792,'F2','6','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10793,'F3','6','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10794,'F4','6','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10795,'F5','6','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10796,'F6','6','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10797,'G1','7','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10798,'G2','7','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10799,'G3','7','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10800,'G4','7','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10801,'G5','7','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10802,'G6','7','0','T62','3','1.33');
INSERT INTO `Seats` VALUES (10845,'A1','1','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10846,'A2','1','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10847,'A3','1','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10848,'A4','1','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10849,'A5','1','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10850,'A6','1','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10851,'B1','2','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10852,'B2','2','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10853,'B3','2','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10854,'B4','2','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10855,'B5','2','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10856,'B6','2','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10857,'C1','3','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10858,'C2','3','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10859,'C3','3','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10860,'C4','3','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10861,'C5','3','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10862,'C6','3','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10863,'D1','4','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10864,'D2','4','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10865,'D3','4','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10866,'D4','4','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10867,'D5','4','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10868,'D6','4','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10869,'E1','5','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10870,'E2','5','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10871,'E3','5','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10872,'E4','5','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10873,'E5','5','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10874,'E6','5','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10875,'F1','6','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10876,'F2','6','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10877,'F3','6','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10878,'F4','6','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10879,'F5','6','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10880,'F6','6','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10881,'G1','7','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10882,'G2','7','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10883,'G3','7','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10884,'G4','7','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10885,'G5','7','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10886,'G6','7','0','T63','3','1.33');
INSERT INTO `Seats` VALUES (10887,'A1','1','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10888,'A2','1','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10889,'A3','1','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10890,'A4','1','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10891,'A5','1','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10892,'A6','1','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10893,'B1','2','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10894,'B2','2','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10895,'B3','2','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10896,'B4','2','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10897,'B5','2','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10898,'B6','2','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10899,'C1','3','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10900,'C2','3','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10901,'C3','3','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10902,'C4','3','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10903,'C5','3','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10904,'C6','3','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10905,'D1','4','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10906,'D2','4','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10907,'D3','4','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10908,'D4','4','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10909,'D5','4','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10910,'D6','4','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10911,'E1','5','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10912,'E2','5','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10913,'E3','5','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10914,'E4','5','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10915,'E5','5','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10916,'E6','5','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10917,'F1','6','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10918,'F2','6','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10919,'F3','6','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10920,'F4','6','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10921,'F5','6','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10922,'F6','6','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10923,'G1','7','1','T64','3','1.33');
INSERT INTO `Seats` VALUES (10924,'G2','7','1','T64','3','1.33');
INSERT INTO `Seats` VALUES (10925,'G3','7','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10926,'G4','7','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10927,'G5','7','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10928,'G6','7','0','T64','3','1.33');
INSERT INTO `Seats` VALUES (10929,'A1','1','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10930,'A2','1','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10931,'A3','1','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10932,'A4','1','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10933,'A5','1','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10934,'A6','1','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10935,'A7','1','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10936,'B1','2','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10937,'B2','2','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10938,'B3','2','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10939,'B4','2','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10940,'B5','2','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10941,'B6','2','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10942,'B7','2','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10943,'C1','3','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10944,'C2','3','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10945,'C3','3','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10946,'C4','3','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10947,'C5','3','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10948,'C6','3','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10949,'C7','3','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10950,'D1','4','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10951,'D2','4','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10952,'D3','4','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10953,'D4','4','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10954,'D5','4','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10955,'D6','4','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10956,'D7','4','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10957,'E1','5','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10958,'E2','5','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10959,'E3','5','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10960,'E4','5','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10961,'E5','5','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10962,'E6','5','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10963,'E7','5','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10964,'F1','6','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10965,'F2','6','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10966,'F3','6','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10967,'F4','6','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10968,'F5','6','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10969,'F6','6','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10970,'F7','6','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10971,'G1','7','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10972,'G2','7','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10973,'G3','7','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10974,'G4','7','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10975,'G5','7','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10976,'G6','7','0','T65','3','1.33');
INSERT INTO `Seats` VALUES (10977,'G7','7','0','T65','3','1.33');
/*!40000 ALTER TABLE `Seats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `seats_per_screen_on_venue`
--

DROP TABLE IF EXISTS `seats_per_screen_on_venue`;
/*!50001 DROP VIEW IF EXISTS `seats_per_screen_on_venue`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `seats_per_screen_on_venue` AS SELECT 
 1 AS `movieId`,
 1 AS `movie`,
 1 AS `venue`,
 1 AS `secreenId`,
 1 AS `date`,
 1 AS `seatId`,
 1 AS `seatNumber`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `Ticket`
--

DROP TABLE IF EXISTS `Ticket`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Ticket` (
  `ticketId` int NOT NULL AUTO_INCREMENT,
  `price` int NOT NULL,
  `tax` varchar(45) DEFAULT NULL,
  `screen_screenId` varchar(255) DEFAULT NULL,
  `seats_seatNumber` varchar(45) DEFAULT NULL,
  `seats_seatRow` varchar(45) DEFAULT NULL,
  `seats_seatId` int DEFAULT NULL,
  `purchase_purchaseId` int DEFAULT NULL,
  PRIMARY KEY (`ticketId`),
  KEY `screenId_FK` (`screen_screenId`),
  KEY `ticketId_Ticket_FK_idx` (`purchase_purchaseId`),
  CONSTRAINT `purchase_Ticket_FK` FOREIGN KEY (`purchase_purchaseId`) REFERENCES `Purchase` (`purchaseId`) ON UPDATE CASCADE,
  CONSTRAINT `screenId_Ticket_FK` FOREIGN KEY (`screen_screenId`) REFERENCES `Screen` (`screenId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=413 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Ticket`
--

LOCK TABLES `Ticket` WRITE;
/*!40000 ALTER TABLE `Ticket` DISABLE KEYS */;
INSERT INTO `Ticket` VALUES (369,3,'1.33','T10','A1','1',149,172);
INSERT INTO `Ticket` VALUES (370,3,'1.33','T10','A2','1',150,172);
INSERT INTO `Ticket` VALUES (373,3,'1.33','T10','A4','1',152,174);
INSERT INTO `Ticket` VALUES (374,3,'1.33','T10','A3','1',151,174);
INSERT INTO `Ticket` VALUES (375,3,'1.33','T12','B2','1',218,175);
INSERT INTO `Ticket` VALUES (376,3,'1.33','T12','B1','1',217,175);
INSERT INTO `Ticket` VALUES (377,3,'1.33','T12','C1','2',227,176);
INSERT INTO `Ticket` VALUES (378,3,'1.33','T12','C2','2',228,176);
INSERT INTO `Ticket` VALUES (379,3,'1.33','T12','D2','3',238,191);
INSERT INTO `Ticket` VALUES (380,3,'1.33','T12','D1','3',237,191);
INSERT INTO `Ticket` VALUES (381,3,'1.33','T12','B3','1',219,192);
INSERT INTO `Ticket` VALUES (382,3,'1.33','T12','B4','1',220,192);
INSERT INTO `Ticket` VALUES (383,3,'1.33','T12','C4','2',230,193);
INSERT INTO `Ticket` VALUES (384,3,'1.33','T12','C3','2',229,193);
INSERT INTO `Ticket` VALUES (385,3,'1.25','T2','A1','1',4,194);
INSERT INTO `Ticket` VALUES (386,3,'1.25','T2','A2','1',5,194);
INSERT INTO `Ticket` VALUES (387,3,'1.25','T2','B2','2',10,196);
INSERT INTO `Ticket` VALUES (388,3,'1.25','T2','B1','2',9,196);
INSERT INTO `Ticket` VALUES (389,3,'1.25','T2','A3','1',6,197);
INSERT INTO `Ticket` VALUES (390,3,'1.25','T2','A4','1',7,197);
INSERT INTO `Ticket` VALUES (399,3,'1.33','T12','D9','3',245,200);
INSERT INTO `Ticket` VALUES (400,3,'1.33','T12','D10','3',246,200);
INSERT INTO `Ticket` VALUES (401,3,'1.33','T27','A1','1',2667,201);
INSERT INTO `Ticket` VALUES (402,3,'1.33','T27','A2','1',2668,201);
INSERT INTO `Ticket` VALUES (403,3,'1.33','T54','C4','3',10381,202);
INSERT INTO `Ticket` VALUES (404,3,'1.33','T54','C3','3',10380,202);
INSERT INTO `Ticket` VALUES (405,3,'1.33','T64','G2','7',10924,204);
INSERT INTO `Ticket` VALUES (406,3,'1.33','T64','G1','7',10923,204);
INSERT INTO `Ticket` VALUES (407,3,'1.33','T11','B1','2',164,205);
INSERT INTO `Ticket` VALUES (408,3,'1.33','T11','B2','2',165,205);
INSERT INTO `Ticket` VALUES (409,3,'1.33','T15','B2','1',1718,206);
INSERT INTO `Ticket` VALUES (410,3,'1.33','T15','B1','1',1717,206);
INSERT INTO `Ticket` VALUES (411,3,'1.33','T49','B1','2',8301,207);
INSERT INTO `Ticket` VALUES (412,3,'1.33','T49','B2','2',8302,207);
/*!40000 ALTER TABLE `Ticket` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `tickets_per_user_per_purchase`
--

DROP TABLE IF EXISTS `tickets_per_user_per_purchase`;
/*!50001 DROP VIEW IF EXISTS `tickets_per_user_per_purchase`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `tickets_per_user_per_purchase` AS SELECT 
 1 AS `user`,
 1 AS `movieId`,
 1 AS `movie`,
 1 AS `venue`,
 1 AS `secreenId`,
 1 AS `date`,
 1 AS `purchaseId`,
 1 AS `ticketId`,
 1 AS `seatId`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `Venues`
--

DROP TABLE IF EXISTS `Venues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Venues` (
  `venuesId` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_hungarian_ci DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_hungarian_ci DEFAULT NULL,
  `contact` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `venues_picture` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `screen_screenId` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `location_locationId` int DEFAULT NULL,
  PRIMARY KEY (`venuesId`),
  KEY `screenId_FK_idx` (`screen_screenId`),
  KEY `locationId_FK_idx` (`location_locationId`),
  CONSTRAINT `locationId_FK` FOREIGN KEY (`location_locationId`) REFERENCES `location` (`locationId`) ON UPDATE CASCADE,
  CONSTRAINT `screenId_FK` FOREIGN KEY (`screen_screenId`) REFERENCES `Screen` (`screenId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=295 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_hungarian_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Venues`
--

LOCK TABLES `Venues` WRITE;
/*!40000 ALTER TABLE `Venues` DISABLE KEYS */;
INSERT INTO `Venues` VALUES (2,'Művész Mozi','Budapest, Teréz krt. 30, 1066 Magyarország','Quentin Tarantino','/images/venues/muvesz_mozi.jpg','T2',6);
INSERT INTO `Venues` VALUES (10,'Corvin Mozi','Budapest, Corvin köz 1, 1082 Magyarország','Quentin Tarantino','/images/venues/corvin2_med.jpg','T3',3);
INSERT INTO `Venues` VALUES (11,'Cinema City Allee','Budapest, Allee bevásárlóközpont, Október huszonharmadika u. 8-10, 1117 Magyarország','Quentin Tarantino','/images/venues/cinemacity03.jpg','T4',10);
INSERT INTO `Venues` VALUES (12,'Művész Mozi','Budapest, Teréz krt. 30, 1066 Magyarország','Quentin Tarantino','/images/venues/muvesz_mozi.jpg','T5',6);
INSERT INTO `Venues` VALUES (21,'Müvész Mozi','Budapest, Teréz krt. 30, 1066 Magyarország','Quentin Tarantino','/images/venues/muvesz_mozi.jpg','T6',6);
INSERT INTO `Venues` VALUES (22,'Uránia Filmszínház','Budapest, Rákóczi út 21, 1088 Magyarország','Quentin Tarantino','/images/venues/urania_mozi.jpg','T7',2);
INSERT INTO `Venues` VALUES (24,'Uránia Filmszínház','Budapest, Rákóczi út 21, 1088 Magyarország','Quentin Tarantino','/images/venues/urania_mozi.jpg','T8',2);
INSERT INTO `Venues` VALUES (25,'Müvész Mozi','Budapest, Teréz krt. 30, 1066 Magyarország','Quentin Tarantino','/images/venues/muvesz_mozi.jpg','T9',6);
INSERT INTO `Venues` VALUES (26,'Cinema City Allee','Budapest, Allee bevásárlóközpont, Október huszonharmadika u. 8-10, 1117 Magyarország','ET','/images/venues/cinemacity03.jpg','T10',10);
INSERT INTO `Venues` VALUES (27,'Uránia Filmszínház','Budapest, Rákóczi út 21, 1088 Magyarország','Quentin Tarantino','/images/venues/urania_mozi.jpg','T11',2);
INSERT INTO `Venues` VALUES (32,'Corvin Mozi','Budapest, Corvin köz 1, 1082 Magyarország','Tim Roth','/images/venues/urania_mozi.jpg','T12',3);
INSERT INTO `Venues` VALUES (72,'Puskin Mozi','Budapest, Kossuth Lajos u. 18, 1053 Magyarország','Quentin Tarantino','/images/venues/puskin_mozi.jpg','T13',5);
INSERT INTO `Venues` VALUES (78,'Puskin Mozi','Budapest, Kossuth Lajos u. 18, 1053 Magyarország','Tim Roth','/images/venues/puskin_mozi.jpg','T14',5);
INSERT INTO `Venues` VALUES (80,'Puskin Mozi','Budapest, Kossuth Lajos u. 18, 1053 Magyarország','Tim Roth','/images/venues/puskin_mozi.jpg','T15',5);
INSERT INTO `Venues` VALUES (82,'Puskin Mozi','Budapest, Kossuth Lajos u. 18, 1053 Magyarország','Tim Roth','/images/venues/puskin_mozi.jpg','T16',5);
INSERT INTO `Venues` VALUES (84,'Puskin Mozi','Budapest, Kossuth Lajos u. 18, 1053 Magyarország','Tim Roth','/images/venues/puskin_mozi.jpg','T17',5);
INSERT INTO `Venues` VALUES (85,'Puskin Mozi','Budapest, Kossuth Lajos u. 18, 1053 Magyarország','Quentin Tarantino','/images/venues/puskin_mozi.jpg','T18',5);
INSERT INTO `Venues` VALUES (88,'Puskin Mozi','Budapest, Kossuth Lajos u. 18, 1053 Magyarország','Tim Roth','/images/venues/puskin_mozi.jpg','T19',5);
INSERT INTO `Venues` VALUES (89,'Corvin Mozi','Budapest, Corvin köz 1, 1082 Magyarország','Tim Roth','/images/venues/corvin2_med.jpg','T20',3);
INSERT INTO `Venues` VALUES (90,'Cinema City Campona','Budapest, Nagytétényi út 37-43, 1225 Magyarország','Tim Roth','/images/venues/campona-mozi.jpg','T21',7);
INSERT INTO `Venues` VALUES (93,'Cinema City Mom Park','Budapest, Alkotás u. 53, Magyarország','Tim Roth','/images/venues/MOM-mozi.jpg','T23',1);
INSERT INTO `Venues` VALUES (94,'Uránia Filmszínház','Budapest, Rákóczi út 21, 1088 Magyarország','Tim Roth','/images/venues/urania_mozi.jpg','T24',2);
INSERT INTO `Venues` VALUES (116,'Szimpla Kertmozi','Budapest, Kazinczy u. 14, 1075 Magyarország','Quentin Tarantino','/images/venues/szimpla_mozi.jpg','T27',11);
INSERT INTO `Venues` VALUES (117,'Szimpla Kertmozi','Budapest, Kazinczy u. 14, 1075 Magyarország','Tim Roth','/images/venues/szimpla_mozi.jpg','T28',11);
INSERT INTO `Venues` VALUES (118,'Corvin Mozi','Budapest, Corvin köz 1, 1082 Magyarország','Tim Roth','/images/venues/corvin2_med.jpg','T29',3);
INSERT INTO `Venues` VALUES (121,'Cinema City Campona','Budapest, Nagytétényi út 37-43, 1225 Magyarország','Tim Roth','/images/venues/campona-mozi.jpg','T30',7);
INSERT INTO `Venues` VALUES (122,'Cinema City Mom Park','Budapest, Alkotás u. 53, Magyarország','Tim Roth','/images/venues/MOM-mozi.jpg','T31',1);
INSERT INTO `Venues` VALUES (123,'Puskin Mozi','Budapest, Kossuth Lajos u. 18, 1053 Magyarország','Tim Roth','/images/venues/puskin_mozi.jpg','T32',5);
INSERT INTO `Venues` VALUES (149,'Corvin Mozi','Budapest, Corvin köz 1, 1082 Magyarország','Tim Roth','/images/venues/corvin2_med.jpg','T33',3);
INSERT INTO `Venues` VALUES (150,'Szimpla Kertmozi','Budapest, Kazinczy u. 14, 1075 Magyarország','Tim Roth','/images/venues/szimpla_mozi.jpg','T34',11);
INSERT INTO `Venues` VALUES (151,'Szimpla Kertmozi','Budapest, Kazinczy u. 14, 1075 Magyarország','Tim Roth','/images/venues/szimpla_mozi.jpg','T35',11);
INSERT INTO `Venues` VALUES (153,'Corvin Mozi','Budapest, Corvin köz 1, 1082 Magyarország','Tim Roth','/images/venues/corvin2_med.jpg','T39',3);
INSERT INTO `Venues` VALUES (154,'Corvin Mozi','Budapest, Corvin köz 1, 1082 Magyarország','Tim Roth','/images/venues/corvin2_med.jpg','T40',3);
INSERT INTO `Venues` VALUES (155,'Puskin Mozi','Budapest, Kossuth Lajos u. 18, 1053 Magyarország','Tim Roth','/images/venues/puskin_mozi.jpg','T41',5);
INSERT INTO `Venues` VALUES (156,'Cinema City Allee','Budapest, Allee bevásárlóközpont, Október huszonharmadika u. 8-10, 1117 Magyarország','Tim Roth','/images/venues/cinemacity03.jpg','T42',10);
INSERT INTO `Venues` VALUES (159,'Palace Mammut','Budapest, Lövőház u. 2-6, 1024 Magyarország','Tim Roth','/images/venues/mammut-mozi.jpg','T45',9);
INSERT INTO `Venues` VALUES (160,'Örökmozgó Filmmúzeum','Budapest, Erzsébet krt. 39, 1074 Magyarország','Tim Roth','','T46',12);
INSERT INTO `Venues` VALUES (162,'Örökmozgó Filmmúzeum','Budapest, Erzsébet krt. 39, 1074 Magyarország','Tim Roth','','T47',12);
INSERT INTO `Venues` VALUES (167,'Uránia Filmszínház','Budapest, Rákóczi út 21, 1088 Magyarország','Tim Roth','/images/venues/urania_mozi.jpg','T48',2);
INSERT INTO `Venues` VALUES (204,'Cinema City Allee','Budapest, Allee bevásárlóközpont, Október huszonharmadika u. 8-10, 1117 Magyarország','Tim Roth','/images/venues/cinemacity03.jpg','T49',10);
INSERT INTO `Venues` VALUES (205,'Cinema City Allee','Budapest, Allee bevásárlóközpont, Október huszonharmadika u. 8-10, 1117 Magyarország','Tim Roth','/images/venues/cinemacity03.jpg','T50',10);
INSERT INTO `Venues` VALUES (206,'Cinema City Mom Park','Budapest, Alkotás u. 53, Magyarország','Tim Roth','/images/venues/MOM-mozi.jpg','T51',1);
INSERT INTO `Venues` VALUES (237,'Palace Mammut','Budapest, Lövőház u. 2-6, 1024 Magyarország','Quentin Tarantino','/images/venues/mammut-mozi.jpg','T52',9);
INSERT INTO `Venues` VALUES (238,'Palace Mammut','Budapest, Lövőház u. 2-6, 1024 Magyarország','Quentin Tarantino','/images/venues/mammut-mozi.jpg','T53',9);
INSERT INTO `Venues` VALUES (239,'Cinema City Allee','Budapest, Allee bevásárlóközpont, Október huszonharmadika u. 8-10, 1117 Magyarország','Tim Roth','/images/venues/cinemacity03.jpg','T54',10);
INSERT INTO `Venues` VALUES (242,'Palace Mammut','Budapest, Lövőház u. 2-6, 1024 Magyarország','Tim Roth','/images/venues/mammut-mozi.jpg','T57',9);
INSERT INTO `Venues` VALUES (282,'Uránia Filmszínház','Budapest, Rákóczi út 21, 1088 Magyarország','Quentin Tarantino','/images/venues/urania_mozi.jpg','T58',2);
INSERT INTO `Venues` VALUES (286,'Uránia Filmszínház','Budapest, Rákóczi út 21, 1088 Magyarország','Quentin Tarantino','/images/venues/urania_mozi.jpg','T59',2);
INSERT INTO `Venues` VALUES (287,'Uránia Filmszínház','Budapest, Rákóczi út 21, 1088 Magyarország','Tim Roth','/images/venues/urania_mozi.jpg','T60',2);
INSERT INTO `Venues` VALUES (288,'Szimpla Kertmozi','Budapest, Kazinczy u. 14, 1075 Magyarország','Tim Roth','/images/venues/szimpla_mozi.jpg','T61',11);
INSERT INTO `Venues` VALUES (289,'Szimpla Kertmozi','Budapest, Kazinczy u. 14, 1075 Magyarország','Tim Roth','/images/venues/szimpla_mozi.jpg','T62',11);
INSERT INTO `Venues` VALUES (291,'Uránia Filmszínház','Budapest, Rákóczi út 21, 1088 Magyarország','Tim Roth','/images/venues/urania_mozi.jpg','T63',2);
INSERT INTO `Venues` VALUES (293,'Cinema City Allee','Budapest, Allee bevásárlóközpont, Október huszonharmadika u. 8-10, 1117 Magyarország','Tim Roth','/images/venues/cinemacity03.jpg','T64',10);
INSERT INTO `Venues` VALUES (294,'Művész Mozi','Budapest, Teréz krt. 30, 1066 Magyarország','Tim Roth','/images/venues/muvesz_mozi.jpg','T65',6);
/*!40000 ALTER TABLE `Venues` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'book'
--

--
-- Dumping routines for database 'book'
--

--
-- Current Database: `login_`
--

USE `login_`;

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
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `user_on_devices` AS select `logins`.`user` AS `user`,`logins`.`uuid` AS `uuid`,`logins`.`email` AS `email`,`vouchers`.`voucher_` AS `voucher`,`device_states`.`deviceId` AS `deviceId`,`device_states`.`state` AS `state`,`device_states`.`SessionID` AS `sessionID`,`device_states`.`TIME_` AS `Time` from ((`logins` join `vouchers` on((`logins`.`uuid` = `vouchers`.`uuid`))) join `device_states` on((`logins`.`uuid` = `device_states`.`uuid`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Current Database: `book`
--

USE `book`;

--
-- Final view structure for view `seats_per_screen_on_venue`
--

/*!50001 DROP VIEW IF EXISTS `seats_per_screen_on_venue`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb3 */;
/*!50001 SET character_set_results     = utf8mb3 */;
/*!50001 SET collation_connection      = utf8mb3_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `seats_per_screen_on_venue` AS select `movie`.`movieId` AS `movieId`,`movie`.`name` AS `movie`,`venues`.`name` AS `venue`,`screen`.`screenId` AS `secreenId`,`screeningdates`.`screeningDate` AS `date`,`seats`.`seatId` AS `seatId`,`seats`.`seatNumber` AS `seatNumber` from ((((`movie` join `screen` on((`screen`.`movie_movieId` = `movie`.`movieId`))) join `screeningdates` on((`screeningdates`.`screeningDatesId` = `screen`.`screeningdates_screeningDatesId`))) join `seats` on((`seats`.`screen_screenId` = `screen`.`screenId`))) join `venues` on((`venues`.`screen_screenId` = `screen`.`screenId`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `tickets_per_user_per_purchase`
--

/*!50001 DROP VIEW IF EXISTS `tickets_per_user_per_purchase`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb3 */;
/*!50001 SET character_set_results     = utf8mb3 */;
/*!50001 SET collation_connection      = utf8mb3_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `tickets_per_user_per_purchase` AS select `purchase`.`uuid` AS `user`,`movie`.`movieId` AS `movieId`,`movie`.`name` AS `movie`,`venues`.`name` AS `venue`,`screen`.`screenId` AS `secreenId`,`screeningdates`.`screeningDate` AS `date`,`purchase`.`purchaseId` AS `purchaseId`,`ticket`.`ticketId` AS `ticketId`,`seats`.`seatId` AS `seatId` from ((((((`movie` join `screen` on((`screen`.`movie_movieId` = `movie`.`movieId`))) join `screeningdates` on((`screeningdates`.`screeningDatesId` = `screen`.`screeningdates_screeningDatesId`))) join `ticket` on((`ticket`.`screen_screenId` = `screen`.`screenId`))) join `purchase` on((`purchase`.`purchaseId` = `ticket`.`purchase_purchaseId`))) join `seats` on((`seats`.`seatId` = `ticket`.`seats_seatId`))) join `venues` on((`venues`.`screen_screenId` = `screen`.`screenId`))) */;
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

-- Dump completed on 2026-12-15 21:21:20
