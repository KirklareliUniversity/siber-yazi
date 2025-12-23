-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1
-- Üretim Zamanı: 19 Ara 2025, 12:38:17
-- Sunucu sürümü: 10.4.32-MariaDB
-- PHP Sürümü: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `123456`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password_hash`, `created_at`) VALUES
(1, 'qazwsx', 'qwerty@gmail.com', '$2y$10$nlWVicMwQ/4z3gmYGjDJqeFwxBvXlavpyFadY97fyxHSVnGRLylcm', '2025-12-04 06:16:42'),
(2, '12345', '12345@gmail.com', '$2y$10$ODSlHjvkvf0cV8a/g5ZeSeqm0l7SWFPNGkO9ND73QqZeFkJ4IkjiC', '2025-12-04 06:17:20'),
(3, '123147', 'asdfgh@gmail.com', '$2y$10$.smCymxhdlDfAfIIsAz.i.4E5Wl8j/S691PFxu4FWjeAq6PV6ip2K', '2025-12-04 08:10:24'),
(4, 'zxcvbn', 'zxcv@gmail.com', '$2y$10$OTWr.nQfFERIVgJVD/9KG.rfuMUJnN9ZCUL48nqJNwaj4a4orFLQ6', '2025-12-10 21:03:05'),
(5, 'qwwere', 'qweadsf@gdfgtd.com', '$2y$10$VUL6wYmA9loAH699FqidROH/qUqfH8/e7EXmo8yG12ZZFBviGTohm', '2025-12-11 08:15:31'),
(6, 'qwerty', 'qwer@gmail.com', '$2y$10$x6zfq35d.Hgz6SyPxpadD.ihp2YH.W03UECqvPtBxgTTkAqxMwT02', '2025-12-11 08:17:05'),
(7, 'qwer1', 'qwer1@gmail.com', '$2y$10$JfvmhxZA3j.yCDF9S7lGYuwv45Y4QxxLQomhwVkK.2/iXfZDlIZZS', '2025-12-17 22:26:47'),
(8, 'qwerty1', 'qwer2@gmail.com', '$2y$10$JKRJGQGmudl0KMeDwPHuAeen1818VgdtZcFjTrIk9Q621hViqdzY.', '2025-12-19 11:34:22');

--
-- Dökümü yapılmış tablolar için indeksler
--

--
-- Tablo için indeksler `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_users_username` (`username`),
  ADD KEY `idx_users_email` (`email`);

--
-- Dökümü yapılmış tablolar için AUTO_INCREMENT değeri
--

--
-- Tablo için AUTO_INCREMENT değeri `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
