-- MySQL dump 10.13  Distrib 8.4.7, for Win64 (x86_64)
--
-- Host: localhost    Database: opdracht3-jamin
-- ------------------------------------------------------
-- Server version	8.4.7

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
-- Table structure for table `allergeen`
--

DROP TABLE IF EXISTS `allergeen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `allergeen` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `Naam` varchar(50) NOT NULL,
  `Omschrijving` varchar(100) NOT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `DatumGewijzigd` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `allergeen`
--

LOCK TABLES `allergeen` WRITE;
/*!40000 ALTER TABLE `allergeen` DISABLE KEYS */;
INSERT INTO `allergeen` VALUES (1,'Gluten','Dit product bevat gluten',_binary '',NULL,'2026-11-27 14:06:05.353407','2026-11-27 14:06:05.353413'),(2,'Gelatine','Dit product bevat gelatine',_binary '',NULL,'2026-11-27 14:06:05.353545','2026-11-27 14:06:05.353546'),(3,'AZO-Kleurstof','Dit product bevat AZO-kleurstoffen',_binary '',NULL,'2026-11-27 14:06:05.353587','2026-11-27 14:06:05.353588'),(4,'Lactose','Dit product bevat lactose',_binary '',NULL,'2026-11-27 14:06:05.353610','2026-11-27 14:06:05.353611'),(5,'Soja','Dit product bevat soja',_binary '',NULL,'2026-11-27 14:06:05.353636','2026-11-27 14:06:05.353637');
/*!40000 ALTER TABLE `allergeen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact`
--

DROP TABLE IF EXISTS `contact`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `Straat` varchar(50) NOT NULL,
  `Huisnummer` varchar(10) NOT NULL,
  `Postcode` varchar(7) NOT NULL,
  `Stad` varchar(50) NOT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `DatumGewijzigd` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact`
--

LOCK TABLES `contact` WRITE;
/*!40000 ALTER TABLE `contact` DISABLE KEYS */;
INSERT INTO `contact` VALUES (1,'Van Gilslaan','34','1045CB','Hilvarenbeek',_binary '',NULL,'2026-11-27 14:06:05.514518','2026-11-27 14:06:05.514525'),(2,'Den Dolderpad','2','1067RC','Utrecht',_binary '',NULL,'2026-11-27 14:06:05.514805','2026-11-27 14:06:05.514810'),(3,'Fredo Raalteweg','257','1236OP','Nijmegen',_binary '',NULL,'2026-11-27 14:06:05.514870','2026-11-27 14:06:05.514872'),(4,'Bertrand Russellhof','21','2034AP','Den Haag',_binary '',NULL,'2026-11-27 14:06:05.514896','2026-11-27 14:06:05.514898'),(5,'Leon van Bonstraat','213','145XC','Lunteren',_binary '',NULL,'2026-11-27 14:06:05.514924','2026-11-27 14:06:05.514925'),(6,'Bea van Lingenlaan','234','2197FG','Sint Pancras',_binary '',NULL,'2026-11-27 14:06:05.515753','2026-11-27 14:06:05.515757');
/*!40000 ALTER TABLE `contact` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `leverancier`
--

DROP TABLE IF EXISTS `leverancier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `leverancier` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `Naam` varchar(50) NOT NULL,
  `ContactPersoon` varchar(50) NOT NULL,
  `LeverancierNummer` varchar(11) NOT NULL,
  `Mobiel` varchar(11) NOT NULL,
  `ContactId` tinyint unsigned NOT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `DatumGewijzigd` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`Id`),
  UNIQUE KEY `UQ_Leverancier_LeverancierNummer` (`LeverancierNummer`),
  KEY `FK_Leverancier_ContactId_Contact_Id` (`ContactId`),
  CONSTRAINT `FK_Leverancier_ContactId_Contact_Id` FOREIGN KEY (`ContactId`) REFERENCES `contact` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leverancier`
--

LOCK TABLES `leverancier` WRITE;
/*!40000 ALTER TABLE `leverancier` DISABLE KEYS */;
INSERT INTO `leverancier` VALUES (1,'Venco','Bert van Linge','L1029384719','06-28493827',1,_binary '',NULL,'2026-11-27 14:06:05.622977','2026-11-27 14:06:05.622983'),(2,'Astra Sweets','Jasper del Monte','L1029284315','06-39398734',2,_binary '',NULL,'2026-11-27 14:06:05.623203','2026-11-27 14:06:05.623207'),(3,'Haribo','Sven Stalman','L1029324748','06-24383291',3,_binary '',NULL,'2026-11-27 14:06:05.623297','2026-11-27 14:06:05.623298'),(4,'Basset','Joyce Stelterberg','L1023845773','06-48293823',4,_binary '',NULL,'2026-11-27 14:06:05.623340','2026-11-27 14:06:05.623341'),(5,'De Bron','Remco Veenstra','L1023857736','06-34291234',5,_binary '\0','Wijzigen niet mogelijk: leverancier is niet actief (technische storing)','2026-11-27 14:06:05.623381','2026-11-27 14:06:05.623382'),(6,'Quality Street','Johan Nooij','L1029234586','06-23458456',6,_binary '',NULL,'2026-11-27 14:06:05.623422','2026-11-27 14:06:05.623423');
/*!40000 ALTER TABLE `leverancier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `magazijn`
--

DROP TABLE IF EXISTS `magazijn`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `magazijn` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `ProductId` tinyint unsigned NOT NULL,
  `VerpakkingsEenheid` decimal(4,1) unsigned NOT NULL,
  `AantalAanwezig` smallint unsigned DEFAULT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `DatumGewijzigd` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`Id`),
  KEY `FK_Magazijn_ProductId_Product_Id` (`ProductId`),
  CONSTRAINT `FK_Magazijn_ProductId_Product_Id` FOREIGN KEY (`ProductId`) REFERENCES `product` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `magazijn`
--

LOCK TABLES `magazijn` WRITE;
/*!40000 ALTER TABLE `magazijn` DISABLE KEYS */;
INSERT INTO `magazijn` VALUES (1,1,5.0,453,_binary '',NULL,'2026-11-27 14:06:05.293737','2026-11-27 14:06:05.293741'),(2,2,2.5,400,_binary '',NULL,'2026-11-27 14:06:05.293856','2026-11-27 14:06:05.293858'),(3,3,5.0,1,_binary '',NULL,'2026-11-27 14:06:05.293912','2026-11-27 14:06:05.293913'),(4,4,1.0,800,_binary '',NULL,'2026-11-27 14:06:05.293943','2026-11-27 14:06:05.293944'),(5,5,3.0,234,_binary '',NULL,'2026-11-27 14:06:05.294016','2026-11-27 14:06:05.294017'),(6,6,2.0,345,_binary '',NULL,'2026-11-27 14:06:05.294044','2026-11-27 14:06:05.294045'),(7,7,1.0,795,_binary '',NULL,'2026-11-27 14:06:05.294071','2026-11-27 14:06:05.294071'),(8,8,10.0,233,_binary '',NULL,'2026-11-27 14:06:05.294097','2026-11-27 14:06:05.294098'),(9,9,2.5,123,_binary '',NULL,'2026-11-27 14:06:05.294123','2026-11-27 14:06:05.294124'),(10,10,3.0,NULL,_binary '',NULL,'2026-11-27 14:06:05.294149','2026-11-27 14:06:05.294150'),(11,11,2.0,367,_binary '',NULL,'2026-11-27 14:06:05.294175','2026-11-27 14:06:05.294176'),(12,12,1.0,467,_binary '',NULL,'2026-11-27 14:06:05.294201','2026-11-27 14:06:05.294202'),(13,13,5.0,20,_binary '',NULL,'2026-11-27 14:06:05.294226','2026-11-27 14:06:05.294227');
/*!40000 ALTER TABLE `magazijn` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_09_13_165812_add_role_to_users_table',1),(5,'2026_09_17_110455_import_jamin-createscript-_zyon',1),(6,'2026_11_04_100000_create_stored_procedures_wijzigen_leverancier',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `Naam` varchar(50) NOT NULL,
  `Barcode` varchar(13) NOT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `DatumGewijzigd` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`Id`),
  UNIQUE KEY `UQ_Product_Barcode` (`Barcode`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (1,'Mintnopjes','8719587231278',_binary '',NULL,'2026-11-27 14:06:05.211576','2026-11-27 14:06:05.211582'),(2,'Schoolkrijt','8719587326713',_binary '',NULL,'2026-11-27 14:06:05.212280','2026-11-27 14:06:05.212284'),(3,'Honingdrop','8719587327836',_binary '',NULL,'2026-11-27 14:06:05.212375','2026-11-27 14:06:05.212377'),(4,'Zure Beren','8719587321441',_binary '',NULL,'2026-11-27 14:06:05.213553','2026-11-27 14:06:05.213559'),(5,'Cola Flesjes','8719587321237',_binary '',NULL,'2026-11-27 14:06:05.213680','2026-11-27 14:06:05.213683'),(6,'Turtles','8719587322245',_binary '',NULL,'2026-11-27 14:06:05.213729','2026-11-27 14:06:05.213731'),(7,'Witte Muizen','8719587328256',_binary '',NULL,'2026-11-27 14:06:05.213772','2026-11-27 14:06:05.213773'),(8,'Reuzen Slangen','8719587325641',_binary '',NULL,'2026-11-27 14:06:05.213810','2026-11-27 14:06:05.213811'),(9,'Zoute Rijen','8719587322739',_binary '',NULL,'2026-11-27 14:06:05.213848','2026-11-27 14:06:05.213849'),(10,'Winegums','8719587327527',_binary '',NULL,'2026-11-27 14:06:05.213883','2026-11-27 14:06:05.213884'),(11,'Drop Munten','8719587322345',_binary '',NULL,'2026-11-27 14:06:05.213919','2026-11-27 14:06:05.213920'),(12,'Kruis Drop','8719587322265',_binary '',NULL,'2026-11-27 14:06:05.213953','2026-11-27 14:06:05.213954'),(13,'Zoute Ruitjes','8719587323256',_binary '',NULL,'2026-11-27 14:06:05.213987','2026-11-27 14:06:05.213988');
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productperallergeen`
--

DROP TABLE IF EXISTS `productperallergeen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productperallergeen` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `ProductId` tinyint unsigned NOT NULL,
  `AllergeenId` tinyint unsigned NOT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `DatumGewijzigd` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`Id`),
  KEY `FK_ProductPerAllergeen_ProductId_Product_Id` (`ProductId`),
  KEY `FK_ProductPerAllergeen_AllergeenId_Allergeen_Id` (`AllergeenId`),
  CONSTRAINT `FK_ProductPerAllergeen_AllergeenId_Allergeen_Id` FOREIGN KEY (`AllergeenId`) REFERENCES `allergeen` (`Id`),
  CONSTRAINT `FK_ProductPerAllergeen_ProductId_Product_Id` FOREIGN KEY (`ProductId`) REFERENCES `product` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productperallergeen`
--

LOCK TABLES `productperallergeen` WRITE;
/*!40000 ALTER TABLE `productperallergeen` DISABLE KEYS */;
INSERT INTO `productperallergeen` VALUES (1,1,2,_binary '',NULL,'2026-11-27 14:06:05.452343','2026-11-27 14:06:05.452349'),(2,1,1,_binary '',NULL,'2026-11-27 14:06:05.452490','2026-11-27 14:06:05.452492'),(3,1,3,_binary '',NULL,'2026-11-27 14:06:05.452546','2026-11-27 14:06:05.452548'),(4,3,4,_binary '',NULL,'2026-11-27 14:06:05.452588','2026-11-27 14:06:05.452590'),(5,6,5,_binary '',NULL,'2026-11-27 14:06:05.452621','2026-11-27 14:06:05.452622'),(6,9,2,_binary '',NULL,'2026-11-27 14:06:05.452651','2026-11-27 14:06:05.452652'),(7,9,5,_binary '',NULL,'2026-11-27 14:06:05.452684','2026-11-27 14:06:05.452685'),(8,10,2,_binary '',NULL,'2026-11-27 14:06:05.452715','2026-11-27 14:06:05.452716'),(9,12,4,_binary '',NULL,'2026-11-27 14:06:05.452746','2026-11-27 14:06:05.452747'),(10,13,1,_binary '',NULL,'2026-11-27 14:06:05.452776','2026-11-27 14:06:05.452777'),(11,13,4,_binary '',NULL,'2026-11-27 14:06:05.452807','2026-11-27 14:06:05.452808'),(12,13,5,_binary '',NULL,'2026-11-27 14:06:05.452837','2026-11-27 14:06:05.452838');
/*!40000 ALTER TABLE `productperallergeen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productperleverancier`
--

DROP TABLE IF EXISTS `productperleverancier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productperleverancier` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `LeverancierId` tinyint unsigned NOT NULL,
  `ProductId` tinyint unsigned NOT NULL,
  `DatumLevering` date NOT NULL,
  `Aantal` smallint unsigned NOT NULL,
  `DatumEerstvolgendeLevering` date DEFAULT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `DatumGewijzigd` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`Id`),
  KEY `FK_ProductPerLeverancier_LeverancierId_Leverancier_Id` (`LeverancierId`),
  KEY `FK_ProductPerLeverancier_ProductId_Product_Id` (`ProductId`),
  CONSTRAINT `FK_ProductPerLeverancier_LeverancierId_Leverancier_Id` FOREIGN KEY (`LeverancierId`) REFERENCES `leverancier` (`Id`),
  CONSTRAINT `FK_ProductPerLeverancier_ProductId_Product_Id` FOREIGN KEY (`ProductId`) REFERENCES `product` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productperleverancier`
--

LOCK TABLES `productperleverancier` WRITE;
/*!40000 ALTER TABLE `productperleverancier` DISABLE KEYS */;
INSERT INTO `productperleverancier` VALUES (1,1,1,'2023-04-09',23,'2023-04-16',_binary '',NULL,'2026-11-27 14:06:05.724606','2026-11-27 14:06:05.724611'),(2,1,1,'2023-04-18',21,'2023-04-25',_binary '',NULL,'2026-11-27 14:06:05.724804','2026-11-27 14:06:05.724806'),(3,1,2,'2023-04-09',12,'2023-04-16',_binary '',NULL,'2026-11-27 14:06:05.725711','2026-11-27 14:06:05.725717'),(4,1,3,'2023-04-10',11,'2023-04-17',_binary '',NULL,'2026-11-27 14:06:05.725820','2026-11-27 14:06:05.725821'),(5,2,4,'2023-04-14',16,'2023-04-21',_binary '',NULL,'2026-11-27 14:06:05.725870','2026-11-27 14:06:05.725872'),(6,2,4,'2023-04-21',23,'2023-04-28',_binary '',NULL,'2026-11-27 14:06:05.725917','2026-11-27 14:06:05.725918'),(7,2,5,'2023-04-14',45,'2023-04-21',_binary '',NULL,'2026-11-27 14:06:05.725966','2026-11-27 14:06:05.725967'),(8,2,6,'2023-04-14',30,'2023-04-21',_binary '',NULL,'2026-11-27 14:06:05.726008','2026-11-27 14:06:05.726009'),(9,3,7,'2023-04-12',12,'2023-04-19',_binary '',NULL,'2026-11-27 14:06:05.726086','2026-11-27 14:06:05.726088'),(10,3,7,'2023-04-19',23,'2023-04-26',_binary '',NULL,'2026-11-27 14:06:05.726133','2026-11-27 14:06:05.726135'),(11,3,8,'2023-04-10',12,'2023-04-17',_binary '',NULL,'2026-11-27 14:06:05.726175','2026-11-27 14:06:05.726176'),(12,3,9,'2023-04-11',1,'2023-04-18',_binary '',NULL,'2026-11-27 14:06:05.726261','2026-11-27 14:06:05.726262'),(13,4,10,'2023-04-16',24,'2023-04-30',_binary '',NULL,'2026-11-27 14:06:05.726311','2026-11-27 14:06:05.726312'),(14,5,11,'2023-04-10',47,'2023-04-17',_binary '',NULL,'2026-11-27 14:06:05.726468','2026-11-27 14:06:05.726471'),(15,5,11,'2023-04-19',60,'2023-04-26',_binary '',NULL,'2026-11-27 14:06:05.726556','2026-11-27 14:06:05.726558'),(16,5,12,'2023-04-11',45,NULL,_binary '',NULL,'2026-11-27 14:06:05.726604','2026-11-27 14:06:05.726606'),(17,5,13,'2023-04-12',23,NULL,_binary '',NULL,'2026-11-27 14:06:05.726656','2026-11-27 14:06:05.726657');
/*!40000 ALTER TABLE `productperleverancier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','klant','manager') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'klant',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Admin','admin@test.com','admin','2026-11-27 12:06:06','$2y$12$ZtpixMDSlcRuOP0/WYrZHeFCZsLrBl9lwRBFvz3PfVtjTblJv1R.K','id16j852Jw','2026-11-27 12:06:06','2026-11-27 12:06:06'),(2,'Manager','manager@test.com','manager','2026-11-27 12:06:06','$2y$12$2j0Lo6cTdPQPWT02XfniTuv/3.6AJuJ1lyAcSjCLjaOA05LP8j6aa','sOEIXojMKl','2026-11-27 12:06:06','2026-11-27 12:06:06'),(3,'Test Klant','klant@test.com','klant','2026-11-27 12:06:07','$2y$12$BZ424wbam0mMS3o3q.v13OFckWhdY.nnQPSo2i2UB4a/pbH5pjE7y','xhibxbrXx8','2026-11-27 12:06:07','2026-11-27 12:06:07');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'opdracht3-jamin'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_GetAantalLeveranciers` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_GetAantalLeveranciers`()
BEGIN
                SELECT      COUNT(*)    AS Aantal

                FROM        Leverancier;
            END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_GetLeverancierDetails` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_GetLeverancierDetails`(IN p_LeverancierId TINYINT UNSIGNED)
BEGIN
                SELECT      LEV.Id
                           ,LEV.Naam
                           ,LEV.ContactPersoon
                           ,LEV.LeverancierNummer
                           ,LEV.Mobiel
                           ,CON.Straat
                           ,CON.Huisnummer
                           ,CON.Postcode
                           ,CON.Stad

                FROM        Leverancier AS LEV

                INNER JOIN  Contact     AS CON
                        ON  CON.Id = LEV.ContactId

                WHERE       LEV.Id = p_LeverancierId;
            END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_GetLeveranciersPagina` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_GetLeveranciersPagina`(IN p_Limit INT UNSIGNED, IN p_Offset INT UNSIGNED)
BEGIN
                SELECT      LEV.Id
                           ,LEV.Naam
                           ,LEV.ContactPersoon
                           ,LEV.LeverancierNummer
                           ,LEV.Mobiel

                FROM        Leverancier AS LEV

                ORDER BY    LEV.Naam ASC
                           ,LEV.Id ASC

                LIMIT       p_Limit
                OFFSET      p_Offset;
            END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_WijzigLeverancier` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_WijzigLeverancier`(
                 IN p_LeverancierId         TINYINT UNSIGNED
                ,IN p_Naam                  VARCHAR(50)
                ,IN p_ContactPersoon        VARCHAR(50)
                ,IN p_LeverancierNummer     VARCHAR(11)
                ,IN p_Mobiel                VARCHAR(11)
                ,IN p_Straat                VARCHAR(50)
                ,IN p_Huisnummer            VARCHAR(10)
                ,IN p_Postcode              VARCHAR(7)
                ,IN p_Stad                  VARCHAR(50)
            )
BEGIN
                DECLARE v_ContactId TINYINT UNSIGNED DEFAULT NULL;
                DECLARE v_IsActief  INT DEFAULT NULL;

                DECLARE EXIT HANDLER FOR SQLEXCEPTION
                BEGIN
                    ROLLBACK;
                    SELECT 0 AS Succes, "FOUT" AS Reden;
                END;

                SELECT      LEV.ContactId
                           ,LEV.IsActief + 0
                INTO        v_ContactId
                           ,v_IsActief
                FROM        Leverancier AS LEV
                WHERE       LEV.Id = p_LeverancierId;

                IF v_ContactId IS NULL THEN
                    SELECT 0 AS Succes, "ONBEKEND" AS Reden;
                ELSEIF v_IsActief = 0 THEN
                    SELECT 0 AS Succes, "NIET_ACTIEF" AS Reden;
                ELSE
                    START TRANSACTION;

                    UPDATE  Leverancier
                    SET     Naam                = p_Naam
                           ,ContactPersoon      = p_ContactPersoon
                           ,LeverancierNummer   = p_LeverancierNummer
                           ,Mobiel              = p_Mobiel
                    WHERE   Id = p_LeverancierId;

                    UPDATE  Contact
                    SET     Straat      = p_Straat
                           ,Huisnummer  = p_Huisnummer
                           ,Postcode    = p_Postcode
                           ,Stad        = p_Stad
                    WHERE   Id = v_ContactId;

                    COMMIT;

                    SELECT 1 AS Succes, NULL AS Reden;
                END IF;
            END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-27 14:06:07
