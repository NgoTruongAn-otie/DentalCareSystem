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
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chi_tiet_dieu_tri`
--

LOCK TABLES `chi_tiet_dieu_tri` WRITE;
/*!40000 ALTER TABLE `chi_tiet_dieu_tri` DISABLE KEYS */;
INSERT INTO `chi_tiet_dieu_tri` VALUES (1,3,350000,NULL,1),(2,1,100000,NULL,2),(2,2,250000,NULL,3),(3,1,100000,NULL,4),(3,2,250000,NULL,5),(4,5,2000000,NULL,6),(5,4,1500000,NULL,7),(6,2,250000,NULL,8),(7,4,1500000,NULL,9);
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chi_tiet_don_thuoc`
--

LOCK TABLES `chi_tiet_don_thuoc` WRITE;
/*!40000 ALTER TABLE `chi_tiet_don_thuoc` DISABLE KEYS */;
INSERT INTO `chi_tiet_don_thuoc` VALUES (1,1,1,'',1),(2,4,2,'Súc miệng 2 lần/ngày sau khi đánh răng (sáng & tối)',2),(3,4,1,'Súc miệng 2 lần/ngày sau khi đánh răng (sáng và tối), mỗi lần 30 giây',3),(4,1,10,'Uống 2 viên/ngày (sáng 1, tối 1) sau ăn trong 5 ngày',4);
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `don_thuoc`
--

LOCK TABLES `don_thuoc` WRITE;
/*!40000 ALTER TABLE `don_thuoc` DISABLE KEYS */;
INSERT INTO `don_thuoc` VALUES ('2026-12-25 15:25:10',NULL,1,1),('2026-12-27 02:25:48',NULL,2,2),('2026-12-28 17:41:00',NULL,4,3),('2026-12-28 17:46:22',NULL,7,4);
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
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hoa_don`
--

LOCK TABLES `hoa_don` WRITE;
/*!40000 ALTER TABLE `hoa_don` DISABLE KEYS */;
INSERT INTO `hoa_don` VALUES ('2026-12-25 15:25:10',350000,5000,0.1,390500,1,1),('2026-12-27 02:25:48',350000,130000,0.1,528000,2,2),('2026-12-28 17:39:27',350000,0,0.1,385000,3,3),('2026-12-28 17:41:00',2000000,65000,0.1,2271500,4,4),('2026-12-28 17:42:59',1500000,0,0.1,1650000,5,5),('2026-12-28 17:44:22',250000,0,0.1,275000,6,6),('2026-12-28 17:46:22',1500000,50000,0.1,1705000,7,7);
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
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lich_kham`
--

LOCK TABLES `lich_kham` WRITE;
/*!40000 ALTER TABLE `lich_kham` DISABLE KEYS */;
INSERT INTO `lich_kham` VALUES ('ádfasdf','234234234wf','2026-12-25 00:00:00','10:00 - 11:00','','Đã tiếp nhận',1,14,1),('abc','234234234','2026-12-25 00:00:00','09:00 - 10:00','','Đã khám',1,17,2),('Ngô Bá Khá','0624864252','2026-12-27 00:00:00','09:00 - 10:00','đau răng','Đã khám',3,15,3),('Bùi Xuân Huấn','0857376931','2026-12-27 00:00:00','08:00 - 09:00','đau hàm','Đã tiếp nhận',1,16,4),('Nguyễn Võ Cao Cường','0896497743','2026-12-27 00:00:00','08:00 - 09:00','đau hàm','Đã khám',3,12,5),('Trần Thị Lan Anh','0912345678','2026-12-29 00:00:00','08:00 - 09:00','Răng bị ố vàng do uống cà phê, muốn tư vấn tẩy trắng răng Plasma.','Đã khám',2,20,6),('Nguyễn Minh Tuấn','0901234567','2026-12-30 00:00:00','15:00 - 16:00','Đánh răng hay bị chảy máu chân răng, muốn khám tổng quát và cạo vôi răng.','Đã khám',1,19,7),('Lê Hoàng Nam','0987654321','2026-12-31 00:00:00','09:00 - 10:00','Đau nhức và sưng nướu vùng răng khôn hàm dưới bên phải.','Đã khám',2,21,8),('Nguyễn Duy Hùng Thiên','0537273792','2026-12-29 00:00:00','09:00 - 10:00','Kiểm tra sức khỏe răng miệng định kỳ.','Đã khám',3,22,9),('Nguyễn Duy Hùng Thiên','0537273792','2027-01-05 00:00:00','08:00 - 09:00','Tái khám định kỳ và cạo vôi răng, đánh bóng hai hàm.','Đã đặt',3,22,10),('Lê Hoàng Nam','0987654321','2027-01-08 00:00:00','14:00 - 15:00','Tái khám cắt chỉ và kiểm tra vết thương sau tiểu phẫu nhổ răng khôn hàm dưới.','Đã hủy',1,21,11),('Lê Hoàng Nam','0987654321','2027-01-08 00:00:00','08:00 - 09:00','Tái khám cắt chỉ và kiểm tra vết thương sau tiểu phẫu nhổ răng khôn hàm dưới.','Đã đặt',2,21,12),('Nguyễn Võ Cao Cường','0896497743','2027-01-01 00:00:00','10:00 - 11:00','tái khám','Đã hủy',1,12,13),('Nguyễn Phương Linh','0945112233','2027-01-10 00:00:00','09:00 - 10:00','Đau nhức răng hàm trên bên trái khi ăn đồ nóng lạnh, nghi bị sâu răng.','Đã đặt',1,23,14),('Nguyễn Phương Linh','0945112233','2027-01-11 00:00:00','09:00 - 10:00','Tái khám','Đã đặt',2,23,15);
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
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nguoi_dung`
--

LOCK TABLES `nguoi_dung` WRITE;
/*!40000 ALTER TABLE `nguoi_dung` DISABLE KEYS */;
INSERT INTO `nguoi_dung` VALUES (7,'Trần','Minh Khoa','0900000002','bacsi@pac.com','bacsi1','scrypt:32768:8:1$w9AZXESBT8CSPeWk$4d01332b1caf0691f93f75c052d26db9359cd07448d310a46265f099f5ce59aada6805d3e4a5cc17e869402ae747bb72eb413021735fa1baeb2cf777ee33080d','BAC_SI'),(9,'Lê','Văn A','0900000004','benhnhan@pac.com','benhnhan1','scrypt:32768:8:1$w9AZXESBT8CSPeWk$4d01332b1caf0691f93f75c052d26db9359cd07448d310a46265f099f5ce59aada6805d3e4a5cc17e869402ae747bb72eb413021735fa1baeb2cf777ee33080d','BENH_NHAN'),(10,'Lê','Thu Hà','0900000005','bacsi2@pac.com','bacsi2','scrypt:32768:8:1$8y4aNeAjgewByDzH$5a2c173511fc9260238f3e1be5162616e60081abd1eb3b48ba2ad5e484553d272013b2fb0f9e65d7932697717a3ba655a1eac47baac1b2b2847ac2c8a0b2baad','BAC_SI'),(11,'Phạm','Quốc Bảo','0900000006','bacsi3@pac.com','bacsi3','scrypt:32768:8:1$8y4aNeAjgewByDzH$5a2c173511fc9260238f3e1be5162616e60081abd1eb3b48ba2ad5e484553d272013b2fb0f9e65d7932697717a3ba655a1eac47baac1b2b2847ac2c8a0b2baad','BAC_SI'),(12,'Nguyễn Võ Cao','Cường','0896497743','haichanbank@pac.com','cuongcao','scrypt:32768:8:1$908ttuzG3vL95CXo$d3580815efb96d1f966d8029c98dd4588d584e7055e6a950c2eb4ec67748cb07b5791ec077d0eb6646d88ae4420ed167d5d6ba3a5de2ebc520e079996914bdc2','BENH_NHAN'),(13,'Phạm Ngọc Huy','Phúc','0383759335','phucnek@pac.com','phucpahm','scrypt:32768:8:1$mJzUAU1byFfEaVMI$f7c9335029d2854d58619065ec58fea3507acef3e1d3cdbe5b316674feb43bf6e793ab9330415e4472593a92c6be95931710ea900456d9c069230f233015698e','ADMIN'),(14,'Ngô Trường','An','0256164829','anngo210726@pac.com','otie','scrypt:32768:8:1$mJzUAU1byFfEaVMI$f7c9335029d2854d58619065ec58fea3507acef3e1d3cdbe5b316674feb43bf6e793ab9330415e4472593a92c6be95931710ea900456d9c069230f233015698e','NHAN_VIEN'),(15,'Ngô Bá','Khá','0624864252','nbk@gmail.com','Khá Bảnh','scrypt:32768:8:1$mYMWHmtCKrugO52M$8d0f22ff50962a8ac9408e69bfe65bf818ef869d54692d71a83b38c05b2aab20f1b7cd7da054c6a8f81a31c009b38e8aaadaa9055e6e45f8e156b6e06e2d8966','BENH_NHAN'),(16,'Bùi Xuân','Huấn','0857376931','xuanhuan@gmail.com','Huấn Hoa Hồng','scrypt:32768:8:1$E8xBfxinNFXug24Q$396e463337b783791c8c7ced5388ec566c04de0a822a3d958cb34439427bd5298df97ec72e684002c54fef0a1affb8374548c1f35a3557a4a2020e74d34ade31','BENH_NHAN'),(17,'Hữu','An','12345689','dfgkjsd@gmail.com','huuan','scrypt:32768:8:1$xbjGecqgaNfxWsJU$8606bb7d061538643b7a96abcd86e2899cc1487437e96c1ff99d1cfe75ede7b7184508bb257e350e28f3e7a158fe93cfaa518fc150a9eed921b9398a4109073e','BENH_NHAN'),(18,'Ngo','An','0857832128','an@gmail.com','an','scrypt:32768:8:1$qNHfd4nZ1hBkckGb$20a1329d3a72699f7583d3395dc9d8263cc97d22c714c5a5b6904320595785029cdb3c5579555c952276f0d21211bb7841c48a2381ca48b960caa294522cf2d5','BENH_NHAN'),(19,'Nguyễn','Minh Tuấn','0901234567','minhtuan.ng@gmail.com','ntuan','scrypt:32768:8:1$P9RzpHj0Fg32d0c8$57f5ddff550f1568bc3c21f6957eba241b9c35748a3f32129abecb935658ae6feab0e8ca91e855c815491a080e193b73e7302dd9500a6c24252ff558b253cca3','BENH_NHAN'),(20,'Trần','Thị Lan Anh','0912345678','lananh.tran@gmail.com','lana','scrypt:32768:8:1$O1LpmMJmhmQDjU5f$f76390543fcb57a994f79e8446c53ffebfb81ed745fc5012e75ca421a96794956f171518b7fb60dd6436e54868a23fdc9814a257b05a00984598474db3caba60','BENH_NHAN'),(21,'Lê','Hoàng Nam','0987654321','hoangnam.le@gmail.com','namle','scrypt:32768:8:1$2xYjr43nd3yyyPmt$84416204527fe49ed8dd95624dc8bc964e962447fbdea201d691e7c8d4b15b623ec397891a3fd37c2a7201ca77c72a73936dcc87b4c5dfdf74898dc5e88d72cf','BENH_NHAN'),(22,'Nguyễn','Duy Hùng Thiên','0537273792','thiennguyen111@gmail.com','cyclone','scrypt:32768:8:1$N5hGjlHMQ3CIudin$4715eed2eb14123fc0e229d97287334d39e334dc3ed9f7fb6137bec079c7fa1f00bad71e34561d8f4d3c0056f5075ffe52f15e5e641abc4edd86991321e117cc','BENH_NHAN'),(23,'Nguyễn','Phương Linh','0945112233','plinh2709@gmail.com','Plinhnguyen','scrypt:32768:8:1$kqu2Dqy2oLSnPYDZ$17dd48adcc263de1f6535756870a52a7f0cdcf38519e83b34abc60dd74334baebd8f58b427b9bc6028afb2304247d53d92a656ce2ce6e436b5cf0cbdd96e939c','BENH_NHAN');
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
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phieu_dieu_tri`
--

LOCK TABLES `phieu_dieu_tri` WRITE;
/*!40000 ALTER TABLE `phieu_dieu_tri` DISABLE KEYS */;
INSERT INTO `phieu_dieu_tri` VALUES ('2026-12-25 15:25:10','bc','',2,1,17,1),('2026-12-27 02:25:48','bị sâu răng','cho thuốc',3,3,15,2),('2026-12-28 17:39:27','Viêm nướu nhẹ, có mảng bám cao răng mức độ ít','Khám tổng quát, cạo vôi răng và đánh bóng hai hàm; hướng dẫn vệ sinh răng miệng đúng cách',7,1,19,3),('2026-12-28 17:41:00','Răng nhiễm màu ngoại sinh nhẹ, mong muốn cải thiện thẩm mỹ','Thực hiện tẩy trắng răng bằng công nghệ Plasma tại phòng khám; dặn dò kiêng thực phẩm sẫm màu trong 48 giờ',6,2,20,4),('2026-12-28 17:42:59','Mọc răng khôn','nhổ răng khôn',5,3,12,5),('2026-12-28 17:44:21','Khám sức khỏe răng miệng định kỳ, men răng tốt','Tư vấn chăm sóc răng miệng định kỳ 6 tháng/lần',9,3,22,6),('2026-12-28 17:46:22','Răng khôn hàm dưới mọc lệch, sưng đau nướu vùng răng số 8','Gây tê cục bộ, tiểu phẫu nhổ răng khôn, khâu cầm máu và kê đơn thuốc kháng sinh, giảm đau',8,2,21,7);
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

-- Dump completed on 2026-12-28 18:36:24
