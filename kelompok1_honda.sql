-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 24 Bulan Mei 2026 pada 17.54
-- Versi server: 10.4.27-MariaDB
-- Versi PHP: 8.2.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `kelompok1_honda`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `customers`
--

CREATE TABLE `customers` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `ktp` varchar(20) NOT NULL,
  `address` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `customers`
--

INSERT INTO `customers` (`id`, `name`, `phone`, `ktp`, `address`, `created_at`) VALUES
(1, 'kokok', '135532232325', '1243456788867847456', 'sredtf', '2026-05-24 15:08:13'),
(2, 'qwqrqwr', '97767885232', '676475653636535', 'dtfyguhj', '2026-05-24 15:25:37'),
(3, 'asdfgh', '12345668982', '328012094712424', 'gcjhgvjvjhbhb', '2026-05-24 15:31:08'),
(4, 'wrqrw', '135532232325', '12345678657465465654', 'gcjhgvjvjhbhb', '2026-05-24 15:32:32');

-- --------------------------------------------------------

--
-- Struktur dari tabel `motors`
--

CREATE TABLE `motors` (
  `id` varchar(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `type` varchar(50) NOT NULL,
  `cc` int(11) NOT NULL,
  `year` int(11) NOT NULL,
  `price` bigint(20) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `colors` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`colors`)),
  `description` text DEFAULT NULL,
  `image` longtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `motors`
--

INSERT INTO `motors` (`id`, `name`, `type`, `cc`, `year`, `price`, `stock`, `colors`, `description`, `image`, `created_at`, `updated_at`) VALUES
('M001', 'Honda CBR150R', 'Sport', 150, 2024, 36730000, 5, '[\"Hitam\", \"Merah\", \"Putih\"]', 'Motor sport dengan desain aerodinamis dan mesin bertenaga', 'https://picsum.photos/seed/cbr150r/400/300', '2026-05-21 08:31:35', '2026-05-24 15:32:32'),
('M002', 'Honda Vario 160', 'Matic', 160, 2024, 28950000, 15, '[\"Hitam\", \"Merah\", \"Abu-abu\"]', 'Skuter matis dengan performa tangguh dan irit BBM', 'https://picsum.photos/seed/vario160/400/300', '2026-05-21 08:31:35', '2026-05-21 08:31:35'),
('M003', 'Honda CB150X', 'Adventure', 150, 2024, 33390000, 6, '[\"Merah\", \"Hijau\"]', 'Adventure bike siap jelajah segala medan', 'https://picsum.photos/seed/cb150x/400/300', '2026-05-21 08:31:35', '2026-05-21 08:31:35'),
('M004', 'Honda Scoopy', 'Matic', 110, 2024, 22125000, 20, '[\"Putih\", \"Pink\", \"Kuning\", \"Hijau\"]', 'Skuter retro stylish dengan fitur modern', 'https://picsum.photos/seed/scoopy22/400/300', '2026-05-21 08:31:35', '2026-05-21 08:31:35'),
('M005', 'Honda PCX160', 'Matic', 160, 2024, 33950000, 10, '[\"Hitam\", \"Putih\", \"Emas\"]', 'Premium skuter dengan kenyamanan maksimal', 'https://picsum.photos/seed/pcx160a/400/300', '2026-05-21 08:31:35', '2026-05-21 08:31:35'),
('M006', 'Honda CRF150L', 'Off-Road', 150, 2024, 37290000, 4, '[\"Merah\", \"Hitam\"]', 'Trail bike tangguh untuk segala medan off-road', 'https://picsum.photos/seed/crf150l/400/300', '2026-05-21 08:31:35', '2026-05-21 08:31:35'),
('MMPJXOFDL', 'qwerty', 'Sport', 111, 2026, 10000000, 1, '[\"hitam\",\"putih\"]', 'asdfg', 'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/4gHYSUNDX1BST0ZJTEUAAQEAAAHIAAAAAAQwAABtbnRyUkdCIFhZWiAH4AABAAEAAAAAAABhY3NwAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAQAA9tYAAQAAAADTLQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAlkZXNj', '2026-05-24 15:29:52', '2026-05-24 15:31:08'),
('MMPJYEGO6', 'asdf', 'Sport', 222, 2026, 100000000000, 2, '[\"merah\",\"kuning\"]', 'abcdefgh', 'data:image/jpeg;base64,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', '2026-05-24 15:50:07', '2026-05-24 15:50:25');

-- --------------------------------------------------------

--
-- Struktur dari tabel `reports`
--

CREATE TABLE `reports` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `type` enum('penjualan','stok') DEFAULT 'penjualan',
  `date_start` date DEFAULT NULL,
  `date_end` date DEFAULT NULL,
  `total_transactions` int(11) DEFAULT 0,
  `total_revenue` decimal(15,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `reports`
--

INSERT INTO `reports` (`id`, `title`, `type`, `date_start`, `date_end`, `total_transactions`, `total_revenue`, `created_at`) VALUES
(1, 'Laporan Penjualan (30 Apr 2026 - 24 May 2026)', 'penjualan', '2026-04-30', '2026-05-24', 2, '73460000.00', '2026-05-24 15:26:26'),
(2, 'Laporan Penjualan (30 Apr 2026 - 24 May 2026)', 'penjualan', '2026-04-30', '2026-05-24', 2, '73460000.00', '2026-05-24 15:26:48'),
(3, 'Laporan Penjualan (30 Apr 2026 - 24 May 2026)', 'penjualan', '2026-04-30', '2026-05-24', 3, '83460000.00', '2026-05-24 15:32:11'),
(4, 'Laporan Penjualan (30 Apr 2026 - 24 May 2026)', 'penjualan', '2026-04-30', '2026-05-24', 4, '120190000.00', '2026-05-24 15:32:37');

-- --------------------------------------------------------

--
-- Struktur dari tabel `transactions`
--

CREATE TABLE `transactions` (
  `id` varchar(20) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `customer_id` int(11) NOT NULL,
  `motor_id` varchar(20) NOT NULL,
  `selected_color` varchar(50) NOT NULL,
  `payment_type` enum('cash','kredit') NOT NULL,
  `motor_price` bigint(20) NOT NULL,
  `total_price` bigint(20) NOT NULL,
  `dp_percent` int(11) DEFAULT 0,
  `dp_amount` bigint(20) DEFAULT 0,
  `tenor` int(11) DEFAULT 0,
  `monthly_payment` bigint(20) DEFAULT 0,
  `leasing_company` varchar(100) DEFAULT '-',
  `total_bunga` bigint(20) DEFAULT 0,
  `status` enum('pemesanan','pdi','leasing','serah_terima','selesai') DEFAULT 'pemesanan',
  `order_date` date NOT NULL,
  `pdi_checklist` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`pdi_checklist`)),
  `pdi_date` date DEFAULT NULL,
  `pdi_approved` tinyint(1) DEFAULT 0,
  `leasing_approved` tinyint(1) DEFAULT 0,
  `leasing_approval_date` date DEFAULT NULL,
  `delivery_method` enum('showroom','dealer_delivery') DEFAULT NULL,
  `delivery_address` text DEFAULT NULL,
  `pickup_date` date DEFAULT NULL,
  `delivery_notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `transactions`
--

INSERT INTO `transactions` (`id`, `user_id`, `customer_id`, `motor_id`, `selected_color`, `payment_type`, `motor_price`, `total_price`, `dp_percent`, `dp_amount`, `tenor`, `monthly_payment`, `leasing_company`, `total_bunga`, `status`, `order_date`, `pdi_checklist`, `pdi_date`, `pdi_approved`, `leasing_approved`, `leasing_approval_date`, `delivery_method`, `delivery_address`, `pickup_date`, `delivery_notes`, `created_at`, `updated_at`) VALUES
('TMPJWWKKJHVDQ', 1, 1, 'M001', 'Hitam', 'cash', 36730000, 36730000, 0, 0, 0, 0, '-', 0, 'selesai', '2026-05-24', '[true,true,true,true,true,true,true,true,true,true,true,true,true,true,true]', '2026-05-24', 1, 0, NULL, 'showroom', '-', '2026-05-29', '', '2026-05-24 15:08:13', '2026-05-24 15:08:44'),
('TMPJXIYCXLKA3', 1, 2, 'M001', 'Hitam', 'cash', 36730000, 36730000, 0, 0, 0, 0, '-', 0, 'selesai', '2026-05-24', '[true,true,true,true,true,true,true,true,true,true,true,true,true,true,true]', '2026-05-24', 1, 0, NULL, 'showroom', '-', '2026-05-30', '', '2026-05-24 15:25:37', '2026-05-24 15:26:15'),
('TMPJXQ1HL07IF', 1, 3, 'MMPJXOFDL', 'hitam', 'cash', 10000000, 10000000, 0, 0, 0, 0, '-', 0, 'selesai', '2026-05-24', '[true,true,true,true,true,true,true,true,true,true,true,true,true,true,true]', '2026-05-24', 1, 0, NULL, 'showroom', '-', '2026-05-30', '', '2026-05-24 15:31:08', '2026-05-24 15:32:00'),
('TMPJXRUKZQC0O', 1, 4, 'M001', 'Hitam', 'cash', 36730000, 36730000, 0, 0, 0, 0, '-', 0, 'pemesanan', '2026-05-24', '[]', NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, '2026-05-24 15:32:32', '2026-05-24 15:32:32'),
('TMPJYEULURDPF', 1, 1, 'MMPJYEGO6', 'merah', 'cash', 100000000000, 100000000000, 0, 0, 0, 0, '-', 0, 'selesai', '2026-05-24', '[true,true,true,true,true,true,true,true,true,true,true,true,true,true,true]', '2026-05-24', 1, 0, NULL, 'dealer_delivery', 'sredtf', '2026-05-30', '', '2026-05-24 15:50:25', '2026-05-24 15:51:05');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `nama_lengkap`, `created_at`) VALUES
(1, 'admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Admin Kelompok 1', '2026-05-21 08:31:35');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ktp` (`ktp`);

--
-- Indeks untuk tabel `motors`
--
ALTER TABLE `motors`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `motor_id` (`motor_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `reports`
--
ALTER TABLE `reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `transactions_ibfk_2` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`),
  ADD CONSTRAINT `transactions_ibfk_3` FOREIGN KEY (`motor_id`) REFERENCES `motors` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
