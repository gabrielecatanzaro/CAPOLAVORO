-- phpMyAdmin SQL Dump
-- version 4.5.4.1
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Creato il: Mag 26, 2026 alle 15:18
-- Versione del server: 5.7.11
-- Versione PHP: 5.6.18

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `databaseaziendale`
--

-- --------------------------------------------------------

--
-- Struttura della tabella `dipendente`
--

CREATE TABLE `dipendente` (
  `ID_Dipendente` int(11) NOT NULL,
  `Nome` varchar(50) NOT NULL,
  `Cognome` varchar(50) NOT NULL,
  `Codice_Fiscale` char(16) NOT NULL,
  `Ruolo` varchar(50) DEFAULT NULL,
  `Stipendio` decimal(7,2) DEFAULT NULL,
  `ID_Reparto` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dump dei dati per la tabella `dipendente`
--

INSERT INTO `dipendente` (`ID_Dipendente`, `Nome`, `Cognome`, `Codice_Fiscale`, `Ruolo`, `Stipendio`, `ID_Reparto`) VALUES
(1, 'Mario', 'Rossi', 'RSSMRA80A01H501U', 'Direttore Amministrativo', '3400.00', 10),
(2, 'Laura', 'Bianchi', 'BNCLRA85B42F205Z', 'Contabile Senior', '2200.00', 10),
(3, 'Luca', 'Verdi', 'VRDLCU92M10L219Y', 'Sviluppo Software', '2800.00', 30),
(4, 'Elena', 'Neri', 'NRE95E51H501A', 'Sviluppo Software', '2100.00', 30),
(5, 'Gianni', 'Bruni', 'BRNGNN74S15F205Q', 'Responsabile Logistica', '1950.00', 40);

-- --------------------------------------------------------

--
-- Struttura della tabella `dispositivo`
--

CREATE TABLE `dispositivo` (
  `MAC_Address` char(17) NOT NULL,
  `Tipo_Dispositivo` varchar(40) NOT NULL,
  `IP_Assegnato` varchar(15) DEFAULT NULL,
  `Modalita_IP` varchar(10) DEFAULT NULL,
  `ID_Reparto` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dump dei dati per la tabella `dispositivo`
--

INSERT INTO `dispositivo` (`MAC_Address`, `Tipo_Dispositivo`, `IP_Assegnato`, `Modalita_IP`, `ID_Reparto`) VALUES
('00:01:C9:DD:44:44', 'Postazione Lavoro PC0', '192.168.1.65', 'DHCP', 10),
('00:02:B3:EE:55:55', 'Postazione Sviluppatore PC4', '192.168.1.97', 'DHCP', 30),
('00:60:2F:AA:11:11', 'Server DHCP', '192.168.1.145', 'STATICO', 20),
('00:60:2F:BB:22:22', 'Server SQL Database', '192.168.1.146', 'STATICO', 20),
('00:AA:BB:CC:DD:EE', 'Terminale Magazzino', '192.168.1.129', 'DHCP', 40),
('00:E0:F7:CC:33:33', 'Stampante di Rete (Printer0)', '192.168.1.162', 'STATICO', 50);

-- --------------------------------------------------------

--
-- Struttura della tabella `reparto`
--

CREATE TABLE `reparto` (
  `ID_Reparto` int(11) NOT NULL,
  `Nome_Reparto` varchar(50) NOT NULL,
  `VLAN_Associata` int(11) NOT NULL,
  `Subnet_IP` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dump dei dati per la tabella `reparto`
--

INSERT INTO `reparto` (`ID_Reparto`, `Nome_Reparto`, `VLAN_Associata`, `Subnet_IP`) VALUES
(10, 'Amministrazione', 10, '192.168.1.64/27'),
(20, 'Server Interni', 20, '192.168.1.144/28'),
(30, 'Sviluppo', 30, '192.168.1.96/27'),
(40, 'Magazzino', 40, '192.168.1.128/28'),
(50, 'Infrastrutture', 50, '192.168.1.160/29'),
(60, 'WiFi Ospiti', 60, '192.168.1.0/26');

--
-- Indici per le tabelle scaricate
--

--
-- Indici per le tabelle `dipendente`
--
ALTER TABLE `dipendente`
  ADD PRIMARY KEY (`ID_Dipendente`),
  ADD UNIQUE KEY `Codice_Fiscale` (`Codice_Fiscale`),
  ADD KEY `ID_Reparto` (`ID_Reparto`);

--
-- Indici per le tabelle `dispositivo`
--
ALTER TABLE `dispositivo`
  ADD PRIMARY KEY (`MAC_Address`),
  ADD UNIQUE KEY `IP_Assegnato` (`IP_Assegnato`),
  ADD KEY `ID_Reparto` (`ID_Reparto`);

--
-- Indici per le tabelle `reparto`
--
ALTER TABLE `reparto`
  ADD PRIMARY KEY (`ID_Reparto`),
  ADD UNIQUE KEY `VLAN_Associata` (`VLAN_Associata`);

--
-- Limiti per le tabelle scaricate
--

--
-- Limiti per la tabella `dipendente`
--
ALTER TABLE `dipendente`
  ADD CONSTRAINT `dipendente_ibfk_1` FOREIGN KEY (`ID_Reparto`) REFERENCES `reparto` (`ID_Reparto`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Limiti per la tabella `dispositivo`
--
ALTER TABLE `dispositivo`
  ADD CONSTRAINT `dispositivo_ibfk_1` FOREIGN KEY (`ID_Reparto`) REFERENCES `reparto` (`ID_Reparto`) ON DELETE CASCADE ON UPDATE CASCADE;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
