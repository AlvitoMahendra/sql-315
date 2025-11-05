-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 05, 2025 at 05:05 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `tokosepatu`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `proses_checkout` (IN `p_user_id` INT, IN `p_alamat_pengiriman` TEXT, IN `p_catatan` TEXT)   BEGIN
    DECLARE v_transaksi_id INT;
    DECLARE v_total DECIMAL(10,2) DEFAULT 0;
    
    -- Start transaction
    START TRANSACTION;
    
    -- Hitung total dari keranjang
    SELECT SUM(s.harga * k.jumlah) INTO v_total
    FROM keranjang k
    JOIN sepatu s ON k.sepatu_id = s.id
    WHERE k.user_id = p_user_id;
    
    -- Insert transaksi
    INSERT INTO transaksi (user_id, total_harga, alamat_pengiriman, catatan)
    VALUES (p_user_id, v_total, p_alamat_pengiriman, p_catatan);
    
    SET v_transaksi_id = LAST_INSERT_ID();
    
    -- Insert detail transaksi dari keranjang
    INSERT INTO detail_transaksi (transaksi_id, sepatu_id, jumlah, harga_satuan, subtotal)
    SELECT 
        v_transaksi_id,
        k.sepatu_id,
        k.jumlah,
        s.harga,
        s.harga * k.jumlah
    FROM keranjang k
    JOIN sepatu s ON k.sepatu_id = s.id
    WHERE k.user_id = p_user_id;
    
    -- Update stok sepatu
    UPDATE sepatu s
    JOIN keranjang k ON s.id = k.sepatu_id
    SET s.stok = s.stok - k.jumlah
    WHERE k.user_id = p_user_id;
    
    -- Hapus keranjang
    DELETE FROM keranjang WHERE user_id = p_user_id;
    
    COMMIT;
    
    -- Return transaksi_id
    SELECT v_transaksi_id AS transaksi_id;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `audit_log`
--

CREATE TABLE `audit_log` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `table_name` varchar(50) NOT NULL,
  `record_id` int(11) DEFAULT NULL,
  `old_value` text DEFAULT NULL,
  `new_value` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_log`
--

INSERT INTO `audit_log` (`id`, `user_id`, `action`, `table_name`, `record_id`, `old_value`, `new_value`, `ip_address`, `user_agent`, `created_at`) VALUES
(1, NULL, 'UPDATE', 'sepatu', 1, 'stok:15 harga:1500000.00', 'stok:15 harga:1500000.00', NULL, NULL, '2025-10-24 15:09:12'),
(2, NULL, 'UPDATE', 'sepatu', 2, 'stok:20 harga:1200000.00', 'stok:20 harga:1200000.00', NULL, NULL, '2025-10-24 15:09:12'),
(3, NULL, 'UPDATE', 'sepatu', 3, 'stok:25 harga:850000.00', 'stok:25 harga:850000.00', NULL, NULL, '2025-10-24 15:09:12'),
(4, NULL, 'UPDATE', 'sepatu', 4, 'stok:18 harga:1100000.00', 'stok:18 harga:1100000.00', NULL, NULL, '2025-10-24 15:09:12'),
(5, NULL, 'UPDATE', 'sepatu', 5, 'stok:22 harga:950000.00', 'stok:22 harga:950000.00', NULL, NULL, '2025-10-24 15:09:12'),
(6, NULL, 'UPDATE', 'sepatu', 6, 'stok:30 harga:900000.00', 'stok:30 harga:900000.00', NULL, NULL, '2025-10-24 15:09:12'),
(7, NULL, 'UPDATE', 'sepatu', 7, 'stok:17 harga:1300000.00', 'stok:17 harga:1300000.00', NULL, NULL, '2025-10-24 15:09:12'),
(8, NULL, 'UPDATE', 'sepatu', 8, 'stok:12 harga:1800000.00', 'stok:12 harga:1800000.00', NULL, NULL, '2025-10-24 15:09:12'),
(9, NULL, 'UPDATE', 'sepatu', 9, 'stok:10 harga:1600000.00', 'stok:10 harga:1600000.00', NULL, NULL, '2025-10-24 15:09:12'),
(10, NULL, 'UPDATE', 'sepatu', 10, 'stok:8 harga:2000000.00', 'stok:8 harga:2000000.00', NULL, NULL, '2025-10-24 15:09:12'),
(11, NULL, 'UPDATE', 'sepatu', 1, 'stok:15 harga:1500000.00', 'stok:15 harga:1500000.00', NULL, NULL, '2025-10-24 15:34:04'),
(12, NULL, 'UPDATE', 'sepatu', 2, 'stok:20 harga:1200000.00', 'stok:20 harga:1200000.00', NULL, NULL, '2025-10-24 15:34:04'),
(13, NULL, 'UPDATE', 'sepatu', 3, 'stok:25 harga:850000.00', 'stok:25 harga:850000.00', NULL, NULL, '2025-10-24 15:34:04'),
(14, NULL, 'UPDATE', 'sepatu', 1, 'stok:15 harga:1500000.00', 'stok:15 harga:1500000.00', NULL, NULL, '2025-10-26 18:02:54'),
(15, NULL, 'UPDATE', 'sepatu', 4, 'stok:18 harga:1100000.00', 'stok:18 harga:1100000.00', NULL, NULL, '2025-10-26 18:02:58'),
(16, NULL, 'UPDATE', 'sepatu', 8, 'stok:12 harga:1800000.00', 'stok:12 harga:1800000.00', NULL, NULL, '2025-10-26 18:03:03');

-- --------------------------------------------------------

--
-- Table structure for table `brand`
--

CREATE TABLE `brand` (
  `id` int(11) NOT NULL,
  `nama_brand` varchar(50) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `negara_asal` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brand`
--

INSERT INTO `brand` (`id`, `nama_brand`, `deskripsi`, `negara_asal`, `created_at`) VALUES
(1, 'Adidas', NULL, NULL, '2025-10-24 15:05:47'),
(2, 'Asics', NULL, NULL, '2025-10-24 15:05:47'),
(3, 'Clarks', NULL, NULL, '2025-10-24 15:05:47'),
(4, 'Converse', NULL, NULL, '2025-10-24 15:05:47'),
(5, 'New Balance', NULL, NULL, '2025-10-24 15:05:47'),
(6, 'Nike', NULL, NULL, '2025-10-24 15:05:47'),
(7, 'Reebok', NULL, NULL, '2025-10-24 15:05:47'),
(8, 'Timberland', NULL, NULL, '2025-10-24 15:05:47'),
(9, 'Vans', NULL, NULL, '2025-10-24 15:05:47');

-- --------------------------------------------------------

--
-- Table structure for table `detail_transaksi`
--

CREATE TABLE `detail_transaksi` (
  `id` int(11) NOT NULL,
  `transaksi_id` int(11) NOT NULL,
  `sepatu_id` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga_satuan` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `detail_transaksi`
--

INSERT INTO `detail_transaksi` (`id`, `transaksi_id`, `sepatu_id`, `jumlah`, `harga_satuan`, `subtotal`) VALUES
(1, 1, 1, 1, 1500000.00, 1500000.00),
(2, 1, 2, 1, 1200000.00, 1200000.00),
(3, 2, 5, 2, 950000.00, 1900000.00);

-- --------------------------------------------------------

--
-- Table structure for table `keranjang`
--

CREATE TABLE `keranjang` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `sepatu_id` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sepatu`
--

CREATE TABLE `sepatu` (
  `id` int(11) NOT NULL,
  `brand_id` int(11) DEFAULT NULL,
  `nama_sepatu` varchar(100) NOT NULL,
  `ukuran` varchar(10) NOT NULL,
  `harga` decimal(10,2) NOT NULL,
  `diskon` decimal(5,2) DEFAULT 0.00,
  `stok` int(11) NOT NULL DEFAULT 0,
  `deskripsi` text DEFAULT NULL,
  `gambar_url` varchar(255) DEFAULT NULL,
  `kategori` enum('Sport','Casual','Formal','Sneakers','Boots') DEFAULT 'Casual',
  `warna` varchar(30) DEFAULT NULL,
  `berat` int(11) DEFAULT NULL COMMENT 'dalam gram untuk hitung ongkir',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sepatu`
--

INSERT INTO `sepatu` (`id`, `brand_id`, `nama_sepatu`, `ukuran`, `harga`, `diskon`, `stok`, `deskripsi`, `gambar_url`, `kategori`, `warna`, `berat`, `created_at`, `updated_at`) VALUES
(1, 6, 'Air Max 90', '42', 1500000.00, 10.00, 15, 'Sepatu olahraga dengan teknologi Air Max cushioning untuk kenyamanan maksimal', NULL, 'Sport', 'Hitam/Putih', 450, '2025-10-23 12:39:39', '2025-10-26 18:02:54'),
(2, 1, 'Stan Smith', '41', 1200000.00, 20.00, 20, 'Sepatu casual klasik dengan desain minimalis yang timeless', NULL, 'Casual', 'Putih/Hijau', 400, '2025-10-23 12:39:39', '2025-10-24 15:34:04'),
(3, 4, 'Chuck Taylor All Star', '40', 850000.00, 0.00, 25, 'Sepatu kanvas ikonik yang cocok untuk gaya kasual sehari-hari', NULL, 'Sneakers', 'Hitam', 380, '2025-10-23 12:39:39', '2025-10-24 15:09:12'),
(4, 5, '574 Core', '43', 1100000.00, 0.00, 18, 'Sepatu running dengan bantalan ENCAP untuk performa optimal', NULL, 'Sport', 'Abu-abu', 420, '2025-10-23 12:39:39', '2025-10-26 18:02:58'),
(5, 7, 'Classic Leather', '42', 950000.00, 0.00, 22, 'Sepatu kulit klasik dengan kenyamanan sepanjang hari', NULL, 'Casual', 'Coklat', 410, '2025-10-23 12:39:39', '2025-10-24 15:09:12'),
(6, 9, 'Old Skool', '41', 900000.00, 0.00, 30, 'Sepatu skateboard dengan stripe ikonik Vans', NULL, 'Sneakers', 'Hitam/Putih', 390, '2025-10-23 12:39:39', '2025-10-24 15:09:12'),
(7, 1, 'Superstar', '42', 1300000.00, 0.00, 17, 'Sepatu dengan shell toe ikonik, cocok untuk style streetwear', NULL, 'Casual', 'Putih', 405, '2025-10-23 12:39:39', '2025-10-24 15:09:12'),
(8, 2, 'Gel-Kayano 28', '43', 1800000.00, 0.00, 12, 'Sepatu lari dengan teknologi GEL untuk stabilitas maksimal', NULL, 'Sport', 'Biru', 460, '2025-10-23 12:39:39', '2025-10-26 18:03:03'),
(9, 3, 'Oxford Classic', '42', 1600000.00, 0.00, 10, 'Sepatu formal kulit premium untuk acara resmi', NULL, 'Formal', 'Hitam', 500, '2025-10-23 12:39:39', '2025-10-24 15:09:12'),
(10, 8, 'Desert Boot', '44', 2000000.00, 0.00, 8, 'Sepatu boots tahan lama dengan desain klasik', NULL, 'Boots', 'Coklat', 650, '2025-10-23 12:39:39', '2025-10-24 15:09:12');

--
-- Triggers `sepatu`
--
DELIMITER $$
CREATE TRIGGER `trigger_audit_sepatu_update` AFTER UPDATE ON `sepatu` FOR EACH ROW BEGIN
    INSERT INTO audit_log (user_id, action, table_name, record_id, old_value, new_value)
    VALUES (
        NULL,
        'UPDATE',
        'sepatu',
        NEW.id,
        CONCAT('stok:', OLD.stok, ' harga:', OLD.harga),
        CONCAT('stok:', NEW.stok, ' harga:', NEW.harga)
    );
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `total_harga` decimal(10,2) NOT NULL,
  `status` enum('pending','dikonfirmasi','dikirim','selesai','dibatalkan') DEFAULT 'pending',
  `alamat_pengiriman` text NOT NULL,
  `catatan` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transaksi`
--

INSERT INTO `transaksi` (`id`, `user_id`, `total_harga`, `status`, `alamat_pengiriman`, `catatan`, `created_at`, `updated_at`) VALUES
(1, 2, 2700000.00, 'selesai', 'Jl. Merdeka No. 123, Bandung, Jawa Barat', 'Kirim cepat ya', '2025-10-23 12:39:39', '2025-10-23 12:39:39'),
(2, 3, 1950000.00, 'dikirim', 'Jl. Pahlawan No. 45, Surabaya, Jawa Timur', NULL, '2025-10-23 12:39:39', '2025-10-23 12:39:39');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('penjual','pembeli','pengunjung') NOT NULL DEFAULT 'pembeli',
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `last_login` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password_hash`, `role`, `full_name`, `phone`, `address`, `is_active`, `created_at`, `last_login`, `updated_at`) VALUES
(1, 'admin_penjual', 'penjual@tokosepatu.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYqBjGJBt/m', 'penjual', 'Admin Toko Sepatu', '081234567890', 'Jakarta Pusat, Indonesia', 1, '2025-10-23 12:39:39', NULL, '2025-10-23 12:39:39'),
(2, 'budi_pembeli', 'budi@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYqBjGJBt/m', 'pembeli', 'Budi Santoso', '082345678901', 'Bandung, Jawa Barat', 1, '2025-10-23 12:39:39', NULL, '2025-10-23 12:39:39'),
(3, 'siti_pembeli', 'siti@email.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYqBjGJBt/m', 'pembeli', 'Siti Nurhaliza', '083456789012', 'Surabaya, Jawa Timur', 1, '2025-10-23 12:39:39', NULL, '2025-10-23 12:39:39'),
(4, 'PBL', 'al@gmail.com', 'scrypt:32768:8:1$weujYpksvNBLjS8y$ed1a700157840d91bc00cd6796145236c062bb134795e3a192e57134aede86ca87fa23641405b9957dda01e11d8fe82453d1608a717a9aa407080f477fe1d960', 'pembeli', 'PBL', '08123232', 'kamu.punggur', 1, '2025-10-23 12:46:44', '2025-10-26 14:47:32', '2025-10-26 14:47:32'),
(5, 'admin1', 'admin1@example.com', 'scrypt:32768:8:1$tObpUHdxI2uY1n6K$bfc489990799b6483dac809d6245fb91eb725417e7ec4faf5257a6d14e2142e7cd126e9dced1cb1263dc06e1c15434001cf177827c9161b4a08901c27f6f0b18', 'penjual', 'Admin Utama', '081234567890', 'Kantor Pusat', 1, '2025-10-23 17:24:29', '2025-11-03 12:40:48', '2025-11-03 12:40:48'),
(7, 'pbl3', 'pbl3@gmail.com', 'scrypt:32768:8:1$3r110giA6zAF7L01$f75b20ae4df398ad21bdcf04cd8f64cf17ffcf4e67864d504f56f4b2466071238d45744f5f0031c2e5b9b00994a50b27ad723f317fc9b4887054d46bd3b8f2bf', 'pembeli', 'PBL', '081234567890', 'Politeknik', 1, '2025-10-26 13:35:11', '2025-10-26 14:11:44', '2025-10-26 14:11:44'),
(8, 'Batam12345', 'Batam12345@gmail.com', 'scrypt:32768:8:1$mAcvEQCvrVOjwWoX$c28807ffe234d5c0e62c11eb3dc3cce7ee5ccb08ee258e9dc43a0dee89bdebae2807d5414a6e8895c2a3c52f82fe95bf5cff7abe4da5c404aebc918d638597ac', 'pembeli', 'Batam12345', '08320324', 'Batam12345', 1, '2025-10-26 18:15:21', '2025-10-27 13:18:23', '2025-10-27 13:18:23'),
(9, 'PUNGGUR12345', 'aku@gmail.com', 'scrypt:32768:8:1$KcmB98efsbPDtAOa$5ff963eeb8c1f78dcb511058ea56f356c1ca7a7cb3b7d8510007d38005ce63e114a3be38f9aeaf27528f23164cdb81a3ee28fb482f7cbb7402442e7261167578', 'pembeli', 'PUNGGUR12345', '12345', 'PUNGGUR12345', 1, '2025-10-26 19:18:07', '2025-10-26 19:18:11', '2025-10-26 19:18:11'),
(10, 'ris', 'ris@gmail.com', 'scrypt:32768:8:1$umBLsxBA7HZh0q3U$45d50540038cab20ef9dee148263bc23fe65ad9b15f89fad35ac7f4ee685018e0907adde0577340eb0262ad272985ba1701971f7c38c087289079839d1548755', 'pembeli', 'risx', '08123456789', 'jalan salak', 1, '2025-10-27 02:42:42', '2025-10-27 03:08:48', '2025-10-27 03:08:48'),
(11, '12345678', '12345678@gmail.com', 'scrypt:32768:8:1$4rB4ZJ1yVMg8bl6k$ddfd5d375c91d27e6498c01fdb58284b0f1a3ce25aa005de6903ef526946adbb376690aa064884fa20d38cdc00613e85b55acc1f42a85a7cad8c75e18bd0b6c5', 'pembeli', '12345678', '12345678', '12345678', 1, '2025-11-04 16:48:50', '2025-11-04 17:37:53', '2025-11-04 17:37:53'),
(12, 'aku4', 'aku4@gmail.com', 'scrypt:32768:8:1$odH3CSZk3Mx8bW0f$4b05573ba1d8d520f50e1c39af6dafb3a6a45d3871c1ac1c38bf66507856fde53f00a2126b29a81fbeae8fa6d4a5a4d7e8c00aa2515dcebfd23fb2556c7e4d68', 'pembeli', 'aku4', 'aku4', 'aku4', 1, '2025-11-04 17:04:46', '2025-11-04 17:07:09', '2025-11-04 17:07:09');

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_stok_rendah`
-- (See below for the actual view)
--
CREATE TABLE `view_stok_rendah` (
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_transaksi_lengkap`
-- (See below for the actual view)
--
CREATE TABLE `view_transaksi_lengkap` (
`transaksi_id` int(11)
,`tanggal_transaksi` timestamp
,`nama_pembeli` varchar(100)
,`email_pembeli` varchar(100)
,`telepon_pembeli` varchar(20)
,`total_harga` decimal(10,2)
,`status` enum('pending','dikonfirmasi','dikirim','selesai','dibatalkan')
,`alamat_pengiriman` text
,`jumlah_item` bigint(21)
);

-- --------------------------------------------------------

--
-- Structure for view `view_stok_rendah`
--
DROP TABLE IF EXISTS `view_stok_rendah`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_stok_rendah`  AS SELECT `sepatu`.`id` AS `id`, `sepatu`.`nama_sepatu` AS `nama_sepatu`, `sepatu`.`merk` AS `merk`, `sepatu`.`ukuran` AS `ukuran`, `sepatu`.`stok` AS `stok`, `sepatu`.`harga` AS `harga` FROM `sepatu` WHERE `sepatu`.`stok` < 10 ORDER BY `sepatu`.`stok` ASC ;

-- --------------------------------------------------------

--
-- Structure for view `view_transaksi_lengkap`
--
DROP TABLE IF EXISTS `view_transaksi_lengkap`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_transaksi_lengkap`  AS SELECT `t`.`id` AS `transaksi_id`, `t`.`created_at` AS `tanggal_transaksi`, `u`.`full_name` AS `nama_pembeli`, `u`.`email` AS `email_pembeli`, `u`.`phone` AS `telepon_pembeli`, `t`.`total_harga` AS `total_harga`, `t`.`status` AS `status`, `t`.`alamat_pengiriman` AS `alamat_pengiriman`, count(`dt`.`id`) AS `jumlah_item` FROM ((`transaksi` `t` join `users` `u` on(`t`.`user_id` = `u`.`id`)) left join `detail_transaksi` `dt` on(`t`.`id` = `dt`.`transaksi_id`)) GROUP BY `t`.`id` ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_action` (`action`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `brand`
--
ALTER TABLE `brand`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nama_brand` (`nama_brand`);

--
-- Indexes for table `detail_transaksi`
--
ALTER TABLE `detail_transaksi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_transaksi_id` (`transaksi_id`),
  ADD KEY `idx_sepatu_id` (`sepatu_id`);

--
-- Indexes for table `keranjang`
--
ALTER TABLE `keranjang`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_sepatu` (`user_id`,`sepatu_id`),
  ADD KEY `sepatu_id` (`sepatu_id`),
  ADD KEY `idx_user_id` (`user_id`);

--
-- Indexes for table `sepatu`
--
ALTER TABLE `sepatu`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_kategori` (`kategori`),
  ADD KEY `idx_harga` (`harga`),
  ADD KEY `idx_stok` (`stok`),
  ADD KEY `fk_sepatu_brand` (`brand_id`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_username` (`username`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_role` (`role`),
  ADD KEY `idx_is_active` (`is_active`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_log`
--
ALTER TABLE `audit_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `brand`
--
ALTER TABLE `brand`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `detail_transaksi`
--
ALTER TABLE `detail_transaksi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `keranjang`
--
ALTER TABLE `keranjang`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sepatu`
--
ALTER TABLE `sepatu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD CONSTRAINT `audit_log_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `detail_transaksi`
--
ALTER TABLE `detail_transaksi`
  ADD CONSTRAINT `detail_transaksi_ibfk_1` FOREIGN KEY (`transaksi_id`) REFERENCES `transaksi` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `detail_transaksi_ibfk_2` FOREIGN KEY (`sepatu_id`) REFERENCES `sepatu` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `keranjang`
--
ALTER TABLE `keranjang`
  ADD CONSTRAINT `keranjang_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `keranjang_ibfk_2` FOREIGN KEY (`sepatu_id`) REFERENCES `sepatu` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sepatu`
--
ALTER TABLE `sepatu`
  ADD CONSTRAINT `fk_sepatu_brand` FOREIGN KEY (`brand_id`) REFERENCES `brand` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `transaksi_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
