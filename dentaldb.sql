-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: dentaldb
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `nguoi_dung`
--

DROP TABLE IF EXISTS `nguoi_dung`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nguoi_dung` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ho` varchar(50) NOT NULL,
  `ten` varchar(50) NOT NULL,
  `soDienThoai` varchar(15) NOT NULL,
  `email` varchar(50) NOT NULL,
  `tenDangNhap` varchar(20) NOT NULL,
  `matKhau` varchar(255) NOT NULL,
  `vaiTro` enum('ADMIN','BAC_SI','NHAN_VIEN','BENH_NHAN') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `soDienThoai` (`soDienThoai`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `tenDangNhap` (`tenDangNhap`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nguoi_dung`
--

LOCK TABLES `nguoi_dung` WRITE;
/*!40000 ALTER TABLE `nguoi_dung` DISABLE KEYS */;
INSERT INTO `nguoi_dung` VALUES (1,'Ngo','An','0857832128','anngo210726@gmail.com','otie','scrypt:32768:8:1$bNLUxae5T7XBuAja$0d15d15f576392108f1082e4b15e0603bd9fee0445f379ce226dce79f6491a226e0c7b7a588b0cbbd0977beaa1333a5b4c689996c42e974eb1a081a80b8971db','BENH_NHAN'),(2,'Pham','Phuc','123345','sdfsdfjk@gmail.com','sdfs','scrypt:32768:8:1$FMLcp4GbkHYFGd8m$b2bb14dd13e8d3883a1afa3607dd696240e697ebabbdd51a635307cd8e73f6a03a42a0dc22e72f4a99d7e7ced5ad4d3a906fd3358e87d3fe2d9de5cc065bb433','BENH_NHAN'),(3,'Cao','Cuong','123456789','cuongcao@gmail.com','cuong','scrypt:32768:8:1$n6wnNkqAzyMhUCTn$1f1b32b2575b120676d1b7c763ad350834e0c801c14eba140396eba6d5cf282d1f482b3d8e259b897fcbf57ea5248147c9ea2ab961fa8f01aa18ff558841cbd9','BENH_NHAN'),(4,'Cao','Cuong','23445643','sdfasdf@gmail.com','cu','scrypt:32768:8:1$xedw5A9NNgmetIwZ$387cf17cfb7c0b02dbf48bfb61b6f28328ab2fdfe6e3934228045a5d141ffde759c54504ddcd812fec32d2efe9e32adcc3e14aecf882ba527cc8a808ac9cefb6','BENH_NHAN');
/*!40000 ALTER TABLE `nguoi_dung` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-20 15:28:32
