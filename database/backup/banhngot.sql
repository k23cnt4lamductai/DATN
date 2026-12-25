CREATE DATABASE  IF NOT EXISTS `banhngot` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `banhngot`;
-- MySQL dump 10.13  Distrib 8.0.34, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: banhngot
-- ------------------------------------------------------
-- Server version	8.0.35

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
-- Table structure for table `accounts_profile`
--

DROP TABLE IF EXISTS `accounts_profile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts_profile` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `birth_date` date DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `accounts_profile_user_id_49a85d32_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts_profile`
--

LOCK TABLES `accounts_profile` WRITE;
/*!40000 ALTER TABLE `accounts_profile` DISABLE KEYS */;
INSERT INTO `accounts_profile` VALUES (1,'','',NULL,3),(2,'','',NULL,1),(3,'0963715069','42 yên lãng','2005-09-18',4),(4,'0338962005','54 đình xuyên','2005-09-26',2),(5,'0915881399','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội',NULL,5),(6,'0987168976','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội',NULL,6),(7,'0987663440','12 Nguyễn Chí Thanh, Láng Thượng, Đống Đa, Hà Nội','2026-11-29',7),(8,'0971475136','88 Lê Văn Lương, Nhân Chính, Thanh Xuân, Hà Nội',NULL,8),(9,'0922948662','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội',NULL,9),(10,'0918603208','12 Nguyễn Chí Thanh, Láng Thượng, Đống Đa, Hà Nội',NULL,10),(11,'0975682052','9 Phạm Hùng, Mễ Trì, Nam Từ Liêm, Hà Nội',NULL,11),(12,'0906460013','12 Nguyễn Chí Thanh, Láng Thượng, Đống Đa, Hà Nội',NULL,12),(13,'0914659085','27 Hoàng Quốc Việt, Nghĩa Tân, Cầu Giấy, Hà Nội',NULL,13),(14,'0906925666','27 Hoàng Quốc Việt, Nghĩa Tân, Cầu Giấy, Hà Nội',NULL,14),(15,'0945355778','21 Nguyễn Trãi, Thượng Đình, Thanh Xuân, Hà Nội',NULL,15),(16,'0928112658','103 Kim Mã, Ngọc Khánh, Ba Đình, Hà Nội',NULL,16),(17,'0905154382','34 Tây Sơn, Quang Trung, Đống Đa, Hà Nội','2026-11-28',17);
/*!40000 ALTER TABLE `accounts_profile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
INSERT INTO `auth_group` VALUES (1,'Nhân viên');
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
INSERT INTO `auth_group_permissions` VALUES (1,1,25),(2,1,26),(3,1,28),(4,1,29),(5,1,30),(6,1,32),(7,1,33),(8,1,34),(9,1,36),(10,1,37),(11,1,38),(12,1,40),(13,1,41),(14,1,42),(15,1,44),(16,1,45),(17,1,46),(18,1,48),(19,1,49),(20,1,50),(21,1,52),(22,1,53),(23,1,54),(24,1,56),(25,1,57),(26,1,58),(27,1,60),(28,1,61),(29,1,62),(30,1,64),(31,1,65),(32,1,66),(33,1,68),(34,1,69),(35,1,70),(36,1,72),(37,1,73),(38,1,74),(39,1,76),(40,1,81),(41,1,82),(42,1,84),(43,1,85),(44,1,86),(45,1,88),(46,1,89),(47,1,90),(48,1,92),(56,1,93),(57,1,94),(49,1,96),(50,1,97),(51,1,98),(52,1,100),(53,1,101),(54,1,102),(55,1,104);
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=105 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',2,'add_permission'),(6,'Can change permission',2,'change_permission'),(7,'Can delete permission',2,'delete_permission'),(8,'Can view permission',2,'view_permission'),(9,'Can add group',3,'add_group'),(10,'Can change group',3,'change_group'),(11,'Can delete group',3,'delete_group'),(12,'Can view group',3,'view_group'),(13,'Can add user',4,'add_user'),(14,'Can change user',4,'change_user'),(15,'Can delete user',4,'delete_user'),(16,'Can view user',4,'view_user'),(17,'Can add content type',5,'add_contenttype'),(18,'Can change content type',5,'change_contenttype'),(19,'Can delete content type',5,'delete_contenttype'),(20,'Can view content type',5,'view_contenttype'),(21,'Can add session',6,'add_session'),(22,'Can change session',6,'change_session'),(23,'Can delete session',6,'delete_session'),(24,'Can view session',6,'view_session'),(25,'Can add Danh mục',7,'add_category'),(26,'Can change Danh mục',7,'change_category'),(27,'Can delete Danh mục',7,'delete_category'),(28,'Can view Danh mục',7,'view_category'),(29,'Can add Sản phẩm',8,'add_product'),(30,'Can change Sản phẩm',8,'change_product'),(31,'Can delete Sản phẩm',8,'delete_product'),(32,'Can view Sản phẩm',8,'view_product'),(33,'Can add Đơn hàng',9,'add_order'),(34,'Can change Đơn hàng',9,'change_order'),(35,'Can delete Đơn hàng',9,'delete_order'),(36,'Can view Đơn hàng',9,'view_order'),(37,'Can add Chi tiết đơn hàng',10,'add_orderitem'),(38,'Can change Chi tiết đơn hàng',10,'change_orderitem'),(39,'Can delete Chi tiết đơn hàng',10,'delete_orderitem'),(40,'Can view Chi tiết đơn hàng',10,'view_orderitem'),(41,'Can add Đánh giá',11,'add_review'),(42,'Can change Đánh giá',11,'change_review'),(43,'Can delete Đánh giá',11,'delete_review'),(44,'Can view Đánh giá',11,'view_review'),(45,'Can add ingredient',12,'add_ingredient'),(46,'Can change ingredient',12,'change_ingredient'),(47,'Can delete ingredient',12,'delete_ingredient'),(48,'Can view ingredient',12,'view_ingredient'),(49,'Can add store',13,'add_store'),(50,'Can change store',13,'change_store'),(51,'Can delete store',13,'delete_store'),(52,'Can view store',13,'view_store'),(53,'Can add store product',14,'add_storeproduct'),(54,'Can change store product',14,'change_storeproduct'),(55,'Can delete store product',14,'delete_storeproduct'),(56,'Can view store product',14,'view_storeproduct'),(57,'Can add product ingredient',15,'add_productingredient'),(58,'Can change product ingredient',15,'change_productingredient'),(59,'Can delete product ingredient',15,'delete_productingredient'),(60,'Can view product ingredient',15,'view_productingredient'),(61,'Can add Chi nhánh',16,'add_branch'),(62,'Can change Chi nhánh',16,'change_branch'),(63,'Can delete Chi nhánh',16,'delete_branch'),(64,'Can view Chi nhánh',16,'view_branch'),(65,'Can add Bài viết',17,'add_article'),(66,'Can change Bài viết',17,'change_article'),(67,'Can delete Bài viết',17,'delete_article'),(68,'Can view Bài viết',17,'view_article'),(69,'Can add Tin tuyển dụng',18,'add_jobposting'),(70,'Can change Tin tuyển dụng',18,'change_jobposting'),(71,'Can delete Tin tuyển dụng',18,'delete_jobposting'),(72,'Can view Tin tuyển dụng',18,'view_jobposting'),(73,'Can add Hồ sơ ứng tuyển',19,'add_jobapplication'),(74,'Can change Hồ sơ ứng tuyển',19,'change_jobapplication'),(75,'Can delete Hồ sơ ứng tuyển',19,'delete_jobapplication'),(76,'Can view Hồ sơ ứng tuyển',19,'view_jobapplication'),(77,'Can add Thông tin cá nhân',20,'add_profile'),(78,'Can change Thông tin cá nhân',20,'change_profile'),(79,'Can delete Thông tin cá nhân',20,'delete_profile'),(80,'Can view Thông tin cá nhân',20,'view_profile'),(81,'Can add Sản phẩm yêu thích',21,'add_wishlist'),(82,'Can change Sản phẩm yêu thích',21,'change_wishlist'),(83,'Can delete Sản phẩm yêu thích',21,'delete_wishlist'),(84,'Can view Sản phẩm yêu thích',21,'view_wishlist'),(85,'Can add Người đăng ký nhận tin',22,'add_subscriber'),(86,'Can change Người đăng ký nhận tin',22,'change_subscriber'),(87,'Can delete Người đăng ký nhận tin',22,'delete_subscriber'),(88,'Can view Người đăng ký nhận tin',22,'view_subscriber'),(89,'Can add Mã giảm giá',23,'add_coupon'),(90,'Can change Mã giảm giá',23,'change_coupon'),(91,'Can delete Mã giảm giá',23,'delete_coupon'),(92,'Can view Mã giảm giá',23,'view_coupon'),(93,'Can add Yêu cầu bánh theo sở thích',24,'add_customrequest'),(94,'Can change Yêu cầu bánh theo sở thích',24,'change_customrequest'),(95,'Can delete Yêu cầu bánh theo sở thích',24,'delete_customrequest'),(96,'Can view Yêu cầu bánh theo sở thích',24,'view_customrequest'),(97,'Can add ảnh mẫu',25,'add_customrequestimage'),(98,'Can change ảnh mẫu',25,'change_customrequestimage'),(99,'Can delete ảnh mẫu',25,'delete_customrequestimage'),(100,'Can view ảnh mẫu',25,'view_customrequestimage'),(101,'Can add Cỡ bánh',26,'add_productsize'),(102,'Can change Cỡ bánh',26,'change_productsize'),(103,'Can delete Cỡ bánh',26,'delete_productsize'),(104,'Can view Cỡ bánh',26,'view_productsize');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES (1,'pbkdf2_sha256$1000000$EKNPWYtDIiahLEvkUKvKgB$M0VM+Q9yEK+MdCQo5pAxkAN2/QXriCUMJ/Zk3pfDCL0=','2026-12-19 08:52:46.200759',1,'Admin','','','',1,1,'2026-10-13 09:31:03.000000'),(2,'pbkdf2_sha256$1000000$vIu9L4ntOrPUcQuDjHLtAK$/tugDUBYw7yepHXMf9AadkrtOG5UOKc/M0tuGdvpaXw=','2026-12-01 05:38:14.914605',1,'TàiTZ','Lâm Đức Tài','','lamductai2005@gmail.com',1,1,'2026-11-09 06:41:46.141217'),(3,'pbkdf2_sha256$1000000$JDkEXwbPModL6uMivXJV9z$xW7DduBMeQT0z8j5j3oiGrOMHvMrWcS59MR0dH0kPD0=','2026-12-06 03:50:48.717743',0,'Tùng34','Trần Thanh Tùng','','tung123@gmail.com',0,1,'2026-11-15 07:07:51.716272'),(4,'pbkdf2_sha256$1000000$EZSrCler9mV5LZAGUQv2rk$kn8zaZzMNhrk6LVnaHnUEix1FmG2oSIIYuRlBPgFv1M=','2026-12-10 07:49:17.472909',0,'KhánhTB','Nguyễn Văn Khánh','','khanh123@gmai.com',0,1,'2026-11-18 13:04:09.332317'),(5,'pbkdf2_sha256$1000000$Qe6LbBDu2FvCwFTs3LKTu2$AF8D75XOrSWP3Up7fj1kCn6CpQpPNgxNVrfu/aR8Mts=','2026-12-10 07:52:59.001583',0,'khach01','Nguyễn Văn','An','khach01@example.com',0,1,'2026-11-21 10:31:47.992296'),(6,'pbkdf2_sha256$1000000$b5pv87TwNd2SDdSWfZR1uF$NQLUU0vvT4Y+gaVY0Kq7Gu0MBRLUSsV3GxINcLSApcI=',NULL,0,'khach02','Trần Thị','Bình','khach02@example.com',0,1,'2026-11-21 10:31:48.002229'),(7,'pbkdf2_sha256$1000000$DrTu6UZ6LWFLjHAvZezrAa$YF2UIVCeYRYh5n+bb9bGEfB4LyEv1tHjrBEmDJr6o6A=','2026-12-03 03:42:57.026417',0,'khach03','Lê Minh Khang','Hoàng','minhkhang123@gmail.com',0,1,'2026-11-21 10:31:48.012064'),(8,'pbkdf2_sha256$1000000$geW9Kod9PEMVqxFx9srRcT$ZVbdb5dZaiIea2+vJLOr+7k30DzsduyCMz0RrYe/8Wk=',NULL,0,'khach04','Phạm Thu','Hà','khach04@example.com',0,1,'2026-11-21 10:31:48.021684'),(9,'pbkdf2_sha256$1000000$9LxD8cCJOpqZhGc7Z3oL8u$7XJjauipwezT5/U3zIqehLQtGIrfMYzBegTEyXZOQwQ=','2026-12-08 07:11:31.949932',0,'khach05','Đỗ Quốc','Bảo','khach05@example.com',0,1,'2026-11-21 10:31:48.031195'),(10,'pbkdf2_sha256$1000000$sHm2u16PJDdIEPipjEjXZw$fddPat7zTXv76S2E7/VnJfLeg+eLfqvPi1ZcjQyPhnY=',NULL,0,'khach06','Vũ Ngọc','Mai','khach06@example.com',0,1,'2026-11-21 10:31:48.040685'),(11,'pbkdf2_sha256$1000000$wLOVHLxv8UWQ6ilLCRZ5NW$s3SadUX1ELSS0bOgh51DZFWcGgbVyK28oHpn30cmcJw=',NULL,0,'khach07','Hoàng Đức','Long','khach07@example.com',0,1,'2026-11-21 10:31:48.050888'),(12,'pbkdf2_sha256$1000000$uBQ2ntW9di90WY8h4y4rue$leSn6pYRMqNWj+tfwSPWFyQubBN7h3RopuGV3s8Ckxs=',NULL,0,'nguyenminhanh','Nguyễn Minh Anh','','minhanh@example.com',0,1,'2026-11-21 11:07:36.250023'),(13,'pbkdf2_sha256$1000000$7trQGH7iRQcqwnUwGP9Tju$OnDCAxOsiZXn/AwKhSOwVlT76OX3XkmjBpytvdGyvaE=',NULL,0,'tranquanghuy','Trần Quang Huy','','quanghuy@example.com',0,1,'2026-11-21 11:07:36.471745'),(14,'pbkdf2_sha256$1000000$pXil8IINYazsSdHVIQFY1S$50BRUHszBoiT0TOzL47cyAe9AYBHKkhm6wy/mc4uKfA=',NULL,0,'lethuhang','Lê Thu Hằng','','thuhang@example.com',0,1,'2026-11-21 11:07:36.765925'),(15,'pbkdf2_sha256$1000000$dbCKiL2QWacSfUvjgooZuT$qTiotAEzUQ+E5UQRmUGEsFQh5A4Q/xDgOjHUQddlBpo=',NULL,0,'phamducthang','Phạm Đức Thắng','','ducthang@example.com',0,1,'2026-11-21 11:07:36.985278'),(16,'pbkdf2_sha256$1000000$bD8bYvmsRYTTEYApWv2ccP$+kqWLNyDNt3wrYHKt3iZhe5A5Owm19p7YRYUfqpXNSQ=',NULL,0,'vuhoanglan','Vũ Hoàng Lan','','hoanglan@example.com',0,1,'2026-11-21 11:07:37.259350'),(17,'pbkdf2_sha256$1000000$EMbsq6TIefjIWL2ZwsZ2Se$ylSXqma6IPnMDiJx4w1CxiR0QQ3ag7vTS0+XN062JOo=',NULL,0,'dothanhtung','Đỗ Thanh Tùng','','thanhtung@example.com',0,1,'2026-11-21 11:07:37.470692');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `content_article`
--

DROP TABLE IF EXISTS `content_article`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `content_article` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(220) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kind` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `summary` varchar(300) COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_published` tinyint(1) NOT NULL,
  `published_at` datetime(6) NOT NULL,
  `promo_ends` date DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `content_article`
--

LOCK TABLES `content_article` WRITE;
/*!40000 ALTER TABLE `content_article` DISABLE KEYS */;
INSERT INTO `content_article` VALUES (3,'Vì sao bánh tươi nên dùng trong ngày?','vi-sao-banh-tuoi-nen-dung-trong-ngay','news','Bánh làm từ bơ, sữa và kem tươi ngon nhất khi dùng sớm sau khi ra lò.','Bánh của Tài Bakery không dùng chất bảo quản, vì vậy hương vị và độ mềm ngon nhất trong ngày đầu tiên.\r\n\r\nBạn nên bảo quản bánh kem trong ngăn mát tủ lạnh và dùng trong vòng hai ngày. Các loại bánh mì ngọt có thể để ở nhiệt độ phòng nơi khô ráo.','articles/Vì_sao_bánh_tươi_nên_dùng_trong_ngày.png',1,'2026-11-03 06:20:00.000000',NULL,'2026-11-23 06:20:26.821892','2026-12-07 14:03:44.265070'),(4,'Giảm 15% bánh kem trong tháng 12','giam-15-banh-kem-trong-thang-12','promo','Ưu đãi dành cho tất cả các loại bánh kem khi đặt hàng trên website.','Trong suốt tháng 12, Tài Bakery giảm 15% cho các loại bánh kem khi đặt hàng trực tuyến.\r\n\r\nƯu đãi áp dụng cho mọi chi nhánh và không áp dụng đồng thời với chương trình khác.\r\n\r\nĐặt bánh ngay để nhận ưu đãi.','articles/Khuyến_mãi_bánh_kem_tháng_12.png',1,'2026-11-22 06:20:00.000000','2026-12-31','2026-11-23 06:20:26.824111','2026-12-07 13:59:20.604157'),(5,'Mua 2 tặng 1 cookie socola chip cuối tuần','mua-2-tang-1-cookie-socola-chip-cuoi-tuan','promo','Cuối tuần ngọt ngào hơn với ưu đãi mua 2 tặng 1 dành cho cookie.','Vào thứ Bảy và Chủ nhật hằng tuần, mua 2 hộp cookie socola chip bạn sẽ được tặng thêm 1 hộp.\r\n\r\nSố lượng ưu đãi có hạn mỗi ngày, vì vậy bạn nên đặt sớm.','articles/Mua_2_tặng_1_cookie_socola_chip_cuối_tuần.png',1,'2026-11-21 06:20:00.000000','2026-12-13','2026-11-23 06:20:26.826415','2026-12-07 14:02:42.973571');
/*!40000 ALTER TABLE `content_article` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `content_jobapplication`
--

DROP TABLE IF EXISTS `content_jobapplication`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `content_jobapplication` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `full_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_handled` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `job_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `content_jobapplication_job_id_9b6a4638_fk_content_jobposting_id` (`job_id`),
  CONSTRAINT `content_jobapplication_job_id_9b6a4638_fk_content_jobposting_id` FOREIGN KEY (`job_id`) REFERENCES `content_jobposting` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `content_jobapplication`
--

LOCK TABLES `content_jobapplication` WRITE;
/*!40000 ALTER TABLE `content_jobapplication` DISABLE KEYS */;
INSERT INTO `content_jobapplication` VALUES (1,'Nguyễn Thị Lan Anh','0912345601','lananh.nguyen@example.com','Em tốt nghiệp ngành Công nghệ thực phẩm, đã có 1 năm làm bánh tại một tiệm ở Cầu Giấy. Em đi làm được ngay và có thể nhận ca sáng sớm.',1,'2026-11-23 06:32:49.100698',1),(2,'Trần Minh Quân','0912345602','minhquan.tran@example.com','Em là sinh viên năm cuối, muốn tìm việc bán thời gian buổi tối và cuối tuần. Em giao tiếp tốt, quen làm việc nhóm và học nhanh.',1,'2026-11-25 03:32:49.100698',2),(3,'Lê Thu Trang','0912345603','thutrang.le@example.com','Em có 2 năm kinh nghiệm bán hàng tại cửa hàng bánh kẹo, quen với thu ngân và tư vấn khách. Mong được làm việc ở môi trường thân thiện.',1,'2026-11-28 00:32:49.100698',3),(4,'Phạm Quốc Huy','0912345604','quochuy.pham@example.com','Em từng học lớp làm bánh 6 tháng và thực tập tại một tiệm bánh ở Đống Đa. Em mong được học hỏi thêm và gắn bó lâu dài.',1,'2026-11-29 21:32:49.100698',4),(5,'Đỗ Ngọc Mai','0912345605','ngocmai.do@example.com','Em có kinh nghiệm chạy bàn và giao hàng tại quán cà phê. Em có xe máy riêng, thuộc đường nội thành Hà Nội.',1,'2026-11-26 04:32:49.100698',1),(6,'Vũ Hoàng Nam','0912345606','hoangnam.vu@example.com','Em muốn ứng tuyển vị trí này vì yêu thích nghề làm bánh. Hiện em đang học nghề, có thể làm việc từ thứ Hai đến thứ Sáu.',1,'2026-12-02 01:32:49.100698',2),(7,'Hoàng Thanh Hà','0912345607','thanhha.hoang@example.com','Em tốt nghiệp trung cấp nấu ăn, từng làm phụ bếp bánh 8 tháng. Em chăm chỉ, cẩn thận và giữ vệ sinh tốt.',1,'2026-12-02 22:32:49.100698',3),(8,'Bùi Đức Anh','0912345608','ducanh.bui@example.com','Em có kỹ năng chụp ảnh, thiết kế cơ bản và hay đăng bài giới thiệu bánh lên mạng xã hội. Em mong góp sức vào việc quảng bá thương hiệu.',1,'2026-12-04 05:32:49.100698',4),(9,'Mai Bình An','0963715069','lamductai2005@gmail.com','',1,'2026-12-05 06:54:45.667913',1);
/*!40000 ALTER TABLE `content_jobapplication` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `content_jobposting`
--

DROP TABLE IF EXISTS `content_jobposting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `content_jobposting` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(170) COLLATE utf8mb4_unicode_ci NOT NULL,
  `job_type` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `headcount` smallint unsigned NOT NULL,
  `salary` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `requirements` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `benefits` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `deadline` date DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `branch_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `content_jobposting_branch_id_3c240c79_fk_stores_branch_id` (`branch_id`),
  CONSTRAINT `content_jobposting_branch_id_3c240c79_fk_stores_branch_id` FOREIGN KEY (`branch_id`) REFERENCES `stores_branch` (`id`),
  CONSTRAINT `content_jobposting_chk_1` CHECK ((`headcount` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `content_jobposting`
--

LOCK TABLES `content_jobposting` WRITE;
/*!40000 ALTER TABLE `content_jobposting` DISABLE KEYS */;
INSERT INTO `content_jobposting` VALUES (1,'Nhân viên bán hàng','nhan-vien-ban-hang','full',2,'7 – 9 triệu đồng/tháng','Tư vấn và bán bánh tại quầy, giữ gìn quầy bánh gọn gàng, thu ngân và chăm sóc khách hàng.','Giao tiếp tốt, thân thiện, nhanh nhẹn\nƯu tiên có kinh nghiệm bán hàng ngành thực phẩm\nLàm việc theo ca, có thể đứng quầy lâu','Lương cứng cộng thưởng doanh số\nĐược đào tạo kiến thức về sản phẩm\nĂn ca và bánh tặng cuối ngày','2026-12-23',1,'2026-11-23 06:20:26.838375',1),(2,'Thợ làm bánh','tho-lam-banh','full',3,'10 – 15 triệu đồng/tháng','Chuẩn bị nguyên liệu, nướng bánh và trang trí bánh theo công thức của tiệm, giữ vệ sinh khu bếp.','Có kinh nghiệm làm bánh hoặc đã học nghề làm bánh\r\nTỉ mỉ, đúng giờ, chịu khó\r\nSẵn sàng làm ca sáng sớm','Thu nhập theo tay nghề\r\nĐược học thêm công thức mới\r\nBảo hiểm theo quy định','2027-01-07',1,'2026-11-23 06:20:26.840679',2),(3,'Nhân viên giao hàng','nhan-vien-giao-hang','part',2,'25.000đ/giờ + thưởng chuyến','Nhận bánh đã đóng gói và giao tận nơi cho khách đúng giờ, giữ bánh nguyên vẹn.','Có xe máy và bằng lái hợp lệ\nRành đường khu vực nội thành\nTrung thực, đúng hẹn','Giờ làm linh hoạt\nHỗ trợ xăng xe\nThưởng theo số chuyến giao','2026-12-13',1,'2026-11-23 06:20:26.842807',4),(4,'Thực tập sinh Marketing','thuc-tap-sinh-marketing','intern',1,'Thỏa thuận','Hỗ trợ chụp ảnh sản phẩm, viết nội dung bài đăng và cập nhật tin tức, khuyến mại cho website và mạng xã hội.','Sinh viên năm 3 – 4 ngành Marketing, Truyền thông hoặc liên quan\r\nBiết chụp và chỉnh ảnh cơ bản\r\nViết lách tốt','Được hướng dẫn trực tiếp\r\nCó giấy xác nhận thực tập\r\nƯu tiên nhận chính thức sau thực tập','2026-12-18',1,'2026-11-23 06:20:26.845110',3);
/*!40000 ALTER TABLE `content_jobposting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext COLLATE utf8mb4_unicode_ci,
  `object_repr` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=220 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
INSERT INTO `django_admin_log` VALUES (1,'2026-11-09 06:46:11.296941','11','bánh cupcake',1,'[{\"added\": {}}]',8,1),(2,'2026-11-09 06:46:46.111896','11','bánh cupcake',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(3,'2026-11-09 06:48:51.307963','11','bánh cupcake',2,'[{\"changed\": {\"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',8,1),(4,'2026-11-09 06:49:11.063825','11','bánh cupcake',2,'[{\"changed\": {\"fields\": [\"Gi\\u00e1 (VN\\u0110)\"]}}]',8,1),(5,'2026-11-09 06:50:53.901712','1','Bánh trái cây',2,'[{\"changed\": {\"fields\": [\"T\\u00ean danh m\\u1ee5c\"]}}]',7,1),(6,'2026-11-12 06:30:55.065629','1','Admin',2,'[{\"changed\": {\"fields\": [\"Username\"]}}]',4,1),(7,'2026-11-12 06:50:39.343532','1','Đơn #1 - Tuấn',2,'[{\"changed\": {\"fields\": [\"Tr\\u1ea1ng th\\u00e1i\"]}}]',9,1),(8,'2026-11-12 06:51:32.289952','1','Đơn #1 - Tuấn',3,'',9,1),(9,'2026-11-15 07:00:00.753272','3','Đơn #3 - Lâm Đức Tài',2,'[{\"changed\": {\"fields\": [\"Tr\\u1ea1ng th\\u00e1i\"]}}]',9,1),(10,'2026-11-15 07:00:00.760618','2','Đơn #2 - Lâm Đức Tài',2,'[{\"changed\": {\"fields\": [\"Tr\\u1ea1ng th\\u00e1i\"]}}]',9,1),(11,'2026-11-15 07:09:36.405047','4','Đơn #4 - Trần Thanh Tùng',2,'[{\"changed\": {\"fields\": [\"Tr\\u1ea1ng th\\u00e1i\"]}}]',9,1),(12,'2026-11-15 07:09:58.470300','4','Đơn #4 - Trần Thanh Tùng',2,'[{\"changed\": {\"fields\": [\"Tr\\u1ea1ng th\\u00e1i\"]}}]',9,1),(13,'2026-11-17 05:52:44.806414','4','Đơn #4 - Trần Thanh Tùng',2,'Đổi trạng thái sang Hoàn thành',9,1),(14,'2026-11-17 05:55:23.495221','1','bánh cam',2,'[{\"changed\": {\"fields\": [\"Gi\\u00e1 (VN\\u0110)\"]}}]',8,1),(15,'2026-11-17 05:55:31.989987','2','Bánh kem dâu tây',2,'[{\"changed\": {\"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',8,1),(16,'2026-11-17 06:02:15.508028','3','Đơn #3 - Lâm Đức Tài',3,'',9,1),(17,'2026-11-17 06:03:00.912825','11','bánh cupcake',2,'[{\"changed\": {\"fields\": [\"Gi\\u00e1 (VN\\u0110)\"]}}]',8,1),(18,'2026-11-17 06:03:13.292058','11','Bánh cupcake',2,'[{\"changed\": {\"fields\": [\"T\\u00ean b\\u00e1nh\"]}}]',8,1),(19,'2026-11-17 06:03:25.029834','1','Bánh cam',2,'[{\"changed\": {\"fields\": [\"T\\u00ean b\\u00e1nh\"]}}]',8,1),(20,'2026-11-17 06:03:33.156140','2','Bánh kem dâu tây',2,'[{\"changed\": {\"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',8,1),(21,'2026-11-18 10:13:37.004736','11','Bánh cupcake',2,'[{\"changed\": {\"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',8,1),(22,'2026-11-19 06:36:28.200063','2','Bánh kem dâu tây',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(23,'2026-11-19 06:36:37.125214','3','Bánh kem socola',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(24,'2026-11-19 06:36:45.030999','4','Bánh kem trà xanh',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(25,'2026-11-19 06:36:53.494480','8','Cupcake red velvet',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(26,'2026-11-19 06:39:13.161229','5','Đơn #5 - Nguyễn Văn Khánh',2,'Đổi trạng thái sang Đã xác nhận',9,1),(27,'2026-11-19 06:40:07.444185','5','Đơn #5 - Nguyễn Văn Khánh',2,'Đổi trạng thái sang Đang giao',9,1),(28,'2026-11-19 06:40:11.103623','5','Đơn #5 - Nguyễn Văn Khánh',2,'Đổi trạng thái sang Hoàn thành',9,1),(29,'2026-11-19 13:50:50.441303','7','Đơn #7 - Lâm Đức Tài',2,'Đổi trạng thái sang Đã xác nhận',9,1),(30,'2026-11-19 13:50:51.737540','7','Đơn #7 - Lâm Đức Tài',2,'Đổi trạng thái sang Đang giao',9,1),(31,'2026-11-19 13:50:52.866545','7','Đơn #7 - Lâm Đức Tài',2,'Đổi trạng thái sang Hoàn thành',9,1),(32,'2026-11-21 11:10:57.662153','21','gà , noob , gay , LGBT+',1,'[{\"added\": {}}]',12,1),(33,'2026-11-21 11:11:18.263724','21','gà , noob , gay , LGBT+',3,'',12,1),(34,'2026-11-21 11:11:40.906246','1','Bánh cam',2,'[{\"added\": {\"name\": \"Th\\u00e0nh ph\\u1ea7n c\\u1ee7a b\\u00e1nh\", \"object\": \"B\\u00e1nh cam - B\\u01a1 l\\u1ea1t\"}}, {\"added\": {\"name\": \"Th\\u00e0nh ph\\u1ea7n c\\u1ee7a b\\u00e1nh\", \"object\": \"B\\u00e1nh cam - Tr\\u1ee9ng g\\u00e0\"}}, {\"added\": {\"name\": \"Th\\u00e0nh ph\\u1ea7n c\\u1ee7a b\\u00e1nh\", \"object\": \"B\\u00e1nh cam - \\u0110\\u01b0\\u1eddng\"}}]',8,1),(35,'2026-11-21 11:13:46.163064','1','Tài Bakery – Cầu Giấy',2,'[{\"changed\": {\"fields\": [\"\\u0110ang ho\\u1ea1t \\u0111\\u1ed9ng\"]}}]',16,1),(36,'2026-11-21 11:13:51.204502','1','Tài Bakery – Cầu Giấy',2,'[{\"changed\": {\"fields\": [\"\\u0110ang ho\\u1ea1t \\u0111\\u1ed9ng\"]}}]',16,1),(37,'2026-11-21 11:14:02.547764','1','Tài Bakery – Cầu Giấy',2,'[{\"changed\": {\"fields\": [\"\\u0110ang ho\\u1ea1t \\u0111\\u1ed9ng\"]}}]',16,1),(38,'2026-11-21 11:14:22.367286','6','Đơn #6 - Nguyễn Văn Khánh',2,'Đổi trạng thái sang Đã xác nhận',9,1),(39,'2026-11-21 11:14:44.633181','11','Bánh cupcake',2,'[{\"changed\": {\"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',8,1),(40,'2026-11-21 11:14:44.636926','3','Bánh kem socola',2,'[{\"changed\": {\"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',8,1),(41,'2026-11-21 11:14:44.640391','2','Bánh kem dâu tây',2,'[{\"changed\": {\"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',8,1),(42,'2026-11-23 06:07:02.910145','11','Bánh cupcake',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(43,'2026-11-23 06:07:15.577122','11','Bánh cupcake',2,'[]',8,1),(44,'2026-11-23 06:07:45.264185','11','Bánh cupcake',2,'[{\"added\": {\"name\": \"Th\\u00e0nh ph\\u1ea7n c\\u1ee7a b\\u00e1nh\", \"object\": \"B\\u00e1nh cupcake - B\\u1ed9t m\\u00ec\"}}, {\"added\": {\"name\": \"Th\\u00e0nh ph\\u1ea7n c\\u1ee7a b\\u00e1nh\", \"object\": \"B\\u00e1nh cupcake - B\\u1ed9t cacao\"}}, {\"added\": {\"name\": \"Th\\u00e0nh ph\\u1ea7n c\\u1ee7a b\\u00e1nh\", \"object\": \"B\\u00e1nh cupcake - B\\u1ed9t n\\u1edf\"}}]',8,1),(45,'2026-11-23 06:15:40.143390','1','Bánh cam',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\", \"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\", \"Tr\\u1ecdng l\\u01b0\\u1ee3ng\", \"H\\u1ea1n s\\u1eed d\\u1ee5ng\", \"B\\u1ea3o qu\\u1ea3n\"]}}, {\"added\": {\"name\": \"Th\\u00e0nh ph\\u1ea7n c\\u1ee7a b\\u00e1nh\", \"object\": \"B\\u00e1nh cam - M\\u00e0u th\\u1ef1c ph\\u1ea9m \\u0111\\u1ecf\"}}]',8,1),(46,'2026-11-23 06:16:15.301836','10','Macaron hộp 6 cái',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(47,'2026-11-23 06:16:29.353499','9','Cookie socola chip',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(48,'2026-11-23 06:17:12.411142','7','Cupcake vani',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(49,'2026-11-23 06:18:54.474008','12','Bánh chuối',1,'[{\"added\": {}}]',8,1),(50,'2026-11-26 10:48:12.939044','20','Cupcake socola',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(51,'2026-11-26 10:48:22.719785','21','Cupcake dâu tây',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(52,'2026-11-26 10:48:32.188902','22','Cupcake trà xanh',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(53,'2026-11-26 10:48:40.291796','23','Cupcake cà phê',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(54,'2026-11-26 11:00:42.461802','13','Bánh kem tiramisu',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(55,'2026-11-26 11:00:51.244965','14','Bánh kem xoài',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(56,'2026-11-26 11:00:59.702896','15','Bánh kem phô mai chanh dây',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(57,'2026-11-26 11:01:09.454157','15','Bánh kem phô mai chanh dây',2,'[{\"changed\": {\"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',8,1),(58,'2026-11-26 11:02:26.247593','8','Đơn #8 - Trần Thanh Tùng',2,'Đổi trạng thái sang Đã xác nhận',9,1),(59,'2026-11-26 11:02:27.812761','8','Đơn #8 - Trần Thanh Tùng',2,'Đổi trạng thái sang Đang giao',9,1),(60,'2026-11-26 11:02:29.072239','8','Đơn #8 - Trần Thanh Tùng',2,'Đổi trạng thái sang Hoàn thành',9,1),(61,'2026-11-26 11:02:29.828302','6','Đơn #6 - Nguyễn Văn Khánh',2,'Đổi trạng thái sang Đang giao',9,1),(62,'2026-11-26 11:02:30.681620','6','Đơn #6 - Nguyễn Văn Khánh',2,'Đổi trạng thái sang Hoàn thành',9,1),(63,'2026-11-26 11:41:12.006140','28','bánh đào',1,'[{\"added\": {}}]',8,1),(64,'2026-11-26 11:41:36.302005','28','bánh đào',2,'[{\"changed\": {\"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',8,1),(65,'2026-11-26 11:46:27.220623','9','Đơn #9 - Nguyễn Văn Khánh',2,'Đổi trạng thái sang Đã xác nhận',9,1),(66,'2026-11-26 11:46:37.665095','9','Đơn #9 - Nguyễn Văn Khánh',2,'Đổi trạng thái sang Đang giao',9,1),(67,'2026-11-26 11:46:39.589931','9','Đơn #9 - Nguyễn Văn Khánh',2,'Đổi trạng thái sang Hoàn thành',9,1),(68,'2026-11-27 07:15:20.963775','15','Bánh kem phô mai chanh dây',2,'[{\"changed\": {\"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',8,1),(69,'2026-11-27 07:15:20.969919','14','Bánh kem xoài',2,'[{\"changed\": {\"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',8,1),(70,'2026-11-27 07:44:20.919556','17','Đơn #17 - Phạm Thu Hà',2,'Đổi trạng thái sang Đã xác nhận',9,1),(71,'2026-11-27 07:44:22.465635','22','Đơn #22 - Vũ Ngọc Mai',2,'Đổi trạng thái sang Đã xác nhận',9,1),(72,'2026-11-27 07:44:23.733267','13','Đơn #13 - Trần Thị Bình',2,'Đổi trạng thái sang Đã xác nhận',9,1),(73,'2026-11-27 07:44:42.168266','28','Đơn #28 - Nguyễn Minh Anh',2,'Đổi trạng thái sang Hoàn thành',9,1),(74,'2026-11-28 13:12:18.897945','17','Đơn #17 - Phạm Thu Hà',2,'Đổi trạng thái sang Đang giao',9,1),(75,'2026-11-28 13:28:46.130613','4','25/12',1,'[{\"added\": {}}]',23,1),(76,'2026-11-28 13:29:48.809912','4','Thực tập sinh Marketing',2,'[{\"changed\": {\"fields\": [\"Chi nh\\u00e1nh l\\u00e0m vi\\u1ec7c\", \"Y\\u00eau c\\u1ea7u\", \"Quy\\u1ec1n l\\u1ee3i\"]}}]',18,1),(77,'2026-11-28 13:29:55.371575','2','Thợ làm bánh',2,'[{\"changed\": {\"fields\": [\"Chi nh\\u00e1nh l\\u00e0m vi\\u1ec7c\", \"Y\\u00eau c\\u1ea7u\", \"Quy\\u1ec1n l\\u1ee3i\"]}}]',18,1),(78,'2026-11-28 13:33:52.612750','15','Bánh kem phô mai chanh dây',2,'[{\"changed\": {\"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',8,1),(79,'2026-11-28 13:33:52.618092','14','Bánh kem xoài',2,'[{\"changed\": {\"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',8,1),(80,'2026-11-28 13:33:52.623162','13','Bánh kem tiramisu',2,'[{\"changed\": {\"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',8,1),(81,'2026-11-28 13:33:52.627795','11','Bánh cupcake',2,'[{\"changed\": {\"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',8,1),(82,'2026-11-28 13:33:52.632173','9','Cookie socola chip',2,'[{\"changed\": {\"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',8,1),(83,'2026-11-28 13:47:10.835220','17','dothanhtung',2,'[{\"changed\": {\"fields\": [\"Vai tr\\u00f2\"]}}, {\"changed\": {\"name\": \"Th\\u00f4ng tin c\\u00e1 nh\\u00e2n\", \"object\": \"H\\u1ed3 s\\u01a1 c\\u1ee7a dothanhtung\", \"fields\": [\"Ng\\u00e0y sinh\"]}}]',4,1),(84,'2026-11-28 13:47:27.181302','17','dothanhtung',2,'[{\"changed\": {\"fields\": [\"\\u0110ang ho\\u1ea1t \\u0111\\u1ed9ng\"]}}]',4,1),(85,'2026-11-28 13:47:38.535459','17','dothanhtung',2,'[{\"changed\": {\"fields\": [\"\\u0110ang ho\\u1ea1t \\u0111\\u1ed9ng\"]}}]',4,1),(86,'2026-11-28 13:48:41.568187','3','Tùng34',2,'[{\"changed\": {\"fields\": [\"Vai tr\\u00f2\"]}}]',4,1),(87,'2026-11-29 13:27:46.457320','17','Đơn #17 - Phạm Thu Hà',2,'Đổi trạng thái sang Hoàn thành',9,1),(88,'2026-11-29 14:04:37.379186','67','Đơn #67 - Lâm Đức Tài',2,'Đổi trạng thái sang Đã xác nhận',9,1),(89,'2026-11-29 14:04:39.484538','67','Đơn #67 - Lâm Đức Tài',2,'Đổi trạng thái sang Đang giao',9,1),(90,'2026-11-29 14:04:41.019561','67','Đơn #67 - Lâm Đức Tài',2,'Đổi trạng thái sang Hoàn thành',9,1),(91,'2026-11-29 14:06:31.563565','2','TàiTZ',2,'[{\"changed\": {\"fields\": [\"Vai tr\\u00f2\"]}}]',4,1),(92,'2026-11-30 13:29:25.749439','4','Bánh kem trà xanh',2,'[{\"changed\": {\"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',8,1),(93,'2026-11-30 13:29:25.754281','3','Bánh kem socola',2,'[{\"changed\": {\"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',8,1),(94,'2026-11-30 13:29:25.758615','2','Bánh kem dâu tây',2,'[{\"changed\": {\"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',8,1),(95,'2026-12-01 13:45:00.874564','1','#1 Sinh nhật bé 5 tuổi',2,'[{\"changed\": {\"fields\": [\"Tr\\u1ea1ng th\\u00e1i\"]}}]',24,1),(96,'2026-12-01 13:45:14.301413','2','#2 Kỷ niệm 3 năm ngày cưới',2,'[{\"changed\": {\"fields\": [\"Tr\\u1ea1ng th\\u00e1i\"]}}]',24,1),(97,'2026-12-03 03:49:15.012274','27','Macaron hộp 12 cái',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(98,'2026-12-03 03:49:43.910214','26','Cookie trà xanh',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(99,'2026-12-03 03:49:53.751785','25','Cookie bơ',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(100,'2026-12-03 03:50:06.217099','24','Cookie yến mạch nho khô',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(101,'2026-12-03 03:54:43.986768','19','Bánh mì kem trứng',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(102,'2026-12-03 03:54:55.811365','18','Bánh mì nho khô',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(103,'2026-12-03 03:55:04.276779','17','Bánh mì phô mai',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(104,'2026-12-03 03:55:15.658659','16','Bánh mì socola',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(105,'2026-12-03 03:55:34.427646','6','Bánh mì sữa tươi',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(106,'2026-12-03 03:56:25.115528','5','Bánh mì bơ sữa',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(107,'2026-12-03 03:57:51.841928','28','bánh đào',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(108,'2026-12-03 03:58:30.439660','12','Bánh chuối',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(109,'2026-12-03 03:59:26.159965','11','Bánh cupcake',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',8,1),(110,'2026-12-03 13:40:31.210809','71','Đơn #71 - Nguyễn Văn An',2,'Đổi trạng thái sang Chờ xác nhận',9,1),(111,'2026-12-03 13:40:36.142436','71','Đơn #71 - Nguyễn Văn An',2,'Đổi trạng thái sang Đã hủy',9,1),(112,'2026-12-03 13:40:41.802745','36','Đơn #36 - Vũ Hoàng Lan',2,'Đổi trạng thái sang Đang giao',9,1),(113,'2026-12-03 13:40:44.278319','36','Đơn #36 - Vũ Hoàng Lan',2,'Đổi trạng thái sang Hoàn thành',9,1),(114,'2026-12-03 13:40:46.288617','29','Đơn #29 - Trần Quang Huy',2,'Đổi trạng thái sang Hoàn thành',9,1),(115,'2026-12-03 13:42:03.420149','3','#3 Tiệc công ty cuối năm',2,'[{\"changed\": {\"fields\": [\"Tr\\u1ea1ng th\\u00e1i\"]}}]',24,1),(116,'2026-12-04 06:13:23.211139','1','TAI10',3,'',23,1),(117,'2026-12-04 06:15:10.334126','10','Bánh cupcake - TàiTZ - 5 sao',2,'[{\"changed\": {\"fields\": [\"Ng\\u01b0\\u1eddi \\u0111\\u00e1nh gi\\u00e1\"]}}]',11,1),(118,'2026-12-04 10:53:06.504283','7','Ưu đãi Halloween – Bánh bí ngô',2,'[{\"changed\": {\"fields\": [\"Hi\\u1ec3n th\\u1ecb tr\\u00ean website\"]}}]',17,1),(119,'2026-12-04 10:53:14.156431','4','Giảm 15% bánh kem trong tháng 12',2,'[{\"changed\": {\"fields\": [\"Hi\\u1ec3n th\\u1ecb tr\\u00ean website\"]}}]',17,1),(120,'2026-12-04 10:53:14.161007','5','Mua 2 tặng 1 cookie socola chip cuối tuần',2,'[{\"changed\": {\"fields\": [\"Hi\\u1ec3n th\\u1ecb tr\\u00ean website\"]}}]',17,1),(121,'2026-12-04 10:53:14.165068','1','Tài Bakery khai trương chi nhánh Hai Bà Trưng',2,'[{\"changed\": {\"fields\": [\"Hi\\u1ec3n th\\u1ecb tr\\u00ean website\"]}}]',17,1),(122,'2026-12-04 10:53:14.169131','6','Miễn phí giao hàng cho đơn từ 200.000đ',2,'[{\"changed\": {\"fields\": [\"Hi\\u1ec3n th\\u1ecb tr\\u00ean website\"]}}]',17,1),(123,'2026-12-04 10:53:14.173615','2','Bí quyết chọn bánh sinh nhật cho từng độ tuổi',2,'[{\"changed\": {\"fields\": [\"Hi\\u1ec3n th\\u1ecb tr\\u00ean website\"]}}]',17,1),(124,'2026-12-04 10:53:14.178080','3','Vì sao bánh tươi nên dùng trong ngày?',2,'[{\"changed\": {\"fields\": [\"Hi\\u1ec3n th\\u1ecb tr\\u00ean website\"]}}]',17,1),(125,'2026-12-04 10:54:22.616603','1','#1 Sinh nhật bé 5 tuổi',2,'[{\"added\": {\"name\": \"\\u1ea3nh m\\u1eabu\", \"object\": \"\\u1ea2nh #1 c\\u1ee7a y\\u00eau c\\u1ea7u #1\"}}]',24,1),(126,'2026-12-04 10:55:16.668191','1','Bánh cam',2,'[{\"changed\": {\"fields\": [\"\\u0110ang b\\u00e1n\"]}}]',8,1),(127,'2026-12-05 06:13:32.988824','4','25/12',2,'[{\"changed\": {\"fields\": [\"B\\u1eaft \\u0111\\u1ea7u\", \"K\\u1ebft th\\u00fac\"]}}]',23,1),(128,'2026-12-05 06:55:00.839293','9','Mai Bình An – Nhân viên bán hàng',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 li\\u00ean h\\u1ec7\"]}}]',19,1),(129,'2026-12-05 06:55:00.847287','3','Lê Thu Trang – Nhân viên giao hàng',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 li\\u00ean h\\u1ec7\"]}}]',19,1),(130,'2026-12-05 06:55:38.600008','28','bánh đào',2,'[{\"changed\": {\"fields\": [\"\\u0110ang b\\u00e1n\"]}}]',8,1),(131,'2026-12-05 06:55:48.782207','28','bánh đào',2,'[{\"changed\": {\"fields\": [\"\\u0110ang b\\u00e1n\"]}}]',8,1),(132,'2026-12-05 07:14:24.016858','72','Đơn #72 - Nguyễn Văn Khánh',2,'Đổi trạng thái sang Đã xác nhận',9,1),(133,'2026-12-05 07:14:25.936728','72','Đơn #72 - Nguyễn Văn Khánh',2,'Đổi trạng thái sang Đang giao',9,1),(134,'2026-12-05 07:14:28.302127','72','Đơn #72 - Nguyễn Văn Khánh',2,'Đổi trạng thái sang Hoàn thành',9,1),(135,'2026-12-05 07:14:33.192119','71','Đơn #71 - Nguyễn Văn An',2,'Đổi trạng thái sang Chờ xác nhận',9,1),(136,'2026-12-05 07:14:35.268112','71','Đơn #71 - Nguyễn Văn An',2,'Đổi trạng thái sang Đã xác nhận',9,1),(137,'2026-12-05 07:14:36.452008','71','Đơn #71 - Nguyễn Văn An',2,'Đổi trạng thái sang Đang giao',9,1),(138,'2026-12-05 07:14:50.651017','71','Đơn #71 - Nguyễn Văn An',2,'Đổi trạng thái sang Đã hủy',9,1),(139,'2026-12-05 07:15:05.261324','22','Đơn #22 - Vũ Ngọc Mai',2,'Đổi trạng thái sang Đang giao',9,1),(140,'2026-12-05 07:15:07.162600','22','Đơn #22 - Vũ Ngọc Mai',2,'Đổi trạng thái sang Hoàn thành',9,1),(141,'2026-12-05 07:15:20.425145','9','Đơn #9 - Nguyễn Văn Khánh',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(142,'2026-12-06 03:07:33.267541','74','Đơn #74 - Nguyễn Văn An',2,'Đổi trạng thái sang Đã xác nhận',9,1),(143,'2026-12-06 03:07:35.126824','73','Đơn #73 - Đỗ Quốc Bảo',2,'Đổi trạng thái sang Đã xác nhận',9,1),(144,'2026-12-06 03:07:36.709255','74','Đơn #74 - Nguyễn Văn An',2,'Đổi trạng thái sang Đang giao',9,1),(145,'2026-12-06 03:07:37.970568','73','Đơn #73 - Đỗ Quốc Bảo',2,'Đổi trạng thái sang Đang giao',9,1),(146,'2026-12-06 03:07:38.973927','74','Đơn #74 - Nguyễn Văn An',2,'Đổi trạng thái sang Hoàn thành',9,1),(147,'2026-12-06 03:07:39.979831','73','Đơn #73 - Đỗ Quốc Bảo',2,'Đổi trạng thái sang Hoàn thành',9,1),(148,'2026-12-06 03:07:48.906476','18','Đơn #18 - Phạm Thu Hà',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(149,'2026-12-06 03:07:57.592390','74','Đơn #74 - Nguyễn Văn An',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(150,'2026-12-06 03:07:57.599828','73','Đơn #73 - Đỗ Quốc Bảo',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(151,'2026-12-06 03:07:57.607522','72','Đơn #72 - Nguyễn Văn Khánh',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(152,'2026-12-06 03:08:12.739862','71','Đơn #71 - Nguyễn Văn An',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(153,'2026-12-06 03:08:12.748731','67','Đơn #67 - Lâm Đức Tài',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(154,'2026-12-06 03:08:12.758257','8','Đơn #8 - Trần Thanh Tùng',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(155,'2026-12-06 03:08:12.769886','17','Đơn #17 - Phạm Thu Hà',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(156,'2026-12-06 03:08:12.785733','36','Đơn #36 - Vũ Hoàng Lan',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(157,'2026-12-06 03:08:12.800803','7','Đơn #7 - Lâm Đức Tài',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(158,'2026-12-06 03:08:12.808989','6','Đơn #6 - Nguyễn Văn Khánh',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(159,'2026-12-06 03:08:12.821761','5','Đơn #5 - Nguyễn Văn Khánh',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(160,'2026-12-06 03:33:29.749229','11','Đơn #11 - Nguyễn Văn An',2,'Đổi trạng thái sang Đang giao',9,1),(161,'2026-12-06 03:33:31.490134','11','Đơn #11 - Nguyễn Văn An',2,'Đổi trạng thái sang Hoàn thành',9,1),(162,'2026-12-06 03:33:33.095662','10','Đơn #10 - Nguyễn Văn An',2,'Đổi trạng thái sang Đang giao',9,1),(163,'2026-12-06 03:33:34.736679','10','Đơn #10 - Nguyễn Văn An',2,'Đổi trạng thái sang Hoàn thành',9,1),(164,'2026-12-06 03:33:36.055675','14','Đơn #14 - Trần Thị Bình',2,'Đổi trạng thái sang Hoàn thành',9,1),(165,'2026-12-06 03:33:37.706125','13','Đơn #13 - Trần Thị Bình',2,'Đổi trạng thái sang Đang giao',9,1),(166,'2026-12-06 03:33:39.150278','13','Đơn #13 - Trần Thị Bình',2,'Đổi trạng thái sang Hoàn thành',9,1),(167,'2026-12-06 03:33:49.933177','29','Đơn #29 - Trần Quang Huy',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(168,'2026-12-06 03:33:49.948602','4','Đơn #4 - Trần Thanh Tùng',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(169,'2026-12-06 03:33:49.961846','11','Đơn #11 - Nguyễn Văn An',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(170,'2026-12-06 03:33:49.975667','28','Đơn #28 - Nguyễn Minh Anh',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(171,'2026-12-06 03:33:49.988092','10','Đơn #10 - Nguyễn Văn An',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(172,'2026-12-06 03:33:49.999747','22','Đơn #22 - Vũ Ngọc Mai',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(173,'2026-12-06 03:33:50.010439','14','Đơn #14 - Trần Thị Bình',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(174,'2026-12-06 03:33:50.022030','2','Đơn #2 - Lâm Đức Tài',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(175,'2026-12-06 03:33:50.033308','13','Đơn #13 - Trần Thị Bình',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(176,'2026-12-06 03:34:34.712832','3','QUA50',2,'[{\"changed\": {\"fields\": [\"Hi\\u1ec7n \\u1edf gi\\u1ecf h\\u00e0ng\", \"\\u0110ang b\\u1eadt\"]}}]',23,1),(177,'2026-12-06 03:34:34.716341','2','CHAOBAN',2,'[{\"changed\": {\"fields\": [\"Hi\\u1ec7n \\u1edf gi\\u1ecf h\\u00e0ng\", \"\\u0110ang b\\u1eadt\"]}}]',23,1),(178,'2026-12-06 03:34:53.543183','4','25/12',2,'[]',23,1),(179,'2026-12-06 03:35:39.450482','10','Macaron hộp 6 cái',2,'[{\"changed\": {\"fields\": [\"\\u0110ang b\\u00e1n\"]}}]',8,1),(180,'2026-12-06 03:37:13.033874','1','Bánh cam',2,'[{\"changed\": {\"fields\": [\"\\u0110ang b\\u00e1n\"]}}]',8,1),(181,'2026-12-06 03:37:42.552305','8','Bùi Đức Anh – Thực tập sinh Marketing',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 li\\u00ean h\\u1ec7\"]}}]',19,1),(182,'2026-12-06 03:37:42.559630','7','Hoàng Thanh Hà – Nhân viên giao hàng',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 li\\u00ean h\\u1ec7\"]}}]',19,1),(183,'2026-12-06 03:37:42.565374','6','Vũ Hoàng Nam – Thợ làm bánh',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 li\\u00ean h\\u1ec7\"]}}]',19,1),(184,'2026-12-06 03:37:42.570766','4','Phạm Quốc Huy – Thực tập sinh Marketing',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 li\\u00ean h\\u1ec7\"]}}]',19,1),(185,'2026-12-06 03:38:54.697536','4','Giảm 15% bánh kem trong tháng 12',2,'[{\"changed\": {\"fields\": [\"Hi\\u1ec3n th\\u1ecb tr\\u00ean website\"]}}]',17,1),(186,'2026-12-06 03:38:54.702716','5','Mua 2 tặng 1 cookie socola chip cuối tuần',2,'[{\"changed\": {\"fields\": [\"Hi\\u1ec3n th\\u1ecb tr\\u00ean website\"]}}]',17,1),(187,'2026-12-06 03:38:54.706494','1','Tài Bakery khai trương chi nhánh Hai Bà Trưng',2,'[{\"changed\": {\"fields\": [\"Hi\\u1ec3n th\\u1ecb tr\\u00ean website\"]}}]',17,1),(188,'2026-12-06 03:38:54.711179','6','Miễn phí giao hàng cho đơn từ 200.000đ',2,'[{\"changed\": {\"fields\": [\"Hi\\u1ec3n th\\u1ecb tr\\u00ean website\"]}}]',17,1),(189,'2026-12-06 03:38:54.716145','2','Bí quyết chọn bánh sinh nhật cho từng độ tuổi',2,'[{\"changed\": {\"fields\": [\"Hi\\u1ec3n th\\u1ecb tr\\u00ean website\"]}}]',17,1),(190,'2026-12-06 03:38:54.721473','3','Vì sao bánh tươi nên dùng trong ngày?',2,'[{\"changed\": {\"fields\": [\"Hi\\u1ec3n th\\u1ecb tr\\u00ean website\"]}}]',17,1),(191,'2026-12-06 03:38:54.726759','7','Ưu đãi Halloween – Bánh bí ngô',2,'[{\"changed\": {\"fields\": [\"Hi\\u1ec3n th\\u1ecb tr\\u00ean website\"]}}]',17,1),(192,'2026-12-06 03:51:54.200366','75','Đơn #75 - Trần Thanh Tùng',2,'Đổi trạng thái sang Đã xác nhận',9,3),(193,'2026-12-06 03:51:55.277081','75','Đơn #75 - Trần Thanh Tùng',2,'Đổi trạng thái sang Đang giao',9,3),(194,'2026-12-06 03:51:56.254178','75','Đơn #75 - Trần Thanh Tùng',2,'Đổi trạng thái sang Hoàn thành',9,3),(195,'2026-12-06 03:52:00.479511','75','Đơn #75 - Trần Thanh Tùng',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,3),(196,'2026-12-06 03:52:37.462494','2','XINCHAO',2,'[{\"changed\": {\"fields\": [\"M\\u00e3\"]}}]',23,3),(197,'2026-12-06 03:52:48.824107','3','QUA50',2,'[{\"changed\": {\"fields\": [\"\\u0110ang b\\u1eadt\", \"Hi\\u1ec7n \\u1edf gi\\u1ecf h\\u00e0ng\"]}}]',23,3),(198,'2026-12-06 03:52:52.821667','2','XINCHAO',2,'[{\"changed\": {\"fields\": [\"Hi\\u1ec7n \\u1edf gi\\u1ecf h\\u00e0ng\", \"\\u0110ang b\\u1eadt\"]}}]',23,3),(199,'2026-12-06 04:48:43.823765','28','bánh đào',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh d\\u1ea1ng cho kh\\u00e1ch ch\\u1ecdn\"]}}]',8,3),(200,'2026-12-06 04:50:00.983732','28','bánh đào',2,'[{\"added\": {\"name\": \"Th\\u00e0nh ph\\u1ea7n c\\u1ee7a b\\u00e1nh\", \"object\": \"b\\u00e1nh \\u0111\\u00e0o - B\\u1ed9t m\\u00ec\"}}, {\"added\": {\"name\": \"Th\\u00e0nh ph\\u1ea7n c\\u1ee7a b\\u00e1nh\", \"object\": \"b\\u00e1nh \\u0111\\u00e0o - B\\u1ed9t n\\u1edf\"}}, {\"added\": {\"name\": \"Th\\u00e0nh ph\\u1ea7n c\\u1ee7a b\\u00e1nh\", \"object\": \"b\\u00e1nh \\u0111\\u00e0o - \\u0110\\u01b0\\u1eddng\"}}, {\"added\": {\"name\": \"Th\\u00e0nh ph\\u1ea7n c\\u1ee7a b\\u00e1nh\", \"object\": \"b\\u00e1nh \\u0111\\u00e0o - S\\u1eefa t\\u01b0\\u01a1i\"}}]',8,3),(201,'2026-12-06 04:55:28.146122','4','25/12',2,'[{\"changed\": {\"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3t d\\u00f9ng t\\u1ed1i \\u0111a\"]}}]',23,3),(202,'2026-12-06 04:55:47.446598','4','25/12',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u01a1n t\\u1ed1i thi\\u1ec3u (VN\\u0110)\"]}}]',23,3),(203,'2026-12-07 13:56:13.622056','17','dothanhtung',2,'[{\"changed\": {\"fields\": [\"Vai tr\\u00f2\"]}}]',4,1),(204,'2026-12-07 13:56:21.436556','3','Tùng34',2,'[{\"changed\": {\"fields\": [\"Vai tr\\u00f2\"]}}]',4,1),(205,'2026-12-07 13:59:20.609001','4','Giảm 15% bánh kem trong tháng 12',2,'[{\"changed\": {\"fields\": [\"N\\u1ed9i dung\", \"\\u1ea2nh \\u0111\\u1ea1i di\\u1ec7n\", \"Ng\\u00e0y \\u0111\\u0103ng\"]}}]',17,1),(206,'2026-12-07 13:59:42.439302','7','Ưu đãi Halloween – Bánh bí ngô',3,'',17,1),(207,'2026-12-07 13:59:55.310738','6','Miễn phí giao hàng cho đơn từ 200.000đ',3,'',17,1),(208,'2026-12-07 14:01:11.676503','1','Tài Bakery khai trương chi nhánh Hai Bà Trưng',3,'',17,1),(209,'2026-12-07 14:01:17.596813','2','Bí quyết chọn bánh sinh nhật cho từng độ tuổi',3,'',17,1),(210,'2026-12-07 14:01:39.856984','5','Mua 2 tặng 1 cookie socola chip cuối tuần',2,'[{\"changed\": {\"fields\": [\"N\\u1ed9i dung\", \"\\u1ea2nh \\u0111\\u1ea1i di\\u1ec7n\", \"Ng\\u00e0y \\u0111\\u0103ng\"]}}]',17,1),(211,'2026-12-07 14:02:42.977251','5','Mua 2 tặng 1 cookie socola chip cuối tuần',2,'[{\"changed\": {\"fields\": [\"\\u1ea2nh \\u0111\\u1ea1i di\\u1ec7n\"]}}]',17,1),(212,'2026-12-07 14:03:44.269159','3','Vì sao bánh tươi nên dùng trong ngày?',2,'[{\"changed\": {\"fields\": [\"N\\u1ed9i dung\", \"\\u1ea2nh \\u0111\\u1ea1i di\\u1ec7n\", \"Ng\\u00e0y \\u0111\\u0103ng\"]}}]',17,1),(213,'2026-12-19 08:10:39.424806','6','bánh',1,'[{\"added\": {}}]',7,1),(214,'2026-12-19 08:53:43.389807','4','Bánh kem trà xanh',2,'[{\"changed\": {\"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',8,1),(215,'2026-12-19 08:54:02.907226','77','Đơn #77 - Tài',2,'Đổi trạng thái sang Đã xác nhận',9,1),(216,'2026-12-19 08:54:03.982597','77','Đơn #77 - Tài',2,'Đổi trạng thái sang Đang giao',9,1),(217,'2026-12-19 08:54:04.846465','77','Đơn #77 - Tài',2,'Đổi trạng thái sang Hoàn thành',9,1),(218,'2026-12-19 08:54:21.000898','77','Đơn #77 - Tài',2,'[{\"changed\": {\"fields\": [\"\\u0110\\u00e3 thanh to\\u00e1n\"]}}]',9,1),(219,'2026-12-19 08:55:16.604953','7','...',1,'[{\"added\": {}}]',7,1);
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (20,'accounts','profile'),(1,'admin','logentry'),(3,'auth','group'),(2,'auth','permission'),(4,'auth','user'),(17,'content','article'),(19,'content','jobapplication'),(18,'content','jobposting'),(22,'content','subscriber'),(5,'contenttypes','contenttype'),(23,'orders','coupon'),(24,'orders','customrequest'),(25,'orders','customrequestimage'),(9,'orders','order'),(10,'orders','orderitem'),(7,'products','category'),(12,'products','ingredient'),(8,'products','product'),(15,'products','productingredient'),(26,'products','productsize'),(11,'products','review'),(13,'products','store'),(14,'products','storeproduct'),(21,'products','wishlist'),(6,'sessions','session'),(16,'stores','branch');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2026-11-04 04:52:24.700898'),(2,'auth','0001_initial','2026-11-04 04:52:25.930087'),(3,'admin','0001_initial','2026-11-04 04:52:26.460821'),(4,'admin','0002_logentry_remove_auto_add','2026-11-04 04:52:26.477553'),(5,'admin','0003_logentry_add_action_flag_choices','2026-11-04 04:52:26.499097'),(6,'contenttypes','0002_remove_content_type_name','2026-11-04 04:52:26.674990'),(7,'auth','0002_alter_permission_name_max_length','2026-11-04 04:52:26.788591'),(8,'auth','0003_alter_user_email_max_length','2026-11-04 04:52:26.941913'),(9,'auth','0004_alter_user_username_opts','2026-11-04 04:52:26.960052'),(10,'auth','0005_alter_user_last_login_null','2026-11-04 04:52:27.078621'),(11,'auth','0006_require_contenttypes_0002','2026-11-04 04:52:27.083795'),(12,'auth','0007_alter_validators_add_error_messages','2026-11-04 04:52:27.191184'),(13,'auth','0008_alter_user_username_max_length','2026-11-04 04:52:27.310240'),(14,'auth','0009_alter_user_last_name_max_length','2026-11-04 04:52:27.418115'),(15,'auth','0010_alter_group_name_max_length','2026-11-04 04:52:27.444088'),(16,'auth','0011_update_proxy_permissions','2026-11-04 04:52:27.456564'),(17,'auth','0012_alter_user_first_name_max_length','2026-11-04 04:52:27.657773'),(18,'products','0001_initial','2026-11-04 04:52:27.954188'),(19,'products','0002_alter_category_id_alter_product_id','2026-11-04 04:52:28.889215'),(20,'orders','0001_initial','2026-11-04 04:52:29.435232'),(21,'sessions','0001_initial','2026-11-04 04:52:29.496774'),(22,'products','0003_review','2026-11-09 06:54:20.095260'),(24,'products','0004_ingredient_productingredient_product_ingredients_and_more','2026-11-21 11:06:24.927226'),(25,'products','0005_product_facts','2026-11-21 11:06:25.157280'),(26,'stores','0001_initial','2026-11-21 11:06:25.223516'),(27,'content','0001_initial','2026-11-23 06:20:19.827902'),(28,'accounts','0001_initial','2026-11-24 13:07:08.201677'),(29,'content','0002_subscriber','2026-11-26 10:52:14.212977'),(30,'orders','0002_coupon_order_coupon_code_order_discount_and_more','2026-11-26 10:52:14.520362'),(31,'products','0006_wishlist','2026-11-26 10:52:14.883997'),(32,'orders','0003_order_vip_discount_order_vip_level_customrequest','2026-12-01 05:37:10.910772'),(33,'content','0003_delete_subscriber','2026-12-01 05:46:25.310713'),(34,'orders','0004_alter_customrequest_options','2026-12-02 07:02:12.672763'),(35,'orders','0005_customrequestimage','2026-12-03 03:42:37.334251'),(36,'orders','0006_coupon_is_public','2026-12-04 16:01:01.856621'),(37,'orders','0007_orderitem_options','2026-12-06 02:44:33.056926'),(38,'products','0007_product_shapes_productsize','2026-12-06 02:44:33.435740');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES ('0kwpv9xzc5pnoqoety4itxftrk1w3x4p','.eJxVjEEOwiAQRe_C2hAGKAMu3XsGwgxUqoYmpV0Z765NutDtf-_9l4hpW2vcelnilMVZgDj9bpT4UdoO8j212yx5busykdwVedAur3Muz8vh_h3U1Ou39sYZQ8AZjQbn2KMCg96yLyUM5KzTZtQ-WeXRAqMOOdgR8-AUKSog3h-pljaP:1xYlzb:rEusrF8wJop2ZTd5M3Sm5vUmI3O0AnXx3nhmeR7-mzU','2026-12-16 15:11:35.132936'),('6yhr0g2xkl62st6kntf9a3o79c3i4x6h','.eJxVjssOwiAURP-FtSG8ygWX7vsNBLhUqg0k0K6M_65NWOh2zszkvIjzx57d0VNzK5Ir4eTymwUfn6mcAB--3CuNtextDfSs0EE7nSum7Ta6fwfZ9_xdG6mlDDwiSMG1jgYYl2BUNCnZKWilhVyE8YoZUDyCsGjVAjhpFlhIp9Xm--5qw2EK8P4A9mQ9Ag:1xeqBh:2XZk8eqC64X05ttwhaMrhQK8aB6j1Hox2TM9PCB8P3E','2027-01-02 08:53:09.225988'),('aii90izlbex0oup84cznurh99cqv61c1','.eJxVjEEOwiAQRe_C2hAGKAMu3XsGwgxUqoYmpV0Z765NutDtf-_9l4hpW2vcelnilMVZgDj9bpT4UdoO8j212yx5busykdwVedAur3Muz8vh_h3U1Ou39sYZQ8AZjQbn2KMCg96yLyUM5KzTZtQ-WeXRAqMOOdgR8-AUKSog3h-pljaP:1xTfLX:D4RjK6HXYjeFpfzQrvGZXZMcb3iGxExYayBK6OBS4pQ','2026-12-02 13:05:07.181907');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders_coupon`
--

DROP TABLE IF EXISTS `orders_coupon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders_coupon` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kind` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` int unsigned NOT NULL,
  `min_order` int unsigned NOT NULL,
  `max_discount` int unsigned DEFAULT NULL,
  `starts_at` datetime(6) DEFAULT NULL,
  `ends_at` datetime(6) DEFAULT NULL,
  `usage_limit` int unsigned DEFAULT NULL,
  `used_count` int unsigned NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `is_public` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`),
  CONSTRAINT `orders_coupon_chk_1` CHECK ((`value` >= 0)),
  CONSTRAINT `orders_coupon_chk_2` CHECK ((`min_order` >= 0)),
  CONSTRAINT `orders_coupon_chk_3` CHECK ((`max_discount` >= 0)),
  CONSTRAINT `orders_coupon_chk_4` CHECK ((`usage_limit` >= 0)),
  CONSTRAINT `orders_coupon_chk_5` CHECK ((`used_count` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders_coupon`
--

LOCK TABLES `orders_coupon` WRITE;
/*!40000 ALTER TABLE `orders_coupon` DISABLE KEYS */;
INSERT INTO `orders_coupon` VALUES (2,'XINCHAO','Giảm 20.000đ cho đơn từ 100.000đ','fixed',20000,100000,NULL,NULL,NULL,NULL,4,1,1),(3,'QUA50','Giảm 50.000đ cho đơn từ 300.000đ, 20 lượt đầu','fixed',50000,300000,NULL,NULL,NULL,20,2,1,1),(4,'25/12','Mừng giáng sinh','percent',12,50000,NULL,'2026-11-28 13:27:00.000000','2026-12-06 13:27:00.000000',2512,4,1,1);
/*!40000 ALTER TABLE `orders_coupon` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders_customrequest`
--

DROP TABLE IF EXISTS `orders_customrequest`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders_customrequest` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `vip_level` smallint unsigned NOT NULL,
  `occasion` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `servings` smallint unsigned NOT NULL,
  `needed_date` date NOT NULL,
  `budget` int unsigned DEFAULT NULL,
  `flavors` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `allergies` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message_text` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `design_notes` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quote_price` int unsigned DEFAULT NULL,
  `shop_reply` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `category_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `orders_customrequest_category_id_3e1a5e68_fk_products_` (`category_id`),
  KEY `orders_customrequest_user_id_eb7c437a_fk_auth_user_id` (`user_id`),
  CONSTRAINT `orders_customrequest_category_id_3e1a5e68_fk_products_` FOREIGN KEY (`category_id`) REFERENCES `products_category` (`id`),
  CONSTRAINT `orders_customrequest_user_id_eb7c437a_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `orders_customrequest_chk_1` CHECK ((`vip_level` >= 0)),
  CONSTRAINT `orders_customrequest_chk_2` CHECK ((`servings` >= 0)),
  CONSTRAINT `orders_customrequest_chk_3` CHECK ((`budget` >= 0)),
  CONSTRAINT `orders_customrequest_chk_4` CHECK ((`quote_price` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders_customrequest`
--

LOCK TABLES `orders_customrequest` WRITE;
/*!40000 ALTER TABLE `orders_customrequest` DISABLE KEYS */;
INSERT INTO `orders_customrequest` VALUES (1,3,'Sinh nhật bé 5 tuổi',12,'2026-12-08',800000,'Cốt vani, kem tươi ít ngọt, nhân dâu tươi và bắp cải tím tạo màu tự nhiên','Bé dị ứng hạt','Happy Birthday Bống','Chủ đề khủng long xanh lá, thêm vài chú khủng long nhỏ bằng fondant','0987663440','done',780000,'Tiệm có thể làm đúng mẫu bạn mô tả, không dùng hạt và dùng màu thực phẩm tự nhiên. Giá đã gồm hộp và nến.','2026-11-26 05:37:24.971782','2026-12-04 10:54:22.604805',4,7),(2,4,'Kỷ niệm 3 năm ngày cưới',6,'2026-12-09',600000,'Cốt socola đậm, kem phô mai, nhân cherry, phủ ganache','','3 năm yêu thương','Phong cách tối giản, màu đỏ rượu và vàng, vài bông hoa ăn được','0971475136','done',NULL,'Tiệm đang chuẩn bị mẫu phác thảo và sẽ gọi cho bạn trong hôm nay.','2026-11-28 05:37:24.971782','2026-12-01 13:45:14.299322',4,8),(3,5,'Tiệc công ty cuối năm',30,'2026-12-05',2000000,'Ba tầng: vani, trà xanh, socola; kem bơ mịn; nhân trái cây theo mùa','Một vài khách ăn chay','Cảm ơn 2026','Màu thương hiệu xanh dương, có logo công ty in trên bánh','0922948662','rejected',NULL,'','2026-11-26 05:37:24.971782','2026-12-03 13:42:03.416690',4,9);
/*!40000 ALTER TABLE `orders_customrequest` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders_customrequestimage`
--

DROP TABLE IF EXISTS `orders_customrequestimage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders_customrequestimage` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `image` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `request_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `orders_customrequest_request_id_4432c34d_fk_orders_cu` (`request_id`),
  CONSTRAINT `orders_customrequest_request_id_4432c34d_fk_orders_cu` FOREIGN KEY (`request_id`) REFERENCES `orders_customrequest` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders_customrequestimage`
--

LOCK TABLES `orders_customrequestimage` WRITE;
/*!40000 ALTER TABLE `orders_customrequestimage` DISABLE KEYS */;
INSERT INTO `orders_customrequestimage` VALUES (1,'custom_requests/2026/12/27ff617370824db0b707287b4d478138.jpg','2026-12-04 10:54:22.613949',1);
/*!40000 ALTER TABLE `orders_customrequestimage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders_order`
--

DROP TABLE IF EXISTS `orders_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders_order` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `full_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `note` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `delivery_date` date DEFAULT NULL,
  `payment_method` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(12) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total` decimal(12,0) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `user_id` int DEFAULT NULL,
  `coupon_code` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount` decimal(12,0) NOT NULL,
  `is_paid` tinyint(1) NOT NULL,
  `vip_discount` decimal(12,0) NOT NULL,
  `vip_level` smallint unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `orders_order_user_id_e9b59eb1_fk_auth_user_id` (`user_id`),
  CONSTRAINT `orders_order_user_id_e9b59eb1_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `orders_order_chk_1` CHECK ((`vip_level` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=78 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders_order`
--

LOCK TABLES `orders_order` WRITE;
/*!40000 ALTER TABLE `orders_order` DISABLE KEYS */;
INSERT INTO `orders_order` VALUES (2,'Lâm Đức Tài','0338962005','lamductai2005@gmail.com','36 hà tĩnh','','2026-11-10','cod','completed',135000,'2026-11-09 06:42:32.205514','2026-12-06 03:33:50.019570',2,'',0,1,0,0),(4,'Trần Thanh Tùng','0338962005','tung123@gmail.com','18 yên nghĩa','','2026-11-16','bank','completed',760000,'2026-11-15 07:09:08.810484','2026-12-06 03:33:49.945534',3,'',0,1,0,0),(5,'Nguyễn Văn Khánh','0338962005','khanh123@gmai.com','18 yên nghĩa','','2026-11-20','bank','completed',380000,'2026-11-19 06:38:47.263993','2026-12-06 03:08:12.820110',4,'',0,1,0,0),(6,'Nguyễn Văn Khánh','0338962005','khanh123@gmai.com','18 yên nghĩa','','2026-11-19','cod','completed',350000,'2026-11-19 13:40:59.198783','2026-12-06 03:08:12.807720',4,'',0,1,0,0),(7,'Lâm Đức Tài','0338962005','lamductai2005@gmail.com','36 hà tĩnh','','2026-11-19','cod','completed',350000,'2026-11-19 13:50:31.178888','2026-12-06 03:08:12.797818',2,'',0,1,0,0),(8,'Trần Thanh Tùng','0338962005','tung123@gmail.com','18 yên nghĩa','','2026-11-25','cod','completed',140000,'2026-11-24 13:30:20.396262','2026-12-06 03:08:12.756460',3,'',0,1,0,0),(9,'Nguyễn Văn Khánh','0963715069','khanh123@gmai.com','42 yên lãng','','2026-11-27','bank','completed',333000,'2026-11-26 11:46:03.330362','2026-12-05 07:15:20.422127',4,'TAI10',37000,1,0,0),(10,'Nguyễn Văn An','0915881399','khach01@example.com','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội','','2026-11-13','cod','completed',830000,'2026-11-13 07:20:55.302638','2026-12-06 03:33:49.985393',5,'CHAOBAN',20000,1,0,0),(11,'Nguyễn Văn An','0915881399','khach01@example.com','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội','','2026-11-14','cod','completed',214000,'2026-11-14 15:20:55.302638','2026-12-06 03:33:49.958606',5,'',0,1,0,0),(12,'Nguyễn Văn An','0915881399','khach01@example.com','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội','','2026-11-04','cod','completed',132000,'2026-11-04 13:20:55.302638','2026-11-27 07:20:55.779739',5,'',0,1,0,0),(13,'Trần Thị Bình','0987168976','khach02@example.com','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội','','2026-11-06','cod','completed',465000,'2026-11-06 04:20:55.302638','2026-12-06 03:33:50.030521',6,'',0,1,0,0),(14,'Trần Thị Bình','0987168976','khach02@example.com','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội','','2026-11-09','cod','completed',549000,'2026-11-09 23:20:55.302638','2026-12-06 03:33:50.007939',6,'',0,1,0,0),(15,'Lê Minh Hoàng','0987663440','khach03@example.com','12 Nguyễn Chí Thanh, Láng Thượng, Đống Đa, Hà Nội','','2026-11-02','cod','completed',1575000,'2026-11-02 16:20:55.302638','2026-11-27 07:20:56.416374',7,'',0,1,0,0),(16,'Lê Minh Hoàng','0987663440','khach03@example.com','12 Nguyễn Chí Thanh, Láng Thượng, Đống Đa, Hà Nội','','2026-11-23','cod','completed',700000,'2026-11-23 17:20:55.302638','2026-11-27 07:20:56.449489',7,'',0,1,0,0),(17,'Phạm Thu Hà','0971475136','khach04@example.com','88 Lê Văn Lương, Nhân Chính, Thanh Xuân, Hà Nội','','2026-11-24','cod','completed',150000,'2026-11-24 12:20:55.302638','2026-12-06 03:08:12.766220',8,'',0,1,0,0),(18,'Phạm Thu Hà','0971475136','khach04@example.com','88 Lê Văn Lương, Nhân Chính, Thanh Xuân, Hà Nội','','2026-11-06','cod','confirmed',42000,'2026-11-06 20:20:55.302638','2026-12-06 03:07:48.904236',8,'',0,1,0,0),(19,'Phạm Thu Hà','0971475136','khach04@example.com','88 Lê Văn Lương, Nhân Chính, Thanh Xuân, Hà Nội','','2026-11-22','cod','completed',210000,'2026-11-22 12:20:55.302638','2026-11-27 07:20:56.837500',8,'',0,1,0,0),(20,'Đỗ Quốc Bảo','0922948662','khach05@example.com','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội','','2026-11-15','bank','completed',30000,'2026-11-15 11:20:55.302638','2026-11-27 07:20:57.132769',9,'',0,1,0,0),(21,'Đỗ Quốc Bảo','0922948662','khach05@example.com','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội','','2026-11-22','cod','completed',454000,'2026-11-22 03:20:55.302638','2026-11-27 07:20:57.171083',9,'',0,1,0,0),(22,'Vũ Ngọc Mai','0918603208','khach06@example.com','12 Nguyễn Chí Thanh, Láng Thượng, Đống Đa, Hà Nội','','2026-11-11','bank','completed',412000,'2026-11-11 03:20:55.302638','2026-12-06 03:33:49.996284',10,'',0,1,0,0),(23,'Vũ Ngọc Mai','0918603208','khach06@example.com','12 Nguyễn Chí Thanh, Láng Thượng, Đống Đa, Hà Nội','','2026-11-21','bank','completed',186000,'2026-11-21 20:20:55.302638','2026-11-27 07:20:57.610620',10,'',0,1,0,0),(24,'Vũ Ngọc Mai','0918603208','khach06@example.com','12 Nguyễn Chí Thanh, Láng Thượng, Đống Đa, Hà Nội','','2026-11-19','cod','completed',169000,'2026-11-19 04:20:55.302638','2026-11-27 07:20:57.654589',10,'CHAOBAN',20000,1,0,0),(25,'Hoàng Đức Long','0975682052','khach07@example.com','9 Phạm Hùng, Mễ Trì, Nam Từ Liêm, Hà Nội','','2026-11-23','cod','completed',770000,'2026-11-23 04:20:55.302638','2026-11-27 07:20:58.117686',11,'',0,1,0,0),(26,'Hoàng Đức Long','0975682052','khach07@example.com','9 Phạm Hùng, Mễ Trì, Nam Từ Liêm, Hà Nội','','2026-11-23','cod','completed',90000,'2026-11-23 15:20:55.302638','2026-11-27 07:20:58.144241',11,'',0,1,0,0),(27,'Nguyễn Minh Anh','0906460013','minhanh@example.com','12 Nguyễn Chí Thanh, Láng Thượng, Đống Đa, Hà Nội','','2026-11-20','bank','completed',444000,'2026-11-20 12:20:55.302638','2026-11-27 07:20:58.615923',12,'',0,1,0,0),(28,'Nguyễn Minh Anh','0906460013','minhanh@example.com','12 Nguyễn Chí Thanh, Láng Thượng, Đống Đa, Hà Nội','','2026-11-14','cod','completed',86000,'2026-11-14 07:20:55.302638','2026-12-06 03:33:49.972464',12,'',0,1,0,0),(29,'Trần Quang Huy','0914659085','quanghuy@example.com','27 Hoàng Quốc Việt, Nghĩa Tân, Cầu Giấy, Hà Nội','','2026-11-22','bank','completed',36000,'2026-11-22 15:20:55.302638','2026-12-06 03:33:49.929545',13,'',0,1,0,0),(30,'Lê Thu Hằng','0906925666','thuhang@example.com','27 Hoàng Quốc Việt, Nghĩa Tân, Cầu Giấy, Hà Nội','','2026-11-20','cod','completed',186000,'2026-11-20 07:20:55.302638','2026-11-27 07:20:59.573201',14,'',0,1,0,0),(31,'Lê Thu Hằng','0906925666','thuhang@example.com','27 Hoàng Quốc Việt, Nghĩa Tân, Cầu Giấy, Hà Nội','','2026-11-10','cod','completed',350000,'2026-11-10 23:20:55.302638','2026-11-27 07:20:59.621239',14,'',0,1,0,0),(32,'Lê Thu Hằng','0906925666','thuhang@example.com','27 Hoàng Quốc Việt, Nghĩa Tân, Cầu Giấy, Hà Nội','','2026-11-14','cod','completed',620000,'2026-11-14 20:20:55.302638','2026-11-27 07:20:59.652540',14,'',0,1,0,0),(33,'Phạm Đức Thắng','0945355778','ducthang@example.com','21 Nguyễn Trãi, Thượng Đình, Thanh Xuân, Hà Nội','','2026-11-15','bank','completed',1256000,'2026-11-15 14:20:55.302638','2026-11-27 07:21:00.104646',15,'',0,1,0,0),(34,'Phạm Đức Thắng','0945355778','ducthang@example.com','21 Nguyễn Trãi, Thượng Đình, Thanh Xuân, Hà Nội','','2026-11-04','cod','completed',50000,'2026-11-04 13:20:55.302638','2026-11-27 07:21:00.140297',15,'',0,1,0,0),(35,'Vũ Hoàng Lan','0928112658','hoanglan@example.com','103 Kim Mã, Ngọc Khánh, Ba Đình, Hà Nội','','2026-11-20','cod','completed',124000,'2026-11-20 11:20:55.302638','2026-11-27 07:21:00.592491',16,'',0,1,0,0),(36,'Vũ Hoàng Lan','0928112658','hoanglan@example.com','103 Kim Mã, Ngọc Khánh, Ba Đình, Hà Nội','','2026-11-23','bank','completed',60000,'2026-11-23 02:20:55.302638','2026-12-06 03:08:12.782141',16,'',0,1,0,0),(37,'Đỗ Thanh Tùng','0905154382','thanhtung@example.com','34 Tây Sơn, Quang Trung, Đống Đa, Hà Nội','','2026-11-23','bank','completed',406000,'2026-11-23 20:20:55.302638','2026-11-27 07:21:01.092193',17,'CHAOBAN',20000,1,0,0),(38,'Đỗ Thanh Tùng','0905154382','thanhtung@example.com','34 Tây Sơn, Quang Trung, Đống Đa, Hà Nội','','2026-11-24','cod','completed',770000,'2026-11-24 16:20:55.302638','2026-11-27 07:21:01.142024',17,'CHAOBAN',20000,1,0,0),(39,'Lâm Đức Tài','0338962005','lamductai2005@gmail.com','54 đình xuyên','','2026-11-11','cod','completed',170000,'2026-11-11 00:20:11.467132','2026-11-27 07:32:04.215047',2,'',0,1,0,0),(40,'Lê Minh Hoàng','0987663440','khach03@example.com','12 Nguyễn Chí Thanh, Láng Thượng, Đống Đa, Hà Nội','','2026-11-13','cod','completed',460000,'2026-11-13 19:32:04.196956','2026-11-27 07:32:04.278057',7,'',0,1,0,0),(41,'Trần Thị Bình','0987168976','khach02@example.com','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội','','2026-11-04','bank','completed',230000,'2026-11-04 09:32:04.196956','2026-11-27 07:32:04.307684',6,'',0,1,0,0),(42,'Hoàng Đức Long','0975682052','khach07@example.com','9 Phạm Hùng, Mễ Trì, Nam Từ Liêm, Hà Nội','','2026-11-11','bank','completed',32000,'2026-11-11 22:32:04.196956','2026-11-27 07:32:04.386634',11,'',0,1,0,0),(43,'Lâm Đức Tài','0338962005','lamductai2005@gmail.com','54 đình xuyên','','2026-11-02','cod','completed',32000,'2026-11-02 15:32:04.196956','2026-11-27 07:32:04.428373',2,'',0,1,0,0),(44,'Lâm Đức Tài','0338962005','lamductai2005@gmail.com','54 đình xuyên','','2026-11-07','cod','completed',18000,'2026-11-07 09:32:04.196956','2026-11-27 07:32:04.522851',2,'',0,1,0,0),(45,'Lê Thu Hằng','0906925666','thuhang@example.com','27 Hoàng Quốc Việt, Nghĩa Tân, Cầu Giấy, Hà Nội','','2026-11-08','cod','completed',34000,'2026-11-08 15:32:04.196956','2026-11-27 07:32:04.620573',14,'',0,1,0,0),(46,'Phạm Đức Thắng','0945355778','ducthang@example.com','21 Nguyễn Trãi, Thượng Đình, Thanh Xuân, Hà Nội','','2026-11-15','cod','completed',68000,'2026-11-15 08:32:04.196956','2026-11-27 07:32:04.660455',15,'',0,1,0,0),(47,'Nguyễn Văn An','0915881399','khach01@example.com','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội','','2026-11-17','bank','completed',35000,'2026-11-17 21:32:04.196956','2026-11-27 07:32:04.711932',5,'',0,1,0,0),(48,'Trần Thanh Tùng','0912345678','tung123@gmail.com','Hà Nội','','2026-11-22','bank','completed',35000,'2026-11-22 20:32:04.196956','2026-11-27 07:32:04.747915',3,'',0,1,0,0),(49,'Trần Quang Huy','0914659085','quanghuy@example.com','27 Hoàng Quốc Việt, Nghĩa Tân, Cầu Giấy, Hà Nội','','2026-11-09','cod','completed',32000,'2026-11-09 01:32:04.196956','2026-11-27 07:32:04.791995',13,'',0,1,0,0),(50,'Trần Thị Bình','0987168976','khach02@example.com','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội','','2026-11-15','bank','completed',32000,'2026-11-15 06:32:04.196956','2026-11-27 07:32:04.832782',6,'',0,1,0,0),(51,'Trần Thị Bình','0987168976','khach02@example.com','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội','','2026-11-10','cod','completed',52000,'2026-11-10 01:32:04.196956','2026-11-27 07:32:04.886919',6,'',0,1,0,0),(52,'Phạm Đức Thắng','0945355778','ducthang@example.com','21 Nguyễn Trãi, Thượng Đình, Thanh Xuân, Hà Nội','','2026-11-16','cod','completed',32000,'2026-11-16 02:32:04.196956','2026-11-27 07:32:04.952910',15,'',0,1,0,0),(53,'Nguyễn Văn An','0915881399','khach01@example.com','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội','','2026-11-08','cod','completed',32000,'2026-11-08 06:32:04.196956','2026-11-27 07:32:04.980459',5,'',0,1,0,0),(54,'Lê Minh Hoàng','0987663440','khach03@example.com','12 Nguyễn Chí Thanh, Láng Thượng, Đống Đa, Hà Nội','','2026-11-20','cod','completed',64000,'2026-11-20 20:32:04.196956','2026-11-27 07:32:05.009348',7,'',0,1,0,0),(55,'Trần Thị Bình','0987168976','khach02@example.com','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội','','2026-11-10','bank','completed',790000,'2026-11-10 18:32:04.196956','2026-11-27 07:32:05.078364',6,'',0,1,0,0),(56,'Vũ Hoàng Lan','0928112658','hoanglan@example.com','103 Kim Mã, Ngọc Khánh, Ba Đình, Hà Nội','','2026-11-14','bank','completed',790000,'2026-11-14 18:32:04.196956','2026-11-27 07:32:05.114321',16,'',0,1,0,0),(57,'Hoàng Đức Long','0975682052','khach07@example.com','9 Phạm Hùng, Mễ Trì, Nam Từ Liêm, Hà Nội','','2026-11-11','bank','completed',395000,'2026-11-11 21:32:04.196956','2026-11-27 07:32:05.151567',11,'',0,1,0,0),(58,'Trần Thanh Tùng','0912345678','tung123@gmail.com','Hà Nội','','2026-11-01','cod','completed',15000,'2026-11-01 01:32:04.196956','2026-11-27 07:32:05.328456',3,'',0,1,0,0),(59,'Trần Thị Bình','0987168976','khach02@example.com','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội','','2026-11-05','bank','completed',35000,'2026-11-05 03:32:04.196956','2026-11-27 07:32:05.365730',6,'',0,1,0,0),(60,'Nguyễn Văn An','0915881399','khach01@example.com','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội','','2026-11-16','cod','completed',70000,'2026-11-16 15:32:04.196956','2026-11-27 07:32:05.399192',5,'',0,1,0,0),(61,'Lâm Đức Tài','0338962005','lamductai2005@gmail.com','54 đình xuyên','','2026-11-22','cod','completed',44000,'2026-11-22 11:32:04.196956','2026-11-27 07:32:05.479027',2,'',0,1,0,0),(62,'Nguyễn Văn An','0915881399','khach01@example.com','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội','','2026-11-14','bank','completed',44000,'2026-11-14 12:32:04.196956','2026-11-27 07:32:05.507980',5,'',0,1,0,0),(63,'Trần Quang Huy','0914659085','quanghuy@example.com','27 Hoàng Quốc Việt, Nghĩa Tân, Cầu Giấy, Hà Nội','','2026-11-05','cod','completed',25000,'2026-11-05 14:32:04.196956','2026-11-27 07:32:05.556534',13,'',0,1,0,0),(64,'Hoàng Đức Long','0975682052','khach07@example.com','9 Phạm Hùng, Mễ Trì, Nam Từ Liêm, Hà Nội','','2026-11-18','bank','completed',25000,'2026-11-18 13:32:04.196956','2026-11-27 07:32:05.595407',11,'',0,1,0,0),(65,'Trần Thị Bình','0987168976','khach02@example.com','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội','','2026-11-21','cod','completed',340000,'2026-11-21 01:32:04.196956','2026-11-27 07:32:05.734177',6,'',0,1,0,0),(66,'Vũ Hoàng Lan','0928112658','hoanglan@example.com','103 Kim Mã, Ngọc Khánh, Ba Đình, Hà Nội','','2026-11-06','bank','completed',170000,'2026-11-06 09:32:04.196956','2026-11-27 07:32:05.769981',16,'',0,1,0,0),(67,'Lâm Đức Tài','0338962005','lamductai2005@gmail.com','54 đình xuyên','','2026-11-30','cod','completed',126720,'2026-11-29 14:04:12.952549','2026-12-06 03:08:12.746423',2,'25/12',17280,1,0,0),(68,'Lê Minh Khang Hoàng','0987663440','minhkhang123@gmail.com','12 Nguyễn Chí Thanh, Láng Thượng, Đống Đa, Hà Nội','','2026-11-23','bank','completed',1110000,'2026-11-23 05:37:24.971782','2026-12-01 05:37:25.430848',7,'',0,1,0,0),(69,'Phạm Thu Hà','0971475136','khach04@example.com','88 Lê Văn Lương, Nhân Chính, Thanh Xuân, Hà Nội','','2026-11-21','bank','completed',3964000,'2026-11-21 05:37:24.971782','2026-12-01 05:37:25.662943',8,'',0,1,0,0),(70,'Đỗ Quốc Bảo','0922948662','khach05@example.com','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội','','2026-11-22','bank','completed',4595000,'2026-11-22 05:37:24.971782','2026-12-01 05:37:25.873219',9,'',0,1,0,0),(71,'Nguyễn Văn An','0915881399','khach01@example.com','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội','','2026-12-04','cod','cancelled',372400,'2026-12-03 13:39:17.400287','2026-12-06 03:08:12.737748',5,'',0,1,7600,1),(72,'Nguyễn Văn Khánh','0963715069','khanh123@gmai.com','42 yên lãng','','2026-12-05','cod','completed',312600,'2026-12-04 16:02:24.550113','2026-12-06 03:07:57.605027',4,'QUA50',50000,1,7400,1),(73,'Đỗ Quốc Bảo','0922948662','khach05@example.com','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội','','2026-12-06','bank','completed',552240,'2026-12-06 03:00:50.790321','2026-12-06 03:07:57.598419',9,'25/12',84960,1,70800,5),(74,'Nguyễn Văn An','0915881399','khach01@example.com','70 Giải Phóng, Phương Mai, Đống Đa, Hà Nội','','2026-12-06','bank','completed',991580,'2026-12-06 03:06:37.140357','2026-12-06 03:07:57.590454',5,'25/12',138360,1,23060,1),(75,'Trần Thanh Tùng','0338962005','tung123@gmail.com','18 yên nghĩa','','2026-12-06','bank','completed',411840,'2026-12-06 03:51:41.239947','2026-12-06 03:52:00.475524',3,'25/12',56160,1,0,0),(76,'Tài','0922948662','lamductai2005@gmail.com','42 yên lãng','','2026-12-19','cod','pending',390000,'2026-12-18 02:59:37.509357','2026-12-18 02:59:37.518912',NULL,'',0,0,0,0),(77,'Tài','0338962005','lamductai2005@gmail.com','42 yên lãng','','2026-12-20','cod','completed',613000,'2026-12-19 08:53:09.212034','2026-12-19 08:54:20.999452',1,'QUA50',50000,1,0,0);
/*!40000 ALTER TABLE `orders_order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders_orderitem`
--

DROP TABLE IF EXISTS `orders_orderitem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders_orderitem` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `product_name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(10,0) NOT NULL,
  `quantity` int unsigned NOT NULL,
  `order_id` bigint NOT NULL,
  `product_id` int DEFAULT NULL,
  `options` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `orders_orderitem_order_id_fe61a34d_fk_orders_order_id` (`order_id`),
  KEY `orders_orderitem_product_id_afe4254a_fk_products_product_id` (`product_id`),
  CONSTRAINT `orders_orderitem_order_id_fe61a34d_fk_orders_order_id` FOREIGN KEY (`order_id`) REFERENCES `orders_order` (`id`),
  CONSTRAINT `orders_orderitem_product_id_afe4254a_fk_products_product_id` FOREIGN KEY (`product_id`) REFERENCES `products_product` (`id`),
  CONSTRAINT `orders_orderitem_chk_1` CHECK ((`quantity` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=132 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders_orderitem`
--

LOCK TABLES `orders_orderitem` WRITE;
/*!40000 ALTER TABLE `orders_orderitem` DISABLE KEYS */;
INSERT INTO `orders_orderitem` VALUES (2,'Macaron hộp 6 cái',120000,1,2,10,''),(3,'Cookie socola chip',15000,1,2,9,''),(5,'Bánh kem socola',380000,2,4,3,''),(6,'Bánh kem socola',380000,1,5,3,''),(7,'Bánh kem dâu tây',350000,1,6,2,''),(8,'Bánh kem dâu tây',350000,1,7,2,''),(9,'Cupcake red velvet',35000,4,8,8,''),(10,'Bánh kem xoài',370000,1,9,14,''),(11,'Bánh kem trà xanh',360000,1,10,4,''),(12,'Macaron hộp 6 cái',120000,1,10,10,''),(13,'Bánh kem xoài',370000,1,10,14,''),(14,'Cupcake vani',30000,3,11,7,''),(15,'Bánh mì nho khô',28000,2,11,18,''),(16,'Cupcake trà xanh',34000,2,11,22,''),(17,'Cookie trà xanh',16000,2,12,26,''),(18,'Bánh cupcake',50000,2,12,11,''),(19,'Bánh chuối',35000,1,13,12,''),(20,'Bánh kem socola',380000,1,13,3,''),(21,'bánh đào',50000,1,13,28,''),(22,'Bánh kem tiramisu',390000,1,14,13,''),(23,'Cookie yến mạch nho khô',18000,3,14,24,''),(24,'Cupcake dâu tây',35000,3,14,21,''),(25,'Bánh kem socola',380000,2,15,3,''),(26,'Bánh chuối',35000,1,15,12,''),(27,'Bánh kem tiramisu',390000,2,15,13,''),(28,'Bánh kem dâu tây',350000,2,16,2,''),(29,'bánh đào',50000,3,17,28,''),(30,'Cookie bơ',12000,1,18,25,''),(31,'Cookie socola chip',15000,2,18,9,''),(32,'Cupcake vani',30000,3,19,7,''),(33,'Macaron hộp 6 cái',120000,1,19,10,''),(34,'Bánh mì socola',30000,1,20,16,''),(35,'Bánh kem xoài',370000,1,21,14,''),(36,'Bánh mì nho khô',28000,3,21,18,''),(37,'Bánh kem tiramisu',390000,1,22,13,''),(38,'Bánh mì sữa tươi',22000,1,22,6,''),(39,'Bánh mì socola',30000,3,23,16,''),(40,'Cupcake socola',32000,3,23,20,''),(41,'Bánh mì nho khô',28000,3,24,18,''),(42,'Bánh chuối',35000,3,24,12,''),(43,'Bánh cupcake',50000,1,25,11,''),(44,'Bánh kem trà xanh',360000,2,25,4,''),(45,'Cupcake cà phê',36000,1,26,23,''),(46,'Cookie bơ',12000,2,26,25,''),(47,'Cupcake vani',30000,1,26,7,''),(48,'Bánh mì nho khô',28000,3,27,18,''),(49,'Bánh kem trà xanh',360000,1,27,4,''),(50,'Bánh mì socola',30000,2,28,16,''),(51,'Bánh mì kem trứng',26000,1,28,19,''),(52,'Cupcake cà phê',36000,1,29,23,''),(53,'Cupcake cà phê',36000,1,30,23,''),(54,'Bánh cupcake',50000,3,30,11,''),(55,'Bánh kem dâu tây',350000,1,31,2,''),(56,'Bánh kem tiramisu',390000,1,32,13,''),(57,'Macaron hộp 12 cái',230000,1,32,27,''),(58,'Cookie yến mạch nho khô',18000,2,33,24,''),(59,'Bánh kem tiramisu',390000,3,33,13,''),(60,'bánh đào',50000,1,33,28,''),(61,'bánh đào',50000,1,34,28,''),(62,'Cupcake cà phê',36000,2,35,23,''),(63,'Bánh mì kem trứng',26000,2,35,19,''),(64,'Bánh mì bơ sữa',25000,1,36,5,''),(65,'Bánh chuối',35000,1,36,12,''),(66,'Bánh kem tiramisu',390000,1,37,13,''),(67,'Cookie bơ',12000,3,37,25,''),(68,'Cupcake vani',30000,3,38,7,''),(69,'Bánh kem dâu tây',350000,2,38,2,''),(70,'Bánh cam',170000,1,39,1,''),(71,'Macaron hộp 12 cái',230000,2,40,27,''),(72,'Macaron hộp 12 cái',230000,1,41,27,''),(73,'Cookie trà xanh',16000,2,42,26,''),(74,'Cookie trà xanh',16000,2,43,26,''),(75,'Cookie yến mạch nho khô',18000,1,44,24,''),(76,'Cupcake trà xanh',34000,1,45,22,''),(77,'Cupcake trà xanh',34000,2,46,22,''),(78,'Cupcake dâu tây',35000,1,47,21,''),(79,'Cupcake dâu tây',35000,1,48,21,''),(80,'Cupcake socola',32000,1,49,20,''),(81,'Cupcake socola',32000,1,50,20,''),(82,'Bánh mì kem trứng',26000,2,51,19,''),(83,'Bánh mì phô mai',32000,1,52,17,''),(84,'Bánh mì phô mai',32000,1,53,17,''),(85,'Bánh mì phô mai',32000,2,54,17,''),(86,'Bánh kem phô mai chanh dây',395000,2,55,15,''),(87,'Bánh kem phô mai chanh dây',395000,2,56,15,''),(88,'Bánh kem phô mai chanh dây',395000,1,57,15,''),(89,'Cookie socola chip',15000,1,58,9,''),(90,'Cupcake red velvet',35000,1,59,8,''),(91,'Cupcake red velvet',35000,2,60,8,''),(92,'Bánh mì sữa tươi',22000,2,61,6,''),(93,'Bánh mì sữa tươi',22000,2,62,6,''),(94,'Bánh mì bơ sữa',25000,1,63,5,''),(95,'Bánh mì bơ sữa',25000,1,64,5,''),(96,'Bánh cam',170000,2,65,1,''),(97,'Bánh cam',170000,1,66,1,''),(98,'Cupcake cà phê',36000,4,67,23,''),(99,'Bánh kem xoài',370000,3,68,14,''),(100,'Bánh kem xoài',370000,3,69,14,''),(101,'Bánh cam',170000,3,69,1,''),(102,'Cupcake trà xanh',34000,1,69,22,''),(103,'Bánh kem socola',380000,3,69,3,''),(104,'Bánh kem tiramisu',390000,3,69,13,''),(105,'Bánh kem socola',380000,1,70,3,''),(106,'Cookie bơ',12000,2,70,25,''),(107,'Bánh mì kem trứng',26000,1,70,19,''),(108,'Cookie trà xanh',16000,3,70,26,''),(109,'Bánh kem socola',380000,3,70,3,''),(110,'Cupcake red velvet',35000,1,70,8,''),(111,'Cookie socola chip',15000,2,70,9,''),(112,'Bánh kem xoài',370000,3,70,14,''),(113,'Bánh mì bơ sữa',25000,3,70,5,''),(114,'Cupcake red velvet',35000,1,70,8,''),(115,'Cookie socola chip',15000,1,70,9,''),(116,'Bánh kem dâu tây',350000,3,70,2,''),(117,'Cookie trà xanh',16000,1,70,26,''),(118,'Macaron hộp 12 cái',230000,1,70,27,''),(119,'Cupcake dâu tây',35000,3,70,21,''),(120,'bánh đào',50000,2,70,28,''),(121,'Bánh mì nho khô',28000,2,70,18,''),(122,'Macaron hộp 6 cái',120000,1,70,10,''),(123,'Bánh kem socola',380000,1,71,3,''),(124,'Bánh kem xoài',370000,1,72,14,''),(125,'Bánh kem tiramisu',663000,1,73,13,'Trái tim · 24 cm'),(126,'Cookie socola chip',15000,3,73,9,''),(127,'Bánh kem xoài',481000,1,74,14,'Tròn · 20 cm'),(128,'Bánh kem phô mai chanh dây',672000,1,74,15,'Tròn · 24 cm'),(129,'Bánh kem trà xanh',468000,1,75,4,'Vuông · 20 cm'),(130,'Bánh kem tiramisu',390000,1,76,13,'Tròn · 16 cm'),(131,'Bánh kem tiramisu',663000,1,77,13,'Vuông · 24 cm');
/*!40000 ALTER TABLE `orders_orderitem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products_category`
--

DROP TABLE IF EXISTS `products_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products_category` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products_category`
--

LOCK TABLES `products_category` WRITE;
/*!40000 ALTER TABLE `products_category` DISABLE KEYS */;
INSERT INTO `products_category` VALUES (1,'Bánh trái cây','banh-trai-cay'),(2,'Bánh kem','banh-kem'),(3,'Bánh mì ngọt','banh-mi-ngot'),(4,'Bánh cupcake','banh-cupcake'),(5,'Bánh quy','banh-quy'),(6,'bánh','banh'),(7,'...','danh-muc');
/*!40000 ALTER TABLE `products_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products_ingredient`
--

DROP TABLE IF EXISTS `products_ingredient`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products_ingredient` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_allergen` tinyint(1) NOT NULL,
  `note` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products_ingredient`
--

LOCK TABLES `products_ingredient` WRITE;
/*!40000 ALTER TABLE `products_ingredient` DISABLE KEYS */;
INSERT INTO `products_ingredient` VALUES (1,'Bột mì','g',1,'Chứa gluten'),(2,'Bột bắp','g',0,''),(3,'Đường','g',0,''),(4,'Đường bột','g',0,''),(5,'Muối','g',0,''),(6,'Men nở','g',0,''),(7,'Bột nở','g',0,''),(8,'Trứng gà','pcs',1,''),(9,'Sữa tươi','ml',1,'Chứa lactose'),(10,'Bơ lạt','g',1,''),(11,'Kem tươi (whipping cream)','ml',1,''),(12,'Phô mai kem (cream cheese)','g',1,''),(13,'Socola đen','g',1,'Có thể chứa sữa, đậu nành'),(14,'Bột cacao','g',0,''),(15,'Bột trà xanh matcha','g',0,''),(16,'Dâu tây','g',0,''),(17,'Hạnh nhân bột','g',1,'Hạt cây'),(18,'Vani','tsp',0,''),(19,'Màu thực phẩm đỏ','tsp',0,''),(20,'Dầu ăn','ml',0,''),(22,'Cà phê','g',0,''),(23,'Xoài','g',0,''),(24,'Chanh dây','g',0,''),(25,'Nho khô','g',0,''),(26,'Yến mạch','g',0,'');
/*!40000 ALTER TABLE `products_ingredient` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products_product`
--

DROP TABLE IF EXISTS `products_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products_product` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(220) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(10,0) NOT NULL,
  `image` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stock` int unsigned NOT NULL,
  `is_available` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `category_id` int NOT NULL,
  `shelf_life` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `storage` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `weight` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shapes` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `products_product_category_id_9b594869_fk` (`category_id`),
  CONSTRAINT `products_product_category_id_9b594869_fk` FOREIGN KEY (`category_id`) REFERENCES `products_category` (`id`),
  CONSTRAINT `products_product_chk_1` CHECK ((`stock` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products_product`
--

LOCK TABLES `products_product` WRITE;
/*!40000 ALTER TABLE `products_product` DISABLE KEYS */;
INSERT INTO `products_product` VALUES (1,'Bánh cam','banh-cam','',170000,'products/BanhTC-cam.jpg',46,1,'2026-10-13 09:51:49.338527','2026-12-06 03:37:13.031037',1,'02','18','60',''),(2,'Bánh kem dâu tây','banh-kem-dau-tay','Bánh bông lan mềm, kem tươi và dâu tây Đà Lạt.',350000,'products/BK-dautay.jpg',7,1,'2026-11-04 04:52:54.454715','2026-12-06 02:44:43.391075',2,'02 ngày','Ngăn mát tủ lạnh 2-8°C','500g','Tròn, Vuông, Trái tim'),(3,'Bánh kem socola','banh-kem-socola','Socola đen đậm vị, phủ ganache mịn.',380000,'products/BK-socola.jpg',9,1,'2026-11-04 04:52:54.462594','2026-12-06 02:44:43.389504',2,'02 ngày','Ngăn mát tủ lạnh 2-8°C','500g','Tròn, Vuông, Trái tim'),(4,'Bánh kem trà xanh','banh-kem-tra-xanh','Vị matcha thanh nhẹ, ít ngọt.',360000,'products/BK-traxanh.jpg',7,1,'2026-11-04 04:52:54.470294','2026-12-19 08:53:43.386564',2,'02 ngày','Ngăn mát tủ lạnh 2-8°C','500g','Tròn, Vuông, Trái tim'),(5,'Bánh mì bơ sữa','banh-mi-bo-sua','Mềm xốp, thơm mùi bơ sữa.',25000,'products/BM-Bosua.jpg',37,1,'2026-11-04 04:52:54.486520','2026-12-03 03:56:25.112388',3,'03 ngày','Nhiệt độ điều hoà','75g',''),(6,'Bánh mì sữa tươi','banh-mi-sua-tuoi','Nhân kem sữa béo ngậy.',22000,'products/BM-suatuoi.jpg',35,1,'2026-11-04 04:52:54.492969','2026-12-03 03:55:34.423181',3,'03 ngày','Nhiệt độ điều hoà','75g',''),(7,'Cupcake vani','cupcake-vani','Cupcake vani phủ kem bơ.',30000,'products/Cupcake-vani.jpg',20,1,'2026-11-04 04:52:54.505238','2026-11-23 06:17:12.407315',4,'02 ngày','Nhiệt độ điều hoà','60g',''),(8,'Cupcake red velvet','cupcake-red-velvet','Red velvet với kem phô mai.',35000,'products/Cupcake-red.jpg',18,1,'2026-11-04 04:52:54.512547','2026-11-24 13:30:20.406394',4,'02 ngày','Ngăn mát tủ lạnh 2-8°C','70g',''),(9,'Cookie socola chip','cookie-socola-chip','Giòn rụm, nhiều socola chip.',15000,'products/socola-chip.jpg',61,1,'2026-11-04 04:52:54.527167','2026-12-06 03:00:50.805547',5,'10 ngày','Nơi khô ráo, thoáng mát','40g',''),(10,'Macaron hộp 6 cái','macaron-hop-6-cai','Macaron nhiều vị, đóng hộp quà.',120000,'products/macaron-6.jpg',16,1,'2026-11-04 04:52:54.534472','2026-12-06 03:35:39.444781',5,'05 ngày','Ngăn mát tủ lạnh 2-8°C','90g',''),(11,'Bánh cupcake','banh-cupcake','',50000,'products/Cupcake.jpg',14,1,'2026-11-09 06:46:11.294406','2026-12-03 03:59:26.156144',4,'','','',''),(12,'Bánh chuối','banh-chui','ngon',35000,'products/BanhTC-chuoi.jpg',28,1,'2026-11-23 06:18:54.472202','2026-12-03 03:58:30.434448',1,'02','Ngăn mát tủ lạnh 2-8°C','90g',''),(13,'Bánh kem tiramisu','banh-kem-tiramisu','Cốt bánh thấm cà phê, kem phô mai mềm mịn, rắc cacao.',390000,'products/BK-tiramisu.jpg',11,1,'2026-11-26 10:30:41.286760','2026-12-19 08:53:09.215307',2,'02 ngày','Ngăn mát tủ lạnh 2-8°C','500g','Tròn, Vuông, Trái tim'),(14,'Bánh kem xoài','banh-kem-xoai','Kem tươi nhẹ béo cùng xoài chín ngọt thơm.',370000,'products/BK-xoai.jpg',12,1,'2026-11-26 10:30:41.304365','2026-12-06 03:06:37.146886',2,'02 ngày','Ngăn mát tủ lạnh 2-8°C','500g','Tròn, Vuông, Trái tim'),(15,'Bánh kem phô mai chanh dây','banh-kem-pho-mai-chanh-day','Vị phô mai béo cân bằng với chanh dây chua nhẹ.',395000,'products/BK-pmcd.jpg',13,1,'2026-11-26 10:30:41.319479','2026-12-06 03:06:37.152051',2,'02 ngày','Ngăn mát tủ lạnh 2-8°C','500g','Tròn, Vuông, Trái tim'),(16,'Bánh mì socola','banh-mi-socola','Ruột mềm, nhân socola chảy ngọt dịu.',30000,'products/BM-Socola.jpg',33,1,'2026-11-26 10:30:41.335108','2026-12-03 03:55:15.652987',3,'03 ngày','Nhiệt độ điều hoà','80g',''),(17,'Bánh mì phô mai','banh-mi-pho-mai','Phô mai béo mặn nhẹ trên nền bánh mì bơ sữa.',32000,'products/BM-Nhokho_ntO36dL.jpg',30,1,'2026-11-26 10:30:41.349847','2026-12-03 03:55:04.271038',3,'03 ngày','Nhiệt độ điều hoà','85g',''),(18,'Bánh mì nho khô','banh-mi-nho-kho','Bánh mì mềm xen nho khô thơm ngọt tự nhiên.',28000,'products/BM-Nhokho.jpg',28,1,'2026-11-26 10:30:41.362843','2026-12-03 03:54:55.806562',3,'03 ngày','Nhiệt độ điều hoà','80g',''),(19,'Bánh mì kem trứng','banh-mi-kem-trung','Nhân kem trứng sữa béo mịn, vỏ bánh vàng bóng.',26000,'products/BM-kemtrung.jpg',34,1,'2026-11-26 10:30:41.377099','2026-12-03 03:54:43.982123',3,'03 ngày','Nhiệt độ điều hoà','80g',''),(20,'Cupcake socola','cupcake-socola','Cốt cacao đậm vị phủ kem socola.',32000,'products/Cupcake-socola.jpg',29,1,'2026-11-26 10:30:41.390792','2026-11-26 10:48:12.936039',4,'02 ngày','Nhiệt độ điều hoà','70g',''),(21,'Cupcake dâu tây','cupcake-dau-tay','Cốt vani mềm, kem bơ dâu tây tươi mát.',35000,'products/Cupcake-dautay.jpg',27,1,'2026-11-26 10:30:41.404094','2026-11-26 10:48:22.715090',4,'02 ngày','Nhiệt độ điều hoà','65g',''),(22,'Cupcake trà xanh','cupcake-tra-xanh','Hương matcha thanh nhẹ, ít ngọt.',34000,'products/Cupcake-traxanh.jpg',27,1,'2026-11-26 10:30:41.417587','2026-11-26 10:48:32.185977',4,'02 ngày','Nhiệt độ điều hoà','65g',''),(23,'Cupcake cà phê','cupcake-ca-phe','Cốt bánh thơm cà phê, kem bơ vani béo nhẹ.',36000,'products/Cupcake-cafe.jpg',20,1,'2026-11-26 10:30:41.430989','2026-11-29 14:04:12.961093',4,'02 ngày','Nhiệt độ điều hoà','70g',''),(24,'Cookie yến mạch nho khô','cookie-yen-mach-nho-kho','Giòn dai, nhiều yến mạch và nho khô.',17000,'products/Cookie-YenMachNK.jpg',48,1,'2026-11-26 10:30:41.447522','2026-12-06 03:36:38.282566',5,'10 ngày','Nơi khô ráo, thoáng mát','45g',''),(25,'Cookie bơ','cookie-bo','Cookie bơ thơm, tan trong miệng.',12000,'products/Cookie-Bo.jpg',58,1,'2026-11-26 10:30:41.460718','2026-12-03 03:49:53.748919',5,'10 ngày','Nơi khô ráo, thoáng mát','35g',''),(26,'Cookie trà xanh','cookie-tra-xanh','Cookie matcha giòn nhẹ, vị trà thanh.',16000,'products/Cookie-TraXanh.jpg',48,1,'2026-11-26 10:30:41.471978','2026-12-03 03:49:43.905502',5,'10 ngày','Nơi khô ráo, thoáng mát','40g',''),(27,'Macaron hộp 12 cái','macaron-hop-12-cai','Hộp 12 macaron nhiều vị, hợp làm quà tặng.',219000,'products/macaron-12.jpg',12,1,'2026-11-26 10:30:41.483123','2026-12-06 03:36:38.276124',5,'05 ngày','Ngăn mát tủ lạnh 2-8°C','180g',''),(28,'bánh đào','banh-djao','ngon - mềm - mịm',50000,'products/BanhTC-dao.jpg',17,1,'2026-11-26 11:41:12.002607','2026-12-06 04:50:00.972762',1,'02 ngày','Ngăn mát tủ lạnh 2-8°C','67','Tròn, Vuông');
/*!40000 ALTER TABLE `products_product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products_productingredient`
--

DROP TABLE IF EXISTS `products_productingredient`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products_productingredient` (
  `id` int NOT NULL AUTO_INCREMENT,
  `quantity` decimal(8,2) DEFAULT NULL,
  `ingredient_id` int NOT NULL,
  `product_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_ingredient_per_product` (`product_id`,`ingredient_id`),
  KEY `products_productingr_ingredient_id_21301959_fk_products_` (`ingredient_id`),
  CONSTRAINT `products_productingr_ingredient_id_21301959_fk_products_` FOREIGN KEY (`ingredient_id`) REFERENCES `products_ingredient` (`id`),
  CONSTRAINT `products_productingr_product_id_87a2fd2f_fk_products_` FOREIGN KEY (`product_id`) REFERENCES `products_product` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=157 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products_productingredient`
--

LOCK TABLES `products_productingredient` WRITE;
/*!40000 ALTER TABLE `products_productingredient` DISABLE KEYS */;
INSERT INTO `products_productingredient` VALUES (1,120.00,1,2),(2,4.00,8,2),(3,100.00,3,2),(4,60.00,9,2),(5,300.00,11,2),(6,250.00,16,2),(7,1.00,18,2),(8,110.00,1,3),(9,30.00,14,3),(10,4.00,8,3),(11,110.00,3,3),(12,200.00,13,3),(13,250.00,11,3),(14,50.00,10,3),(15,120.00,1,4),(16,12.00,15,4),(17,4.00,8,4),(18,100.00,3,4),(19,60.00,9,4),(20,300.00,11,4),(21,60.00,1,5),(22,8.00,10,5),(23,25.00,9,5),(24,6.00,3,5),(25,1.00,6,5),(26,1.00,8,5),(27,1.00,5,5),(28,55.00,1,6),(29,35.00,9,6),(30,7.00,3,6),(31,1.00,6,6),(32,15.00,11,6),(33,1.00,5,6),(34,35.00,1,7),(35,25.00,10,7),(36,30.00,3,7),(37,1.00,8,7),(38,20.00,9,7),(39,1.00,18,7),(40,1.00,7,7),(41,35.00,1,8),(42,3.00,14,8),(43,20.00,10,8),(44,30.00,3,8),(45,1.00,8,8),(46,25.00,12,8),(47,1.00,19,8),(48,30.00,1,9),(49,20.00,10,9),(50,15.00,3,9),(51,1.00,8,9),(52,15.00,13,9),(53,60.00,17,10),(54,60.00,4,10),(55,40.00,3,10),(56,2.00,8,10),(57,30.00,11,10),(58,NULL,10,1),(59,0.02,8,1),(60,NULL,3,1),(61,NULL,1,11),(62,NULL,14,11),(63,NULL,7,11),(64,NULL,19,1),(65,100.00,1,13),(66,4.00,8,13),(67,100.00,3,13),(68,250.00,12,13),(69,200.00,11,13),(70,15.00,22,13),(71,15.00,14,13),(72,120.00,1,14),(73,4.00,8,14),(74,100.00,3,14),(75,300.00,11,14),(76,250.00,23,14),(77,1.00,18,14),(78,300.00,12,15),(79,200.00,11,15),(80,3.00,8,15),(81,90.00,3,15),(82,80.00,24,15),(83,60.00,1,15),(84,60.00,1,16),(85,20.00,13,16),(86,25.00,9,16),(87,7.00,3,16),(88,1.00,6,16),(89,8.00,10,16),(90,60.00,1,17),(91,25.00,12,17),(92,25.00,9,17),(93,8.00,10,17),(94,1.00,6,17),(95,1.00,5,17),(96,60.00,1,18),(97,20.00,25,18),(98,25.00,9,18),(99,8.00,3,18),(100,1.00,6,18),(101,1.00,8,18),(102,55.00,1,19),(103,2.00,8,19),(104,35.00,9,19),(105,15.00,11,19),(106,8.00,3,19),(107,1.00,6,19),(108,35.00,1,20),(109,8.00,14,20),(110,25.00,10,20),(111,30.00,3,20),(112,1.00,8,20),(113,15.00,13,20),(114,35.00,1,21),(115,25.00,10,21),(116,30.00,3,21),(117,1.00,8,21),(118,25.00,16,21),(119,1.00,18,21),(120,35.00,1,22),(121,4.00,15,22),(122,25.00,10,22),(123,28.00,3,22),(124,1.00,8,22),(125,20.00,9,22),(126,35.00,1,23),(127,4.00,22,23),(128,25.00,10,23),(129,30.00,3,23),(130,1.00,8,23),(131,1.00,18,23),(132,20.00,26,24),(133,20.00,1,24),(134,20.00,10,24),(135,15.00,3,24),(136,10.00,25,24),(137,1.00,8,24),(138,30.00,1,25),(139,25.00,10,25),(140,12.00,4,25),(141,1.00,8,25),(142,1.00,18,25),(143,28.00,1,26),(144,3.00,15,26),(145,22.00,10,26),(146,14.00,3,26),(147,1.00,8,26),(148,120.00,17,27),(149,120.00,4,27),(150,80.00,3,27),(151,4.00,8,27),(152,60.00,11,27),(153,200.00,1,28),(154,200.00,7,28),(155,200.00,3,28),(156,200.00,9,28);
/*!40000 ALTER TABLE `products_productingredient` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products_productsize`
--

DROP TABLE IF EXISTS `products_productsize`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products_productsize` (
  `id` int NOT NULL AUTO_INCREMENT,
  `size_cm` smallint unsigned NOT NULL,
  `price` decimal(10,0) NOT NULL,
  `product_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_size_per_product` (`product_id`,`size_cm`),
  CONSTRAINT `products_productsize_product_id_37863ebf_fk_products_product_id` FOREIGN KEY (`product_id`) REFERENCES `products_product` (`id`),
  CONSTRAINT `products_productsize_chk_1` CHECK ((`size_cm` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products_productsize`
--

LOCK TABLES `products_productsize` WRITE;
/*!40000 ALTER TABLE `products_productsize` DISABLE KEYS */;
INSERT INTO `products_productsize` VALUES (1,16,395000,15),(2,20,514000,15),(3,24,672000,15),(4,16,370000,14),(5,20,481000,14),(6,24,629000,14),(7,16,390000,13),(8,20,507000,13),(9,24,663000,13),(10,16,360000,4),(11,20,468000,4),(12,24,612000,4),(13,16,380000,3),(14,20,494000,3),(15,24,646000,3),(16,16,350000,2),(17,20,455000,2),(18,24,595000,2);
/*!40000 ALTER TABLE `products_productsize` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products_review`
--

DROP TABLE IF EXISTS `products_review`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products_review` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rating` smallint unsigned NOT NULL,
  `comment` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_visible` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `product_id` int NOT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_review_per_user_product` (`product_id`,`user_id`),
  KEY `products_review_user_id_2e53b831_fk_auth_user_id` (`user_id`),
  CONSTRAINT `products_review_product_id_d933ffa7_fk_products_product_id` FOREIGN KEY (`product_id`) REFERENCES `products_product` (`id`),
  CONSTRAINT `products_review_user_id_2e53b831_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `products_review_chk_1` CHECK ((`rating` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=85 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products_review`
--

LOCK TABLES `products_review` WRITE;
/*!40000 ALTER TABLE `products_review` DISABLE KEYS */;
INSERT INTO `products_review` VALUES (1,4,'ngon',1,'2026-11-09 06:55:26.787255','2026-11-09 06:55:26.787297',10,2),(2,4,'ngon - rẻ',1,'2026-11-14 06:20:11.467132','2026-11-14 06:20:11.467168',1,2),(3,4,'ok',1,'2026-11-24 13:30:36.516568','2026-11-24 13:30:36.516603',3,3),(4,5,'Nhân viên tư vấn nhiệt tình, bánh tươi ngon. Giá hợp lý so với chất lượng.',1,'2026-11-27 07:20:55.815315','2026-11-27 07:20:55.815354',11,5),(5,5,'Nhân viên tư vấn nhiệt tình, bánh tươi ngon. Giá hợp lý so với chất lượng.',1,'2026-11-27 07:20:57.156195','2026-11-27 07:20:57.156278',16,9),(6,5,'Mua làm quà sinh nhật cho bạn, bạn rất thích. Trang trí xinh và hương vị rất ổn.',1,'2026-11-27 07:20:57.205961','2026-11-27 07:20:57.205983',14,9),(7,5,'Nhân viên tư vấn nhiệt tình, bánh tươi ngon. Giá hợp lý so với chất lượng.',1,'2026-11-27 07:20:57.643793','2026-11-27 07:20:57.643836',20,10),(8,4,'Giao hàng nhanh, bánh tươi. Nếu giảm bớt độ ngọt một chút thì tuyệt vời hơn.',1,'2026-11-27 07:20:58.190613','2026-11-27 07:20:58.190666',7,11),(9,5,'Lần thứ hai đặt ở đây, vẫn giữ được chất lượng như lần đầu. Rất đáng thử.',1,'2026-11-27 07:20:58.657314','2026-11-27 07:20:58.657372',18,12),(10,5,'Mua làm quà sinh nhật cho bạn, bạn rất thích. Trang trí xinh và hương vị rất ổn.',1,'2026-11-27 07:20:59.612689','2026-12-04 06:15:10.331756',11,2),(11,5,'Bánh mềm, ngọt vừa phải, giao đúng giờ. Cả nhà ăn đều khen, chắc chắn sẽ đặt lại.',1,'2026-11-27 07:20:59.646236','2026-11-27 07:20:59.646294',2,14),(12,4,'Giao hàng nhanh, bánh tươi. Nếu giảm bớt độ ngọt một chút thì tuyệt vời hơn.',1,'2026-11-27 07:21:00.165000','2026-11-27 07:21:00.165032',28,15),(13,4,'Giao hàng nhanh, bánh tươi. Nếu giảm bớt độ ngọt một chút thì tuyệt vời hơn.',1,'2026-11-27 07:21:00.622994','2026-11-27 07:21:00.623032',19,16),(14,5,'Lần thứ hai đặt ở đây, vẫn giữ được chất lượng như lần đầu. Rất đáng thử.',1,'2026-11-27 07:21:01.128207','2026-11-27 07:21:01.128264',25,17),(15,5,'Hương vị đậm đà mà không quá ngọt, hợp khẩu vị cả người lớn và trẻ nhỏ.',1,'2026-11-25 13:32:04.196956','2026-11-27 07:32:04.242049',28,6),(16,5,'Đóng gói cẩn thận, bánh còn nguyên vẹn khi nhận. Vị béo nhẹ, không bị ngấy.',1,'2026-11-06 11:32:04.196956','2026-11-27 07:32:04.250403',28,8),(17,5,'Cookie giòn ngoài mềm trong, thơm bơ, ăn kèm trà rất hợp.',1,'2026-11-22 04:32:04.196956','2026-11-27 07:32:04.265062',27,14),(18,4,'Bánh ngon, giá hợp lý. Lần sau mình sẽ thử thêm các loại khác của tiệm.',1,'2026-11-16 04:32:04.196956','2026-11-27 07:32:04.295075',27,7),(19,4,'Chất lượng tốt, chỉ tiếc là phần trang trí hơi đơn giản so với mong đợi.',1,'2026-11-09 18:32:04.196956','2026-11-27 07:32:04.328918',27,6),(20,5,'Hương vị đậm đà mà không quá ngọt, hợp khẩu vị cả người lớn và trẻ nhỏ.',1,'2026-11-21 21:32:04.196956','2026-11-27 07:32:04.365977',26,5),(21,5,'Cookie giòn ngoài mềm trong, thơm bơ, ăn kèm trà rất hợp.',1,'2026-11-14 06:32:04.196956','2026-11-27 07:32:04.412794',26,11),(22,5,'Bánh làm mới trong ngày nên rất tươi, ăn là thấy khác biệt ngay.',1,'2026-11-07 16:32:04.196956','2026-11-27 07:32:04.448888',26,2),(23,5,'Cookie giòn ngoài mềm trong, thơm bơ, ăn kèm trà rất hợp.',1,'2026-11-23 16:32:04.196956','2026-11-27 07:32:04.469032',25,11),(24,5,'Bánh làm mới trong ngày nên rất tươi, ăn là thấy khác biệt ngay.',1,'2026-11-23 00:32:04.196956','2026-11-27 07:32:04.479258',25,8),(25,3,'Bánh tạm được, mong lần sau cửa hàng điều chỉnh độ ngọt nhẹ hơn.',1,'2026-11-15 00:32:04.196956','2026-11-27 07:32:04.495182',24,6),(26,5,'Mua làm quà cho bạn, bạn rất thích. Trang trí xinh và hương vị rất ổn.',1,'2026-11-23 00:32:04.196956','2026-11-27 07:32:04.508108',24,15),(27,4,'Bánh ngon, vị hơi ngọt với mình nhưng cốt bánh rất mềm. Sẽ giới thiệu bạn bè.',1,'2026-11-11 13:32:04.196956','2026-11-27 07:32:04.543328',24,2),(28,5,'Đặt buổi sáng, chiều nhận được bánh. Nhanh và đúng như hình, rất hài lòng.',1,'2026-11-06 19:32:04.196956','2026-11-27 07:32:04.561765',23,16),(29,5,'Đóng gói cẩn thận, bánh còn nguyên vẹn khi nhận. Vị béo nhẹ, không bị ngấy.',1,'2026-11-20 17:32:04.196956','2026-11-27 07:32:04.575997',23,14),(30,5,'Hương vị đậm đà mà không quá ngọt, hợp khẩu vị cả người lớn và trẻ nhỏ.',1,'2026-11-08 06:32:04.196956','2026-11-27 07:32:04.590620',23,13),(31,3,'Bánh tạm được, mong lần sau cửa hàng điều chỉnh độ ngọt nhẹ hơn.',1,'2026-11-15 16:32:04.196956','2026-11-27 07:32:04.607620',22,5),(32,5,'Đặt buổi sáng, chiều nhận được bánh. Nhanh và đúng như hình, rất hài lòng.',1,'2026-11-12 16:32:04.196956','2026-11-27 07:32:04.644799',22,14),(33,5,'Bánh làm mới trong ngày nên rất tươi, ăn là thấy khác biệt ngay.',1,'2026-11-18 16:32:04.196956','2026-11-27 07:32:04.678708',22,15),(34,4,'Ăn vừa miệng, giao đúng hẹn. Cho 4 sao vì mình mong phần bánh to hơn một chút.',1,'2026-11-07 00:32:04.196956','2026-11-27 07:32:04.697466',21,6),(35,4,'Cupcake ngon, kem hơi ngọt một chút nhưng nhìn rất xinh.',1,'2026-11-21 00:32:04.196956','2026-11-27 07:32:04.735805',21,5),(36,5,'Bánh mềm, ngọt vừa phải, giao đúng giờ. Cả nhà ăn đều khen, chắc chắn sẽ đặt lại.',1,'2026-11-26 23:32:04.196956','2026-11-27 07:32:04.767368',21,3),(37,4,'Bánh ngon, vị hơi ngọt với mình nhưng cốt bánh rất mềm. Sẽ giới thiệu bạn bè.',1,'2026-11-11 11:32:04.196956','2026-11-27 07:32:04.815648',20,13),(38,4,'Cupcake ngon, kem hơi ngọt một chút nhưng nhìn rất xinh.',1,'2026-11-20 16:32:04.196956','2026-11-27 07:32:04.853697',20,6),(39,4,'Hương vị ổn, đóng gói đẹp. Mong cửa hàng có thêm nhiều vị mới.',1,'2026-11-07 12:32:04.196956','2026-11-27 07:32:04.873248',19,12),(40,3,'Bánh tạm được, mong lần sau cửa hàng điều chỉnh độ ngọt nhẹ hơn.',1,'2026-11-16 03:32:04.196956','2026-11-27 07:32:04.909788',19,6),(41,5,'Nhân viên tư vấn nhiệt tình, bánh tươi ngon. Giá hợp lý so với chất lượng.',1,'2026-11-08 21:32:04.196956','2026-11-27 07:32:04.931499',18,5),(42,5,'Bánh mì mềm, thơm bơ sữa, ăn sáng cùng cà phê là hết ý.',1,'2026-11-23 06:32:04.196956','2026-11-27 07:32:04.940741',18,9),(43,4,'Hương vị ổn, đóng gói đẹp. Mong cửa hàng có thêm nhiều vị mới.',1,'2026-11-22 03:32:04.196956','2026-11-27 07:32:04.967477',17,15),(44,5,'Bánh mì mềm, thơm bơ sữa, ăn sáng cùng cà phê là hết ý.',1,'2026-11-10 14:32:04.196956','2026-11-27 07:32:04.997253',17,5),(45,5,'Lần thứ hai đặt ở đây, vẫn giữ được chất lượng như lần đầu. Rất đáng thử.',1,'2026-11-26 04:32:04.196956','2026-11-27 07:32:05.028375',17,7),(46,4,'Chất lượng tốt, chỉ tiếc là phần trang trí hơi đơn giản so với mong đợi.',1,'2026-11-10 01:32:04.196956','2026-11-27 07:32:05.046480',16,12),(47,4,'Giao hàng nhanh, bánh tươi. Nếu giảm bớt độ ngọt một chút thì tuyệt vời hơn.',1,'2026-11-14 04:32:04.196956','2026-11-27 07:32:05.058444',16,10),(48,5,'Mua làm quà cho bạn, bạn rất thích. Trang trí xinh và hương vị rất ổn.',1,'2026-11-13 00:32:04.196956','2026-11-27 07:32:05.099734',15,6),(49,5,'Bánh kem mềm xốp, lớp kem mịn và béo nhẹ, không bị ngấy. Dùng cho sinh nhật rất hợp.',1,'2026-11-20 02:32:04.196956','2026-11-27 07:32:05.136437',15,16),(50,5,'Lần thứ hai đặt ở đây, vẫn giữ được chất lượng như lần đầu. Rất đáng thử.',1,'2026-11-15 21:32:04.196956','2026-11-27 07:32:05.173084',15,11),(51,5,'Bánh mềm, ngọt vừa phải, giao đúng giờ. Cả nhà ăn đều khen, chắc chắn sẽ đặt lại.',1,'2026-11-21 23:32:04.196956','2026-11-27 07:32:05.192686',14,5),(52,4,'Bánh kem ngon, kem hơi nhiều với mình nhưng cốt bánh rất mềm.',1,'2026-11-18 19:32:04.196956','2026-11-27 07:32:05.204908',14,4),(53,3,'Bánh tạm được, mong lần sau cửa hàng điều chỉnh độ ngọt nhẹ hơn.',1,'2026-11-24 23:32:04.196956','2026-11-27 07:32:05.220354',13,15),(54,5,'Bánh kem trang trí đẹp, cắt ra các lớp rất đều. Mọi người đều khen ngon.',1,'2026-11-20 05:32:04.196956','2026-11-27 07:32:05.230285',13,14),(55,5,'Đóng gói cẩn thận, bánh còn nguyên vẹn khi nhận. Vị béo nhẹ, không bị ngấy.',1,'2026-11-13 07:32:04.196956','2026-11-27 07:32:05.239626',13,17),(56,3,'Bánh tạm được, mong lần sau cửa hàng điều chỉnh độ ngọt nhẹ hơn.',1,'2026-11-17 15:32:04.196956','2026-11-27 07:32:05.251414',12,7),(57,4,'Hương vị ổn, đóng gói đẹp. Mong cửa hàng có thêm nhiều vị mới.',1,'2026-11-12 15:32:04.196956','2026-11-27 07:32:05.260316',12,16),(58,4,'Bánh ngon, giá hợp lý. Lần sau mình sẽ thử thêm các loại khác của tiệm.',1,'2026-11-16 07:32:04.196956','2026-11-27 07:32:05.269452',12,6),(59,4,'Cupcake ngon, kem hơi ngọt một chút nhưng nhìn rất xinh.',1,'2026-11-10 22:32:04.196956','2026-11-27 07:32:05.280789',11,11),(60,5,'Bánh mềm, ngọt vừa phải, giao đúng giờ. Cả nhà ăn đều khen, chắc chắn sẽ đặt lại.',1,'2026-11-24 19:32:04.196956','2026-11-27 07:32:05.292388',10,5),(61,4,'Chất lượng tốt, chỉ tiếc là phần trang trí hơi đơn giản so với mong đợi.',1,'2026-11-08 00:32:04.196956','2026-11-27 07:32:05.300200',10,8),(62,3,'Vị hơi ngọt so với khẩu vị của mình, nhưng đóng gói cẩn thận.',1,'2026-11-20 20:32:04.196956','2026-11-27 07:32:05.310248',9,8),(63,5,'Bánh làm mới trong ngày nên rất tươi, ăn là thấy khác biệt ngay.',1,'2026-11-15 05:32:04.196956','2026-11-27 07:32:05.318255',9,2),(64,5,'Bánh quy giòn tan, không quá ngọt. Mua thêm để dành ăn dần.',1,'2026-11-07 01:32:04.196956','2026-11-27 07:32:05.345379',9,3),(65,4,'Cupcake ngon, kem hơi ngọt một chút nhưng nhìn rất xinh.',1,'2026-11-16 16:32:04.196956','2026-11-27 07:32:05.355624',8,3),(66,5,'Trang trí đẹp mắt, vị cân bằng, ăn một cái là muốn thêm cái nữa.',1,'2026-11-07 11:32:04.196956','2026-11-27 07:32:05.383665',8,6),(67,4,'Chất lượng tốt, chỉ tiếc là phần trang trí hơi đơn giản so với mong đợi.',1,'2026-11-22 15:32:04.196956','2026-11-27 07:32:05.419067',8,5),(68,4,'Cupcake ngon, kem hơi ngọt một chút nhưng nhìn rất xinh.',1,'2026-11-19 16:32:04.196956','2026-11-27 07:32:05.435746',7,5),(69,5,'Đặt buổi sáng, chiều nhận được bánh. Nhanh và đúng như hình, rất hài lòng.',1,'2026-11-24 15:32:04.196956','2026-11-27 07:32:05.445752',7,8),(70,5,'Hương vị đậm đà mà không quá ngọt, hợp khẩu vị cả người lớn và trẻ nhỏ.',1,'2026-11-24 16:32:04.196956','2026-11-27 07:32:05.465419',6,10),(71,4,'Chất lượng tốt, chỉ tiếc là phần trang trí hơi đơn giản so với mong đợi.',1,'2026-11-25 12:32:04.196956','2026-11-27 07:32:05.495100',6,2),(72,5,'Ruột bánh mềm xốp, nhân vừa ăn, để qua ngày vẫn không bị khô.',1,'2026-11-17 12:32:04.196956','2026-11-27 07:32:05.526388',6,5),(73,5,'Đóng gói cẩn thận, bánh còn nguyên vẹn khi nhận. Vị béo nhẹ, không bị ngấy.',1,'2026-11-12 07:32:04.196956','2026-11-27 07:32:05.543475',5,16),(74,5,'Mua làm quà cho bạn, bạn rất thích. Trang trí xinh và hương vị rất ổn.',1,'2026-11-10 17:32:04.196956','2026-11-27 07:32:05.578867',5,13),(75,5,'Nhân viên tư vấn nhiệt tình, bánh tươi ngon. Giá hợp lý so với chất lượng.',1,'2026-11-22 15:32:04.196956','2026-11-27 07:32:05.615961',5,11),(76,5,'Hương vị đậm đà mà không quá ngọt, hợp khẩu vị cả người lớn và trẻ nhỏ.',1,'2026-11-17 04:32:04.196956','2026-11-27 07:32:05.633863',4,12),(77,4,'Bánh ngon, vị hơi ngọt với mình nhưng cốt bánh rất mềm. Sẽ giới thiệu bạn bè.',1,'2026-11-16 21:32:04.196956','2026-11-27 07:32:05.645508',4,11),(78,4,'Giao hàng nhanh, bánh tươi. Nếu giảm bớt độ ngọt một chút thì tuyệt vời hơn.',1,'2026-11-21 07:32:04.196956','2026-11-27 07:32:05.657909',4,5),(79,4,'Chất lượng tốt, chỉ tiếc là phần trang trí hơi đơn giản so với mong đợi.',1,'2026-11-24 06:32:04.196956','2026-11-27 07:32:05.676727',3,6),(80,4,'Hương vị ổn, đóng gói đẹp. Mong cửa hàng có thêm nhiều vị mới.',1,'2026-11-07 03:32:04.196956','2026-11-27 07:32:05.686316',3,4),(81,5,'Cốt bánh ẩm, kem tươi thơm. Cả nhà chia nhau hết sạch trong buổi tối.',1,'2026-11-13 17:32:04.196956','2026-11-27 07:32:05.701709',2,4),(82,4,'Hương vị ổn, đóng gói đẹp. Mong cửa hàng có thêm nhiều vị mới.',1,'2026-11-06 22:32:04.196956','2026-11-27 07:32:05.713123',2,2),(83,5,'Hương vị đậm đà mà không quá ngọt, hợp khẩu vị cả người lớn và trẻ nhỏ.',1,'2026-11-24 02:32:04.196956','2026-11-27 07:32:05.755555',1,6),(84,5,'Đặt buổi sáng, chiều nhận được bánh. Nhanh và đúng như hình, rất hài lòng.',1,'2026-11-11 14:32:04.196956','2026-11-27 07:32:05.788136',1,16);
/*!40000 ALTER TABLE `products_review` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products_wishlist`
--

DROP TABLE IF EXISTS `products_wishlist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products_wishlist` (
  `id` int NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `product_id` int NOT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_wishlist_per_user_product` (`user_id`,`product_id`),
  KEY `products_wishlist_product_id_7c798228_fk_products_product_id` (`product_id`),
  CONSTRAINT `products_wishlist_product_id_7c798228_fk_products_product_id` FOREIGN KEY (`product_id`) REFERENCES `products_product` (`id`),
  CONSTRAINT `products_wishlist_user_id_eea5692f_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products_wishlist`
--

LOCK TABLES `products_wishlist` WRITE;
/*!40000 ALTER TABLE `products_wishlist` DISABLE KEYS */;
INSERT INTO `products_wishlist` VALUES (2,'2026-11-26 12:51:01.311621',2,3),(3,'2026-11-27 07:20:55.823141',16,5),(4,'2026-11-27 07:20:55.829402',10,5),(5,'2026-11-27 07:20:56.140781',16,6),(6,'2026-11-27 07:20:56.146961',7,6),(7,'2026-11-27 07:20:56.153126',19,6),(8,'2026-11-27 07:20:56.158357',11,6),(9,'2026-11-27 07:20:56.471572',20,7),(10,'2026-11-27 07:20:56.479770',14,7),(11,'2026-11-27 07:20:56.485315',23,7),(12,'2026-11-27 07:20:56.490797',15,7),(13,'2026-11-27 07:20:56.867739',19,8),(14,'2026-11-27 07:20:56.876417',26,8),(15,'2026-11-27 07:20:56.884454',15,8),(16,'2026-11-27 07:20:56.891699',7,8),(17,'2026-11-27 07:20:57.214586',9,9),(18,'2026-11-27 07:20:57.222681',21,9),(19,'2026-11-27 07:20:57.229562',7,9),(20,'2026-11-27 07:20:57.693332',28,10),(21,'2026-11-27 07:20:57.702734',26,10),(22,'2026-11-27 07:20:58.201591',23,11),(23,'2026-11-27 07:20:58.208735',20,11),(24,'2026-11-27 07:20:58.217229',26,11),(25,'2026-11-27 07:20:58.694605',6,12),(26,'2026-11-27 07:20:58.701655',18,12),(27,'2026-11-27 07:20:58.708333',19,12),(28,'2026-11-27 07:20:59.134163',9,13),(29,'2026-11-27 07:20:59.141394',8,13),(30,'2026-11-27 07:20:59.150174',19,13),(31,'2026-11-27 07:20:59.688649',11,14),(32,'2026-11-27 07:20:59.698140',2,14),(33,'2026-11-27 07:21:00.173084',12,15),(34,'2026-11-27 07:21:00.184439',3,15),(35,'2026-11-27 07:21:00.192873',8,15),(36,'2026-11-27 07:21:00.201338',7,15),(37,'2026-11-27 07:21:00.664792',25,16),(38,'2026-11-27 07:21:00.673382',12,16),(39,'2026-11-27 07:21:01.181871',4,17),(40,'2026-11-27 07:21:01.191953',7,17),(41,'2026-11-27 07:21:01.198948',21,17),(42,'2026-12-06 03:06:01.829584',14,5),(43,'2026-12-10 07:49:34.328812',13,4),(45,'2026-12-10 08:06:10.396575',18,5);
/*!40000 ALTER TABLE `products_wishlist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stores_branch`
--

DROP TABLE IF EXISTS `stores_branch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stores_branch` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `district` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `open_time` time(6) NOT NULL,
  `close_time` time(6) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stores_branch`
--

LOCK TABLES `stores_branch` WRITE;
/*!40000 ALTER TABLE `stores_branch` DISABLE KEYS */;
INSERT INTO `stores_branch` VALUES (1,'Tài Bakery – Cầu Giấy','25 Trần Thái Tông','Cầu Giấy','Hà Nội','0901 000 001','07:00:00.000000','21:30:00.000000',0,'2026-11-21 11:07:36.234310'),(2,'Tài Bakery – Đống Đa','112 Tây Sơn','Đống Đa','Hà Nội','0901 000 002','07:00:00.000000','21:30:00.000000',1,'2026-11-21 11:07:36.238084'),(3,'Tài Bakery – Hai Bà Trưng','78 Bạch Mai','Hai Bà Trưng','Hà Nội','0901 000 003','07:00:00.000000','21:30:00.000000',1,'2026-11-21 11:07:36.243815'),(4,'Tài Bakery – Hà Đông','45 Quang Trung','Hà Đông','Hà Nội','0901 000 004','07:00:00.000000','21:00:00.000000',1,'2026-11-21 11:07:36.246917');
/*!40000 ALTER TABLE `stores_branch` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-19 20:09:38
