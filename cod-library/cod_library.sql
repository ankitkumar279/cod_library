-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 27, 2025 at 10:40 AM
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
-- Database: `cod_library`
--

-- --------------------------------------------------------

--
-- Table structure for table `games`
--

CREATE TABLE `games` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `release_year` year(4) DEFAULT NULL,
  `developer` varchar(150) DEFAULT NULL,
  `genre` varchar(100) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `banner` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `games`
--

INSERT INTO `games` (`id`, `name`, `description`, `release_year`, `developer`, `genre`, `image`, `banner`) VALUES
(1, 'Modern Warfare 4', 'Intense modern combat missions with multiple playable characters.', '2019', 'Infinity Ward', 'Shooter', 'images/games/mw4_.jpg', 'images/games/mw4_b.jpg'),
(2, 'Modern Warfare 3', 'Sequel featuring iconic missions and new multiplayer maps.', '2009', 'Infinity Ward', 'Shooter', 'images/games/mw3_.jpg', 'images/games/mw3_b.jpg'),
(3, 'Black Ops 3', 'Futuristic warfare with advanced tech and cyber soldiers.', '2015', 'Treyarch', 'Shooter', 'images/games/bo3_.jpg', 'images/games/bo3_b.jpg'),
(4, 'Ghosts', 'Tactical operations with a new squad and storyline.', '2013', 'Infinity Ward', 'Shooter', 'images/games/ghosts_.jpg', 'images/games/ghosts_b.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `guns`
--

CREATE TABLE `guns` (
  `id` int(11) NOT NULL,
  `game_id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `type` varchar(80) DEFAULT NULL,
  `damage` int(11) DEFAULT NULL,
  `range_level` varchar(50) DEFAULT NULL,
  `rate_of_fire` varchar(50) DEFAULT NULL,
  `country` varchar(80) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `guns`
--

INSERT INTO `guns` (`id`, `game_id`, `name`, `type`, `damage`, `range_level`, `rate_of_fire`, `country`, `image`, `description`) VALUES
(1, 1, 'M4A1', 'Assault Rifle', 85, 'Medium', '750 RPM', 'USA', 'images/guns/m4a1.jpg', 'Reliable assault rifle used for mid-range combat.'),
(2, 1, 'AX-50', 'Sniper Rifle', 95, 'Long', '45 RPM', 'UK', 'images/guns/ax50.jpg', 'High damage sniper rifle for long-range takedowns.'),
(3, 1, 'MP5', 'SMG', 70, 'Short', '800 RPM', 'Germany', 'images/guns/mp5.jpg', 'Compact SMG for close-quarters.'),
(4, 2, 'AK-47', 'Assault Rifle', 90, 'Medium', '600 RPM', 'Russia', 'images/guns/ak47.jpg', 'Classic high-damage rifle.'),
(5, 2, 'M1014', 'Shotgun', 80, 'Short', '100 RPM', 'USA', 'images/guns/m1014.jpg', 'Pump-action shotgun for close-range combat.'),
(6, 2, 'P90', 'SMG', 65, 'Short', '900 RPM', 'Belgium', 'images/guns/p90.jpg', 'Fast-firing SMG for stealth missions.'),
(7, 3, 'Ray Gun', 'Special', 100, 'Medium', '500 RPM', 'USA', 'images/guns/ray_gun.jpg', 'Prototype futuristic weapon.'),
(8, 3, 'KN-44', 'Assault Rifle', 85, 'Medium', '720 RPM', 'USA', 'images/guns/m1014.jpg', 'Reliable assault rifle for multiplayer.'),
(9, 3, 'MP7', 'SMG', 75, 'Short', '800 RPM', 'Germany', 'images/guns/mp7.jpg', 'Compact and fast SMG for CQB.'),
(10, 4, 'MSBS', 'Assault Rifle', 80, 'Medium', '700 RPM', 'Poland', 'images/guns/msbs.jpg', 'Versatile rifle for various combat scenarios.'),
(11, 4, 'Striker', 'Shotgun', 88, 'Short', '120 RPM', 'USA', 'images/guns/striker.jpg', 'Semi-automatic shotgun for close-range damage.'),
(12, 4, 'Vector', 'SMG', 78, 'Short', '900 RPM', 'USA', 'images/guns/vector.jpg', 'High rate of fire submachine gun.');

-- --------------------------------------------------------

--
-- Table structure for table `missions`
--

CREATE TABLE `missions` (
  `id` int(11) NOT NULL,
  `game_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `objective` text DEFAULT NULL,
  `difficulty` varchar(50) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `missions`
--

INSERT INTO `missions` (`id`, `game_id`, `title`, `objective`, `difficulty`, `image`) VALUES
(1, 1, 'Operation Sunrise', 'Infiltrate enemy base and extract intel.', 'Hard', 'images/missions/mission1.jpg'),
(2, 1, 'Midnight Raid', 'Secure the bridge and hold until reinforcements arrive.', 'Medium', 'images/missions/mission2.jpg'),
(3, 1, 'Nightfall', 'Sabotage enemy communications and escape undetected.', 'Hard', 'images/missions/nightfall.jpg'),
(4, 2, 'No Russian', 'Undercover operation with moral choices.', 'Hard', 'images/missions/no_russian.jpg'),
(5, 2, 'Safehouse Assault', 'Neutralize enemy safehouse without civilian casualties.', 'Medium', 'images/missions/safehouse_assault.jpg'),
(6, 2, 'Bridge Takeover', 'Secure the strategic bridge.', 'Medium', 'images/missions/bridge_takeover.jpg'),
(7, 3, 'Cyber Strike', 'Disable enemy AI mainframe.', 'Hard', 'images/missions/cyber_strike.jpg'),
(8, 3, 'Rescue Hostages', 'Extract hostages safely from enemy compound.', 'Medium', 'images/missions/rescue_hostages.jpg'),
(9, 3, 'Sabotage Base', 'Plant explosives and escape.', 'Hard', 'images/missions/sabotage_base.jpg'),
(10, 4, 'Ghost Hunt', 'Eliminate enemy target.', 'Medium', 'images/missions/ghost_hunt.jpg'),
(11, 4, 'Sabotage Network', 'Hack enemy network systems.', 'Hard', 'images/missions/sabotage_network.jpg'),
(12, 4, 'Frontline Defense', 'Defend the forward base against enemy assault.', 'Medium', 'images/missions/frontline_defense.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `players`
--

CREATE TABLE `players` (
  `id` int(11) NOT NULL,
  `game_id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `rank` varchar(80) DEFAULT NULL,
  `country` varchar(80) DEFAULT NULL,
  `kills` int(11) DEFAULT 0,
  `group_name` varchar(150) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `players`
--

INSERT INTO `players` (`id`, `game_id`, `name`, `rank`, `country`, `kills`, `group_name`, `image`, `description`) VALUES
(1, 1, 'Ghost', 'Captain', 'USA', 150, 'Task Force 141', 'images/players/ghost.jpg', 'Stealth operator and veteran.'),
(2, 1, 'Soap', 'Lieutenant', 'UK', 120, 'Task Force 141', 'images/players/soap.jpg', 'Close-quarters combat specialist.'),
(3, 1, 'Price', 'Major', 'UK', 200, 'Task Force 141', 'images/players/price.jpg', 'Legendary leader.'),
(4, 2, 'Makarov', 'Colonel', 'Russia', 180, 'Spetsnaz', 'images/players/VladimirMakarov.jpg', 'Notorious arms dealer and tactician.'),
(5, 2, 'Roach', 'Sergeant', 'UK', 130, 'Task Force 141', 'images/players/Roach.jpg', 'Elite operative specialist.'),
(6, 2, 'Ghost', 'Captain', 'USA', 140, 'Task Force 141', 'images/players/ghost.jpg', 'Stealth expert operative.'),
(7, 3, 'Ryder', 'Captain', 'USA', 110, 'Black Ops', 'images/players/Ryder.jpg', 'Leader of special operations.'),
(8, 3, 'Frost', 'Lieutenant', 'UK', 100, 'Black Ops', 'images/players/Frost.jpg', 'Close-quarters expert.'),
(9, 3, 'Salter', 'Major', 'USA', 90, 'Black Ops', 'images/players/Salter.jpg', 'Elite operative with tech expertise.'),
(10, 4, 'Hale', 'Captain', 'USA', 95, 'Ghosts', 'images/players/Hale.jpg', 'Special ops leader.'),
(11, 4, 'Keegan', 'Lieutenant', 'UK', 80, 'Ghosts', 'images/players/Russ.jpg', 'Tactical support expert.'),
(12, 4, 'Rorke', 'Major', 'USA', 120, 'Ghosts', 'images/players/Rorke.jpg', 'Enemy leader with strong combat skills.');

-- --------------------------------------------------------

--
-- Table structure for table `vehicles`
--

CREATE TABLE `vehicles` (
  `id` int(11) NOT NULL,
  `game_id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `category` varchar(80) DEFAULT NULL,
  `damage` int(11) DEFAULT NULL,
  `range_level` varchar(50) DEFAULT NULL,
  `country` varchar(80) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vehicles`
--

INSERT INTO `vehicles` (`id`, `game_id`, `name`, `category`, `damage`, `range_level`, `country`, `image`, `description`) VALUES
(1, 1, 'M1 Abrams', 'Tank', 200, 'Long', 'USA', 'images/tanks/abrams.jpg', 'Heavy battle tank used on the frontline.'),
(2, 1, 'AH-64 Apache', 'Helicopter', 120, 'Medium', 'USA', 'images/helicopters/apache.jpg', 'Attack helicopter for close air support.'),
(3, 1, 'Humvee', 'Vehicle', 50, 'Medium', 'USA', 'images/tanks/humvee.jpg', 'Light tactical vehicle.'),
(4, 2, 'T-90', 'Tank', 180, 'Long', 'Russia', 'images/tanks/t90.jpg', 'Enemy heavy tank.'),
(5, 2, 'Mi-28', 'Helicopter', 110, 'Medium', 'Russia', 'images/helicopters/mi28.jpg', 'Attack helicopter used in battlefield.'),
(6, 3, 'Scarab', 'Tank', 150, 'Medium', 'USA', 'images/tanks/scarab.jpg', 'Futuristic combat tank.'),
(7, 3, 'Fighter Drone', 'Drone', 80, 'Short', 'USA', 'images/helicopters/fighter_drone.jpg', 'Autonomous aerial unit.'),
(8, 4, 'MSV-1', 'Tank', 160, 'Medium', 'USA', 'images/tanks/msv1.jpg', 'Experimental tank unit.'),
(9, 4, 'AH-1 Cobra', 'Helicopter', 100, 'Medium', 'USA', 'images/helicopters/ah1_cobra.jpg', 'Close air support helicopter.');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `games`
--
ALTER TABLE `games`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `guns`
--
ALTER TABLE `guns`
  ADD PRIMARY KEY (`id`),
  ADD KEY `game_id` (`game_id`);

--
-- Indexes for table `missions`
--
ALTER TABLE `missions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `game_id` (`game_id`);

--
-- Indexes for table `players`
--
ALTER TABLE `players`
  ADD PRIMARY KEY (`id`),
  ADD KEY `game_id` (`game_id`);

--
-- Indexes for table `vehicles`
--
ALTER TABLE `vehicles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `game_id` (`game_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `games`
--
ALTER TABLE `games`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `guns`
--
ALTER TABLE `guns`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `missions`
--
ALTER TABLE `missions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `players`
--
ALTER TABLE `players`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `vehicles`
--
ALTER TABLE `vehicles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `guns`
--
ALTER TABLE `guns`
  ADD CONSTRAINT `guns_ibfk_1` FOREIGN KEY (`game_id`) REFERENCES `games` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `missions`
--
ALTER TABLE `missions`
  ADD CONSTRAINT `missions_ibfk_1` FOREIGN KEY (`game_id`) REFERENCES `games` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `players`
--
ALTER TABLE `players`
  ADD CONSTRAINT `players_ibfk_1` FOREIGN KEY (`game_id`) REFERENCES `games` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `vehicles`
--
ALTER TABLE `vehicles`
  ADD CONSTRAINT `vehicles_ibfk_1` FOREIGN KEY (`game_id`) REFERENCES `games` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
