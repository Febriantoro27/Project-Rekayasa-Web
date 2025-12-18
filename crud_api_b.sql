-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 18 Des 2025 pada 04.41
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `crud_api_b`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `kategoris`
--

CREATE TABLE `kategoris` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `kategoris`
--

INSERT INTO `kategoris` (`id`, `nama`, `created_at`, `updated_at`) VALUES
(2, 'Makanan', '2025-12-17 19:04:38', '2025-12-17 19:04:38'),
(3, 'Makanan', '2025-12-17 19:04:48', '2025-12-17 20:44:39'),
(4, 'kecil', '2025-12-17 19:04:54', '2025-12-17 19:04:54'),
(5, 'Handphone', '2025-12-17 19:54:23', '2025-12-17 19:54:23');

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_12_17_144749_create_produks_table', 1),
(5, '2025_12_17_144808_create_kategoris_table', 1),
(6, '2025_12_17_144821_create_pelanggans_table', 1),
(7, '2025_12_17_154559_create_personal_access_tokens_table', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pelanggans`
--

CREATE TABLE `pelanggans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pelanggans`
--

INSERT INTO `pelanggans` (`id`, `nama`, `email`, `created_at`, `updated_at`) VALUES
(1, 'Fajar Febriantoro', 'fajar@gmail.com', '2025-12-17 19:07:46', '2025-12-17 19:07:46'),
(2, 'Faris Yunindra', 'faris@gmail.com', '2025-12-17 19:08:23', '2025-12-17 19:08:23'),
(3, 'Tegar Widiyanto', 'tegar@gmail.com', '2025-12-17 19:08:55', '2025-12-17 19:08:55'),
(4, 'wanto', 'wanto@gmail.com', '2025-12-17 22:18:51', '2025-12-17 22:18:51');

-- --------------------------------------------------------

--
-- Struktur dari tabel `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'api_token', '85a53d3f5322c8f252afcf4af7babd6acf28d8ff69a66f5e4ea8d3da8f884b0c', '[\"*\"]', NULL, NULL, '2025-12-17 18:55:53', '2025-12-17 18:55:53'),
(4, 'App\\Models\\User', 2, 'api_token', '3f386931b683f96a5a7c0c6f5feb68197c54379ba1528d0582f1eda65b0084c1', '[\"*\"]', NULL, NULL, '2025-12-17 20:07:34', '2025-12-17 20:07:34'),
(5, 'App\\Models\\User', 3, 'api_token', '4e1091a42c275ed5ab86cc8993ec70e78dccf07a75ee9a2f5d5fe2b0d842d50b', '[\"*\"]', NULL, NULL, '2025-12-17 20:23:50', '2025-12-17 20:23:50'),
(6, 'App\\Models\\User', 3, 'api_token', 'de806b8f943e3b6ccc6e82609a642771f02013722c823dc78b3e12a4f1daa87b', '[\"*\"]', NULL, NULL, '2025-12-17 20:26:22', '2025-12-17 20:26:22'),
(7, 'App\\Models\\User', 4, 'api_token', 'ac209339c16cd36aa39d13bef6b609529013b2e876eb743c0290d81bed66e829', '[\"*\"]', NULL, NULL, '2025-12-17 20:30:16', '2025-12-17 20:30:16'),
(9, 'App\\Models\\User', 5, 'api_token', '1b52cce79f3cbb694a4ee984ce3fa409b76ad10d7379d864892bea28eeb4f9f4', '[\"*\"]', NULL, NULL, '2025-12-17 20:55:50', '2025-12-17 20:55:50'),
(11, 'App\\Models\\User', 6, 'api_token', '3fa13a7ff5f9d6018a401d018904f17cbc39a1d0ffaca452af497278cce517c3', '[\"*\"]', NULL, NULL, '2025-12-17 21:53:59', '2025-12-17 21:53:59'),
(12, 'App\\Models\\User', 6, 'api_token', 'ae15579a9883e48b9b7de9d08f09b9b281e729794f8f744cf5fcc06325b4eeed', '[\"*\"]', '2025-12-17 22:04:58', NULL, '2025-12-17 21:54:27', '2025-12-17 22:04:58'),
(13, 'App\\Models\\User', 7, 'api_token', 'e2e21e4e53d907d3ece2f490dc656150e9b0b84e1797613826ed1ab07b8cfa9d', '[\"*\"]', NULL, NULL, '2025-12-17 22:13:22', '2025-12-17 22:13:22'),
(15, 'App\\Models\\User', 8, 'api_token', '0eea93c66b131514f94a127a63848bdab5ef9b2f4bda426d2c50ce7474c300df', '[\"*\"]', NULL, NULL, '2025-12-17 23:06:17', '2025-12-17 23:06:17'),
(17, 'App\\Models\\User', 9, 'api_token', '934e36a753d02026aae06fb0ee657a7e595633a63a5b338e8fedfbd58f42bf35', '[\"*\"]', NULL, NULL, '2025-12-17 23:18:47', '2025-12-17 23:18:47'),
(18, 'App\\Models\\User', 9, 'api_token', 'a70e7ee9739971295b41fc01e9afd7f9c4929b55fe33b474870a080a7335f349', '[\"*\"]', '2025-12-17 23:22:38', NULL, '2025-12-17 23:19:13', '2025-12-17 23:22:38');

-- --------------------------------------------------------

--
-- Struktur dari tabel `produks`
--

CREATE TABLE `produks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `harga` int(11) NOT NULL,
  `stok` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `produks`
--

INSERT INTO `produks` (`id`, `nama`, `harga`, `stok`, `created_at`, `updated_at`) VALUES
(2, 'Mie Instan', 3000, 125, '2025-12-17 19:01:55', '2025-12-17 19:01:55'),
(4, 'Sempolan', 18000000, 10, '2025-12-17 20:31:33', '2025-12-17 20:31:33'),
(5, 'Beras Ramos', 12000, 50, '2025-12-17 21:00:41', '2025-12-17 21:00:41'),
(6, 'Beras Ramos', 15000, 50, '2025-12-17 21:05:52', '2025-12-17 22:04:48'),
(7, 'Beras Ramos', 12000, 50, '2025-12-17 21:55:33', '2025-12-17 21:55:33'),
(9, 'Ayam Kremes', 180000, 20, '2025-12-17 23:07:40', '2025-12-17 23:08:37');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('uzbytJ56wRURSbHREcWuPvVGixf10iFUh3dqRFFU', NULL, '127.0.0.1', 'PostmanRuntime/7.51.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidEhZTkxqMTZGSTUyUUYydktUaFlNVFNtTHFmeEllREk4UlZBOWFSTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1766001936);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Fajar', 'fajar@gmail.com', NULL, '$2y$12$.Ysk5I0nViYd/gMH3LqXBeDqW3uzsmrN/mNORpKBY5a65e9iVGlea', NULL, '2025-12-17 18:55:53', '2025-12-17 18:55:53'),
(2, 'saputra', 'putra@gmail.com', NULL, '$2y$12$HJpXwsVIqZP3SU6h7bxQEuhW/Pjuau4BJScPZg9p98YUaM5S.W6Tu', NULL, '2025-12-17 20:07:34', '2025-12-17 20:07:34'),
(3, 'isram', 'isram@gmail.com', NULL, '$2y$12$iti8g0AB9FRUo6ekd89LSO8jHWBnKHfvt9TGlbMxAUO.WD7Ds4VOe', NULL, '2025-12-17 20:23:50', '2025-12-17 20:23:50'),
(4, 'fajarfebriantoro', 'febriantoro@gmail.com', NULL, '$2y$12$G3QcLGdMKvnms5RmvZ61tev1AKCvrXyp.J.3B2qn0nbVQ9aODBwve', NULL, '2025-12-17 20:30:16', '2025-12-17 20:30:16'),
(5, 'waluyo', 'waluyo@gmail.com', NULL, '$2y$12$JO6.F267kdWZaU/YP3YLKukQ8u4hjdz8i0WcfG5a41qMOBPT2f5YW', NULL, '2025-12-17 20:55:50', '2025-12-17 20:55:50'),
(6, 'Hendra', 'hendra@gmail.com', NULL, '$2y$12$Eb1ii2QczPnBaH1C.t2EEeLcXS2YQZ6U/Qihs9bwFSLoPREeKUNTS', NULL, '2025-12-17 21:53:59', '2025-12-17 21:53:59'),
(7, 'dani', 'dani@gmail.com', NULL, '$2y$12$18Sd.Gr1nRJH8sieBr0EBO4gmiy7RzGVjw9Q6PDaylzMu9JQecRWm', NULL, '2025-12-17 22:13:22', '2025-12-17 22:13:22'),
(8, 'abu', 'abu@gmail.com', NULL, '$2y$12$I5h5mqJ7jrRXCAdQWvLm4OOiPP6O3udN6ml0hvxV3T/9bTa.4cYWq', NULL, '2025-12-17 23:06:17', '2025-12-17 23:06:17'),
(9, 'warno', 'warno@gmail.com', NULL, '$2y$12$RH7FH5Lu34EyOaAcy8/G6.iqqWEgjl/GnjXpdEE.PoA0ozkekx7ZC', NULL, '2025-12-17 23:18:47', '2025-12-17 23:18:47');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `kategoris`
--
ALTER TABLE `kategoris`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `pelanggans`
--
ALTER TABLE `pelanggans`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indeks untuk tabel `produks`
--
ALTER TABLE `produks`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `kategoris`
--
ALTER TABLE `kategoris`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `pelanggans`
--
ALTER TABLE `pelanggans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT untuk tabel `produks`
--
ALTER TABLE `produks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
