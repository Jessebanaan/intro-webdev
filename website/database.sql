-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: mysql_db
-- Gegenereerd op: 01 dec 2026 om 10:27
-- Serverversie: 26.10.0
-- PHP-versie: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `webshop`
--

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `producten`
--

CREATE TABLE `producten` (
  `id` int NOT NULL,
  `naam` varchar(100) NOT NULL,
  `prijs` decimal(6,2) NOT NULL,
  `omschrijving` text,
  `afbeelding` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Gegevens worden geëxporteerd voor tabel `producten`
--

INSERT INTO `producten` (`id`, `naam`, `prijs`, `omschrijving`, `afbeelding`) VALUES
(2, 'Ligier LMP3', 109.00, 'Een LMP3-auto (Le Mans Prototype 3) is de betaalbare instapklasse binnen de prototype-langeafstandsracerij, ontworpen als opstap voor jonge talenten en gentleman drivers richting LMP2 en de Hypercar-klasse in onder meer de European Le Mans Series (ELMS), de Michelin Le Mans Cup en het Amerikaanse IMSA-kampioenschap. Net als bij LMP2 zijn de kosten strikt begrensd door middel van standaardtechniek: vier gelicentieerde fabrikanten (Ligier, Duqueine, Ginetta en ADESS) bouwen een koolstofvezel chassis met een minimumgewicht van 1.000 kg. Sinds het 2025-reglement (geldig tot en met 2029) worden alle LMP3-auto\'s aangedreven door een door Oreca geprepareerde 3,5-liter Toyota V6-biturbomotor (ter vervanging van de oudere atmosferische Nissan V8) die 470 pk levert via een sequentiële 6-versnellingsbak, zonder hybride-aandrijving.', NULL),
(53, 'Porsche 911 GT4 R', 109.00, 'De Porsche 911 GT4 R (geïntroduceerd voor het raceseizoen 2027 als opvolger van de 718 Cayman GT4 RS Clubsport) is de allereerste GT4-klantenracewagen die door Porsche op basis van het iconische 911-platform is gebouwd. De auto maakt gebruik van de hoogtoerige atmosferische 4,0-liter zescilinder boxermotor en de sequentiële 6-versnellingsbak uit de 911 Cup-racewagen, waarbij de motor tot 520 pk (382 kW) levert (af fabriek via luchtinlaatrestrictors begrensd tot circa 430 pk voor het GT4-reglement, afhankelijk van de Balance of Performance). Met een gewicht van ongeveer 1.515 kg, carrosseriedelen van lichtgewicht natuurvezelcomposiet, een in elf standen verstelbare achtervleugel en een nieuwprijs van € 265.000 (excl. btw) vormt de 911 GT4 R de ideale instap op het 911-platform voor teams en rijders die willen doorgroeien naar de Porsche Carrera Cup en de 911 GT3 R.', NULL),
(54, 'Oreca LMP2', 109.00, 'Een LMP2-auto (Le Mans Prototype 2) is een speciaal voor de langeafstandsracerij gebouwde prototype-racewagen met een gesloten cockpit, die qua snelheid en techniek net onder de hoogste Hypercar-klasse staat (en ruim boven de GT3-auto\'s). Om de kosten voor privéteams beheersbaar te houden, werken alle auto\'s volgens strikte standaardregels: elke LMP2 wordt aangedreven door dezelfde atmosferische 4,2-liter Gibson V8-motor (goed voor ruim 500 tot 600 pk, afhankelijk van de wedstrijdbeperkingen), weegt rond de 930 tot 950 kg, en beschikt niet over hybride-aandrijving of ABS. Hoewel vier fabrikanten (Oreca, Ligier, Dallara en Riley) een chassis mogen leveren, rijdt vrijwel het hele veld met de dominante Oreca 07, wat zorgt voor extreem close racing op circuits als Le Mans, Daytona en in de European Le Mans Series.', NULL),
(55, 'Porsche 911 GT3 R', 109.00, 'De Porsche 911 GT3 R is Porsches niet-straatlegale klantenracewagen voor de internationale FIA GT3-klasse, waarmee privéteams wereldwijd strijden in grote langeafstandsraces en sprintkampioenschappen zoals de 24 uur van Le Mans (LMGT3), de 24 uur van de Nürburgring, Spa-Francorchamps, DTM en IMSA. De huidige 992-generatie (inclusief de voor 2026 doorontwikkelde evolutieversie) beschikt over een lichtgewicht koolstofvezel carrosserie met een basisgewicht van circa 1.265 kg en een geavanceerd aerodynamisch pakket met zwanenhals-achtervleugel en louvres boven de voorwielen voor maximale neerwaartse druk. Achterin ligt een atmosferische 4,2-liter zescilinder boxermotor die tot 565 pk (416 kW) levert bij maximaal 9.250 toeren, gekoppeld aan een sequentiële 6-versnellingsbak met schakelflippers op de achterwielen, waarbij het exacte vermogen en gewicht per race worden afgestemd via de Balance of Performance (BoP).', NULL),
(56, 'Porsche 963 LMDh', 109.00, 'De Porsche 963 is Porsches LMDh-prototype voor de hoogste klasse van de langeafstandsracerij (Hypercar in het FIA WEC / Le Mans en GTP in het Amerikaanse IMSA-kampioenschap), waarmee het merk strijdt om de algehele overwinning in klassiekers als Le Mans, Daytona en Sebring. De auto is gebouwd op een door Multimatic ontwikkeld koolstofvezel LMP2-basischassis en weegt minimaal 1.030 kg. Voor de aandrijving combineert Porsche een 4,6-liter V8-biturbomotor (afgeleid van de motor uit de 918 Spyder en de vroegere RS Spyder) met een voor de LMDh-klasse gestandaardiseerd hybridesysteem (van Bosch, Williams en Xtrac) op de achteras. Samen leveren de verbrandingsmotor en elektromotor een door het reglement begrensd systeemvermogen van ongeveer 680 pk (500 kW), waarmee de 963 topsnelheden van ruim 330 km/u haalt en zowel door fabrieksteam Porsche Penske Motorsport als door klantenteams wordt ingezet.', NULL),
(57, 'Porsche Mission R', 109.00, 'De Porsche Mission R is Porsches volledig elektrische concept-raceauto die de visie toont voor de toekomst van de klantensport (zoals een elektrische opvolger voor de 911 GT3 Cup). De vierwielaangedreven racer weegt ongeveer 1.500 kg en wordt aangedreven door twee direct oliegekoelde elektromotoren die in kwalificatiemodus samen maar liefst 1.088 pk (800 kW) leveren — goed voor een sprint van 0 naar 100 km/u in minder dan 2,5 seconden en een topsnelheid van ruim 300 km/u. In de racemodus levert de Mission R een constant vermogen van 680 pk (500 kW) om rondetijden op het niveau van de 911 GT3 Cup te rijden zonder oververhitting, terwijl de achter de stoelen geplaatste 80 kWh-accu dankzij 900-volttechniek tijdens een pitstop in slechts 15 minuten weer tot 80 procent kan worden opgeladen.', NULL);

--
-- Indexen voor geëxporteerde tabellen
--

--
-- Indexen voor tabel `producten`
--
ALTER TABLE `producten`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT voor geëxporteerde tabellen
--

--
-- AUTO_INCREMENT voor een tabel `producten`
--
ALTER TABLE `producten`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
