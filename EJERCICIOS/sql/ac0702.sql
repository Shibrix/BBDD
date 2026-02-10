-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         10.4.32-MariaDB - mariadb.org binary distribution
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.14.0.7170
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para ac0702
CREATE DATABASE IF NOT EXISTS `ac0702` /*!40100 DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci */;
USE `ac0702`;

-- Volcando estructura para tabla ac0702.asignacion
CREATE TABLE IF NOT EXISTS `asignacion` (
  `id` int(2) NOT NULL,
  `codigo` int(3) NOT NULL,
  PRIMARY KEY (`id`,`codigo`),
  KEY `fk_asi_cod_proy_cod` (`codigo`),
  CONSTRAINT `fk_asi_cod_proy_cod` FOREIGN KEY (`codigo`) REFERENCES `proyecto` (`codigo`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_asi_id_emp_id` FOREIGN KEY (`id`) REFERENCES `empleado` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- La exportación de datos fue deseleccionada.

-- Volcando estructura para tabla ac0702.empleado
CREATE TABLE IF NOT EXISTS `empleado` (
  `id` int(2) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `dni` char(5) NOT NULL,
  `jefe` int(2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `un_emp_dni` (`dni`),
  KEY `fk_emp_jef_emp_id` (`jefe`),
  CONSTRAINT `fk_emp_jef_emp_id` FOREIGN KEY (`jefe`) REFERENCES `empleado` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- La exportación de datos fue deseleccionada.

-- Volcando estructura para tabla ac0702.proyecto
CREATE TABLE IF NOT EXISTS `proyecto` (
  `codigo` int(3) NOT NULL,
  `nombre` varchar(10) NOT NULL,
  PRIMARY KEY (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- La exportación de datos fue deseleccionada.

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
