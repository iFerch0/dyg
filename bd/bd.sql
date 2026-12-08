-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         5.7.17-log - MySQL Community Server (GPL)
-- SO del servidor:              Win32
-- HeidiSQL Versión:             9.4.0.5125
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;


-- Volcando estructura de base de datos para bd
CREATE DATABASE IF NOT EXISTS `bd` /*!40100 DEFAULT CHARACTER SET utf8 */;
USE `bd`;

-- Volcando estructura para tabla bd.clientes
CREATE TABLE IF NOT EXISTS `clientes` (
  `RUT` varchar(50) NOT NULL,
  `Nombres` varchar(150) DEFAULT NULL,
  `Departamento` varchar(50) DEFAULT NULL,
  `Ciudad` varchar(50) DEFAULT NULL,
  `Direccion` varchar(50) DEFAULT NULL,
  `Telefono` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`RUT`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Volcando datos para la tabla bd.clientes: ~1 rows (aproximadamente)
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` (`RUT`, `Nombres`, `Departamento`, `Ciudad`, `Direccion`, `Telefono`) VALUES
	('1067938445', 'FERNANDO RHENALS', 'CORDOBA', 'MONTERIA', 'LA GRANJA', '3008474121');
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;

-- Volcando estructura para tabla bd.empleado
CREATE TABLE IF NOT EXISTS `empleado` (
  `idEmpleado` int(11) NOT NULL AUTO_INCREMENT,
  `em_Nombres` varchar(200) NOT NULL DEFAULT '0',
  `em_Telefono` varchar(50) NOT NULL DEFAULT '0',
  PRIMARY KEY (`idEmpleado`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- Volcando datos para la tabla bd.empleado: ~1 rows (aproximadamente)
/*!40000 ALTER TABLE `empleado` DISABLE KEYS */;
INSERT INTO `empleado` (`idEmpleado`, `em_Nombres`, `em_Telefono`) VALUES
	(1, 'kljhlk', '15645');
/*!40000 ALTER TABLE `empleado` ENABLE KEYS */;

-- Volcando estructura para tabla bd.equipos
CREATE TABLE IF NOT EXISTS `equipos` (
  `tipo` varchar(50) DEFAULT NULL,
  `marca` varchar(50) DEFAULT NULL,
  `modelo` varchar(50) DEFAULT NULL,
  `serial` varchar(50) NOT NULL,
  `observaciones` varchar(1000) DEFAULT NULL,
  `cli_rut` varchar(150) NOT NULL,
  PRIMARY KEY (`serial`,`cli_rut`),
  KEY `FK_cli_rut` (`cli_rut`),
  CONSTRAINT `FK_cli_rut` FOREIGN KEY (`cli_rut`) REFERENCES `clientes` (`RUT`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Volcando datos para la tabla bd.equipos: ~2 rows (aproximadamente)
/*!40000 ALTER TABLE `equipos` DISABLE KEYS */;
INSERT INTO `equipos` (`tipo`, `marca`, `modelo`, `serial`, `observaciones`, `cli_rut`) VALUES
	('COMPUTADOR PORTÃTIL', 'KLJ', 'JLKJKL', 'JKLJKL', 'JKLJLKJLK', '1067938445'),
	('COMPUTADOR PORTÃTIL', 'LLL', 'LL', 'LLL', '	LLLL', '1067938445');
/*!40000 ALTER TABLE `equipos` ENABLE KEYS */;

-- Volcando estructura para tabla bd.facturacion
CREATE TABLE IF NOT EXISTS `facturacion` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cl_RUT` varchar(50) NOT NULL,
  `eq_Serial` varchar(50) NOT NULL,
  `em_Nombres` varchar(50) DEFAULT NULL,
  `Fecha_Ingreso` varchar(50) DEFAULT NULL,
  `txtFecha_Salida` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`,`cl_RUT`,`eq_Serial`),
  KEY `FK_facturacion_clientes` (`cl_RUT`),
  KEY `FK_facturacion_equipos` (`eq_Serial`),
  CONSTRAINT `FK_facturacion_clientes` FOREIGN KEY (`cl_RUT`) REFERENCES `clientes` (`RUT`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_facturacion_equipos` FOREIGN KEY (`eq_Serial`) REFERENCES `equipos` (`serial`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

-- Volcando datos para la tabla bd.facturacion: ~2 rows (aproximadamente)
/*!40000 ALTER TABLE `facturacion` DISABLE KEYS */;
INSERT INTO `facturacion` (`id`, `cl_RUT`, `eq_Serial`, `em_Nombres`, `Fecha_Ingreso`, `txtFecha_Salida`) VALUES
	(1, '1067938445', 'JKLJKL', 'kljhlk', '02/12/2017', '06/12/2017'),
	(2, '1067938445', 'LLL', 'kljhlk', '02/12/2017', '  /  /    ');
/*!40000 ALTER TABLE `facturacion` ENABLE KEYS */;

-- Volcando estructura para tabla bd.login
CREATE TABLE IF NOT EXISTS `login` (
  `id` int(100) NOT NULL AUTO_INCREMENT,
  `usuario` varchar(50) NOT NULL DEFAULT '0',
  `contraseña` varchar(50) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

-- Volcando datos para la tabla bd.login: ~2 rows (aproximadamente)
/*!40000 ALTER TABLE `login` DISABLE KEYS */;
INSERT INTO `login` (`id`, `usuario`, `contraseña`) VALUES
	(1, 'admin', 'admin'),
	(2, 'user', 'user');
/*!40000 ALTER TABLE `login` ENABLE KEYS */;

-- Volcando estructura para tabla bd.test
CREATE TABLE IF NOT EXISTS `test` (
  `cm_codigo` int(11) NOT NULL AUTO_INCREMENT,
  `cm_nombre` varchar(50) NOT NULL DEFAULT '0',
  PRIMARY KEY (`cm_codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

-- Volcando datos para la tabla bd.test: ~4 rows (aproximadamente)
/*!40000 ALTER TABLE `test` DISABLE KEYS */;
INSERT INTO `test` (`cm_codigo`, `cm_nombre`) VALUES
	(1, 'Cargando BD'),
	(2, 'Cargando Datos'),
	(3, 'Iniciando interfaz de usuario'),
	(4, 'Espere');
/*!40000 ALTER TABLE `test` ENABLE KEYS */;

-- Volcando estructura para tabla bd.tipo_equipo
CREATE TABLE IF NOT EXISTS `tipo_equipo` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tipo` varchar(50) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8;

-- Volcando datos para la tabla bd.tipo_equipo: ~11 rows (aproximadamente)
/*!40000 ALTER TABLE `tipo_equipo` DISABLE KEYS */;
INSERT INTO `tipo_equipo` (`id`, `tipo`) VALUES
	(1, 'COMPUTADOR PORTÃTIL'),
	(2, 'COMPUTADOR ESCRITORIO'),
	(3, 'TABLET'),
	(4, 'CELULAR / SMARTPHONE'),
	(5, 'CPU / TORRE'),
	(6, 'PANTALLA / MONITOR'),
	(7, 'UPS'),
	(8, 'ESTABILIZADOR'),
	(9, 'IMPRESORA'),
	(10, 'FOTOCOPIADORA'),
	(11, 'OTRO');
/*!40000 ALTER TABLE `tipo_equipo` ENABLE KEYS */;

/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IF(@OLD_FOREIGN_KEY_CHECKS IS NULL, 1, @OLD_FOREIGN_KEY_CHECKS) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
