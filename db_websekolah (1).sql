-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 21, 2025 at 07:06 AM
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
-- Database: `db_websekolah`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_agenda`
--

CREATE TABLE `tbl_agenda` (
  `agenda_id` int(11) NOT NULL,
  `agenda_nama` varchar(200) DEFAULT NULL,
  `agenda_tanggal` timestamp NULL DEFAULT current_timestamp(),
  `agenda_deskripsi` text DEFAULT NULL,
  `agenda_mulai` date DEFAULT NULL,
  `agenda_selesai` date DEFAULT NULL,
  `agenda_tempat` varchar(90) DEFAULT NULL,
  `agenda_waktu` varchar(30) DEFAULT NULL,
  `agenda_keterangan` varchar(200) DEFAULT NULL,
  `agenda_author` varchar(60) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_agenda`
--

INSERT INTO `tbl_agenda` (`agenda_id`, `agenda_nama`, `agenda_tanggal`, `agenda_deskripsi`, `agenda_mulai`, `agenda_selesai`, `agenda_tempat`, `agenda_waktu`, `agenda_keterangan`, `agenda_author`) VALUES
(9, 'PENGUATAN KARAKTER DI SEKOLAH MELALUI PERMAINAN TRADISIONAL', '2025-05-22 14:29:18', 'Suasana riuh sorak sorai, penuh tepuk tangan dan gelak tawa. Itulah suasana pagi hingga siang pada Kamis, 16 Mei 2025 di SD Negeri 1 Bondolharjo. Berbeda dengan hari-hari biasanya, sehari setelah selesai pelaksanaan Penilaian Akhir Semester (PAS) genap tahun ajaran 2024/2025, guru, karyawan, dan siswa bermain, bercanda tawa sambil berolahraga bersama.', '2025-05-16', '2025-05-16', 'SD N 1 Bondolharjo', '08.00 - 11.00 WIB', 'Suasana riuh  sorak sorai, penuh tepuk tangan dan gelak tawa. Itulah suasana  pagi hingga siang pada Kamis, 6 Desember 2018 di SMP Negeri 4 Pakem.  Berbeda dengan hari hari biasanya,  sehari setelah s', 'SD NEGERI 1 BONDOLHARJO');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_album`
--

CREATE TABLE `tbl_album` (
  `album_id` int(11) NOT NULL,
  `album_nama` varchar(50) DEFAULT NULL,
  `album_tanggal` timestamp NULL DEFAULT current_timestamp(),
  `album_pengguna_id` int(11) DEFAULT NULL,
  `album_author` varchar(60) DEFAULT NULL,
  `album_count` int(11) DEFAULT 0,
  `album_cover` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_album`
--

INSERT INTO `tbl_album` (`album_id`, `album_nama`, `album_tanggal`, `album_pengguna_id`, `album_author`, `album_count`, `album_cover`) VALUES
(1, 'Kegiatan Pramuka', '2016-09-08 13:00:55', 1, 'Muris Studio', 1, '1445904c89e36f5fd6aa6ab9c3992adc.jpg'),
(3, 'Kegiatan OSIS', '2017-01-21 01:58:16', 1, 'Muris Studio', 0, '047cf01a796131d142a90db9a3dd96ca.jpg'),
(4, 'Foto Kegiatan Siswa Sekolah', '2017-01-24 01:31:13', 1, 'Muris Studio', 11, 'b115c482c4fb08add9091208bf4dc500.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_files`
--

CREATE TABLE `tbl_files` (
  `file_id` int(11) NOT NULL,
  `file_judul` varchar(120) DEFAULT NULL,
  `file_deskripsi` text DEFAULT NULL,
  `file_tanggal` timestamp NULL DEFAULT current_timestamp(),
  `file_oleh` varchar(60) DEFAULT NULL,
  `file_download` int(11) DEFAULT 0,
  `file_data` varchar(120) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_files`
--

INSERT INTO `tbl_files` (`file_id`, `file_judul`, `file_deskripsi`, `file_tanggal`, `file_oleh`, `file_download`, `file_data`) VALUES
(13, 'Matematika Kelas 1', 'Mata Pelajaran Matematika Kelas 1 Kurikulum 2013', '2025-05-22 07:50:26', 'Admin', 0, '23d1cd2f5a96668965c32e8e542b9462.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_galeri`
--

CREATE TABLE `tbl_galeri` (
  `galeri_id` int(11) NOT NULL,
  `galeri_judul` varchar(60) DEFAULT NULL,
  `galeri_tanggal` timestamp NULL DEFAULT current_timestamp(),
  `galeri_gambar` varchar(40) DEFAULT NULL,
  `galeri_album_id` int(11) DEFAULT NULL,
  `galeri_pengguna_id` int(11) DEFAULT NULL,
  `galeri_author` varchar(60) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_galeri`
--

INSERT INTO `tbl_galeri` (`galeri_id`, `galeri_judul`, `galeri_tanggal`, `galeri_gambar`, `galeri_album_id`, `galeri_pengguna_id`, `galeri_author`) VALUES
(16, 'Belajar Bersama', '2017-01-24 01:32:44', '88c136dde37cfa89432b4ca379edca47.jpg', 4, 0, 'Muhammad Tartib Wicaksana'),
(17, 'Belajar sambil bermain', '2017-01-24 01:33:08', 'af2af1511047c93a0fdd02bbf2ac24f6.jpg', 4, 0, 'Muhammad Tartib Wicaksana'),
(18, 'Belajar Bersama', '2017-01-24 01:33:24', 'c63ffee270160d9c347001fec68c0c11.jpg', 4, 0, 'Muhammad Tartib Wicaksana'),
(19, 'Kegiatan Wali Murid', '2025-05-14 15:58:45', '15077096e7d10d94ef18c73fce218e0d.jpg', 4, 0, 'Muhammad Tartib Wicaksana'),
(20, 'Juara Bola Voli', '2025-05-14 16:01:57', '52872c6b243b641bfa74d1189b31feef.jpg', 4, 0, 'Muhammad Tartib Wicaksana'),
(21, 'Lomba Siswa', '2025-05-14 16:27:42', 'ed921569db3abaf21e15b7cb1e529cb2.jpg', 4, 0, 'Muhammad Tartib Wicaksana'),
(22, 'Belajar Bersama', '2025-05-14 16:29:35', '825a4336ca7d2d0293c71487806611a4.jpeg', 4, 0, 'Muhammad Tartib Wicaksana'),
(23, 'Wali Murid', '2025-05-14 16:30:16', '6d8b73c91af44c5adb4b1c30bd43874b.jpeg', 4, 0, 'Muhammad Tartib Wicaksana'),
(24, 'Belajar Bersama', '2025-05-14 16:32:21', 'ff7fdddd03ef51e0d4a54dc6d03ce3e3.jpeg', 1, 0, 'Muhammad Tartib Wicaksana'),
(25, 'Kegiatan Wali Murid', '2025-05-14 16:34:16', '0900485832d15a4e6fa1cb81b81cc20e.jpeg', 4, 0, 'Muhammad Tartib Wicaksana'),
(26, 'Kegiatan Wali Murid', '2025-05-14 16:35:37', '19550d29fa783b0d7c1e46b1321a68bd.jpeg', 4, 0, 'Muhammad Tartib Wicaksana'),
(27, 'Belajar Bersama', '2025-05-14 16:36:45', 'f53db8c9e798f78bb3b2dd8710a714cd.jpeg', 4, 0, 'Muhammad Tartib Wicaksana');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_guru`
--

CREATE TABLE `tbl_guru` (
  `guru_id` int(11) NOT NULL,
  `guru_nip` varchar(30) DEFAULT NULL,
  `guru_nama` varchar(70) DEFAULT NULL,
  `guru_jenkel` varchar(2) DEFAULT NULL,
  `guru_tmp_lahir` varchar(80) DEFAULT NULL,
  `guru_tgl_lahir` varchar(80) DEFAULT NULL,
  `guru_mapel` varchar(120) DEFAULT NULL,
  `guru_photo` varchar(40) DEFAULT NULL,
  `guru_tgl_input` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_guru`
--

INSERT INTO `tbl_guru` (`guru_id`, `guru_nip`, `guru_nama`, `guru_jenkel`, `guru_tmp_lahir`, `guru_tgl_lahir`, `guru_mapel`, `guru_photo`, `guru_tgl_input`) VALUES
(1, '196605261988061002', 'Darmadi,S.Pd.SD.', 'L', 'Bandung', '25 September 1993', 'Kepala Sekolah', '40b3f7c57f9b496360fee755f3f6a439.jpg', '2017-01-26 07:49:43'),
(2, '-', 'Yustika Ria Intan Febriana', 'P', 'Banjarnegara', '25 Juni 2020', 'Guru Kelas I', 'dcf023bc9ba08b21b48cd9a9045ebebb.jpg', '2017-01-26 13:38:54'),
(3, '-', 'Yuliana Wulandari', 'P', 'Banjarnegara', '15 Desember 1995', 'Guru Kelas III / Operator Sekolah', '7bd4ca526b6c5528296d0e77809ab2a7.jpg', '2017-01-26 13:41:20'),
(4, '-', 'Taryati,S.Pd.SD.', 'P', 'Banjarnegara', '15 Desember 1995', 'Guru Kelas IV', '841e8a08c83b3512e1eb0f91178e1f38.jpg', '2017-01-26 13:42:08'),
(5, '196609071988062001', 'Siti Rahayu,S.Pd.SD.', 'P', 'Banjarnegara', '15 Desember 1995', 'Guru Kelas V / Bendahara', '5389de2805ddd40b094dd5d07db4700c.jpg', '2017-01-26 13:42:48'),
(6, '197102152005011007', 'Akhmad Kharisun,S.Pd.', 'L', 'Banjarnegara', '15 Desember 1995', 'Guru Kelas VI', 'a6580c48419f3e8840b9bcbb67ae9248.jpg', '2017-01-26 13:43:46'),
(7, '-', 'Dewi Ratna Sari,S.Pd.', 'P', 'Banjarnegara', '15 Desember 1995', 'Guru Agama', '85c8e3febb2f25cf0c0f6512583b1eee.jpg', '2017-01-26 13:45:11'),
(8, '-', 'Heni Astuti', 'P', 'Banjarnegara', '15 Desember 1995', 'Guru Bahasa Daerah', 'b4173620b370956b0d5dcdd540fc4366.jpg', '2017-01-27 04:28:23'),
(9, '98537556657200002', 'Fajar Setiawan,S.Pd.', 'L', 'Banjarnegara', '15 Desember 1995', 'Guru Penjas', '9e8239cdff643b824163f20ec88499de.jpg', '2020-05-01 21:18:30'),
(10, '20304593186001', 'Ratna Febriningsih.S1 PUS.', 'P', 'Banjarnegara', '15 Desember 1995', 'Perpustakaan', '53672bfce1ee73aa0adaa1d42c50d9b0.jpg', '2025-04-30 03:45:28');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_inbox`
--

CREATE TABLE `tbl_inbox` (
  `inbox_id` int(11) NOT NULL,
  `inbox_nama` varchar(40) DEFAULT NULL,
  `inbox_email` varchar(60) DEFAULT NULL,
  `inbox_kontak` varchar(20) DEFAULT NULL,
  `inbox_pesan` text DEFAULT NULL,
  `inbox_tanggal` timestamp NULL DEFAULT current_timestamp(),
  `inbox_status` int(11) DEFAULT 1 COMMENT '1=Belum dilihat, 0=Telah dilihat'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_inbox`
--

INSERT INTO `tbl_inbox` (`inbox_id`, `inbox_nama`, `inbox_email`, `inbox_kontak`, `inbox_pesan`, `inbox_tanggal`, `inbox_status`) VALUES
(2, 'M Fikri Setiadi', 'fikrifiver97@gmail.com', '-', 'Ping !', '2017-06-21 03:44:12', 0),
(3, 'M Fikri Setiadi', 'fikrifiver97@gmail.com', '-', 'Ini adalah pesan ', '2017-06-21 03:45:57', 0),
(5, 'M Fikri Setiadi', 'fikrifiver97@gmail.com', '-', 'Ping !', '2017-06-21 03:53:19', 0),
(7, 'M Fikri Setiadi', 'fikrifiver97@gmail.com', '-', 'Hi, there!', '2017-07-01 07:28:08', 0),
(8, 'M Fikri', 'fikrifiver97@gmail.com', '084375684364', 'Hi There, Would you please help me about register?', '2018-08-06 13:51:07', 0);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_kategori`
--

CREATE TABLE `tbl_kategori` (
  `kategori_id` int(11) NOT NULL,
  `kategori_nama` varchar(30) DEFAULT NULL,
  `kategori_tanggal` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_kategori`
--

INSERT INTO `tbl_kategori` (`kategori_id`, `kategori_nama`, `kategori_tanggal`) VALUES
(1, 'Pendidikan', '2016-09-06 05:49:04'),
(2, 'Politik', '2016-09-06 05:50:01'),
(3, 'Sains', '2016-09-06 05:59:39'),
(5, 'Penelitian', '2016-09-06 06:19:26'),
(6, 'Prestasi', '2016-09-07 02:51:09'),
(13, 'Olah Raga', '2017-01-13 13:20:31');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_kelas`
--

CREATE TABLE `tbl_kelas` (
  `kelas_id` int(11) NOT NULL,
  `kelas_nama` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_kelas`
--

INSERT INTO `tbl_kelas` (`kelas_id`, `kelas_nama`) VALUES
(22, 'Kelas 1'),
(23, 'Kelas 2'),
(24, 'Kelas 3'),
(25, 'Kelas 4'),
(26, 'Kelas 5'),
(27, 'Kelas 6');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_komentar`
--

CREATE TABLE `tbl_komentar` (
  `komentar_id` int(11) NOT NULL,
  `komentar_nama` varchar(30) DEFAULT NULL,
  `komentar_email` varchar(50) DEFAULT NULL,
  `komentar_isi` varchar(120) DEFAULT NULL,
  `komentar_tanggal` timestamp NULL DEFAULT current_timestamp(),
  `komentar_status` varchar(2) DEFAULT NULL,
  `komentar_tulisan_id` int(11) DEFAULT NULL,
  `komentar_parent` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_komentar`
--

INSERT INTO `tbl_komentar` (`komentar_id`, `komentar_nama`, `komentar_email`, `komentar_isi`, `komentar_tanggal`, `komentar_status`, `komentar_tulisan_id`, `komentar_parent`) VALUES
(1, 'M Fikri', 'fikrifiver97@gmail.com', ' Nice Post.', '2018-08-07 15:09:07', '1', 24, 0),
(2, 'M Fikri Setiadi', 'fikrifiver97@gmail.com', ' Awesome Post', '2018-08-07 15:14:26', '1', 24, 0),
(3, 'Joko', 'joko@gmail.com', 'Thank you.', '2018-08-08 03:54:56', '1', 24, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_log_aktivitas`
--

CREATE TABLE `tbl_log_aktivitas` (
  `log_id` int(11) NOT NULL,
  `log_nama` text DEFAULT NULL,
  `log_tanggal` timestamp NULL DEFAULT current_timestamp(),
  `log_ip` varchar(20) DEFAULT NULL,
  `log_pengguna_id` int(11) DEFAULT NULL,
  `log_icon` blob DEFAULT NULL,
  `log_jenis_icon` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_mapel`
--

CREATE TABLE `tbl_mapel` (
  `id_mapel` int(11) NOT NULL,
  `nama_mapel` varchar(100) NOT NULL,
  `keterangan_mapel` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_mapel`
--

INSERT INTO `tbl_mapel` (`id_mapel`, `nama_mapel`, `keterangan_mapel`) VALUES
(2, 'IPA', 'Belajar IPA'),
(3, 'IPS', 'Belajar IPS'),
(4, 'Bahasa Inggris', 'Bahasa Inggris'),
(5, 'Pendidikan Agama', 'Pendidikan Agama'),
(6, 'PPKN', 'PPKN'),
(7, 'MATEMATIKA', 'MATEMATIKA'),
(8, 'Seni Budaya', 'Seni Budaya'),
(9, 'PJOK', 'PJOK'),
(10, 'Muatan Lokal', 'Muatan Lokal'),
(11, 'Bahasa Indonesia', 'Bahasa Indonesia'),
(12, 'Bahasa Jawa', 'Bahasa Jawa');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_pengguna`
--

CREATE TABLE `tbl_pengguna` (
  `pengguna_id` int(11) NOT NULL,
  `pengguna_nama` varchar(50) DEFAULT NULL,
  `pengguna_moto` varchar(100) DEFAULT NULL,
  `pengguna_jenkel` varchar(2) DEFAULT NULL,
  `pengguna_username` varchar(30) DEFAULT NULL,
  `pengguna_password` varchar(35) DEFAULT NULL,
  `pengguna_tentang` text DEFAULT NULL,
  `pengguna_email` varchar(50) DEFAULT NULL,
  `pengguna_nohp` varchar(20) DEFAULT NULL,
  `pengguna_facebook` varchar(35) DEFAULT NULL,
  `pengguna_twitter` varchar(35) DEFAULT NULL,
  `pengguna_linkdin` varchar(35) DEFAULT NULL,
  `pengguna_google_plus` varchar(35) DEFAULT NULL,
  `pengguna_status` int(2) DEFAULT 1,
  `pengguna_level` varchar(3) DEFAULT NULL,
  `pengguna_register` timestamp NULL DEFAULT current_timestamp(),
  `pengguna_photo` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_pengguna`
--

INSERT INTO `tbl_pengguna` (`pengguna_id`, `pengguna_nama`, `pengguna_moto`, `pengguna_jenkel`, `pengguna_username`, `pengguna_password`, `pengguna_tentang`, `pengguna_email`, `pengguna_nohp`, `pengguna_facebook`, `pengguna_twitter`, `pengguna_linkdin`, `pengguna_google_plus`, `pengguna_status`, `pengguna_level`, `pengguna_register`, `pengguna_photo`) VALUES
(1, 'Muhammad Tartib Wicaksana', 'Teknik Informatika UMP' , 'L', 'bondol1', '0192023a7bbd73250516f069df18b500', 'Teknik Informatika UMP' , 'muhtartibw@gmail.com', '081394581809', '-', '-', '', '', 1, '1', '2025-09-09 05:12:59', 'a8f5b0b313e81e5f2ceb59d460274077.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_pengumuman`
--

CREATE TABLE `tbl_pengumuman` (
  `pengumuman_id` int(11) NOT NULL,
  `pengumuman_judul` varchar(150) DEFAULT NULL,
  `pengumuman_deskripsi` text DEFAULT NULL,
  `pengumuman_tanggal` timestamp NULL DEFAULT current_timestamp(),
  `pengumuman_author` varchar(60) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_pengumuman`
--

INSERT INTO `tbl_pengumuman` (`pengumuman_id`, `pengumuman_judul`, `pengumuman_deskripsi`, `pengumuman_tanggal`, `pengumuman_author`) VALUES
(9, 'PANDUAN KEGIATAN RAMADHAN 1446 H', 'Berikut kami sampaikan panduan kegiatan ramadhan 1446 H , silakan unduh di tautan berikut : PANDUAN RAMADHAN 1446 H Informasi sekolah terbaru, selalu kunjungi web sekolah!', '2025-05-22 06:55:35', 'SD NEGERI 1 BONDOLHARJO'),
(10, 'JADWAL BARU PEMBELAJARAN 2025', 'Berikut kami sampaikan jadwal pembelajaran 2025, \r\n Informasi sekolah ter-update, selalu kunjungi web sekolah. Terimakasih.', '2025-05-22 06:57:22', 'SD NEGERI 1 BONDOLHARJO'),
(11, 'Jadwal Piket SD N 1 Bondolharjo', 'Informasi sekolah terbaru, selalu kunjungi web sekolah!', '2025-05-22 06:59:04', 'SD NEGERI 1 BONDOLHARJO');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_pengunjung`
--

CREATE TABLE `tbl_pengunjung` (
  `pengunjung_id` int(11) NOT NULL,
  `pengunjung_tanggal` timestamp NULL DEFAULT current_timestamp(),
  `pengunjung_ip` varchar(40) DEFAULT NULL,
  `pengunjung_perangkat` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_pengunjung`
--

INSERT INTO `tbl_pengunjung` (`pengunjung_id`, `pengunjung_tanggal`, `pengunjung_ip`, `pengunjung_perangkat`) VALUES
(930, '2018-08-09 08:04:59', '::1', 'Chrome'),
(931, '2020-04-30 09:24:35', '::1', 'Chrome'),
(932, '2020-04-30 17:03:42', '::1', 'Chrome'),
(933, '2020-04-30 17:17:54', '192.168.43.1', 'Chrome'),
(934, '2020-05-01 18:28:26', '::1', 'Chrome'),
(935, '2020-05-01 21:12:36', '192.168.43.1', 'Chrome'),
(936, '2020-05-02 12:58:12', '192.168.43.22', 'Chrome'),
(937, '2020-05-02 17:19:17', '::1', 'Firefox'),
(938, '2020-05-02 17:41:38', '192.168.43.22', 'Chrome'),
(939, '2020-05-02 18:07:26', '192.168.43.1', 'Chrome'),
(940, '2020-05-03 21:17:35', '::1', 'Chrome'),
(941, '2020-05-04 22:36:09', '::1', 'Chrome'),
(942, '2020-05-05 21:10:13', '::1', 'Chrome'),
(943, '2020-05-05 21:32:53', '192.168.43.1', 'Chrome'),
(944, '2025-04-21 13:40:31', '::1', 'Chrome'),
(945, '2025-04-29 13:33:35', '::1', 'Chrome'),
(946, '2025-04-30 02:47:51', '::1', 'Chrome'),
(947, '2025-05-08 14:04:47', '::1', 'Chrome'),
(948, '2025-05-11 04:11:23', '::1', 'Chrome'),
(949, '2025-05-13 12:53:23', '::1', 'Chrome'),
(950, '2025-05-14 02:57:43', '::1', 'Chrome'),
(951, '2025-05-14 17:05:31', '::1', 'Chrome'),
(952, '2025-05-19 13:05:38', '::1', 'Chrome'),
(953, '2025-05-20 03:06:33', '::1', 'Chrome'),
(954, '2025-05-21 04:35:22', '::1', 'Chrome'),
(955, '2025-05-22 06:20:23', '::1', 'Chrome'),
(956, '2025-05-23 13:25:07', '::1', 'Chrome'),
(957, '2025-05-24 05:09:19', '::1', 'Chrome'),
(958, '2025-09-09 02:53:35', '::1', 'Chrome'),
(959, '2025-09-21 02:57:39', '::1', 'Chrome');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_siswa`
--

CREATE TABLE `tbl_siswa` (
  `siswa_id` int(11) NOT NULL,
  `siswa_nis` varchar(20) DEFAULT NULL,
  `siswa_nama` varchar(70) DEFAULT NULL,
  `siswa_jenkel` varchar(2) DEFAULT NULL,
  `siswa_kelas_id` int(11) DEFAULT NULL,
  `siswa_photo` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_siswa`
--

INSERT INTO `tbl_siswa` (`siswa_id`, `siswa_nis`, `siswa_nama`, `siswa_jenkel`, `siswa_kelas_id`, `siswa_photo`) VALUES
(1, '9287482', 'Alvaro Sanchez', 'L', 8, '083d547659a2d4bb15c0322d15955da5.png'),
(2, '9287483', 'Ririn Cantika', 'P', 8, '74eec6ad37550cc12fe8fa83d46878af.jpg'),
(4, '123083', 'Ari Hidayat', 'L', 1, 'e371e67618ad53c99de380782c373023.png'),
(5, '123084', 'Irma Chaiyo', 'P', 1, '1e148b42c71562841ba3018fc97b748a.png'),
(6, '123085', 'Nadila Ginting', 'P', 1, '8125da21f903803b6992214967239ab3.png'),
(7, '123086', 'Anna Marina', 'P', 1, '33eaf3e3faf28a0fe31670c022f641f1.png'),
(8, '123086', 'Dhea Lubis', 'P', 1, '03e651410e969c3c26e8e0d35380470d.png'),
(9, '123087', 'Nadia Ginting', 'P', 1, 'd7823f8d98d376c085aa284a54d63264.png'),
(10, '123088', 'Mita Febrina', 'P', 1, 'eca0280a4a57c911ee68b8318d1e517f.png'),
(11, '123089', 'Elizabeth ', 'P', 1, 'ec1232a08d650bc8c3197c9db95a7fc8.png'),
(12, '123090', 'Della Guswono', 'P', 1, '6c82fce13bb3eff1fd2e897b2c3cfeeb.png');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_testimoni`
--

CREATE TABLE `tbl_testimoni` (
  `testimoni_id` int(11) NOT NULL,
  `testimoni_nama` varchar(30) DEFAULT NULL,
  `testimoni_isi` varchar(120) DEFAULT NULL,
  `testimoni_email` varchar(35) DEFAULT NULL,
  `testimoni_tanggal` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_tulisan`
--

CREATE TABLE `tbl_tulisan` (
  `tulisan_id` int(11) NOT NULL,
  `tulisan_judul` varchar(100) DEFAULT NULL,
  `tulisan_isi` text DEFAULT NULL,
  `tulisan_tanggal` timestamp NULL DEFAULT current_timestamp(),
  `tulisan_kategori_id` int(11) DEFAULT NULL,
  `tulisan_kategori_nama` varchar(30) DEFAULT NULL,
  `tulisan_views` int(11) DEFAULT 0,
  `tulisan_gambar` varchar(40) DEFAULT NULL,
  `tulisan_pengguna_id` int(11) DEFAULT NULL,
  `tulisan_author` varchar(40) DEFAULT NULL,
  `tulisan_img_slider` int(2) NOT NULL DEFAULT 0,
  `tulisan_slug` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_tulisan`
--

INSERT INTO `tbl_tulisan` (`tulisan_id`, `tulisan_judul`, `tulisan_isi`, `tulisan_tanggal`, `tulisan_kategori_id`, `tulisan_kategori_nama`, `tulisan_views`, `tulisan_gambar`, `tulisan_pengguna_id`, `tulisan_author`, `tulisan_img_slider`, `tulisan_slug`) VALUES
(30, 'Siswa SD Negeri 1 Bondolharjo Raih Prestasi Membanggakan', '<p><em>Banjarnegara &ndash;</em> Prestasi gemilang kembali ditorehkan oleh salah satu siswa SD Negeri 1 Bondolharjo, Kecamatan Punggelan, Kabupaten Banjarnegara. Siswa tersebut berhasil meraih trofi dalam ajang lomba yang diselenggarakan belum lama ini, mengharumkan nama sekolah dan membuktikan kualitas pendidikan di SDN 1 Bondolharjo.</p>\r\n\r\n<p>Dalam foto yang diabadikan di halaman sekolah, terlihat sang siswa dengan bangga memegang trofi yang diraihnya, mengenakan seragam merah putih lengkap dengan lambang kebanggaan sekolah di dada kirinya. Trofi tersebut menjadi simbol kerja keras, kedisiplinan, dan semangat juang yang tinggi dari siswa serta dukungan penuh dari guru dan orang tua.</p>\r\n\r\n<p>Kepala SD Negeri 1 Bondolharjo menyampaikan rasa bangga atas pencapaian ini dan berharap prestasi tersebut dapat menjadi motivasi bagi siswa lainnya. &quot;Kami akan terus mendorong siswa untuk aktif dalam berbagai kegiatan positif, baik akademik maupun non-akademik, guna membentuk generasi muda yang berprestasi dan berkarakter,&quot; ujarnya.</p>\r\n\r\n<p>Dengan diraihnya prestasi ini, SDN 1 Bondolharjo kembali menegaskan komitmennya dalam mencetak siswa-siswa yang tidak hanya cerdas secara akademik, tetapi juga unggul dalam bidang keterampilan dan kepribadian.</p>\r\n', '2025-05-22 13:33:02', 6, 'Prestasi', 0, 'da90c1809d3989ef6b1d52ce64f7c2df.jpg', 0, 'Muhammad Tartib Wicaksana', 0, 'siswa-sd-negeri-1-bondolharjo-raih-prestasi-membanggakan'),
(31, 'SD Negeri 1 Bondolharjo Gelar Wisata Edukasi ke Yogyakarta', '<p><em>Yogyakarta &ndash;</em> Dalam rangka memperluas wawasan dan pengalaman belajar siswa di luar kelas, SD Negeri 1 Bondolharjo, Kecamatan Punggelan, Kabupaten Banjarnegara, mengadakan kegiatan <strong>Wisata Edukasi ke Yogyakarta</strong> pada bulan Januari 2025. Kegiatan ini diikuti oleh siswa kelas VI beserta para guru pendamping.</p>\r\n\r\n<p>Salah satu destinasi utama yang dikunjungi adalah <strong>Candi Prambanan</strong>, situs warisan dunia yang terkenal dengan keindahan arsitektur dan nilai sejarahnya. Siswa tampak antusias dan ceria saat mengikuti kegiatan, yang tidak hanya menjadi sarana hiburan, tetapi juga menambah pengetahuan budaya dan sejarah Indonesia.</p>\r\n\r\n<p>Dengan mengenakan seragam kaus biru khusus wisata edukasi, rombongan siswa dan guru berfoto bersama di depan landmark &quot;PRAMBANAN&quot;, membawa spanduk bertuliskan <em>&quot;Wisata Edukasi SD N 1 Bondolharjo ke Jogjakarta &ndash; 18&nbsp;Januari 2025.&quot;</em></p>\r\n\r\n<p>Kepala sekolah SDN 1 Bondolharjo menyampaikan bahwa kegiatan ini merupakan bagian dari program pembelajaran kontekstual yang bertujuan untuk memperkuat karakter, mempererat hubungan antar siswa, dan menumbuhkan rasa cinta terhadap budaya bangsa.</p>\r\n\r\n<p>&ldquo;Kami ingin memberikan pengalaman langsung kepada siswa agar mereka lebih memahami pelajaran yang selama ini mereka pelajari di dalam kelas, khususnya dalam mata pelajaran IPS dan Bahasa Indonesia yang membahas tentang peninggalan sejarah dan budaya,&rdquo; ujarnya.</p>\r\n\r\n<p>Kegiatan ini berjalan dengan lancar dan penuh keceriaan. Seluruh peserta kembali ke Banjarnegara dengan membawa kesan mendalam serta semangat baru untuk terus belajar dan berprestasi.</p>\r\n', '2025-05-22 13:36:50', 1, 'Pendidikan', 2, '229acaa93dfc386d240a8cc49d810c01.jpg', 0, 'Muhammad Tartib Wicaksana', 0, 'sd-negeri-1-bondolharjo-gelar-wisata-edukasi-ke-yogyakarta'),
(32, 'SD Negeri 1 Bondolharjo Laksanakan Visitasi Akreditasi BAN-PDM Tahap I Tahun 2024', '<p><em>Bondolharjo, Banjarnegara &ndash;</em> SD Negeri 1 Bondolharjo, Kecamatan Punggelan, melaksanakan kegiatan <strong>Visitasi Akreditasi</strong> oleh <strong>BAN-PDM (Badan Akreditasi Nasional Pendidikan Dasar dan Menengah)</strong> pada Tahap I Tahun 2024. Kegiatan ini berlangsung pada bulan September&nbsp;2024 dan menjadi bagian penting dalam penilaian mutu sekolah secara menyeluruh.</p>\r\n\r\n<p>Dalam momen tersebut, seluruh dewan guru dan staf SDN 1 Bondolharjo berfoto bersama dengan asesor yang bertugas. Terlihat suasana akrab dan penuh semangat dalam menyambut visitasi ini. Proses akreditasi ini menjadi bagian dari evaluasi kinerja sekolah dalam penerapan <strong>Kurikulum Merdeka</strong> serta pelaksanaan pembelajaran berbasis karakter dan kompetensi.</p>\r\n\r\n<p>Kepala sekolah SDN 1 Bondolharjo menyampaikan bahwa pihaknya telah melakukan berbagai persiapan, mulai dari pemenuhan dokumen administrasi, penyusunan laporan evaluasi diri (LED), hingga peningkatan kualitas pembelajaran.</p>\r\n\r\n<p>&ldquo;Kami berharap melalui proses akreditasi ini, sekolah kami dapat terus meningkatkan kualitas pendidikan serta pelayanan kepada siswa dan masyarakat,&rdquo; ujarnya.</p>\r\n\r\n<p>Dengan adanya akreditasi ini, SDN 1 Bondolharjo menunjukkan komitmen kuat untuk senantiasa menjaga dan meningkatkan mutu pendidikan, demi mewujudkan generasi yang cerdas, berkarakter, dan siap menghadapi tantangan zaman.</p>\r\n', '2025-05-22 13:42:38', 1, 'Pendidikan', 1, '4bb33f682a420495e400fe247e19f44f.jpg', 0, 'Muhammad Tartib Wicaksana', 0, 'sd-negeri-1-bondolharjo-laksanakan-visitasi-akreditasi-ban-pdm-tahap-i-tahun-2024');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_video`
--

CREATE TABLE `tbl_video` (
  `id_video` int(11) NOT NULL,
  `id_mapel` int(11) NOT NULL,
  `kelas_id` int(11) NOT NULL,
  `kode_video` varchar(100) NOT NULL,
  `judul_video` varchar(150) NOT NULL,
  `deskripsi_video` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbl_video`
--

INSERT INTO `tbl_video` (`id_video`, `id_mapel`, `kelas_id`, `kode_video`, `judul_video`, `deskripsi_video`) VALUES
(2, 3, 2, 'EdQE_oeU2yo', 'Materi IPS Kelas 7 Semester Genap Bab III', 'Materi IPS Kelas 7 Semester Genap Bab III'),
(3, 3, 15, 'z2VF7j2RBzM', 'Materi IPS Kelas 8 k13 (Perlawanan Terhadap Kolonialisme dan Imperialisme) Part 1', 'Materi IPS Kelas 8 k13 (Perlawanan Terhadap Kolonialisme dan Imperialisme) Part 1\r\n\r\n'),
(4, 3, 15, 'lIQBbvBZcqk', 'MATERI IPS MANUSIA DAN LINGKUNGAN, KELAS 4 TEMA 9 SUBTEMA 1', 'MATERI IPS MANUSIA DAN LINGKUNGAN, KELAS 4 TEMA 9 SUBTEMA 1\r\n'),
(5, 3, 17, 'DNoj82nGmK8', 'Materi IPS Kelas 4 SD Tema 9 Subtema 2. Pemanfaatan Sumber Daya Alam', 'Materi IPS Kelas 4 SD Tema 9 Subtema 2. Pemanfaatan Sumber Daya Alam'),
(6, 3, 17, 'kdmnP7Me0xg', 'Video Pembelajaran Kelas 8 K13 - IPS - Perubahan Masyarakat Indonesia pada Masa Penjajahan', 'Video Pembelajaran Kelas 8 K13 - IPS - Perubahan Masyarakat Indonesia pada Masa Penjajahan'),
(7, 11, 1, 'L1YNl71etww', 'Video pembelajaran bahasa Indonesia Kelas 6', 'y'),
(8, 11, 27, 'L1YNl71etww', 'Majas', 'Majas adalah gaya bahasa yang menggunakan kiasan untuk memperkaya dan memperindah penulisan atau pidato. Majas digunakan untuk menyampaikan pesan dengan lebih efektif, menarik, dan dramatis. '),
(9, 7, 26, 'aAKv-BJa5to', 'Materi Perbandingan', 'perbandingan adalah membandingkan dua nilai atau lebih dari suatu besaran yang sejenis menggunakan cara sederhana.'),
(10, 2, 25, 'Lamxt6IHoXI', 'Akar dan Batang', 'Akar dan batang adalah dua bagian penting dalam tumbuhan. Akar berfungsi untuk menyerap air dan nutrisi dari tanah, serta menambatkan tumbuhan di tanah. Batang berfungsi sebagai penopang, tempat tumbuhnya daun, bunga, dan buah, serta sebagai jalur pengangkutan air dan zat hara dari akar ke seluruh bagian tumbuhan.');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_agenda`
--
ALTER TABLE `tbl_agenda`
  ADD PRIMARY KEY (`agenda_id`);

--
-- Indexes for table `tbl_album`
--
ALTER TABLE `tbl_album`
  ADD PRIMARY KEY (`album_id`),
  ADD KEY `album_pengguna_id` (`album_pengguna_id`);

--
-- Indexes for table `tbl_files`
--
ALTER TABLE `tbl_files`
  ADD PRIMARY KEY (`file_id`);

--
-- Indexes for table `tbl_galeri`
--
ALTER TABLE `tbl_galeri`
  ADD PRIMARY KEY (`galeri_id`),
  ADD KEY `galeri_album_id` (`galeri_album_id`),
  ADD KEY `galeri_pengguna_id` (`galeri_pengguna_id`);

--
-- Indexes for table `tbl_guru`
--
ALTER TABLE `tbl_guru`
  ADD PRIMARY KEY (`guru_id`);

--
-- Indexes for table `tbl_inbox`
--
ALTER TABLE `tbl_inbox`
  ADD PRIMARY KEY (`inbox_id`);

--
-- Indexes for table `tbl_kategori`
--
ALTER TABLE `tbl_kategori`
  ADD PRIMARY KEY (`kategori_id`);

--
-- Indexes for table `tbl_kelas`
--
ALTER TABLE `tbl_kelas`
  ADD PRIMARY KEY (`kelas_id`);

--
-- Indexes for table `tbl_komentar`
--
ALTER TABLE `tbl_komentar`
  ADD PRIMARY KEY (`komentar_id`),
  ADD KEY `komentar_tulisan_id` (`komentar_tulisan_id`);

--
-- Indexes for table `tbl_log_aktivitas`
--
ALTER TABLE `tbl_log_aktivitas`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `log_pengguna_id` (`log_pengguna_id`);

--
-- Indexes for table `tbl_mapel`
--
ALTER TABLE `tbl_mapel`
  ADD PRIMARY KEY (`id_mapel`);

--
-- Indexes for table `tbl_pengumuman`
--
ALTER TABLE `tbl_pengumuman`
  ADD PRIMARY KEY (`pengumuman_id`);

--
-- Indexes for table `tbl_pengunjung`
--
ALTER TABLE `tbl_pengunjung`
  ADD PRIMARY KEY (`pengunjung_id`);

--
-- Indexes for table `tbl_siswa`
--
ALTER TABLE `tbl_siswa`
  ADD PRIMARY KEY (`siswa_id`);

--
-- Indexes for table `tbl_testimoni`
--
ALTER TABLE `tbl_testimoni`
  ADD PRIMARY KEY (`testimoni_id`);

--
-- Indexes for table `tbl_tulisan`
--
ALTER TABLE `tbl_tulisan`
  ADD PRIMARY KEY (`tulisan_id`),
  ADD KEY `tulisan_kategori_id` (`tulisan_kategori_id`),
  ADD KEY `tulisan_pengguna_id` (`tulisan_pengguna_id`);

--
-- Indexes for table `tbl_video`
--
ALTER TABLE `tbl_video`
  ADD PRIMARY KEY (`id_video`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_agenda`
--
ALTER TABLE `tbl_agenda`
  MODIFY `agenda_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `tbl_album`
--
ALTER TABLE `tbl_album`
  MODIFY `album_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbl_files`
--
ALTER TABLE `tbl_files`
  MODIFY `file_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `tbl_galeri`
--
ALTER TABLE `tbl_galeri`
  MODIFY `galeri_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `tbl_guru`
--
ALTER TABLE `tbl_guru`
  MODIFY `guru_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `tbl_inbox`
--
ALTER TABLE `tbl_inbox`
  MODIFY `inbox_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tbl_kategori`
--
ALTER TABLE `tbl_kategori`
  MODIFY `kategori_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `tbl_kelas`
--
ALTER TABLE `tbl_kelas`
  MODIFY `kelas_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `tbl_komentar`
--
ALTER TABLE `tbl_komentar`
  MODIFY `komentar_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_log_aktivitas`
--
ALTER TABLE `tbl_log_aktivitas`
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_mapel`
--
ALTER TABLE `tbl_mapel`
  MODIFY `id_mapel` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `tbl_pengumuman`
--
ALTER TABLE `tbl_pengumuman`
  MODIFY `pengumuman_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `tbl_pengunjung`
--
ALTER TABLE `tbl_pengunjung`
  MODIFY `pengunjung_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=960;

--
-- AUTO_INCREMENT for table `tbl_siswa`
--
ALTER TABLE `tbl_siswa`
  MODIFY `siswa_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `tbl_testimoni`
--
ALTER TABLE `tbl_testimoni`
  MODIFY `testimoni_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_tulisan`
--
ALTER TABLE `tbl_tulisan`
  MODIFY `tulisan_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `tbl_video`
--
ALTER TABLE `tbl_video`
  MODIFY `id_video` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
