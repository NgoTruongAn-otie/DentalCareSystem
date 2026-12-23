CREATE DATABASE  IF NOT EXISTS `dentaldb` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `dentaldb`;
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
-- Table structure for table `chi_tiet_dieu_tri`
--

DROP TABLE IF EXISTS `chi_tiet_dieu_tri`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chi_tiet_dieu_tri` (
  `phieuDieuTri_id` int NOT NULL,
  `dichVu_id` int NOT NULL,
  `donGia` float NOT NULL,
  `ghiChu` varchar(255) DEFAULT NULL,
  `id` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`),
  KEY `phieuDieuTri_id` (`phieuDieuTri_id`),
  KEY `dichVu_id` (`dichVu_id`),
  CONSTRAINT `chi_tiet_dieu_tri_ibfk_1` FOREIGN KEY (`phieuDieuTri_id`) REFERENCES `phieu_dieu_tri` (`id`),
  CONSTRAINT `chi_tiet_dieu_tri_ibfk_2` FOREIGN KEY (`dichVu_id`) REFERENCES `dich_vu` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chi_tiet_dieu_tri`
--

LOCK TABLES `chi_tiet_dieu_tri` WRITE;
/*!40000 ALTER TABLE `chi_tiet_dieu_tri` DISABLE KEYS */;
INSERT INTO `chi_tiet_dieu_tri` VALUES (2,4,1500000,NULL,3),(4,1,100000,NULL,5),(6,5,2000000,NULL,7),(8,2,250000,NULL,9),(9,2,250000,NULL,10);
/*!40000 ALTER TABLE `chi_tiet_dieu_tri` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chi_tiet_don_thuoc`
--

DROP TABLE IF EXISTS `chi_tiet_don_thuoc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chi_tiet_don_thuoc` (
  `donThuoc_id` int NOT NULL,
  `thuoc_id` int NOT NULL,
  `soLuong` int NOT NULL,
  `lieuDung` varchar(255) NOT NULL,
  `id` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`),
  KEY `donThuoc_id` (`donThuoc_id`),
  KEY `thuoc_id` (`thuoc_id`),
  CONSTRAINT `chi_tiet_don_thuoc_ibfk_1` FOREIGN KEY (`donThuoc_id`) REFERENCES `don_thuoc` (`id`),
  CONSTRAINT `chi_tiet_don_thuoc_ibfk_2` FOREIGN KEY (`thuoc_id`) REFERENCES `thuoc` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chi_tiet_don_thuoc`
--

LOCK TABLES `chi_tiet_don_thuoc` WRITE;
/*!40000 ALTER TABLE `chi_tiet_don_thuoc` DISABLE KEYS */;
INSERT INTO `chi_tiet_don_thuoc` VALUES (2,1,10,'Uống 2 viên/ngày (sáng 1, tối 1) sau khi ăn',2),(4,2,6,'Uống 2 viên/ngày (sáng 1, tối 1) sau khi ăn',4),(6,4,3,'Súc miệng 2 lần/ngày sau khi đánh răng (sáng & tối)',6),(8,1,2,'Súc miệng 2 lần/ngày sau khi đánh răng (sáng & tối)',8);
/*!40000 ALTER TABLE `chi_tiet_don_thuoc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dich_vu`
--

DROP TABLE IF EXISTS `dich_vu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dich_vu` (
  `tenDichVu` varchar(100) NOT NULL,
  `donGia` float NOT NULL,
  `moTa` text,
  `id` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tenDichVu` (`tenDichVu`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dich_vu`
--

LOCK TABLES `dich_vu` WRITE;
/*!40000 ALTER TABLE `dich_vu` DISABLE KEYS */;
INSERT INTO `dich_vu` VALUES ('Khám & tư vấn tổng quát',100000,NULL,1),('Cạo vôi răng & đánh bóng',250000,NULL,2),('Trám răng thẩm mỹ Composite',350000,NULL,3),('Nhổ răng khôn (tiểu phẫu)',1500000,NULL,4),('Tẩy trắng răng Plasma',2000000,NULL,5);
/*!40000 ALTER TABLE `dich_vu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `don_thuoc`
--

DROP TABLE IF EXISTS `don_thuoc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `don_thuoc` (
  `ngayKe` datetime DEFAULT NULL,
  `loiDan` text,
  `phieuDieuTri_id` int NOT NULL,
  `id` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`),
  UNIQUE KEY `phieuDieuTri_id` (`phieuDieuTri_id`),
  CONSTRAINT `don_thuoc_ibfk_1` FOREIGN KEY (`phieuDieuTri_id`) REFERENCES `phieu_dieu_tri` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `don_thuoc`
--

LOCK TABLES `don_thuoc` WRITE;
/*!40000 ALTER TABLE `don_thuoc` DISABLE KEYS */;
INSERT INTO `don_thuoc` VALUES ('2026-12-21 18:35:59',NULL,2,2),('2026-12-21 19:05:39',NULL,4,4),('2026-12-21 19:49:34',NULL,6,6),('2026-12-21 20:24:23',NULL,8,8);
/*!40000 ALTER TABLE `don_thuoc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hoa_don`
--

DROP TABLE IF EXISTS `hoa_don`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hoa_don` (
  `ngayThanhToan` datetime DEFAULT NULL,
  `tongTienDichVu` float DEFAULT NULL,
  `tongTienThuoc` float DEFAULT NULL,
  `vat` float DEFAULT NULL,
  `tongThanhToan` float DEFAULT NULL,
  `phieuDieuTri_id` int NOT NULL,
  `id` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`),
  UNIQUE KEY `phieuDieuTri_id` (`phieuDieuTri_id`),
  CONSTRAINT `hoa_don_ibfk_1` FOREIGN KEY (`phieuDieuTri_id`) REFERENCES `phieu_dieu_tri` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hoa_don`
--

LOCK TABLES `hoa_don` WRITE;
/*!40000 ALTER TABLE `hoa_don` DISABLE KEYS */;
INSERT INTO `hoa_don` VALUES ('2026-11-20 14:15:00',1500000,50000,0.1,1705000,2,2),('2026-12-21 19:05:39',100000,18000,0.1,129800,4,4),('2026-12-21 19:49:34',2000000,195000,0.1,2414500,6,6),('2026-12-21 20:24:23',250000,10000,0.1,286000,8,8),('2026-12-21 20:25:11',250000,0,0.1,275000,9,9);
/*!40000 ALTER TABLE `hoa_don` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lich_kham`
--

DROP TABLE IF EXISTS `lich_kham`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lich_kham` (
  `hoTen` varchar(100) NOT NULL,
  `soDienThoai` varchar(15) NOT NULL,
  `ngayKham` datetime NOT NULL,
  `khungGio` varchar(30) NOT NULL,
  `lyDoKham` text,
  `trangThai` varchar(30) DEFAULT NULL,
  `bacSi_id` int NOT NULL,
  `benhNhan_id` int DEFAULT NULL,
  `id` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`),
  KEY `bacSi_id` (`bacSi_id`),
  KEY `benhNhan_id` (`benhNhan_id`),
  CONSTRAINT `lich_kham_ibfk_1` FOREIGN KEY (`bacSi_id`) REFERENCES `nguoi_dung` (`id`),
  CONSTRAINT `lich_kham_ibfk_2` FOREIGN KEY (`benhNhan_id`) REFERENCES `nguoi_dung` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lich_kham`
--

LOCK TABLES `lich_kham` WRITE;
/*!40000 ALTER TABLE `lich_kham` DISABLE KEYS */;
INSERT INTO `lich_kham` VALUES ('benhnhan1','0123456789','2026-12-21 00:00:00','08:00 - 09:00','hhhhh','Đã tiếp nhận',10,9,2),('Nguyễn Võ Cao Cường','0896497743','2026-12-21 00:00:00','15:00 - 16:00','đau răng','Đã tiếp nhận',11,12,4),('Ngô Bá Khá','0624864252','2026-12-22 00:00:00','14:00 - 15:00','đau ví','Đã tiếp nhận',7,15,6),('Bùi Xuân Huấn','0857376931','2026-11-12 00:00:00','14:00 - 15:00','nhức răng','Đã tiếp nhận',10,16,8),('Bùi Xuân Huấn','0857376931','2027-01-01 00:00:00','09:00 - 10:00','tái khám','Đã tiếp nhận',11,16,9),('benhnhan1','0123456789','2026-12-21 00:00:00','09:00 - 10:00','ko biết','Đã hủy',7,9,10);
/*!40000 ALTER TABLE `lich_kham` ENABLE KEYS */;
UNLOCK TABLES;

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
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nguoi_dung`
--

LOCK TABLES `nguoi_dung` WRITE;
/*!40000 ALTER TABLE `nguoi_dung` DISABLE KEYS */;
INSERT INTO `nguoi_dung` VALUES (7,'Trần','Minh Khoa','0900000002','bacsi@pac.com','bacsi1','scrypt:32768:8:1$w9AZXESBT8CSPeWk$4d01332b1caf0691f93f75c052d26db9359cd07448d310a46265f099f5ce59aada6805d3e4a5cc17e869402ae747bb72eb413021735fa1baeb2cf777ee33080d','BAC_SI'),(8,'Nguyễn','Thu Hà','0900000003','nhanvien@pac.com','nhanvien1','scrypt:32768:8:1$w9AZXESBT8CSPeWk$4d01332b1caf0691f93f75c052d26db9359cd07448d310a46265f099f5ce59aada6805d3e4a5cc17e869402ae747bb72eb413021735fa1baeb2cf777ee33080d','NHAN_VIEN'),(9,'Lê','Văn A','0900000004','benhnhan@pac.com','benhnhan1','scrypt:32768:8:1$w9AZXESBT8CSPeWk$4d01332b1caf0691f93f75c052d26db9359cd07448d310a46265f099f5ce59aada6805d3e4a5cc17e869402ae747bb72eb413021735fa1baeb2cf777ee33080d','BENH_NHAN'),(10,'Lê','Thu Hà','0900000005','bacsi2@pac.com','bacsi2','scrypt:32768:8:1$8y4aNeAjgewByDzH$5a2c173511fc9260238f3e1be5162616e60081abd1eb3b48ba2ad5e484553d272013b2fb0f9e65d7932697717a3ba655a1eac47baac1b2b2847ac2c8a0b2baad','BAC_SI'),(11,'Phạm','Quốc Bảo','0900000006','bacsi3@pac.com','bacsi3','scrypt:32768:8:1$8y4aNeAjgewByDzH$5a2c173511fc9260238f3e1be5162616e60081abd1eb3b48ba2ad5e484553d272013b2fb0f9e65d7932697717a3ba655a1eac47baac1b2b2847ac2c8a0b2baad','BAC_SI'),(12,'Nguyễn Võ Cao','Cường','0896497743','haichanbank@pac.com','cuongcao','scrypt:32768:8:1$908ttuzG3vL95CXo$d3580815efb96d1f966d8029c98dd4588d584e7055e6a950c2eb4ec67748cb07b5791ec077d0eb6646d88ae4420ed167d5d6ba3a5de2ebc520e079996914bdc2','BENH_NHAN'),(13,'Phạm Ngọc Huy','Phúc','0383759335','phucnek@pac.com','phucpahm','scrypt:32768:8:1$mJzUAU1byFfEaVMI$f7c9335029d2854d58619065ec58fea3507acef3e1d3cdbe5b316674feb43bf6e793ab9330415e4472593a92c6be95931710ea900456d9c069230f233015698e','ADMIN'),(14,'Ngô Trường','An','0256164829','anngo210726@pac.com','otie','scrypt:32768:8:1$mJzUAU1byFfEaVMI$f7c9335029d2854d58619065ec58fea3507acef3e1d3cdbe5b316674feb43bf6e793ab9330415e4472593a92c6be95931710ea900456d9c069230f233015698e','NHAN_VIEN'),(15,'Ngô Bá','Khá','0624864252','nbk@gmail.com','Khá Bảnh','scrypt:32768:8:1$mYMWHmtCKrugO52M$8d0f22ff50962a8ac9408e69bfe65bf818ef869d54692d71a83b38c05b2aab20f1b7cd7da054c6a8f81a31c009b38e8aaadaa9055e6e45f8e156b6e06e2d8966','BENH_NHAN'),(16,'Bùi Xuân','Huấn','0857376931','xuanhuan@gmail.com','Huấn Hoa Hồng','scrypt:32768:8:1$E8xBfxinNFXug24Q$396e463337b783791c8c7ced5388ec566c04de0a822a3d958cb34439427bd5298df97ec72e684002c54fef0a1affb8374548c1f35a3557a4a2020e74d34ade31','BENH_NHAN');
/*!40000 ALTER TABLE `nguoi_dung` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `phieu_dieu_tri`
--

DROP TABLE IF EXISTS `phieu_dieu_tri`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `phieu_dieu_tri` (
  `ngayLap` datetime DEFAULT NULL,
  `chanDoan` text NOT NULL,
  `huongDieuTri` text,
  `lichKham_id` int DEFAULT NULL,
  `bacSi_id` int NOT NULL,
  `benhNhan_id` int DEFAULT NULL,
  `id` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`),
  KEY `lichKham_id` (`lichKham_id`),
  KEY `bacSi_id` (`bacSi_id`),
  KEY `benhNhan_id` (`benhNhan_id`),
  CONSTRAINT `phieu_dieu_tri_ibfk_1` FOREIGN KEY (`lichKham_id`) REFERENCES `lich_kham` (`id`),
  CONSTRAINT `phieu_dieu_tri_ibfk_2` FOREIGN KEY (`bacSi_id`) REFERENCES `nguoi_dung` (`id`),
  CONSTRAINT `phieu_dieu_tri_ibfk_3` FOREIGN KEY (`benhNhan_id`) REFERENCES `nguoi_dung` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phieu_dieu_tri`
--

LOCK TABLES `phieu_dieu_tri` WRITE;
/*!40000 ALTER TABLE `phieu_dieu_tri` DISABLE KEYS */;
INSERT INTO `phieu_dieu_tri` VALUES ('2026-11-20 13:30:00','Răng khôn hàm dưới mọc lệch, gây đau nhức và sưng nướu','Tiểu phẫu nhổ răng khôn số 8, khâu vết thương và hẹn tái khám cắt chỉ sau 7 ngày',NULL,11,NULL,2),('2026-12-21 19:05:39','đau răng','khám tổng quát',6,7,NULL,4),('2026-12-21 19:49:34','ối dồi ôi','tẩy trắng thôi',8,10,NULL,6),('2026-12-21 20:24:23','tggggg','hhhh',NULL,10,NULL,8),('2026-12-21 20:25:11','jjj','jjj',NULL,11,NULL,9);
/*!40000 ALTER TABLE `phieu_dieu_tri` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `thuoc`
--

DROP TABLE IF EXISTS `thuoc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `thuoc` (
  `tenThuoc` varchar(100) NOT NULL,
  `donViTinh` varchar(30) NOT NULL,
  `donGia` float NOT NULL,
  `soLuongTon` int NOT NULL,
  `hanSuDung` datetime NOT NULL,
  `active` tinyint(1) DEFAULT NULL,
  `id` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tenThuoc` (`tenThuoc`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `thuoc`
--

LOCK TABLES `thuoc` WRITE;
/*!40000 ALTER TABLE `thuoc` DISABLE KEYS */;
INSERT INTO `thuoc` VALUES ('Amoxicillin 500mg','Viên',5000,100,'2027-12-31 00:00:00',1,1),('Paracetamol 500mg','Viên',3000,200,'2027-12-31 00:00:00',1,2),('Ibuprofen 400mg','Viên',4000,150,'2027-06-30 00:00:00',1,3),('Nước súc miệng Chlorhexidine','Chai',65000,50,'2027-10-15 00:00:00',1,4),('Gel bôi nhiệt miệng Kamistad','Tuýp',45000,100,'2026-12-23 09:44:00',1,5);
/*!40000 ALTER TABLE `thuoc` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-23  9:48:46
