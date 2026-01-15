-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 15, 2026 at 08:39 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `basisdata_2`
--

-- --------------------------------------------------------

--
-- Table structure for table `ms_customer`
--

CREATE TABLE `ms_customer` (
  `id` int(11) NOT NULL,
  `name_customer` varchar(100) DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ms_customer`
--

INSERT INTO `ms_customer` (`id`, `name_customer`, `alamat`) VALUES
(1, 'Eva Novianti, S.H.', 'Vila Sempilan, No. 67 - Kota B'),
(2, 'Heidi Goh', 'Vila Sempilan, No. 11 - Kota B'),
(3, 'Unang Handoko', 'Vila Sempilan, No. 1 - Kota B'),
(4, 'Jokolono Sukarman', 'Vila Permata Intan Berkilau, Blok C5-7'),
(5, 'Tommy Sinaga', 'Vila Permata Intan Berkilau, Blok A1/2'),
(6, 'Irwan Setianto', 'Vila Gunung Seribu, Blok O1 - No. 1'),
(7, 'Agus Calyono', 'Vila Gunung Seribu, Blok F4 - No. 8'),
(8, 'Maria Sirait', 'Vila Bukit Sagitarius, Gang. Savit No. 3'),
(9, 'Ir. Ita Hugraha', 'Vila Bukit Sagitarius, Gang Kelapa No. 6'),
(10, 'Djoko Wardoyo, Drs.', 'Vila Bukit Sagitarius, Blok A1 No. 1');

-- --------------------------------------------------------

--
-- Table structure for table `ms_pelanggan`
--

CREATE TABLE `ms_pelanggan` (
  `kode_pelanggan` varchar(20) NOT NULL,
  `nama_customer` varchar(100) DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ms_pelanggan`
--

INSERT INTO `ms_pelanggan` (`kode_pelanggan`, `nama_customer`, `alamat`) VALUES
('polibest01', 'Eva Novianti, S.H.', 'Vila Sempilan, No. 67 - Kota B'),
('polibest02', 'Heidi Goh', 'Vila Sempilan, No. 11 - Kota B'),
('polibest03', 'Unang Handoko', 'Vila Sempilan, No. 1 - Kota B'),
('polibest04', 'Jokolono Sukarman', 'Vila Permata Intan Berkilau, Blok C5-7'),
('polibest05', 'Tommy Sinaga', 'Vila Permata Intan Berkilau, Blok A1/2'),
('polibest06', 'Irwan Setianto', 'Vila Gunung Seribu, Blok O1 - No. 1'),
('polibest07', 'Agus Cahyono', 'Vila Gunung Seribu, Blok F4 - No. 8'),
('polibest08', 'Maria Sirait', 'Vila Bukit Sagitarius, Gang. Savit No. 3'),
('polibest09', 'Ir. Ita Hugraha', 'Vila Bukit Sagitarius, Gang Kelapa No. 6'),
('polibest10', 'Djoko Wardoyo, Drs.', 'Vila Bukit Sagitarius, Blok A1 No. 1');

-- --------------------------------------------------------

--
-- Table structure for table `ms_produk`
--

CREATE TABLE `ms_produk` (
  `no_urut` int(11) DEFAULT NULL,
  `kode_produk` varchar(20) DEFAULT NULL,
  `nama_produk` varchar(100) DEFAULT NULL,
  `harga` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ms_produk`
--

INSERT INTO `ms_produk` (`no_urut`, `kode_produk`, `nama_produk`, `harga`) VALUES
(1, 'prod-e2', 'Flashdisk DQLab 64 GB', 55000),
(2, 'prod-e4', 'Flashdisk DQLab 32 GB', 40000),
(3, 'prod-e10', 'Sticky Notes DQLab 500 sheets', 55000);

-- --------------------------------------------------------

--
-- Table structure for table `ms_transaksi`
--

CREATE TABLE `ms_transaksi` (
  `kode_transaksi` varchar(20) DEFAULT NULL,
  `kode_pelanggan` varchar(20) DEFAULT NULL,
  `no_urut` int(11) DEFAULT NULL,
  `kode_produk` varchar(20) DEFAULT NULL,
  `nama_produk` varchar(100) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `total` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ms_transaksi`
--

INSERT INTO `ms_transaksi` (`kode_transaksi`, `kode_pelanggan`, `no_urut`, `kode_produk`, `nama_produk`, `qty`, `total`) VALUES
('tr-001', 'dqlabcust07', 1, 'prod-01', 'Kotak Pensil DQLab', 5, 312500),
('tr-001', 'dqlabcust07', 2, 'prod-03', 'Flash disk DQLab 32 GB', 1, 100000),
('tr-001', 'dqlabcust07', 3, 'prod-09', 'Buku Planner Agenda DQLab', 3, 276000),
('tr-001', 'dqlabcust07', 4, 'prod-04', 'Flashdisk DQLab 32 GB', 3, 120000),
('tr-002', 'dqlabcust01', 1, 'prod-03', 'Gift Voucher DQLab 100rb', 2, 200000),
('tr-002', 'dqlabcust01', 2, 'prod-10', 'Sticky Notes DQLab 500 sheets', 4, 220000),
('tr-002', 'dqlabcust01', 3, 'prod-07', 'Tas Travel Organizer DQLab', 1, 48000),
('tr-003', 'dqlabcust03', 1, 'prod-02', 'Flashdisk DQLab 64 GB', 2, 110000),
('tr-004', 'dqlabcust03', 1, 'prod-10', 'Sticky Notes DQLab 500 sheets', 5, 275000),
('tr-005', 'dqlabcust05', 1, 'prod-09', 'Buku Planner Agenda DQLab', 3, 276000),
('tr-005', 'dqlabcust05', 2, 'prod-01', 'Kotak Pensil DQLab', 1, 62500),
('tr-006', 'dqlabcust02', 1, 'prod-04', 'Flashdisk DQLab 32 GB', 2, 80000),
('tr-006', 'dqlabcust02', 2, 'prod-08', 'Gift Voucher DQLab 250rb', 4, 100000),
('tr-006', 'dqlabcust02', 3, 'prod-08', 'Gantungan Kunci DQLab', 2, 31600);

-- --------------------------------------------------------

--
-- Table structure for table `orderdetails`
--

CREATE TABLE `orderdetails` (
  `orderNumber` int(11) DEFAULT NULL,
  `productCode` varchar(50) DEFAULT NULL,
  `quantityOrdered` int(11) DEFAULT NULL,
  `priceEach` decimal(10,2) DEFAULT NULL,
  `orderLineNumber` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orderdetails`
--

INSERT INTO `orderdetails` (`orderNumber`, `productCode`, `quantityOrdered`, `priceEach`, `orderLineNumber`) VALUES
(10100, 'S10_1678', 20, 95.70, 3),
(10100, 'S10_1949', 10, 214.30, 2),
(10100, 'S18_1097', 5, 100.00, 1),
(10101, 'S10_2016', 30, 122.46, 3),
(10101, 'S10_4698', 15, 101.71, 2),
(10101, 'S18_1097', 8, 100.00, 1),
(10102, 'S10_1678', 10, 95.70, 1),
(10102, 'S10_1949', 5, 214.30, 2),
(10103, 'S10_2016', 100, 122.46, 1),
(10103, 'S10_4698', 80, 101.71, 2),
(10103, 'S18_1097', 50, 100.00, 3),
(10104, 'S10_1678', 80, 95.70, 1),
(10104, 'S10_1949', 60, 214.30, 2),
(10105, 'S10_2016', 120, 122.46, 1),
(10105, 'S10_4698', 90, 101.71, 2),
(10105, 'S18_1097', 70, 100.00, 3),
(10106, 'S10_1678', 100, 95.70, 1),
(10106, 'S10_1949', 90, 214.30, 2),
(10106, 'S18_1097', 40, 100.00, 3),
(10107, 'S10_2016', 50, 122.46, 1),
(10107, 'S10_4698', 30, 101.71, 2),
(10108, 'S10_1678', 110, 95.70, 1),
(10108, 'S10_1949', 80, 214.30, 2),
(10108, 'S18_1097', 60, 100.00, 3),
(10109, 'S10_2016', 60, 122.46, 1),
(10109, 'S10_4698', 40, 101.71, 2),
(10110, 'S10_1678', 90, 95.70, 1),
(10110, 'S10_1949', 70, 214.30, 2),
(10110, 'S18_1097', 30, 100.00, 3),
(10111, 'S10_2016', 40, 122.46, 1),
(10111, 'S10_4698', 20, 101.71, 2),
(10112, 'S10_1678', 15, 95.70, 1),
(10112, 'S10_1949', 10, 214.30, 2),
(10113, 'S10_2016', 25, 122.46, 1),
(10113, 'S10_4698', 15, 101.71, 2),
(10114, 'S10_1678', 70, 95.70, 1),
(10114, 'S10_1949', 50, 214.30, 2),
(10115, 'S10_2016', 45, 122.46, 1),
(10115, 'S10_4698', 30, 101.71, 2),
(10116, 'S10_1678', 5, 95.70, 1),
(10116, 'S10_1949', 3, 214.30, 2);

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `StudentID` int(11) DEFAULT NULL,
  `FirstName` varchar(50) DEFAULT NULL,
  `LastName` varchar(50) DEFAULT NULL,
  `Semester1` decimal(10,5) DEFAULT NULL,
  `Semester2` decimal(10,5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`StudentID`, `FirstName`, `LastName`, `Semester1`, `Semester2`) VALUES
(1, 'Jose', 'Mohit', 45.32000, 50.25000),
(2, 'Lala', 'Karlina', 92.25000, 90.75000),
(3, 'Sultan', 'Hadi', 50.25000, 60.00000),
(4, 'Jaya', 'Usman', 90.75000, 88.00000),
(5, 'Anjali', 'Mijaya', 85.50000, 75.00000);

-- --------------------------------------------------------

--
-- Table structure for table `transaksi_cabang_a`
--

CREATE TABLE `transaksi_cabang_a` (
  `kode_transaksi` varchar(10) DEFAULT NULL,
  `kode_pelangan` varchar(20) DEFAULT NULL,
  `no_urut` int(11) DEFAULT NULL,
  `kode_produk` varchar(20) DEFAULT NULL,
  `nama_produk` varchar(100) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `harga` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transaksi_cabang_a`
--

INSERT INTO `transaksi_cabang_a` (`kode_transaksi`, `kode_pelangan`, `no_urut`, `kode_produk`, `nama_produk`, `qty`, `harga`) VALUES
('tr-001', 'dqlabcust07', 1, 'prod-01', 'Kotak Pensil DQLab', 5, 62500),
('tr-001', 'dqlabcust07', 2, 'prod-03', 'Flash disk DQLab 32 GB', 1, 100000),
('tr-001', 'dqlabcust07', 3, 'prod-09', 'Buku Planner Agenda DQLab', 3, 92000),
('tr-001', 'dqlabcust07', 4, 'prod-04', 'Flashdisk DQLab 32 GB', 3, 40000),
('tr-002', 'dqlabcust01', 1, 'prod-03', 'Gift voucher DQLab 100rb', 2, 100000),
('tr-002', 'dqlabcust01', 2, 'prod-13', 'Sticky Notes DQLab 500 sheets', 4, 55000),
('tr-002', 'dqlabcust01', 3, 'prod-07', 'Tas Travel Organizer DQLab', 1, 48000),
('tr-003', 'dqlabcust03', 1, 'prod-02', 'Flashdisk DQLab 64 GB', 2, 55000),
('tr-004', 'dqlabcust03', 1, 'prod-10', 'Sticky Notes DQLab 500 sheets', 5, 55000),
('tr-004', 'dqlabcust03', 2, 'prod-04', 'Flashdisk DQLab 32 GB', 4, 40000),
('tr-005', 'dqlabcust05', 1, 'prod-09', 'Buku Planner Agenda DQLab', 3, 92000),
('tr-005', 'dqlabcust05', 2, 'prod-01', 'Kotak Pensil DQLab', 1, 62500),
('tr-005', 'dqlabcust05', 3, 'prod-04', 'Flashdisk DQLab 32 GB', 2, 40000),
('tr-006', 'dqlabcust02', 1, 'prod-05', 'Gift voucher DQLab 250rb', 4, 250000),
('tr-006', 'dqlabcust02', 2, 'prod-08', 'Gantungan Kunci DQLab', 2, 15000);

-- --------------------------------------------------------

--
-- Table structure for table `tr_penjualan`
--

CREATE TABLE `tr_penjualan` (
  `kode_transaksi` varchar(20) DEFAULT NULL,
  `kode_pelanggan` varchar(20) DEFAULT NULL,
  `no_urut` int(11) DEFAULT NULL,
  `kode_produk` varchar(20) DEFAULT NULL,
  `nama_produk` varchar(100) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `harga` int(11) DEFAULT NULL,
  `total` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tr_penjualan`
--

INSERT INTO `tr_penjualan` (`kode_transaksi`, `kode_pelanggan`, `no_urut`, `kode_produk`, `nama_produk`, `qty`, `harga`, `total`) VALUES
('tr-001', 'polibest01', 1, 'prod-01', 'Kotak Pensil DQLab', 2, 62500, NULL),
('tr-002', 'polibest03', 1, 'prod-01', 'Kotak Pensil DQLab', 1, 62500, NULL),
('tr-003', 'polibest03', 1, 'prod-04', 'Flashdisk DQLab 32 GB', 3, 40000, NULL),
('tr-004', 'polibest05', 1, 'prod-04', 'Flashdisk DQLab 32 GB', 2, 40000, NULL),
('tr-005', 'polibest07', 1, 'prod-04', 'Flashdisk DQLab 32 GB', 1, 40000, NULL),
('tr-006', 'polibest01', 1, 'prod-10', 'Sticky Notes DQLab 500 sheets', 4, 55000, NULL),
('tr-007', 'polibest05', 1, 'prod-10', 'Sticky Notes DQLab 500 sheets', 2, 55000, NULL),
('tr-008', 'polibest07', 1, 'prod-10', 'Sticky Notes DQLab 500 sheets', 3, 55000, NULL),
('tr-009', 'polibest02', 1, 'prod-02', 'Flashdisk DQLab 64 GB', 1, 55000, NULL),
('tr-010', 'polibest04', 1, 'prod-09', 'Buku Planner Agenda DQLab', 2, 92000, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ms_customer`
--
ALTER TABLE `ms_customer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ms_pelanggan`
--
ALTER TABLE `ms_pelanggan`
  ADD PRIMARY KEY (`kode_pelanggan`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `ms_customer`
--
ALTER TABLE `ms_customer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
