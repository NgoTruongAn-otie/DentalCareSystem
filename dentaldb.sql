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
-- Table structure for table `bac_si`
--

DROP TABLE IF EXISTS `bac_si`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bac_si` (
  `tenBacSi` varchar(100) NOT NULL,
  `nguoiDung_id` int NOT NULL,
  `chuyenKhoa` enum('CHINH_NHA','NHA_KHOA_TONG_QUAT','CAY_GHEP_IMPLANT') NOT NULL,
  `chungChiHanhNghe` varchar(100) NOT NULL,
  `id` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nguoiDung_id` (`nguoiDung_id`),
  UNIQUE KEY `chungChiHanhNghe` (`chungChiHanhNghe`),
  CONSTRAINT `bac_si_ibfk_1` FOREIGN KEY (`nguoiDung_id`) REFERENCES `nguoi_dung` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bac_si`
--

LOCK TABLES `bac_si` WRITE;
/*!40000 ALTER TABLE `bac_si` DISABLE KEYS */;
INSERT INTO `bac_si` VALUES ('Trần Minh Khoa',7,'CHINH_NHA','CCHN-001/BYT',1),('Lê Thu Hà',10,'NHA_KHOA_TONG_QUAT','CCHN-002/BYT',2),('Phạm Quốc Bảo',11,'CAY_GHEP_IMPLANT','CCHN-003/BYT',3);
/*!40000 ALTER TABLE `bac_si` ENABLE KEYS */;
UNLOCK TABLES;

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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chi_tiet_dieu_tri`
--

LOCK TABLES `chi_tiet_dieu_tri` WRITE;
/*!40000 ALTER TABLE `chi_tiet_dieu_tri` DISABLE KEYS */;
INSERT INTO `chi_tiet_dieu_tri` VALUES (1,3,350000,NULL,1),(2,1,100000,NULL,2),(2,2,250000,NULL,3);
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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chi_tiet_don_thuoc`
--

LOCK TABLES `chi_tiet_don_thuoc` WRITE;
/*!40000 ALTER TABLE `chi_tiet_don_thuoc` DISABLE KEYS */;
INSERT INTO `chi_tiet_don_thuoc` VALUES (1,1,1,'',1),(2,4,2,'Súc miệng 2 lần/ngày sau khi đánh răng (sáng & tối)',2);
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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `don_thuoc`
--

LOCK TABLES `don_thuoc` WRITE;
/*!40000 ALTER TABLE `don_thuoc` DISABLE KEYS */;
INSERT INTO `don_thuoc` VALUES ('2026-12-25 15:25:10',NULL,1,1),('2026-12-27 02:25:48',NULL,2,2);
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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hoa_don`
--

LOCK TABLES `hoa_don` WRITE;
/*!40000 ALTER TABLE `hoa_don` DISABLE KEYS */;
INSERT INTO `hoa_don` VALUES ('2026-12-25 15:25:10',350000,5000,0.1,390500,1,1),('2026-12-27 02:25:48',350000,130000,0.1,528000,2,2);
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
  CONSTRAINT `lich_kham_ibfk_1` FOREIGN KEY (`bacSi_id`) REFERENCES `bac_si` (`id`),
  CONSTRAINT `lich_kham_ibfk_2` FOREIGN KEY (`benhNhan_id`) REFERENCES `nguoi_dung` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lich_kham`
--

LOCK TABLES `lich_kham` WRITE;
/*!40000 ALTER TABLE `lich_kham` DISABLE KEYS */;
INSERT INTO `lich_kham` VALUES ('ádfasdf','234234234wf','2026-12-25 00:00:00','10:00 - 11:00','','Đã tiếp nhận',1,14,1),('abc','234234234','2026-12-25 00:00:00','09:00 - 10:00','','Đã khám',1,17,2),('Ngô Bá Khá','0624864252','2026-12-27 00:00:00','09:00 - 10:00','đau răng','Đã khám',3,15,3),('Bùi Xuân Huấn','0857376931','2026-12-27 00:00:00','08:00 - 09:00','đau hàm','Đã tiếp nhận',1,16,4),('Nguyễn Võ Cao Cường','0896497743','2026-12-27 00:00:00','08:00 - 09:00','đau hàm','Đã tiếp nhận',3,12,5);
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
  `email` varchar(50) DEFAULT NULL,
  `tenDangNhap` varchar(20) NOT NULL,
  `matKhau` varchar(255) NOT NULL,
  `vaiTro` enum('ADMIN','BAC_SI','NHAN_VIEN','BENH_NHAN') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `soDienThoai` (`soDienThoai`),
  UNIQUE KEY `tenDangNhap` (`tenDangNhap`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nguoi_dung`
--

LOCK TABLES `nguoi_dung` WRITE;
/*!40000 ALTER TABLE `nguoi_dung` DISABLE KEYS */;
INSERT INTO `nguoi_dung` VALUES (7,'Trần','Minh Khoa','0900000002','bacsi@pac.com','bacsi1','scrypt:32768:8:1$w9AZXESBT8CSPeWk$4d01332b1caf0691f93f75c052d26db9359cd07448d310a46265f099f5ce59aada6805d3e4a5cc17e869402ae747bb72eb413021735fa1baeb2cf777ee33080d','BAC_SI'),(9,'Lê','Văn A','0900000004','benhnhan@pac.com','benhnhan1','scrypt:32768:8:1$w9AZXESBT8CSPeWk$4d01332b1caf0691f93f75c052d26db9359cd07448d310a46265f099f5ce59aada6805d3e4a5cc17e869402ae747bb72eb413021735fa1baeb2cf777ee33080d','BENH_NHAN'),(10,'Lê','Thu Hà','0900000005','bacsi2@pac.com','bacsi2','scrypt:32768:8:1$8y4aNeAjgewByDzH$5a2c173511fc9260238f3e1be5162616e60081abd1eb3b48ba2ad5e484553d272013b2fb0f9e65d7932697717a3ba655a1eac47baac1b2b2847ac2c8a0b2baad','BAC_SI'),(11,'Phạm','Quốc Bảo','0900000006','bacsi3@pac.com','bacsi3','scrypt:32768:8:1$8y4aNeAjgewByDzH$5a2c173511fc9260238f3e1be5162616e60081abd1eb3b48ba2ad5e484553d272013b2fb0f9e65d7932697717a3ba655a1eac47baac1b2b2847ac2c8a0b2baad','BAC_SI'),(12,'Nguyễn Võ Cao','Cường','0896497743','haichanbank@pac.com','cuongcao','scrypt:32768:8:1$908ttuzG3vL95CXo$d3580815efb96d1f966d8029c98dd4588d584e7055e6a950c2eb4ec67748cb07b5791ec077d0eb6646d88ae4420ed167d5d6ba3a5de2ebc520e079996914bdc2','BENH_NHAN'),(13,'Phạm Ngọc Huy','Phúc','0383759335','phucnek@pac.com','phucpahm','scrypt:32768:8:1$mJzUAU1byFfEaVMI$f7c9335029d2854d58619065ec58fea3507acef3e1d3cdbe5b316674feb43bf6e793ab9330415e4472593a92c6be95931710ea900456d9c069230f233015698e','ADMIN'),(14,'Ngô Trường','An','0256164829','anngo210726@pac.com','otie','scrypt:32768:8:1$mJzUAU1byFfEaVMI$f7c9335029d2854d58619065ec58fea3507acef3e1d3cdbe5b316674feb43bf6e793ab9330415e4472593a92c6be95931710ea900456d9c069230f233015698e','NHAN_VIEN'),(15,'Ngô Bá','Khá','0624864252','nbk@gmail.com','Khá Bảnh','scrypt:32768:8:1$mYMWHmtCKrugO52M$8d0f22ff50962a8ac9408e69bfe65bf818ef869d54692d71a83b38c05b2aab20f1b7cd7da054c6a8f81a31c009b38e8aaadaa9055e6e45f8e156b6e06e2d8966','BENH_NHAN'),(16,'Bùi Xuân','Huấn','0857376931','xuanhuan@gmail.com','Huấn Hoa Hồng','scrypt:32768:8:1$E8xBfxinNFXug24Q$396e463337b783791c8c7ced5388ec566c04de0a822a3d958cb34439427bd5298df97ec72e684002c54fef0a1affb8374548c1f35a3557a4a2020e74d34ade31','BENH_NHAN'),(17,'Hữu','An','12345689','dfgkjsd@gmail.com','huuan','scrypt:32768:8:1$xbjGecqgaNfxWsJU$8606bb7d061538643b7a96abcd86e2899cc1487437e96c1ff99d1cfe75ede7b7184508bb257e350e28f3e7a158fe93cfaa518fc150a9eed921b9398a4109073e','BENH_NHAN'),(18,'Ngo','An','0857832128','an@gmail.com','an','scrypt:32768:8:1$qNHfd4nZ1hBkckGb$20a1329d3a72699f7583d3395dc9d8263cc97d22c714c5a5b6904320595785029cdb3c5579555c952276f0d21211bb7841c48a2381ca48b960caa294522cf2d5','BENH_NHAN');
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
  CONSTRAINT `phieu_dieu_tri_ibfk_2` FOREIGN KEY (`bacSi_id`) REFERENCES `bac_si` (`id`),
  CONSTRAINT `phieu_dieu_tri_ibfk_3` FOREIGN KEY (`benhNhan_id`) REFERENCES `nguoi_dung` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phieu_dieu_tri`
--

LOCK TABLES `phieu_dieu_tri` WRITE;
/*!40000 ALTER TABLE `phieu_dieu_tri` DISABLE KEYS */;
INSERT INTO `phieu_dieu_tri` VALUES ('2026-12-25 15:25:10','bc','',2,1,17,1),('2026-12-27 02:25:48','bị sâu răng','cho thuốc',3,3,15,2);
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
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `thuoc`
--

LOCK TABLES `thuoc` WRITE;
/*!40000 ALTER TABLE `thuoc` DISABLE KEYS */;
INSERT INTO `thuoc` VALUES ('Amoxicillin 500mg','Viên',5000,100,'2027-12-31 00:00:00',1,1),('Paracetamol 500mg','Viên',3000,200,'2027-12-31 00:00:00',1,2),('Ibuprofen 400mg','Viên',4000,150,'2027-06-30 00:00:00',1,3),('Nước súc miệng Chlorhexidine','Chai',65000,50,'2027-10-15 00:00:00',1,4),('Gel bôi nhiệt miệng Kamistad','Tuýp',45000,100,'2026-12-23 09:44:00',1,5),('Gel bôi nhiệt miệng Kamistad-Gel N','Tuýp',55000,15,'2026-08-15 00:00:00',0,6),('Spiramycin 750.000 UI','Viên',6000,30,'2025-11-20 00:00:00',0,7);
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

-- Dump completed on 2026-12-28 10:59:57
