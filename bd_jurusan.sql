-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               11.8.3-MariaDB - mariadb.org binary distribution
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for bd_jurusan
CREATE DATABASE IF NOT EXISTS `bd_jurusan` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci */;
USE `bd_jurusan`;

-- Dumping structure for table bd_jurusan.tbl_guru
CREATE TABLE IF NOT EXISTS `tbl_guru` (
  `id_guru` int(11) NOT NULL AUTO_INCREMENT,
  `nip` varchar(30) NOT NULL,
  `foto` varchar(30) NOT NULL,
  `nama_guru` varchar(100) NOT NULL,
  `id_mapel` int(11) NOT NULL,
  `jenis_kelamin` enum('L','P') NOT NULL,
  `alamat` text DEFAULT NULL,
  PRIMARY KEY (`id_guru`),
  KEY `fk_guru_mapel` (`id_mapel`),
  CONSTRAINT `fk_guru_mapel` FOREIGN KEY (`id_mapel`) REFERENCES `tbl_mapel` (`id_mapel`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table bd_jurusan.tbl_guru: ~5 rows (approximately)
INSERT INTO `tbl_guru` (`id_guru`, `nip`, `foto`, `nama_guru`, `id_mapel`, `jenis_kelamin`, `alamat`) VALUES
	(1, '197805122005011001', 'andi.jpg', 'Andi Moh Permadi, S. Kom', 1, 'L', 'Kota Tasikmalaya'),
	(2, '198203152008012002', 'adi.jpg', 'Adi Ihsan, S. T', 2, 'P', 'Kota Ciamis'),
	(3, '197912202006011003', 'bintang.jpg', 'Bintang Anugrahing Widhi, S. T', 3, 'L', 'Kota Garut'),
	(4, '198506102010012004', 'deni.jpg', 'Deni Maulana, S. T', 4, 'P', 'Kota Bandung'),
	(5, '198110252007011005', 'suminar.jpg', 'Suminar, S. Kom., M. Kom', 5, 'L', 'Kota Tasikmalaya');

-- Dumping structure for table bd_jurusan.tbl_mapel
CREATE TABLE IF NOT EXISTS `tbl_mapel` (
  `id_mapel` int(11) NOT NULL AUTO_INCREMENT,
  `nama_mapel` varchar(100) NOT NULL,
  `keterangan` text DEFAULT NULL,
  PRIMARY KEY (`id_mapel`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table bd_jurusan.tbl_mapel: ~5 rows (approximately)
INSERT INTO `tbl_mapel` (`id_mapel`, `nama_mapel`, `keterangan`) VALUES
	(1, 'Pemrograman Dasar', 'Mempelajari dasar-dasar pemrograman'),
	(2, 'Pemrograman Web', 'Mempelajari pembuatan website'),
	(3, 'Sistem Komputer', 'Mempelajari sistem dan komponen komputer'),
	(4, 'Basis Data', 'Mempelajari pengelolaan database'),
	(5, 'Desain Grafis', 'Mempelajari desain grafis digital');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
