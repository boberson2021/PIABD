-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 11, 2026 at 12:15 PM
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
-- Struktura tabeli dla tabeli `kategorie`
--

CREATE TABLE `kategorie` (
  `id` int(11) NOT NULL,
  `nazwa` varchar(255) DEFAULT NULL,
  `opis` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kategorie`
--

INSERT INTO `kategorie` (`id`, `nazwa`, `opis`) VALUES
(1, 'Karty graficzne', NULL),
(2, 'Procesory', NULL),
(3, 'Pamięć RAM', NULL),
(4, 'Dyski SSD', NULL),
(5, 'Płyty główne', NULL),
(6, 'Zasilacze', NULL),
(7, 'Chłodzenie', NULL),
(8, 'Obudowy', NULL),
(9, 'Dyski HDD', NULL),
(10, 'Karty rozszerzeń', NULL);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `klienci`
--

CREATE TABLE `klienci` (
  `id` int(11) NOT NULL,
  `imie` varchar(30) DEFAULT NULL,
  `nazwisko` varchar(30) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telefon` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `klienci`
--

INSERT INTO `klienci` (`id`, `imie`, `nazwisko`, `email`, `telefon`) VALUES
(1, 'Bartłomiej', 'Wierzbicki', 'bartlomiej.wierzbicki73@example.com', '+48 601 234 567'),
(2, 'Karolina', 'Sobczak', 'karolina.sobczak88@example.com', '+48 512 890 341'),
(3, 'Michał', 'Grzegorczyk', 'michal.grzegorczyk15@example.com', '+48 668 445 209'),
(4, 'Alicja', 'Kowalczyk', 'alicja.kowalczyk42@example.com', '+48 723 156 880'),
(5, 'Tomasz', 'Borkowski', 'tomasz.borkowski61@example.com', '+48 505 772 314'),
(6, 'Zuzanna', 'Malinowska', 'zuzanna.malinowska29@example.com', '+48 694 018 453'),
(7, 'Paweł', 'Szczepański', 'pawel.szczepanski77@example.com', '+48 530 264 918'),
(8, 'Weronika', 'Dąbrowska', 'weronika.dabrowska55@example.com', '+48 795 381 627'),
(9, 'Kacper', 'Wójcik', 'kacper.wojcik34@example.com', '+48 604 927 145'),
(10, 'Magdalena', 'Krajewska', 'magdalena.krajewska91@example.com', '+48 571 463 802');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `magazyn`
--

CREATE TABLE `magazyn` (
  `id` int(11) NOT NULL,
  `id_produktu` int(11) DEFAULT NULL,
  `ilosc` int(11) DEFAULT NULL,
  `lokalizacja` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `magazyn`
--

INSERT INTO `magazyn` (`id`, `id_produktu`, `ilosc`, `lokalizacja`) VALUES
(1, 1, 12, 'A1-01'),
(2, 2, 25, 'A1-02'),
(3, 3, 15, 'A1-03'),
(4, 4, 20, 'B1-01'),
(5, 5, 8, 'B1-02'),
(6, 6, 30, 'B1-03'),
(7, 7, 18, 'B1-04'),
(8, 8, 45, 'C1-01'),
(9, 9, 60, 'C1-02'),
(10, 10, 14, 'C1-03'),
(11, 11, 22, 'D1-01'),
(12, 12, 35, 'D1-02'),
(13, 13, 28, 'D1-03'),
(14, 14, 16, 'E1-01'),
(15, 15, 19, 'E1-02'),
(16, 16, 24, 'E1-03'),
(17, 17, 13, 'F1-01'),
(18, 18, 27, 'F1-02'),
(19, 19, 32, 'F1-03'),
(20, 20, 11, 'G1-01'),
(21, 21, 9, 'G1-02'),
(22, 22, 17, 'G1-03'),
(23, 23, 21, 'H1-01'),
(24, 24, 7, 'H1-02'),
(25, 25, 26, 'H1-03'),
(26, 26, 18, 'I1-01'),
(27, 27, 40, 'I1-02'),
(28, 28, 10, 'I1-03'),
(29, 29, 33, 'J1-01'),
(30, 30, 14, 'J1-02');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `producenci`
--

CREATE TABLE `producenci` (
  `id` int(11) NOT NULL,
  `nazwa` varchar(255) DEFAULT NULL,
  `strona_url` varchar(255) DEFAULT NULL,
  `logo_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `producenci`
--

INSERT INTO `producenci` (`id`, `nazwa`, `strona_url`, `logo_url`) VALUES
(1, 'ASUS', NULL, NULL),
(2, 'MSI', NULL, NULL),
(3, 'Gigabyte', NULL, NULL),
(4, 'AMD', NULL, NULL),
(5, 'Intel', NULL, NULL),
(6, 'Corsair', NULL, NULL),
(7, 'Kingston', NULL, NULL),
(8, 'Samsung', NULL, NULL),
(9, 'be quiet!', NULL, NULL),
(10, 'NZXT', NULL, NULL),
(11, 'Western Digital', NULL, NULL),
(12, 'Creative', NULL, NULL);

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
(1, 'ASUS TUF Gaming GeForce RTX 4070 Ti SUPER 16GB GDDR6X', 1, 3899.00, 1, 'https://placehold.co/600x400/1e293b/ffffff/png?text=ASUS+RTX+4070+Ti+SUPER', 'https://www.asus.com/us/motherboards-components/graphics-cards/tuf-gaming/tuf-rtx4070tis-16g-gaming/', 'Karta graficzna z chłodzeniem potrójnym wentylatorem i 16 GB pamięci GDDR6X.'),
(2, 'MSI GeForce RTX 4060 VENTUS 2X BLACK 8GB OC', 2, 1349.00, 1, 'https://placehold.co/600x400/1e293b/ffffff/png?text=MSI+RTX+4060+VENTUS+2X', 'https://www.msi.com/Graphics-Card/GeForce-RTX-4060-VENTUS-2X-BLACK-8G-OC', 'Kompaktowa karta graficzna do grania w rozdzielczości Full HD z obsługą DLSS 3.'),
(3, 'Gigabyte Radeon RX 7800 XT GAMING OC 16GB', 3, 2399.00, 1, 'https://placehold.co/600x400/1e293b/ffffff/png?text=Gigabyte+RX+7800+XT', 'https://www.gigabyte.com/us/Graphics-Card/GV-R78XTGAMING-OC-16GD', 'Wydajna karta graficzna architektury RDNA 3 z 16 GB VRAM.'),
(4, 'AMD Ryzen 7 7800X3D', 4, 1799.00, 2, 'https://placehold.co/600x400/1e293b/ffffff/png?text=AMD+Ryzen+7+7800X3D', 'https://www.amd.com/en/products/processors/desktops/ryzen/7000-series/amd-ryzen-7-7800x3d.html', '8-rdzeniowy, 16-wątkowy procesor z technologią 3D V-Cache stworzony do gier.'),
(5, 'AMD Ryzen 9 7950X', 4, 2599.00, 2, 'https://placehold.co/600x400/1e293b/ffffff/png?text=AMD+Ryzen+9+7950X', 'https://www.amd.com/en/products/processors/desktops/ryzen/7000-series/amd-ryzen-9-7950x.html', '16-rdzeniowy procesor dla twórców treści i stacji roboczych.'),
(6, 'Intel Core i5-14600KF', 5, 1299.00, 2, 'https://placehold.co/600x400/1e293b/ffffff/png?text=Intel+Core+i5-14600KF', 'https://www.intel.com/content/www/us/en/products/sku/236778/intel-core-i5-processor-14600kf-24m-cache-up-to-5-30-ghz/specifications.html', 'Hybrydowy procesor 14. generacji (6 rdzeni P + 8 rdzeni E) z odblokowanym mnożnikiem.'),
(7, 'Intel Core i7-14700K', 5, 1849.00, 2, 'https://www.amazon.com/i7-14700K-Desktop-Processor-Integrated-Graphics/dp/B0CGJ41C9W', 'https://www.amazon.com/i7-14700K-Desktop-Processor-Integrated-Graphics/dp/B0CGJ41C9W', '20-rdzeniowy procesor o wysokim taktowaniu Boost do pracy wielowątkowej i gier.'),
(8, 'Corsair Vengeance 32GB (2x16GB) DDR5 6000MHz CL30', 6, 549.00, 3, 'https://placehold.co/600x400/1e293b/ffffff/png?text=Corsair+32GB+DDR5+6000', 'https://www.corsair.com/us/en/p/memory/cmh32gx5m2b6000z30k/vengeance-rgb-32gb-2x16gb-ddr5-dram-6000mt-s-cl30-amd-expo-intel-xmp-memory-kit-cmh32gx5m2b6000z30k', 'Zestaw dwóch modułów DDR5 zoptymalizowany pod kątem niskich opóźnień CL30.'),
(9, 'Kingston FURY Beast 16GB (2x8GB) DDR4 3200MHz CL16', 7, 179.00, 3, 'https://placehold.co/600x400/1e293b/ffffff/png?text=Kingston+16GB+DDR4+3200', 'https://www.amazon.com/Kingston-3200MHz-Desktop-KF432C16BBAK2-16/dp/B097HNYMYR', 'Niezawodna pamięć operacyjna DDR4 z niskoprofilowym radiatorem.'),
(10, 'Kingston FURY Renegade 64GB (2x32GB) DDR5 6400MHz CL32', 7, 1099.00, 3, 'https://placehold.co/600x400/1e293b/ffffff/png?text=Kingston+64GB+DDR5+6400', 'https://www.kingston.com/en/memory/gaming/fury-renegade-ddr5?module%20type=udimm&speed=6400mt%2Fs&total%20(kit)%20capacity=32gb&kit=single%20module&dram%20density=16gbit&color=black', 'Wysokopojemnościowy zestaw pamięci DDR5 do wymagających zastosowań.'),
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

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `zamowienia`
--

CREATE TABLE `zamowienia` (
  `id` int(11) NOT NULL,
  `klient` int(11) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `data_utworzenia` datetime DEFAULT NULL,
  `data_wysylki` datetime DEFAULT NULL,
  `kwota_ogolem` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `zamowienia`
--

INSERT INTO `zamowienia` (`id`, `klient`, `status`, `data_utworzenia`, `data_wysylki`, `kwota_ogolem`) VALUES
(1, 1, 'Zrealizowane', '2026-11-20 10:30:00', '2026-11-22 12:00:00', 3899.00),
(2, 2, 'Wysłane', '2026-11-21 11:15:00', '2026-11-23 09:30:00', 1349.00),
(3, 3, 'W realizacji', '2026-11-25 14:20:00', NULL, 4198.00),
(4, 4, 'Zrealizowane', '2026-11-26 09:10:00', '2026-11-28 13:00:00', 549.00),
(5, 5, 'Oczekujące', '2026-12-01 12:45:00', NULL, 1799.00),
(6, 6, 'Wysłane', '2026-12-02 15:30:00', '2026-12-04 10:00:00', 699.00),
(7, 7, 'Zrealizowane', '2026-12-03 08:40:00', '2026-12-05 11:20:00', 1588.00),
(8, 8, 'W realizacji', '2026-12-05 16:00:00', NULL, 1099.00),
(9, 9, 'Oczekujące', '2026-12-07 13:25:00', NULL, 2599.00),
(10, 10, 'Zrealizowane', '2026-12-08 10:00:00', '2026-12-10 14:30:00', 479.00);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `zamowienia_pozycje`
--

CREATE TABLE `zamowienia_pozycje` (
  `id` int(11) NOT NULL,
  `id_zamowienia` int(11) DEFAULT NULL,
  `id_produktu` int(11) DEFAULT NULL,
  `ilosc` int(11) DEFAULT NULL,
  `cena_jednostkowa` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `zamowienia_pozycje`
--

INSERT INTO `zamowienia_pozycje` (`id`, `id_zamowienia`, `id_produktu`, `ilosc`, `cena_jednostkowa`) VALUES
(1, 1, 1, 1, 3899.00),
(2, 2, 2, 1, 1349.00),
(3, 3, 3, 1, 2399.00),
(4, 3, 4, 1, 1799.00),
(5, 4, 8, 1, 549.00),
(6, 5, 4, 1, 1799.00),
(7, 6, 11, 1, 699.00),
(8, 7, 17, 1, 589.00),
(9, 7, 18, 1, 479.00),
(10, 7, 19, 2, 259.00),
(11, 8, 15, 1, 1099.00),
(12, 9, 5, 1, 2599.00),
(13, 10, 18, 1, 479.00);

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `kategorie`
--
ALTER TABLE `kategorie`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `klienci`
--
ALTER TABLE `klienci`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `magazyn`
--
ALTER TABLE `magazyn`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_produktu` (`id_produktu`);

--
-- Indeksy dla tabeli `producenci`
--
ALTER TABLE `producenci`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `produkty`
--
ALTER TABLE `produkty`
  ADD PRIMARY KEY (`id`),
  ADD KEY `producent` (`producent`),
  ADD KEY `kategoria` (`kategoria`);

--
-- Indeksy dla tabeli `zamowienia`
--
ALTER TABLE `zamowienia`
  ADD PRIMARY KEY (`id`),
  ADD KEY `klient` (`klient`);

--
-- Indeksy dla tabeli `zamowienia_pozycje`
--
ALTER TABLE `zamowienia_pozycje`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_zamowienia` (`id_zamowienia`),
  ADD KEY `id_produktu` (`id_produktu`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `kategorie`
--
ALTER TABLE `kategorie`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `klienci`
--
ALTER TABLE `klienci`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `magazyn`
--
ALTER TABLE `magazyn`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `producenci`
--
ALTER TABLE `producenci`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `produkty`
--
ALTER TABLE `produkty`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `zamowienia`
--
ALTER TABLE `zamowienia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `zamowienia_pozycje`
--
ALTER TABLE `zamowienia_pozycje`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `magazyn`
--
ALTER TABLE `magazyn`
  ADD CONSTRAINT `magazyn_ibfk_1` FOREIGN KEY (`id_produktu`) REFERENCES `produkty` (`id`);

--
-- Constraints for table `produkty`
--
ALTER TABLE `produkty`
  ADD CONSTRAINT `produkty_ibfk_1` FOREIGN KEY (`producent`) REFERENCES `producenci` (`id`),
  ADD CONSTRAINT `produkty_ibfk_2` FOREIGN KEY (`kategoria`) REFERENCES `kategorie` (`id`);

--
-- Constraints for table `zamowienia`
--
ALTER TABLE `zamowienia`
  ADD CONSTRAINT `zamowienia_ibfk_1` FOREIGN KEY (`klient`) REFERENCES `klienci` (`id`);

--
-- Constraints for table `zamowienia_pozycje`
--
ALTER TABLE `zamowienia_pozycje`
  ADD CONSTRAINT `zamowienia_pozycje_ibfk_1` FOREIGN KEY (`id_zamowienia`) REFERENCES `zamowienia` (`id`),
  ADD CONSTRAINT `zamowienia_pozycje_ibfk_2` FOREIGN KEY (`id_produktu`) REFERENCES `produkty` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
