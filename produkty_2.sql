-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 10, 2026 at 05:03 PM
-- Wersja serwera: 10.4.32-MariaDB
-- Wersja PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `podzespoly_komputerowe`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `produkty`
--

CREATE TABLE `produkty` (
  `id` int(11) NOT NULL,
  `nazwa` varchar(255) DEFAULT NULL,
  `producent` int(11) DEFAULT NULL,
  `cena` decimal(10,2) DEFAULT NULL,
  `kategoria` int(11) DEFAULT NULL,
  `zdjecie_url` varchar(255) DEFAULT NULL,
  `produkt_url` varchar(255) DEFAULT NULL,
  `opis` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `produkty`
--

INSERT INTO `produkty` (`id`, `nazwa`, `producent`, `cena`, `kategoria`, `zdjecie_url`, `produkt_url`, `opis`) VALUES
(1, 'ASUS TUF Gaming GeForce RTX 4070 Ti SUPER 16GB GDDR6X', 1, 3899.00, 1, 'https://placehold.co/600x400/1e293b/ffffff/png?text=ASUS+RTX+4070+Ti+SUPER', 'https://example.com/prod/rtx4070tisuper-tuf', 'Karta graficzna z chłodzeniem potrójnym wentylatorem i 16 GB pamięci GDDR6X.'),
(2, 'MSI GeForce RTX 4060 VENTUS 2X BLACK 8GB OC', 2, 1349.00, 1, 'https://placehold.co/600x400/1e293b/ffffff/png?text=MSI+RTX+4060+VENTUS+2X', 'https://example.com/prod/rtx4060-ventus', 'Kompaktowa karta graficzna do grania w rozdzielczości Full HD z obsługą DLSS 3.'),
(3, 'Gigabyte Radeon RX 7800 XT GAMING OC 16GB', 3, 2399.00, 1, 'https://placehold.co/600x400/1e293b/ffffff/png?text=Gigabyte+RX+7800+XT', 'https://example.com/prod/rx7800xt-gaming', 'Wydajna karta graficzna architektury RDNA 3 z 16 GB VRAM.'),
(4, 'AMD Ryzen 7 7800X3D', 4, 1799.00, 2, 'https://placehold.co/600x400/1e293b/ffffff/png?text=AMD+Ryzen+7+7800X3D', 'https://example.com/prod/ryzen7-7800x3d', '8-rdzeniowy, 16-wątkowy procesor z technologią 3D V-Cache stworzony do gier.'),
(5, 'AMD Ryzen 9 7950X', 4, 2599.00, 2, 'https://placehold.co/600x400/1e293b/ffffff/png?text=AMD+Ryzen+9+7950X', 'https://example.com/prod/ryzen9-7950x', '16-rdzeniowy procesor dla twórców treści i stacji roboczych.'),
(6, 'Intel Core i5-14600KF', 5, 1299.00, 2, 'https://placehold.co/600x400/1e293b/ffffff/png?text=Intel+Core+i5-14600KF', 'https://example.com/prod/i5-14600kf', 'Hybrydowy procesor 14. generacji (6 rdzeni P + 8 rdzeni E) z odblokowanym mnożnikiem.'),
(7, 'Intel Core i7-14700K', 5, 1849.00, 2, 'https://placehold.co/600x400/1e293b/ffffff/png?text=Intel+Core+i7-14700K', 'https://example.com/prod/i7-14700k', '20-rdzeniowy procesor o wysokim taktowaniu Boost do pracy wielowątkowej i gier.'),
(8, 'Corsair Vengeance 32GB (2x16GB) DDR5 6000MHz CL30', 6, 549.00, 3, 'https://placehold.co/600x400/1e293b/ffffff/png?text=Corsair+32GB+DDR5+6000', 'https://example.com/prod/corsair-ddr5-6000', 'Zestaw dwóch modułów DDR5 zoptymalizowany pod kątem niskich opóźnień CL30.'),
(9, 'Kingston FURY Beast 16GB (2x8GB) DDR4 3200MHz CL16', 7, 179.00, 3, 'https://placehold.co/600x400/1e293b/ffffff/png?text=Kingston+16GB+DDR4+3200', 'https://example.com/prod/kingston-ddr4-3200', 'Niezawodna pamięć operacyjna DDR4 z niskoprofilowym radiatorem.'),
(10, 'Kingston FURY Renegade 64GB (2x32GB) DDR5 6400MHz CL32', 7, 1099.00, 3, 'https://placehold.co/600x400/1e293b/ffffff/png?text=Kingston+64GB+DDR5+6400', 'https://example.com/prod/kingston-ddr5-6400', 'Wysokopojemnościowy zestaw pamięci DDR5 do wymagających zastosowań.'),
(11, 'Samsung 990 PRO 2TB M.2 PCIe Gen4 NVMe', 8, 699.00, 4, 'https://placehold.co/600x400/1e293b/ffffff/png?text=Samsung+990+PRO+2TB', 'https://example.com/prod/samsung-990pro-2tb', 'Szybki dysk SSD NVMe z odczytem sekwencyjnym do 7450 MB/s.'),
(12, 'Samsung 870 EVO 1TB 2.5\" SATA III', 8, 379.00, 4, 'https://placehold.co/600x400/1e293b/ffffff/png?text=Samsung+870+EVO+1TB', 'https://example.com/prod/samsung-870evo-1tb', 'Dysk SSD SATA o wysokiej trwałości i stabilnej wydajności.'),
(13, 'Kingston KC3000 1TB M.2 PCIe Gen4 NVMe', 7, 389.00, 4, 'https://placehold.co/600x400/1e293b/ffffff/png?text=Kingston+KC3000+1TB', 'https://example.com/prod/kingston-kc3000-1tb', 'Dysk NVMe M.2 z kontrolerem Phison E18 przeznaczony do wymagających zadań.'),
(14, 'ASUS ROG STRIX B650E-F GAMING WIFI', 1, 1149.00, 5, 'https://placehold.co/600x400/1e293b/ffffff/png?text=ASUS+ROG+STRIX+B650E-F', 'https://example.com/prod/rog-b650e-f', 'Płyta główna AM5 z obsługą PCIe 5.0, DDR5 oraz łącznością Wi-Fi 6E.'),
(15, 'MSI MAG Z790 TOMAHAWK WIFI', 2, 1099.00, 5, 'https://placehold.co/600x400/1e293b/ffffff/png?text=MSI+MAG+Z790+TOMAHAWK', 'https://example.com/prod/msi-z790-tomahawk', 'Płyta główna LGA1700 z mocną sekcją zasilania i modułem Wi-Fi 6E.'),
(16, 'Gigabyte B760M DS3H DDR4', 3, 449.00, 5, 'https://placehold.co/600x400/1e293b/ffffff/png?text=Gigabyte+B760M+DS3H+DDR4', 'https://example.com/prod/gb-b760m-ds3h', 'Płyta główna microATX obsługująca pamięć DDR4.'),
(17, 'be quiet! Pure Power 12 M 850W 80 Plus Gold', 9, 589.00, 6, 'https://placehold.co/600x400/1e293b/ffffff/png?text=be+quiet+Pure+Power+12+M+850W', 'https://example.com/prod/bq-purepower12-850', 'Cichy, w pełni modularny zasilacz ATX 3.0 ze złączem 12VHPWR.'),
(18, 'Corsair RM750e 750W 80 Plus Gold ATX 3.0', 6, 479.00, 6, 'https://placehold.co/600x400/1e293b/ffffff/png?text=Corsair+RM750e+750W', 'https://example.com/prod/corsair-rm750e', 'Kompaktowy zasilacz modularny z certyfikatem 80 Plus Gold.'),
(19, 'Gigabyte P650B 650W 80 Plus Bronze', 3, 259.00, 6, 'https://placehold.co/600x400/1e293b/ffffff/png?text=Gigabyte+P650B+650W', 'https://example.com/prod/gb-p650b', 'Zasilacz o mocy 650W z certyfikatem sprawności 80 Plus Bronze.'),
(20, 'be quiet! Dark Rock Pro 5', 9, 419.00, 7, 'https://placehold.co/600x400/1e293b/ffffff/png?text=be+quiet+Dark+Rock+Pro+5', 'https://example.com/prod/bq-darkrockpro5', 'Dw Wieżowe chłodzenie powietrzne z dwoma wentylatorami Silent Wings.'),
(21, 'NZXT Kraken 280 RGB 280mm AIO', 10, 769.00, 7, 'https://placehold.co/600x400/1e293b/ffffff/png?text=NZXT+Kraken+280+RGB', 'https://example.com/prod/nzxt-kraken280', 'Chłodzenie wodne AIO z chłodnicą 280 mm i ekranem LCD na pompce.'),
(22, 'MSI MAG CORELIQUID E240', 2, 429.00, 7, 'https://placehold.co/600x400/1e293b/ffffff/png?text=MSI+MAG+CORELIQUID+E240', 'https://example.com/prod/msi-coreliquid-e240', 'Zestaw chłodzenia cieczą 240 mm z obrotową głowicą blokopompki.'),
(23, 'NZXT H5 Flow RGB Black', 10, 499.00, 8, 'https://placehold.co/600x400/1e293b/ffffff/png?text=NZXT+H5+Flow+RGB+Black', 'https://example.com/prod/nzxt-h5flow-rgb', 'Obudowa ATX z perforowanym panelem przednim i wentylatorami RGB.'),
(24, 'be quiet! Shadow Base 800 FX Black', 9, 829.00, 8, 'https://placehold.co/600x400/1e293b/ffffff/png?text=be+quiet+Shadow+Base+800+FX', 'https://example.com/prod/bq-shadowbase800', 'Obudowa typu Full Tower z podświetleniem ARGB i wydajnym chłodzeniem.'),
(25, 'Corsair 4000D Airflow Tempered Glass Black', 6, 439.00, 8, 'https://placehold.co/600x400/1e293b/ffffff/png?text=Corsair+4000D+Airflow', 'https://example.com/prod/corsair-4000d', 'Obudowa Mid Tower zaprojektowana z myślą o wysokim przepływie powietrza.'),
(26, 'Western Digital WD Red Plus 4TB 3.5\" SATA', 11, 489.00, 9, 'https://placehold.co/600x400/1e293b/ffffff/png?text=WD+Red+Plus+4TB+HDD', 'https://example.com/prod/wd-redplus-4tb', 'Dysk twardy zaprojektowany do ciągłej pracy w serwerach NAS i macierzach RAID.'),
(27, 'Western Digital WD Blue 2TB 3.5\" SATA', 11, 269.00, 9, 'https://placehold.co/600x400/1e293b/ffffff/png?text=WD+Blue+2TB+HDD', 'https://example.com/prod/wd-blue-2tb', 'Dysk HDD 3.5 cala do przechowywania kopii zapasowych oraz multimediów.'),
(28, 'Western Digital WD Black 6TB 3.5\" SATA', 11, 799.00, 9, 'https://placehold.co/600x400/1e293b/ffffff/png?text=WD+Black+6TB+HDD', 'https://example.com/prod/wd-black-6tb', 'Dysk talerzowy o pojemności 6 TB do dużych bibliotek danych.'),
(29, 'ASUS PCE-AXE5400 Wi-Fi 6E + Bluetooth 5.2 PCIe', 1, 219.00, 10, 'https://placehold.co/600x400/1e293b/ffffff/png?text=ASUS+PCE-AXE5400+Wi-Fi+6E', 'https://example.com/prod/asus-pce-axe5400', 'Karta sieciowa PCIe obsługująca pasmo 6 GHz (Wi-Fi 6E) oraz Bluetooth 5.2.'),
(30, 'Creative Sound BlasterX AE-5 Plus PCIe', 12, 629.00, 10, 'https://placehold.co/600x400/1e293b/ffffff/png?text=Creative+Sound+BlasterX+AE-5', 'https://example.com/prod/creative-ae5plus', 'Wewnętrzna karta dźwiękowa z przetwornikiem DAC hi-res i wzmacniaczem słuchawkowym.');

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `produkty`
--
ALTER TABLE `produkty`
  ADD PRIMARY KEY (`id`),
  ADD KEY `producent` (`producent`),
  ADD KEY `kategoria` (`kategoria`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `produkty`
--
ALTER TABLE `produkty`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `produkty`
--
ALTER TABLE `produkty`
  ADD CONSTRAINT `produkty_ibfk_1` FOREIGN KEY (`producent`) REFERENCES `producenci` (`id`),
  ADD CONSTRAINT `produkty_ibfk_2` FOREIGN KEY (`kategoria`) REFERENCES `kategorie` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
