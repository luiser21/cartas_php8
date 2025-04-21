-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 03-02-2025 a las 21:52:18
-- Versión del servidor: 8.0.37
-- Versión de PHP: 8.3.15

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `ingenlub_cartas_harineradelvalle`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `aplicaciones_lub`
--

CREATE TABLE `aplicaciones_lub` (
  `id_aplicacion` int NOT NULL,
  `tipo` varchar(10) NOT NULL,
  `aplicacion` varchar(50) NOT NULL,
  `id_colores` int NOT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL,
  `activo` tinyint NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `aplicaciones_lub`
--

INSERT INTO `aplicaciones_lub` (`id_aplicacion`, `tipo`, `aplicacion`, `id_colores`, `fecha_registro`, `id_usuario`, `activo`) VALUES
(1, 'Aceite', 'ACEITE DE AVIACION', 11, '2017-07-28 20:36:02', 2, 1),
(2, 'Aceite', 'ACEITE DE CORTE, MAQUINARIA Y HERRAMIENTAS', 9, '2017-07-28 20:36:02', 2, 1),
(3, 'Aceite', 'ACEITE DE REFRIGERACION', 14, '2017-07-28 20:36:02', 2, 1),
(4, 'Aceite', 'ACEITE DE TRANSFERENCIA DE CALOR', 4, '2017-07-28 20:36:02', 2, 1),
(5, 'Aceite', 'ACEITE DIELECTRICOS', 5, '2017-07-28 20:36:02', 2, 1),
(6, 'Aceite', 'ACEITE HIDRAULICOS', 10, '2017-07-28 20:36:02', 2, 1),
(7, 'Aceite', 'ACEITE PARA CADENAS Y RODAMIENTOS', 8, '2017-07-28 20:36:02', 2, 1),
(8, 'Aceite', 'ACEITE PARA COMPRESORES', 7, '2017-07-28 20:36:02', 2, 1),
(9, 'Aceite', 'ACEITE PARA ENGRANAJES', 6, '2017-07-28 20:36:02', 2, 1),
(10, 'Aceite', 'ACEITE PARA SISTEMAS NEUMATICOS', 16, '2017-07-28 20:36:02', 2, 1),
(11, 'Aceite', 'ACEITE PARA TURBINAS DE GAS', 18, '2017-07-28 20:36:02', 2, 1),
(12, 'Aceite', 'ACEITE PARA TURBINAS DE VAPOR', 3, '2017-07-28 20:36:02', 2, 1),
(13, 'Aceite', 'ACEITE PARA TURBINAS HIDRAULICAS', 13, '2017-07-28 20:36:02', 2, 1),
(14, 'Aceite', 'ACEITE PARA MAQUINAS TEXTILES', 17, '2017-07-28 20:36:02', 2, 1),
(15, 'Aceite', 'ACEITES PARA MOTORES A GAS', 19, '2017-07-28 20:36:02', 2, 1),
(16, 'Aceite', 'BOMBAS DE VACIO', 12, '2017-07-28 20:36:02', 2, 1),
(17, 'Grasa', 'ARCILLA', 20, '2017-07-28 20:36:02', 2, 1),
(18, 'Grasa', 'BARIO', 10, '2017-07-28 20:36:02', 2, 1),
(19, 'Grasa', 'BENTONITA', 3, '2017-07-28 20:36:02', 2, 1),
(20, 'Grasa', 'CALCIO', 4, '2017-07-28 20:36:02', 2, 1),
(21, 'Grasa', 'SULFANATO DE CALCIO', 6, '2017-07-28 20:36:02', 2, 1),
(22, 'Grasa', 'CALCIO/LITIO', 9, '2017-07-28 20:36:02', 2, 1),
(23, 'Grasa', 'COMPLEJO DE ALUMINIO', 17, '2017-07-28 20:36:02', 2, 1),
(24, 'Grasa', 'COMPLEJO DE CALCIO', 11, '2017-07-28 20:36:02', 2, 1),
(25, 'Grasa', 'COMPLEJO DE LITIO', 14, '2017-07-28 20:36:02', 2, 1),
(26, 'Grasa', 'LITIO', 5, '2017-07-28 20:36:02', 2, 1),
(27, 'Grasa', 'LITIO - 12 HIDROXIESTEARICO', 18, '2017-07-28 20:36:02', 2, 1),
(28, 'Grasa', 'POLIUREA', 13, '2017-07-28 20:36:02', 2, 1),
(29, 'Grasa', 'OLEATO DE CALCIO', 8, '2017-07-28 20:36:02', 2, 1),
(30, 'Aceite', 'ACEITE PARA MOTORES COMBUSTION INTERNA', 18, '2017-08-24 12:00:00', 2, 1),
(31, 'Aceite', 'ACEITE DE ENGRANAJES AUTOMOTRICES', 6, '2017-08-24 12:00:00', 2, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clasificaciones`
--

CREATE TABLE `clasificaciones` (
  `id_clasificaciones` int NOT NULL,
  `descripcion` varchar(100) NOT NULL,
  `abreviatura` varchar(10) NOT NULL,
  `id_colores` int NOT NULL,
  `activo` tinyint NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `clasificaciones`
--

INSERT INTO `clasificaciones` (`id_clasificaciones`, `descripcion`, `abreviatura`, `id_colores`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(3, 'ISO 100', 'ISO 100', 11, 1, '2017-07-28 03:05:41', 2),
(4, 'ISO 100AW', 'ISO 100AW', 11, 1, '2018-04-15 01:05:11', 2),
(5, 'ISO 15', 'ISO 15', 18, 1, '2017-07-28 21:02:46', 2),
(6, 'ISO 150', 'ISO 150', 8, 1, '2017-07-28 03:06:54', 2),
(7, 'ISO 320', 'ISO 320', 19, 1, '2017-07-28 21:03:34', 2),
(8, 'SAE 40', 'SAE 40', 11, 1, '2017-07-28 21:03:49', 2),
(9, 'ISO 46 AW', 'ISO 46', 14, 1, '2017-07-28 03:09:15', 2),
(10, 'ISO 68', 'ISO 68', 6, 1, '2017-07-28 21:05:31', 2),
(11, 'NLGI 2', 'NLGI 2', 11, 1, '2017-07-28 03:10:33', 2),
(12, 'SAE 15W40', 'SAE 15W40', 4, 1, '2017-07-28 03:11:04', 2),
(13, 'N/A', 'N/A', 15, 1, '2017-07-27 12:00:00', 2),
(14, 'NLGI 00', 'NLGI 00', 10, 1, '2018-04-14 12:00:00', 2),
(15, 'ISO 10', 'ISO 10', 20, 1, '2018-04-14 12:00:00', 2),
(16, 'ISO 220', 'ISO 220', 18, 1, '2018-04-14 12:00:00', 2),
(17, 'ISO 32', 'ISO 32', 4, 1, '2018-04-14 12:00:00', 2),
(18, 'ISO 460', 'ISO 460', 17, 1, '2018-04-14 12:00:00', 2),
(19, 'ISO 680 EP1', 'ISO 680', 5, 1, '2018-04-22 18:57:49', 2),
(20, 'NLGI 1 EP1', 'NLGI 1', 6, 1, '2018-05-04 18:03:25', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `colores`
--

CREATE TABLE `colores` (
  `id_colores` int NOT NULL,
  `descripcion` varchar(100) NOT NULL,
  `hexadecimal` varchar(50) NOT NULL,
  `activo` tinyint NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `colores`
--

INSERT INTO `colores` (`id_colores`, `descripcion`, `hexadecimal`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(3, 'AMARILLO', '#ffff00', 1, '2018-02-08 23:55:05', 2),
(4, 'LILA', '#e082ee', 1, '2018-04-14 00:59:02', 2),
(5, 'MORADO CLARO', '#e100e1', 1, '2018-04-14 00:59:20', 2),
(6, 'ROJO', '#ff0000', 1, '2017-07-28 03:01:57', 2),
(7, 'AZUL REY', '#0000ff', 1, '2017-07-28 20:06:15', 2),
(8, 'NEGRO', '#000000', 1, '2017-07-28 03:02:10', 2),
(9, 'NARANJA', '#ff8000', 1, '2017-07-28 20:08:13', 2),
(10, 'VERDE CLARO', '#00ff80', 1, '2017-07-28 20:06:33', 2),
(11, 'BLANCO', '#ffffff', 1, '2018-04-14 00:59:33', 2),
(12, 'ROSADO', '#ff80c0', 1, '2017-07-28 20:11:13', 2),
(13, 'GRIS CLARO', '#c0c0c0', 1, '2017-07-28 20:07:28', 2),
(14, 'AZUL CLARO', '#b3b3ff', 1, '2018-04-14 01:01:58', 2),
(15, 'SIN COLOR', '', 1, '2017-07-28 03:09:43', 2),
(16, 'MORADO OSCURO', '#800080', 1, '0000-00-00 00:00:00', 2),
(17, 'VERDE OSCURO', '#008000', 1, '0000-00-00 00:00:00', 2),
(18, 'AZUL OSCURO', '#0054a8', 1, '2018-04-14 01:02:15', 2),
(19, 'GRIS OSCURO', '#808080', 1, '2018-04-14 01:02:26', 2),
(20, 'MARRON', '#804000', 1, '2018-04-14 01:02:37', 2),
(21, 'PIEL', '#ffd7ae', 1, '2018-06-12 04:51:07', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `componentes`
--

CREATE TABLE `componentes` (
  `id_componentes` int NOT NULL,
  `id_equipos` int NOT NULL,
  `descripcion` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_spanish_ci NOT NULL,
  `codigo_empresa` varchar(15) DEFAULT NULL,
  `consecutivo` int DEFAULT '0',
  `id_fabricante` varchar(20) DEFAULT NULL,
  `tempmaxima` int NOT NULL DEFAULT '0',
  `activo` tinyint NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `componentes`
--

INSERT INTO `componentes` (`id_componentes`, `id_equipos`, `descripcion`, `codigo_empresa`, `consecutivo`, `id_fabricante`, `tempmaxima`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(1, 1, 'TRANSMISION DE LA BATIDORA', 'MI-EL-01-01', 10, '0', 60, 1, '2018-08-18 17:34:05', 2),
(2, 2, 'TRANSMISION DEL TAMIZADOR', 'MI-EL-02-01', 10, '0', 60, 1, '2018-08-18 17:36:28', 2),
(3, 3, 'SISTEMA NEUMATICO', 'MI-EL-03-01', 310, '0', 60, 1, '2018-08-18 17:37:31', 2),
(4, 3, 'TRANSMISION DEL AGITADOR DIFUSOR DE MARGARINAS', 'MI-EL-03-02', 320, '0', 60, 1, '2018-08-18 17:38:09', 2),
(5, 3, 'TRANSMISION  DE LA BANDA DIFUSOR DE MARGARINAS', 'MI-EL-03-03', 330, '0', 60, 1, '2018-08-18 17:38:49', 2),
(6, 4, 'SISTEMA NEUMATICO', 'MI-HO-01-01', 10, '0', 60, 1, '2018-08-18 17:39:18', 2),
(7, 4, 'SISTEMA DE MOVIMIENTO', 'MI-HO-01-02', 20, '0', 60, 1, '2018-08-18 17:40:32', 2),
(8, 5, 'TRANSMISION PRINCIPAL DEPOSITADOR DE BROWNIE', 'MI-HO-02-01', 10, '0', 60, 1, '2018-08-18 17:41:33', 2),
(9, 6, 'TRANSMISION PRINCIPAL BANDA DEPOSITO DE BROWNIE', 'MI-HO-03-01', 10, '0', 60, 1, '2018-08-18 17:42:10', 2),
(10, 7, 'TRANSMISION PRINCIPAL HORNO KARRUSELL', 'MI-HO-04-01', 10, '0', 60, 1, '2018-08-18 17:42:56', 2),
(11, 7, 'SISTEMA HIDRAULICO HORNO  KARRUSELL', 'MI-HO-04-02', 20, '0', 60, 1, '2018-08-18 17:43:41', 2),
(12, 7, 'SISTEMA NEUMATICO KARRUSELL', 'MI-HO-04-03', 30, '0', 60, 1, '2018-08-18 17:44:17', 2),
(13, 8, 'TRANSMISION PRINCIPAL', 'MI-HO-05-01', 10, '0', 60, 1, '2018-08-18 17:45:13', 2),
(14, 9, 'SISTEMA NEUMATICO CORTADOR DE CORAZONES', 'MI-HO-06-01', 10, '0', 60, 1, '2018-08-18 17:46:10', 2),
(15, 10, 'TRANSMISION DEL LA LAMINADORA', 'MI-HO-07-01', 10, '0', 60, 1, '2018-08-18 17:46:43', 2),
(16, 11, 'TRANSMISIÃ“N BANDA TRANSPORTADORA', 'MI-HO-08-01', 10, '0', 60, 1, '2018-08-18 17:47:31', 2),
(17, 12, 'TRANSMISION PRINCIPAL EMPACADORA ESCORPION', 'MI-EM-01-01', 10, '0', 60, 1, '2018-08-18 17:48:08', 2),
(18, 12, 'TRANSMISION EMPAQUE  EMPACADORA ESCORPION', 'MI-EM-01-02', 20, '0', 60, 1, '2018-08-18 17:48:46', 2),
(19, 14, 'TRANSMISION DETECTOR DE METALES', 'MI-EM-02-01', 10, '0', 60, 1, '2018-08-18 17:49:39', 2),
(20, 14, 'SISTEMA NEUMATICO DETECTOR DE METALES', 'MI-EM-02-02', 20, '0', 60, 1, '2018-08-18 17:50:10', 2),
(21, 15, 'SISTEMA TRANSMISION  BANDA PRODUCTO TERMINADO', 'MI-SE-01-01', 10, '0', 60, 1, '2018-08-18 17:50:51', 2),
(22, 16, 'VENTILADOR', 'MI-SE-02-01', 10, '0', 60, 1, '2018-08-18 17:51:32', 2),
(23, 17, 'VENTILADOR', 'MI-SE-03-01', 10, '0', 60, 1, '2018-08-18 17:52:04', 2),
(25, 19, 'TRANSMISIÃ“N MORDAZA', 'MI-EM-01-01', 10, '0', 60, 1, '2020-03-04 05:07:22', 0),
(26, 19, 'TRANSMISIÃ“N  SISTEMAS DE SELLADO', 'MI-EM-01-02', 20, '0', 60, 1, '2020-03-04 05:07:22', 0),
(27, 19, 'TRANSMISIÃ“N SISTEMA DE TRANSPORTE', '0', 0, '0', 55, 1, '2020-03-05 00:51:23', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresas`
--

CREATE TABLE `empresas` (
  `id_empresa` int NOT NULL,
  `NOMBRE` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ubicacion` varchar(100) DEFAULT NULL,
  `TIPOACTIVIDAD` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `LOGO` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `LOGO2` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `activo` smallint NOT NULL DEFAULT '1',
  `tipo_rotulo` int DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `empresas`
--

INSERT INTO `empresas` (`id_empresa`, `NOMBRE`, `ubicacion`, `TIPOACTIVIDAD`, `LOGO`, `LOGO2`, `activo`, `tipo_rotulo`) VALUES
(1, 'HARINERADELVALLE', 'Cali', 'Alimentos', 'HARINERADELVALLE/imagenes/LOGOS_SOFTWARE_01.jpg', 'HARINERADELVALLE/imagenes/LOGOS_SOFTWARE_02.jpg', 1, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `equipos`
--

CREATE TABLE `equipos` (
  `id_equipos` int NOT NULL,
  `id_secciones` int NOT NULL,
  `id_fabricante` varchar(20) DEFAULT NULL,
  `descripcion` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_spanish_ci NOT NULL,
  `codigo_empresa` varchar(15) DEFAULT NULL,
  `consecutivo` int DEFAULT '0',
  `codigo_carta` varchar(15) DEFAULT NULL,
  `activo` tinyint NOT NULL DEFAULT '1',
  `horas_acum` int NOT NULL DEFAULT '0',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL,
  `temp_pagina` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `equipos`
--

INSERT INTO `equipos` (`id_equipos`, `id_secciones`, `id_fabricante`, `descripcion`, `codigo_empresa`, `consecutivo`, `codigo_carta`, `activo`, `horas_acum`, `fecha_registro`, `id_usuario`, `temp_pagina`) VALUES
(1, 1, '0', 'BATIDORA', 'MI-EL-01', 10, '1', 1, 0, '2018-08-18 17:04:16', 2, 0),
(2, 1, '0', 'TAMIZADOR', 'MI-EL-02', 20, '2', 1, 0, '2018-08-18 17:09:20', 2, 0),
(3, 1, '0', 'DIFUSOR MARGARINA', 'MI-EL-03', 30, '3', 1, 0, '2018-08-18 17:09:48', 2, 0),
(4, 2, '0', 'BOMBEO DE CHOCOLATE', 'MI-HO-01', 10, '4', 1, 0, '2018-08-18 17:10:41', 2, 0),
(5, 2, '0', 'DEPOSITADOR DE BROWNIE', 'MI-HO-02', 20, '5', 1, 0, '2018-08-18 17:11:15', 2, 0),
(6, 2, '0', 'BANDA DEPOSITO DE BROWNIE', 'MI-HO-03', 30, '6', 1, 0, '2018-08-18 17:11:43', 2, 0),
(7, 2, '0', 'HORNO KARRUSELL', 'MI-HO-04', 40, '7', 1, 0, '2018-08-18 17:12:12', 2, 0),
(8, 2, '0', 'HORNO WESTON', 'MI-HO-05', 50, '8', 1, 0, '2018-08-18 17:12:41', 2, 0),
(9, 2, '0', 'CORTADOR DE CORAZONES', 'MI-HO-06', 60, '9', 1, 0, '2018-08-18 17:13:04', 2, 0),
(10, 2, '0', 'LAMINADORA', 'MI-HO-07', 70, '10', 1, 0, '2018-08-18 17:13:39', 2, 0),
(11, 2, '0', 'EMPACADORA DOBOY', 'MI-HO-08', 80, '11', 1, 0, '2018-08-18 17:14:37', 2, 0),
(12, 3, '0', 'EMPACADORA ESCORPION', 'MI-EM-01', 10, '12', 1, 0, '2018-08-18 17:15:08', 2, 0),
(14, 3, '0', 'DETECTOR DE METALES', 'MI-EM-02', 20, '13', 1, 0, '2018-08-18 17:19:04', 2, 0),
(15, 4, '0', 'BANDA DE PRODUCTO FINAL', 'MI-SE-01', 10, '14', 1, 0, '2018-08-18 17:19:48', 2, 0),
(16, 4, '0', 'UNIDAD MANEJADORA DE AIRE DE EMPAQUE', 'MI-SE-02', 20, '15', 1, 0, '2018-08-18 17:20:31', 2, 0),
(17, 4, '0', 'UNIDAD MANEJADORA DE AIRE DE HORNOS', 'MI-SE-03', 30, '16', 1, 0, '2018-08-18 17:21:31', 2, 0),
(19, 3, '0', 'EMPACADORA  DOBOY', '0', 18, '18', 1, 0, '2020-03-04 05:06:36', 2, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `equipos_imagen`
--

CREATE TABLE `equipos_imagen` (
  `id_equipo_imagen` int NOT NULL COMMENT 'codigo imagen',
  `description` varchar(100) NOT NULL COMMENT 'descripcion',
  `file` varchar(100) NOT NULL COMMENT 'ruta archivo',
  `id_equipos` int NOT NULL,
  `orden` smallint NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `equipos_imagen`
--

INSERT INTO `equipos_imagen` (`id_equipo_imagen`, `description`, `file`, `id_equipos`, `orden`) VALUES
(5, 'HARINERADELVALLE/', 'difusordemargarina1.jpg', 3, 0),
(7, 'HARINERADELVALLE/', 'bombeochocolate1.jpg', 4, 0),
(9, 'HARINERADELVALLE/', 'depositador1.jpg', 5, 0),
(10, 'HARINERADELVALLE/', 'depositador2.jpg', 5, 0),
(11, 'HARINERADELVALLE/', 'depositador3.jpg', 5, 0),
(13, 'HARINERADELVALLE/', 'bandadifusor1.jpg', 3, 0),
(15, 'HARINERADELVALLE/', 'batidora1.jpg', 1, 0),
(16, 'HARINERADELVALLE/', 'batidora2.jpg', 1, 0),
(18, 'HARINERADELVALLE/', 'hornokarrusell}.jpg', 7, 0),
(20, 'HARINERADELVALLE/', 'hornoweston1.jpg', 8, 0),
(22, 'HARINERADELVALLE/', 'cortadordecorazones.jpg', 9, 0),
(24, 'HARINERADELVALLE/', 'laminadora.jpg', 10, 0),
(26, 'HARINERADELVALLE/', 'empacadoraescorpion2.jpg', 12, 0),
(27, 'HARINERADELVALLE/', 'empacadoraescorpion3.jpg', 12, 0),
(28, 'HARINERADELVALLE/', 'empacadoraescorpion.jpg', 12, 0),
(30, 'HARINERADELVALLE/', 'detector1.jpg', 14, 0),
(32, 'HARINERADELVALLE/', 'bandapt1.jpg', 15, 0),
(34, 'HARINERADELVALLE/', 'manejadoraaireempaque.jpg', 16, 0),
(36, 'HARINERADELVALLE/', 'manejadoraairehornos.jpg', 17, 0),
(40, 'HARINERADELVALLE/', 'diapositiva1boboy.jpg', 19, 0),
(41, 'HARINERADELVALLE/', 'diapositiva2boboy.jpg', 19, 0),
(46, 'HARINERADELVALLE/', 'empacadoradoboy(3).jpg', 19, 0),
(47, 'HARINERADELVALLE/', 'empacadoradoboy(4).jpg', 19, 0),
(48, 'HARINERADELVALLE/', 'empacadoradoboy(5).jpg', 19, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `frecuencias`
--

CREATE TABLE `frecuencias` (
  `id_frecuencias` int NOT NULL,
  `descripcion` varchar(100) NOT NULL COMMENT 'Contiene el nombre de la frecuencia',
  `id_unidad` int DEFAULT '0',
  `abreviatura` varchar(10) DEFAULT NULL,
  `tipo` varchar(5) NOT NULL,
  `dias_horas` int NOT NULL DEFAULT '0',
  `activo` tinyint NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `frecuencias`
--

INSERT INTO `frecuencias` (`id_frecuencias`, `descripcion`, `id_unidad`, `abreviatura`, `tipo`, `dias_horas`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(3, 'Semanal', 5, 'Sem', 'Dias', 7, 1, '2017-10-03 02:04:05', 2),
(4, 'Quincenal', 5, 'Qui', 'Dias', 15, 1, '2017-10-03 02:04:05', 2),
(5, 'Mensual', 5, 'Men', 'Dias', 30, 1, '2017-10-03 02:04:05', 2),
(6, 'Bimestral', 5, 'Bim', 'Dias', 60, 1, '2017-10-03 02:04:05', 2),
(7, 'Trimestral', 5, 'Trim', 'Dias', 90, 1, '2017-10-03 02:04:05', 2),
(8, 'Semestral', 5, 'Semes', 'Dias', 180, 1, '2017-10-03 02:04:05', 2),
(9, 'Anual', 5, 'Anual', 'Dias', 365, 1, '2017-10-03 02:04:05', 2),
(10, 'Bi-anual', 5, 'Bian', 'Dias', 730, 1, '2017-10-03 02:04:05', 2),
(11, 'Predictiva', 7, 'Predic', 'Dias', 0, 1, '2017-10-03 02:04:05', 2),
(12, 'Diario', 5, 'Diario', 'Dias', 1, 1, '2017-10-03 02:04:05', 3),
(13, 'Anual-Predic', 5, 'Anual-Pred', 'Dias', 365, 1, '2017-11-26 21:15:55', 3),
(14, 'Tri-anual', 5, 'Trianual', 'Dias', 1095, 1, '2018-06-12 05:26:49', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `lubricantes`
--

CREATE TABLE `lubricantes` (
  `id_lubricantes` int NOT NULL,
  `descripcion` varchar(100) NOT NULL,
  `codigo_empresa` varchar(10) NOT NULL,
  `clase` varchar(10) NOT NULL,
  `tipo` varchar(15) NOT NULL,
  `categoria` varchar(4) NOT NULL,
  `marca` varchar(20) NOT NULL,
  `cod_clasificacion` int NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL,
  `figura` varchar(100) DEFAULT NULL,
  `color` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `lubricantes`
--

INSERT INTO `lubricantes` (`id_lubricantes`, `descripcion`, `codigo_empresa`, `clase`, `tipo`, `categoria`, `marca`, `cod_clasificacion`, `activo`, `fecha_registro`, `id_usuario`, `figura`, `color`) VALUES
(42, 'PURITY F2', '', 'Sintetico', 'Grasa', 'H1', 'PETRO CANADA', 11, 1, '2018-08-18 17:57:48', 2, NULL, NULL),
(43, 'OKS 371', '', 'Mineral', 'Aceite', 'H1', 'OKS', 5, 1, '2018-08-18 17:59:54', 2, NULL, NULL),
(44, 'PURITY FG EP GEAR FLUIDS', '', 'Mineral', 'Aceite', 'H1', 'PETRO CANADA', 7, 1, '2018-08-18 18:01:01', 2, NULL, NULL),
(45, 'MORLINA 10', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 15, 1, '2018-08-18 18:01:38', 2, NULL, NULL),
(46, 'MOBIL DTE 26', '', 'Mineral', 'Aceite', 'H2', 'MOBIL', 10, 1, '2018-08-18 18:02:35', 2, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mecanismos`
--

CREATE TABLE `mecanismos` (
  `id_mecanismos` int NOT NULL,
  `codigoempresa` varchar(20) DEFAULT NULL,
  `id_componente` int NOT NULL,
  `descripcion` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_spanish_ci NOT NULL,
  `tipos_lub` varchar(4) DEFAULT NULL COMMENT 'AG / A / G donde A es aceite y G es grasa',
  `consecutivo` int DEFAULT '0',
  `tempoperacion` int NOT NULL DEFAULT '0',
  `activo` tinyint NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL DEFAULT '0',
  `qr` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `mecanismos`
--

INSERT INTO `mecanismos` (`id_mecanismos`, `codigoempresa`, `id_componente`, `descripcion`, `tipos_lub`, `consecutivo`, `tempoperacion`, `activo`, `fecha_registro`, `id_usuario`, `qr`) VALUES
(1, '01', 1, 'Satelite', NULL, 10, 0, 1, '2018-08-18 17:54:50', 2, 0),
(2, '20', 1, 'Tornillo', NULL, 20, 0, 1, '2018-08-18 18:18:07', 2, 0),
(3, '30', 1, 'PiÃ±ones de Transmision de la Batidora', NULL, 30, 0, 1, '2018-08-18 18:20:05', 2, 0),
(4, '40', 2, 'Motorreductor transmision del tamizador', NULL, 40, 0, 1, '2018-08-18 18:23:51', 2, 0),
(5, '60', 2, 'Chumacera transmision del tamizador', NULL, 60, 0, 1, '2018-08-18 18:28:34', 2, 0),
(6, '70', 3, 'Unidad de mantenimiento', NULL, 70, 0, 1, '2018-08-18 18:30:31', 2, 0),
(7, '80', 4, 'Motorreductor agitador difusor de margarinas', NULL, 80, 0, 1, '2018-08-18 18:33:14', 2, 0),
(9, '100', 5, 'Motorreductor banda difusor margarinas', NULL, 100, 0, 1, '2018-08-18 18:43:49', 2, 0),
(10, '120', 6, 'Unidad de mantenimiento', NULL, 120, 0, 1, '2018-08-18 18:48:21', 2, 0),
(11, '130', 7, 'Guias de desplazamiento vertical', NULL, 130, 0, 1, '2018-08-18 18:50:06', 2, 0),
(12, '140', 8, 'Motorreductor 1 Rodillo de la tolva', NULL, 140, 0, 1, '2018-08-18 18:56:00', 2, 0),
(13, '160', 8, 'Motorreductor 2 Rodillo de la Tolva', NULL, 160, 0, 1, '2018-08-18 18:57:45', 2, 0),
(14, '180', 8, 'Motorreductor 3 Rodillo de la Tolva', NULL, 180, 0, 1, '2018-08-18 18:59:32', 2, 0),
(15, '200', 8, 'Transmision piÃ±on cadena rodillos de la tolva', NULL, 200, 0, 1, '2018-08-18 19:05:26', 2, 0),
(16, '210', 8, 'Motorreductor movimiento vertical', NULL, 210, 0, 1, '2018-08-18 19:06:31', 2, 0),
(17, '230', 8, 'Leva sistema movimiento vertical', NULL, 230, 0, 1, '2018-08-18 19:14:24', 2, 0),
(18, '240', 8, 'Husillos movimiento vertical', NULL, 240, 0, 1, '2018-08-18 19:15:48', 2, 0),
(19, '250', 8, 'Juntas cardanicas movimiento vertical', NULL, 250, 0, 1, '2018-08-18 19:17:15', 2, 0),
(20, '260', 8, 'Guias de desplazamiento vertical', NULL, 260, 0, 1, '2018-08-18 19:18:24', 2, 0),
(21, '270', 9, 'Motorreductor moviemiento vertical', NULL, 270, 0, 1, '2018-08-18 19:19:43', 2, 0),
(22, '290', 10, 'Motorreductor', NULL, 290, 0, 1, '2018-08-18 19:21:26', 2, 0),
(23, '310', 11, 'DepÃ³sito de aceite', NULL, 310, 0, 1, '2018-08-18 19:23:32', 2, 0),
(24, '320', 12, 'Unidad de mantenimiento', NULL, 320, 0, 1, '2018-08-18 19:25:53', 2, 0),
(25, '330', 13, 'Motorreductor', NULL, 330, 0, 1, '2018-08-18 19:26:59', 2, 0),
(26, '350', 14, 'Unidad de mantenimiento', NULL, 350, 0, 1, '2018-08-18 19:28:32', 2, 0),
(27, '360', 15, 'PiÃ±ones transmision laminadora', NULL, 360, 0, 1, '2018-08-18 19:30:00', 2, 0),
(31, '430', 17, 'Motorreductor 1', NULL, 430, 0, 1, '2018-08-18 19:35:51', 2, 0),
(32, '450', 17, 'Motorreductor 2', NULL, 450, 0, 1, '2018-08-18 19:37:10', 2, 0),
(33, '470', 17, 'Motorreductor 3', NULL, 470, 0, 1, '2018-08-18 19:38:29', 2, 0),
(34, '490', 17, 'PiÃ±ones transmision', NULL, 490, 0, 1, '2018-08-18 19:39:58', 2, 0),
(35, '500', 18, 'Mordazas', NULL, 500, 0, 1, '2018-08-18 19:41:12', 2, 0),
(36, '510', 18, 'Cadenas transmisiÃ³n banda de salida', NULL, 510, 0, 1, '2018-08-18 19:42:34', 2, 0),
(37, '520', 18, 'Juntas Cardanicas', NULL, 520, 0, 1, '2018-08-18 19:44:01', 2, 0),
(38, '530', 18, 'Cadena de la banda de barras', NULL, 530, 0, 1, '2018-08-18 19:46:57', 2, 0),
(39, '540', 19, 'Chumaceras', NULL, 540, 0, 1, '2018-08-18 19:48:31', 2, 0),
(40, '550', 19, 'Transmision piÃ±on-cadena', NULL, 550, 0, 1, '2018-08-18 19:49:50', 2, 0),
(41, '560', 19, 'Motorreductor', NULL, 560, 0, 1, '2018-08-18 19:52:19', 2, 0),
(42, '580', 20, 'Unidad de mantenimiento', NULL, 580, 0, 1, '2018-08-18 19:54:37', 2, 0),
(43, '590', 21, 'Motorreductor', NULL, 590, 0, 1, '2018-08-18 19:56:10', 2, 0),
(44, '610', 21, 'Chumaceras', NULL, 610, 0, 1, '2018-08-18 19:57:52', 2, 0),
(45, '620', 22, 'Chumacera ventilador', NULL, 620, 0, 1, '2018-08-18 19:58:52', 2, 0),
(46, '630', 22, 'Husillos de ajuste', NULL, 630, 0, 1, '2018-08-18 20:00:02', 2, 0),
(47, '640', 23, 'Chumacera ventilador', NULL, 640, 0, 1, '2018-08-18 20:01:06', 2, 0),
(48, '650', 23, 'Husillos de ajuste', NULL, 650, 0, 1, '2018-08-18 20:02:09', 2, 0),
(55, '500', 26, 'PIÃ‘ON DE SELLADO', NULL, 500, 0, 1, '2020-03-04 05:07:22', 0, 0),
(59, '1', 27, 'CADENA  DE TRANSPORTE', NULL, 0, 0, 1, '2020-03-05 00:54:21', 2, 0),
(60, '1', 25, 'PIÃ‘ONES DE TRASMISION MORDAZA', NULL, 0, 0, 1, '2020-03-05 01:13:40', 2, 0),
(61, '1', 25, 'PIÃ‘ON-CREMALLERA ELEVACION MORDAZA', NULL, 0, 0, 1, '2020-03-05 01:15:52', 2, 0),
(62, '1', 25, 'GUÃAS DEL SISTEMA DE DESEN -  BOBINADOR', NULL, 1, 0, 1, '2020-03-05 01:24:11', 2, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mec_met`
--

CREATE TABLE `mec_met` (
  `id_mec_met` int NOT NULL,
  `id_mecanismos` int NOT NULL,
  `id_metodos` int NOT NULL,
  `id_tareas` int NOT NULL,
  `id_frecuencias` int NOT NULL,
  `id_aplicacion` int NOT NULL DEFAULT '0',
  `minutos_ejecucion` int NOT NULL DEFAULT '0',
  `puntos` int NOT NULL DEFAULT '0',
  `id_unidad_cant` int NOT NULL DEFAULT '0',
  `id_simbologia` int NOT NULL DEFAULT '0',
  `cod_lubricante` int NOT NULL,
  `observaciones` varchar(150) DEFAULT NULL,
  `ultima_fecha_ejec` date DEFAULT NULL,
  `proxima_fecha_ejec` date DEFAULT NULL,
  `horas_acum_ult_prog` int NOT NULL DEFAULT '0',
  `horas_acum_prox_prog` int NOT NULL DEFAULT '0',
  `indnivel` varchar(2) DEFAULT NULL,
  `indnivel_Diametro` int NOT NULL DEFAULT '0',
  `indnivel_Longitud` int NOT NULL DEFAULT '0',
  `tuboventeo` varchar(2) DEFAULT NULL,
  `valvuladrenaje` varchar(2) DEFAULT NULL,
  `rotulolubaceite` varchar(2) DEFAULT NULL,
  `indtemp` varchar(2) DEFAULT NULL,
  `valvulatomamuestra` varchar(2) DEFAULT NULL,
  `valvulafiltracionaceite` varchar(2) DEFAULT NULL,
  `grasera` varchar(2) DEFAULT NULL,
  `tipograsera` varchar(10) DEFAULT NULL,
  `protectorplastico` varchar(2) DEFAULT NULL,
  `rotulolubgrasa` varchar(2) DEFAULT NULL,
  `tapondrenaje` varchar(2) DEFAULT NULL,
  `cantidad` decimal(10,1) NOT NULL DEFAULT '0.0',
  `fecha_registro` datetime DEFAULT NULL,
  `id_usuario` int NOT NULL DEFAULT '0',
  `id_migracion` int DEFAULT '0',
  `dias_ult` int NOT NULL DEFAULT '0',
  `dias_prox` int NOT NULL DEFAULT '0',
  `id_simbologia2` int NOT NULL DEFAULT '0',
  `rotulo` varchar(200) DEFAULT NULL,
  `id_tareas_alto_riesgo` int DEFAULT NULL,
  `ejecutar_en_parada` varchar(10) DEFAULT 'NO',
  `id_procedimiento` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `mec_met`
--

INSERT INTO `mec_met` (`id_mec_met`, `id_mecanismos`, `id_metodos`, `id_tareas`, `id_frecuencias`, `id_aplicacion`, `minutos_ejecucion`, `puntos`, `id_unidad_cant`, `id_simbologia`, `cod_lubricante`, `observaciones`, `ultima_fecha_ejec`, `proxima_fecha_ejec`, `horas_acum_ult_prog`, `horas_acum_prox_prog`, `indnivel`, `indnivel_Diametro`, `indnivel_Longitud`, `tuboventeo`, `valvuladrenaje`, `rotulolubaceite`, `indtemp`, `valvulatomamuestra`, `valvulafiltracionaceite`, `grasera`, `tipograsera`, `protectorplastico`, `rotulolubgrasa`, `tapondrenaje`, `cantidad`, `fecha_registro`, `id_usuario`, `id_migracion`, `dias_ult`, `dias_prox`, `id_simbologia2`, `rotulo`, `id_tareas_alto_riesgo`, `ejecutar_en_parada`, `id_procedimiento`) VALUES
(1, 1, 23, 8, 5, 23, 10, 1, 2, 112, 42, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(2, 3, 23, 8, 5, 23, 10, 4, 2, 112, 42, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(3, 2, 21, 4, 4, 7, 5, 1, 4, 110, 43, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(4, 4, 16, 9, 3, 9, 10, 1, 3, 108, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(5, 4, 16, 5, 9, 9, 30, 1, 3, 113, 44, '', '0000-00-00', '2019-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(6, 5, 23, 8, 5, 23, 10, 4, 2, 112, 42, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(7, 6, 13, 9, 3, 10, 10, 1, 4, 109, 45, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(8, 7, 16, 9, 3, 9, 10, 1, 3, 108, 44, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(10, 7, 16, 5, 9, 9, 30, 1, 3, 113, 44, '', '0000-00-00', '2019-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(11, 9, 16, 9, 3, 9, 10, 1, 3, 108, 44, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(12, 9, 16, 5, 9, 9, 30, 1, 3, 113, 44, '', '0000-00-00', '2019-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(13, 10, 13, 9, 3, 10, 10, 1, 4, 109, 45, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(14, 11, 21, 4, 4, 7, 5, 2, 4, 110, 43, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(15, 12, 16, 9, 3, 9, 10, 1, 3, 108, 44, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(16, 12, 16, 5, 9, 9, 30, 1, 3, 113, 44, '', '0000-00-00', '2019-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(17, 13, 16, 9, 3, 9, 10, 1, 3, 108, 44, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(18, 13, 16, 5, 9, 9, 30, 1, 3, 113, 44, '', '0000-00-00', '2019-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(19, 14, 16, 9, 3, 9, 10, 1, 3, 108, 44, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(20, 14, 16, 5, 9, 9, 30, 1, 3, 113, 44, '', '0000-00-00', '2019-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(23, 15, 21, 4, 4, 7, 5, 1, 4, 110, 43, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(24, 16, 16, 9, 3, 9, 10, 1, 3, 108, 44, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(25, 16, 16, 5, 9, 9, 30, 1, 3, 113, 44, '', '0000-00-00', '2019-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(26, 17, 21, 13, 5, 23, 10, 1, 2, 112, 42, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(27, 18, 21, 4, 4, 7, 5, 3, 4, 110, 43, '', '0000-00-00', '0018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(28, 19, 21, 4, 4, 7, 5, 1, 4, 110, 43, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(29, 20, 21, 4, 4, 7, 5, 2, 4, 110, 43, '0', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(30, 21, 16, 9, 3, 9, 10, 1, 3, 108, 44, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(31, 21, 16, 5, 9, 9, 30, 1, 3, 113, 44, '', '0000-00-00', '2019-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(32, 22, 16, 9, 3, 9, 10, 1, 3, 108, 44, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(33, 22, 16, 5, 9, 9, 30, 1, 3, 113, 44, '', '0000-00-00', '2019-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(35, 23, 12, 9, 5, 6, 10, 1, 3, 111, 46, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(36, 24, 13, 9, 3, 10, 10, 1, 4, 109, 45, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(37, 25, 16, 9, 3, 9, 10, 1, 3, 108, 44, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(38, 25, 16, 5, 9, 9, 30, 1, 3, 113, 44, '', '0000-00-00', '2019-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(39, 26, 13, 9, 3, 10, 10, 1, 4, 109, 45, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(40, 27, 21, 13, 5, 23, 10, 1, 2, 112, 42, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(47, 31, 16, 9, 3, 9, 10, 1, 3, 108, 44, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(48, 31, 16, 5, 9, 9, 30, 1, 3, 113, 44, '', '0000-00-00', '2019-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(49, 32, 16, 9, 3, 9, 10, 1, 3, 108, 44, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(50, 32, 16, 5, 9, 9, 1, 1, 3, 113, 44, '', '0000-00-00', '2019-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(51, 33, 16, 9, 3, 9, 10, 1, 3, 108, 44, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(52, 33, 16, 5, 9, 9, 30, 1, 3, 113, 44, '', '0000-00-00', '2019-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(53, 34, 21, 13, 5, 23, 10, 1, 2, 112, 42, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(54, 35, 21, 13, 5, 23, 10, 1, 2, 112, 42, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(55, 36, 21, 4, 4, 7, 5, 2, 4, 110, 43, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(56, 37, 21, 13, 5, 23, 10, 1, 2, 112, 42, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(57, 38, 21, 4, 4, 7, 5, 2, 4, 110, 43, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(58, 39, 23, 8, 5, 23, 10, 4, 2, 112, 42, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(59, 40, 21, 4, 4, 7, 5, 1, 4, 110, 43, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(60, 41, 16, 9, 3, 9, 10, 1, 3, 108, 44, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(61, 41, 16, 5, 9, 9, 30, 1, 3, 113, 44, '', '0000-00-00', '2019-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(62, 42, 13, 9, 3, 10, 10, 1, 4, 109, 45, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(63, 43, 16, 9, 3, 9, 10, 1, 3, 108, 44, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(64, 43, 16, 5, 9, 9, 30, 1, 3, 113, 44, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(65, 44, 23, 8, 5, 23, 10, 2, 2, 112, 42, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(66, 45, 23, 8, 5, 23, 10, 4, 2, 112, 42, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(67, 46, 21, 4, 4, 7, 5, 2, 4, 110, 43, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(68, 47, 23, 8, 5, 23, 10, 4, 2, 112, 42, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(69, 48, 21, 4, 4, 7, 5, 2, 4, 110, 43, '', '0000-00-00', '2018-08-15', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(72, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(73, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(81, 55, 21, 13, 4, 7, 10, 2, 4, 110, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(85, 59, 13, 4, 4, 7, 10, 1, 4, 110, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(86, 60, 21, 8, 5, 23, 5, 1, 2, 112, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(87, 61, 21, 8, 5, 23, 5, 1, 2, 112, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(88, 62, 13, 4, 4, 7, 2, 2, 4, 110, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(89, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(90, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(91, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(92, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(93, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(94, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `metodos`
--

CREATE TABLE `metodos` (
  `id_metodos` int NOT NULL,
  `tipo` varchar(11) NOT NULL,
  `mostrarencarta` tinyint NOT NULL COMMENT 'Define si muestra o no una carta',
  `descripcion` varchar(100) NOT NULL,
  `activo` tinyint NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `metodos`
--

INSERT INTO `metodos` (`id_metodos`, `tipo`, `mostrarencarta`, `descripcion`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(12, 'Preventivo', 1, 'Circulacion', 1, '2017-07-28 17:09:38', 2),
(13, 'Preventivo', 1, 'Gota a gota', 1, '2017-07-28 17:09:38', 2),
(15, 'Preventivo', 1, 'Inmersion', 1, '2017-07-28 17:09:38', 2),
(16, 'Preventivo', 1, 'Salpique', 1, '2017-07-28 17:09:38', 2),
(17, 'Preventivo', 1, 'Salpique y circulacion', 1, '2017-07-28 17:09:38', 2),
(18, 'Preventivo', 1, 'Sellado', 1, '2017-07-01 12:00:00', 2),
(20, 'Preventivo', 1, 'Spray', 1, '2017-08-04 12:00:00', 2),
(21, 'Preventivo', 1, 'A perdida', 1, '2017-08-04 12:00:00', 2),
(22, 'Preventivo', 1, 'Grasa empacada', 1, '2017-08-04 12:00:00', 2),
(23, 'Preventivo', 1, 'Grasera', 1, '2017-08-04 12:00:00', 2),
(24, 'Preventivo', 1, 'Vaso de lubricacion', 1, '2018-04-22 19:19:51', 2),
(25, 'Predictivo', 1, 'Sin lubricacion', 1, '2018-04-22 19:45:56', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ot`
--

CREATE TABLE `ot` (
  `id_ot` int NOT NULL,
  `id_planta` int NOT NULL,
  `fecha_inicial` date DEFAULT NULL,
  `fecha_final` date DEFAULT NULL,
  `fecha_cierre` date NOT NULL,
  `observacion_inicial` varchar(255) DEFAULT NULL,
  `observacion_final` varchar(255) DEFAULT NULL,
  `id_usuario_incial` int DEFAULT NULL,
  `id_usuario_final` int NOT NULL,
  `fecha_registro_inical` date DEFAULT NULL,
  `fecha_registro_final` date DEFAULT NULL,
  `estado` tinyint DEFAULT NULL,
  `tipo` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ot_detalle`
--

CREATE TABLE `ot_detalle` (
  `id_detalle` int NOT NULL,
  `id_ot` int DEFAULT NULL,
  `id_mecanismos` int DEFAULT NULL,
  `id_metodos` int DEFAULT NULL,
  `id_tareas` int DEFAULT NULL,
  `id_lubricante` int DEFAULT NULL,
  `id_frecuencias` int DEFAULT NULL,
  `codunidad_frec` int NOT NULL,
  `puntos` int DEFAULT NULL,
  `cantidad` int DEFAULT NULL,
  `codunidad_cant` int DEFAULT NULL,
  `cantidad_real` int DEFAULT NULL,
  `codunidad_cant_real` int DEFAULT NULL,
  `fecha_prog` date DEFAULT NULL,
  `fecha_real` date DEFAULT NULL,
  `ejecutado` tinyint DEFAULT NULL,
  `observaciones_prog` varchar(255) DEFAULT NULL,
  `observaciones_ejec` varchar(255) DEFAULT NULL,
  `minutos_ejec_prog` int NOT NULL,
  `minutos_ejec_real` int NOT NULL,
  `editado` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COMMENT='Guarda  el detalle de cada orden de trabajo ot';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `parametros`
--

CREATE TABLE `parametros` (
  `id_parametro` int NOT NULL,
  `empresa` varchar(255) DEFAULT NULL,
  `ruta` varchar(255) NOT NULL,
  `lubrimaq` tinyint DEFAULT '0',
  `activo` tinyint DEFAULT '0',
  `rutas_dependencia` tinyint DEFAULT '0'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `parametros`
--

INSERT INTO `parametros` (`id_parametro`, `empresa`, `ruta`, `lubrimaq`, `activo`, `rutas_dependencia`) VALUES
(1, 'HARINERADELVALLE', 'cartas_harineradelvalle', 0, 1, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `plantas`
--

CREATE TABLE `plantas` (
  `id_planta` int NOT NULL,
  `descripcion` varchar(100) NOT NULL,
  `codigo_empresa` varchar(4) DEFAULT NULL,
  `consecutivo` int DEFAULT '0',
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL,
  `ubicacion` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `plantas`
--

INSERT INTO `plantas` (`id_planta`, `descripcion`, `codigo_empresa`, `consecutivo`, `activo`, `fecha_registro`, `id_usuario`, `ubicacion`) VALUES
(1, 'Mama-ia', 'MI', 1, 1, '2018-08-18 16:40:34', 2, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `procedimientos`
--

CREATE TABLE `procedimientos` (
  `id_procedimiento` int NOT NULL,
  `descripcion` varchar(255) NOT NULL,
  `codigo_procedimiento` varchar(255) DEFAULT NULL,
  `archivo` varchar(255) DEFAULT NULL,
  `activo` tinyint NOT NULL DEFAULT '1' COMMENT 'Indica si fue eliminado por e usuario',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `procedimientos_tareas`
--

CREATE TABLE `procedimientos_tareas` (
  `id_procedimientos_tareas` int NOT NULL,
  `id_tareas` int NOT NULL,
  `descripcion` varchar(100) NOT NULL,
  `orden` int NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rutas`
--

CREATE TABLE `rutas` (
  `id_rutas` int NOT NULL,
  `codigo_ruta` varchar(255) NOT NULL,
  `descripcion` varchar(255) NOT NULL,
  `activo` tinyint NOT NULL DEFAULT '1' COMMENT 'Indica si fue eliminado por e usuario',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rutas_componentes`
--

CREATE TABLE `rutas_componentes` (
  `id_rc` int NOT NULL,
  `id_rutas` int NOT NULL,
  `id_componentes` int NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `secciones`
--

CREATE TABLE `secciones` (
  `id_secciones` int NOT NULL,
  `id_planta` int NOT NULL,
  `descripcion` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_spanish_ci NOT NULL,
  `codigo_empresa` varchar(10) DEFAULT NULL,
  `consecutivo` int DEFAULT '0',
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `secciones`
--

INSERT INTO `secciones` (`id_secciones`, `id_planta`, `descripcion`, `codigo_empresa`, `consecutivo`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(1, 1, 'ELABORACION', 'MI', 10, 1, '2018-08-18 16:46:27', 2),
(2, 1, 'HORNOS', 'MI', 20, 1, '2018-08-18 16:46:41', 2),
(3, 1, 'EMPAQUE', 'MI', 30, 1, '2018-08-18 16:47:03', 2),
(4, 1, 'SERVICIOS', 'MI', 40, 1, '2018-08-18 16:47:13', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `simbologia`
--

CREATE TABLE `simbologia` (
  `id_simbologia` int NOT NULL,
  `id_frecuencia` int NOT NULL,
  `id_aplicacion` int NOT NULL,
  `id_lubricante` int NOT NULL,
  `descripcion` varchar(100) NOT NULL,
  `ruta` varchar(100) NOT NULL,
  `categoria` varchar(4) NOT NULL,
  `clase` varchar(10) NOT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COMMENT='tabla que contiene datos para el manejo de la simbología';

--
-- Volcado de datos para la tabla `simbologia`
--

INSERT INTO `simbologia` (`id_simbologia`, `id_frecuencia`, `id_aplicacion`, `id_lubricante`, `descripcion`, `ruta`, `categoria`, `clase`, `fecha_registro`, `id_usuario`, `activo`) VALUES
(108, 3, 9, 44, 'Semanal_Amarillo_ROJO_Cuadrado_GRIS OSCURO_ISO 320.png', 'HARINERADELVALLE/imagenes/rotulos/', '', '', '2020-03-14 20:00:21', 2, 1),
(109, 3, 10, 45, 'Semanal_Amarillo_MORADO OSCURO_Circulo_MARRON_ISO 10.png', 'HARINERADELVALLE/imagenes/rotulos/', '', '', '2020-03-14 20:00:21', 2, 1),
(110, 4, 7, 43, 'Quincenal_Amarillo_NEGRO_Cuadrado_AZUL OSCURO_ISO 15.png', 'HARINERADELVALLE/imagenes/rotulos/', '', '', '2020-03-14 20:00:21', 2, 1),
(111, 5, 6, 46, 'Mensual_Amarillo_VERDE CLARO_Circulo_ROJO_ISO 68.png', 'HARINERADELVALLE/imagenes/rotulos/', '', '', '2020-03-14 20:00:21', 2, 1),
(112, 5, 23, 42, 'Mensual_Azul_VERDE OSCURO_Cuadrado_BLANCO_NLGI 2.png', 'HARINERADELVALLE/imagenes/rotulos/', '', '', '2020-03-14 20:00:21', 2, 1),
(113, 9, 9, 44, 'Anual_Amarillo_ROJO_Cuadrado_GRIS OSCURO_ISO 320.png', 'HARINERADELVALLE/imagenes/rotulos/', '', '', '2020-03-14 20:00:21', 2, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tareas`
--

CREATE TABLE `tareas` (
  `id_tareas` int NOT NULL,
  `descripcion` varchar(30) NOT NULL,
  `activo` tinyint NOT NULL DEFAULT '1' COMMENT 'Indica si fue eliminado por e usuario',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `tareas`
--

INSERT INTO `tareas` (`id_tareas`, `descripcion`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(4, 'Aplicar aceite', 1, '2017-07-28 00:52:26', 2),
(5, 'Cambiar aceite', 1, '2017-07-28 00:52:39', 2),
(8, 'Reengrasar', 1, '2017-08-04 20:07:17', 2),
(9, 'Revisar nivel', 1, '2017-07-28 00:53:53', 2),
(10, 'Tomar muestra', 1, '2017-07-28 00:54:26', 2),
(11, 'Aplicar lubricante', 1, '2017-08-04 20:08:06', 2),
(12, 'Cambiar grasa', 1, '2017-08-14 12:00:00', 2),
(13, 'Aplicar grasa', 1, '2017-08-14 12:00:00', 2),
(14, 'Chequear Nivel (Operacion)', 1, '2017-09-01 23:33:33', 3),
(15, 'Revisar estado del aceite', 1, '2018-02-10 18:56:47', 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tareas_alto_riesgo`
--

CREATE TABLE `tareas_alto_riesgo` (
  `id_tareas_alto_riesgo` int NOT NULL,
  `codigo_tarea` varchar(255) NOT NULL,
  `descripcion` varchar(255) NOT NULL,
  `activo` tinyint NOT NULL DEFAULT '1' COMMENT 'Indica si fue eliminado por e usuario',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_usuario`
--

CREATE TABLE `tipo_usuario` (
  `id_tipo_usuario` int NOT NULL,
  `descripcion` varchar(120) NOT NULL,
  `activo` int NOT NULL DEFAULT '1',
  `fecharegistro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `tipo_usuario`
--

INSERT INTO `tipo_usuario` (`id_tipo_usuario`, `descripcion`, `activo`, `fecharegistro`, `id_usuario`) VALUES
(0, 'Usuario Final', 1, '2018-06-06 00:55:01', 0),
(1, 'Propietario', 1, '2018-06-06 00:55:01', 0),
(2, 'Administrador', 1, '2018-06-06 00:55:01', 0),
(3, 'Consulta', 1, '2018-05-18 08:31:31', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tpm_paginacion_carta`
--

CREATE TABLE `tpm_paginacion_carta` (
  `id_usuario` int NOT NULL DEFAULT '0',
  `id_equipos` int NOT NULL DEFAULT '0',
  `pagina` int NOT NULL DEFAULT '0'
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `unidades`
--

CREATE TABLE `unidades` (
  `id_unidades` int NOT NULL,
  `descripcion` varchar(15) NOT NULL,
  `abreviatura` varchar(10) NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `unidades`
--

INSERT INTO `unidades` (`id_unidades`, `descripcion`, `abreviatura`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(1, 'Galones', 'Gal', 1, '2017-07-28 02:04:57', 2),
(2, 'Gramos', 'Gr', 1, '2017-07-28 02:05:13', 2),
(3, 'Litros', 'Lt', 1, '2017-08-05 19:19:14', 2),
(4, 'Mililitro', 'Ml', 1, '2017-08-05 12:00:00', 2),
(5, 'Dias', 'Dias', 1, '2017-08-05 12:00:00', 2),
(6, 'Horas', 'Horas', 1, '2017-08-05 12:00:00', 2),
(7, 'Predictiva', 'Predic.', 1, '2017-08-23 12:00:00', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `upload_file`
--

CREATE TABLE `upload_file` (
  `id_upload_file` int NOT NULL,
  `FILE` varchar(250) DEFAULT NULL,
  `TRANSFERIR` int DEFAULT '0',
  `INVALIDAR` int DEFAULT NULL,
  `DATOSVALIDOOS` int DEFAULT '0',
  `DATOSINVALIDOS` int DEFAULT '0',
  `ESTADO` varchar(250) DEFAULT 'A' COMMENT 'A',
  `CREADO` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int NOT NULL,
  `id_facebook` varchar(100) CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `tipo_usuario` int NOT NULL DEFAULT '1',
  `email` varchar(200) CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `nombres` varchar(200) CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `apellidos` varchar(200) CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `tipo_documento` int DEFAULT NULL,
  `numero_documento` varchar(20) CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `telefono` varchar(20) CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `pass` varchar(100) CHARACTER SET latin1 COLLATE latin1_spanish_ci DEFAULT NULL,
  `fecha_registro` date DEFAULT NULL,
  `pais` int DEFAULT NULL,
  `ciudad` int DEFAULT NULL,
  `activo` int DEFAULT '1',
  `foto` int DEFAULT '0' COMMENT '1: Foto Local, 2: Foto Face, 0: Sin Foto',
  `fecha_recordar` datetime NOT NULL COMMENT 'fecha en la que solicito reseteo de contraseña',
  `codigo_reseteo` varchar(100) CHARACTER SET latin1 COLLATE latin1_spanish_ci NOT NULL COMMENT 'Código único generado para el reseteo de la contraseña.',
  `duenocliente` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `id_facebook`, `tipo_usuario`, `email`, `nombres`, `apellidos`, `tipo_documento`, `numero_documento`, `telefono`, `pass`, `fecha_registro`, `pais`, `ciudad`, `activo`, `foto`, `fecha_recordar`, `codigo_reseteo`, `duenocliente`) VALUES
(1, NULL, 1, 'amartinezgomez@hotmail.com', 'Agustin', 'Martinez Gomez', 1, '91257236', '0', 'e10adc3949ba59abbe56e057f20f883e', '0000-00-00', 0, 0, 1, 0, '0000-00-00 00:00:00', '', 1),
(2, NULL, 2, 'confiabilidad1@ingenierosdelubricacion.com', 'Nueva', 'Empresa', 1, '0', '0', 'e10adc3949ba59abbe56e057f20f883e', '0000-00-00', 0, 0, 1, 0, '0000-00-00 00:00:00', '', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios_parametros`
--

CREATE TABLE `usuarios_parametros` (
  `id_parametro` int DEFAULT NULL,
  `id_usuario` int DEFAULT NULL,
  `lubrimaq` int DEFAULT NULL,
  `duenocliente` int DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `aplicaciones_lub`
--
ALTER TABLE `aplicaciones_lub`
  ADD PRIMARY KEY (`id_aplicacion`),
  ADD KEY `color` (`id_colores`);

--
-- Indices de la tabla `clasificaciones`
--
ALTER TABLE `clasificaciones`
  ADD PRIMARY KEY (`id_clasificaciones`),
  ADD KEY `color` (`id_colores`);

--
-- Indices de la tabla `colores`
--
ALTER TABLE `colores`
  ADD PRIMARY KEY (`id_colores`);

--
-- Indices de la tabla `componentes`
--
ALTER TABLE `componentes`
  ADD PRIMARY KEY (`id_componentes`),
  ADD KEY `equipo` (`id_equipos`);

--
-- Indices de la tabla `empresas`
--
ALTER TABLE `empresas`
  ADD PRIMARY KEY (`id_empresa`);

--
-- Indices de la tabla `equipos`
--
ALTER TABLE `equipos`
  ADD PRIMARY KEY (`id_equipos`),
  ADD KEY `seccion` (`id_secciones`);

--
-- Indices de la tabla `equipos_imagen`
--
ALTER TABLE `equipos_imagen`
  ADD PRIMARY KEY (`id_equipo_imagen`),
  ADD KEY `equipo` (`id_equipos`);

--
-- Indices de la tabla `frecuencias`
--
ALTER TABLE `frecuencias`
  ADD PRIMARY KEY (`id_frecuencias`),
  ADD KEY `unidad` (`id_unidad`);

--
-- Indices de la tabla `lubricantes`
--
ALTER TABLE `lubricantes`
  ADD PRIMARY KEY (`id_lubricantes`),
  ADD KEY `clasificacion` (`cod_clasificacion`);

--
-- Indices de la tabla `mecanismos`
--
ALTER TABLE `mecanismos`
  ADD PRIMARY KEY (`id_mecanismos`),
  ADD KEY `Componente` (`id_componente`);

--
-- Indices de la tabla `mec_met`
--
ALTER TABLE `mec_met`
  ADD PRIMARY KEY (`id_mec_met`),
  ADD KEY `mec_met_ibfk_1` (`id_mecanismos`),
  ADD KEY `metodo` (`id_metodos`),
  ADD KEY `tarea` (`id_tareas`),
  ADD KEY `frecuencia` (`id_frecuencias`),
  ADD KEY `aplicacion` (`id_aplicacion`),
  ADD KEY `unidad` (`id_unidad_cant`),
  ADD KEY `lubricante` (`cod_lubricante`),
  ADD KEY `simbologia` (`id_simbologia`);

--
-- Indices de la tabla `metodos`
--
ALTER TABLE `metodos`
  ADD UNIQUE KEY `id_metodos` (`id_metodos`);

--
-- Indices de la tabla `ot`
--
ALTER TABLE `ot`
  ADD PRIMARY KEY (`id_ot`);

--
-- Indices de la tabla `ot_detalle`
--
ALTER TABLE `ot_detalle`
  ADD PRIMARY KEY (`id_detalle`),
  ADD KEY `ot` (`id_ot`),
  ADD KEY `mecanismo` (`id_mecanismos`),
  ADD KEY `metodo` (`id_metodos`),
  ADD KEY `tarea` (`id_tareas`),
  ADD KEY `lubricante` (`id_lubricante`),
  ADD KEY `frecuencia` (`id_frecuencias`),
  ADD KEY `unidad_frec` (`codunidad_frec`),
  ADD KEY `unidad_cant` (`codunidad_cant`),
  ADD KEY `unidad_cant_real` (`codunidad_cant_real`);

--
-- Indices de la tabla `parametros`
--
ALTER TABLE `parametros`
  ADD PRIMARY KEY (`id_parametro`);

--
-- Indices de la tabla `plantas`
--
ALTER TABLE `plantas`
  ADD PRIMARY KEY (`id_planta`);

--
-- Indices de la tabla `procedimientos`
--
ALTER TABLE `procedimientos`
  ADD PRIMARY KEY (`id_procedimiento`);

--
-- Indices de la tabla `procedimientos_tareas`
--
ALTER TABLE `procedimientos_tareas`
  ADD PRIMARY KEY (`id_procedimientos_tareas`),
  ADD KEY `tarea` (`id_tareas`);

--
-- Indices de la tabla `rutas`
--
ALTER TABLE `rutas`
  ADD PRIMARY KEY (`id_rutas`);

--
-- Indices de la tabla `rutas_componentes`
--
ALTER TABLE `rutas_componentes`
  ADD PRIMARY KEY (`id_rc`);

--
-- Indices de la tabla `secciones`
--
ALTER TABLE `secciones`
  ADD PRIMARY KEY (`id_secciones`),
  ADD KEY `planta` (`id_planta`);

--
-- Indices de la tabla `simbologia`
--
ALTER TABLE `simbologia`
  ADD PRIMARY KEY (`id_simbologia`),
  ADD KEY `frecuencia` (`id_frecuencia`),
  ADD KEY `aplicacion` (`id_aplicacion`),
  ADD KEY `clasificacion` (`id_lubricante`);

--
-- Indices de la tabla `tareas`
--
ALTER TABLE `tareas`
  ADD PRIMARY KEY (`id_tareas`);

--
-- Indices de la tabla `tareas_alto_riesgo`
--
ALTER TABLE `tareas_alto_riesgo`
  ADD PRIMARY KEY (`id_tareas_alto_riesgo`);

--
-- Indices de la tabla `tipo_usuario`
--
ALTER TABLE `tipo_usuario`
  ADD PRIMARY KEY (`id_tipo_usuario`);

--
-- Indices de la tabla `unidades`
--
ALTER TABLE `unidades`
  ADD PRIMARY KEY (`id_unidades`);

--
-- Indices de la tabla `upload_file`
--
ALTER TABLE `upload_file`
  ADD PRIMARY KEY (`id_upload_file`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `aplicaciones_lub`
--
ALTER TABLE `aplicaciones_lub`
  MODIFY `id_aplicacion` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT de la tabla `clasificaciones`
--
ALTER TABLE `clasificaciones`
  MODIFY `id_clasificaciones` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `colores`
--
ALTER TABLE `colores`
  MODIFY `id_colores` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `componentes`
--
ALTER TABLE `componentes`
  MODIFY `id_componentes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT de la tabla `empresas`
--
ALTER TABLE `empresas`
  MODIFY `id_empresa` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `equipos`
--
ALTER TABLE `equipos`
  MODIFY `id_equipos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT de la tabla `equipos_imagen`
--
ALTER TABLE `equipos_imagen`
  MODIFY `id_equipo_imagen` int NOT NULL AUTO_INCREMENT COMMENT 'codigo imagen', AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT de la tabla `frecuencias`
--
ALTER TABLE `frecuencias`
  MODIFY `id_frecuencias` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `lubricantes`
--
ALTER TABLE `lubricantes`
  MODIFY `id_lubricantes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT de la tabla `mecanismos`
--
ALTER TABLE `mecanismos`
  MODIFY `id_mecanismos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT de la tabla `mec_met`
--
ALTER TABLE `mec_met`
  MODIFY `id_mec_met` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=95;

--
-- AUTO_INCREMENT de la tabla `metodos`
--
ALTER TABLE `metodos`
  MODIFY `id_metodos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `ot`
--
ALTER TABLE `ot`
  MODIFY `id_ot` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `ot_detalle`
--
ALTER TABLE `ot_detalle`
  MODIFY `id_detalle` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `parametros`
--
ALTER TABLE `parametros`
  MODIFY `id_parametro` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `plantas`
--
ALTER TABLE `plantas`
  MODIFY `id_planta` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `procedimientos`
--
ALTER TABLE `procedimientos`
  MODIFY `id_procedimiento` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `procedimientos_tareas`
--
ALTER TABLE `procedimientos_tareas`
  MODIFY `id_procedimientos_tareas` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `rutas`
--
ALTER TABLE `rutas`
  MODIFY `id_rutas` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `rutas_componentes`
--
ALTER TABLE `rutas_componentes`
  MODIFY `id_rc` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `secciones`
--
ALTER TABLE `secciones`
  MODIFY `id_secciones` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `simbologia`
--
ALTER TABLE `simbologia`
  MODIFY `id_simbologia` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=114;

--
-- AUTO_INCREMENT de la tabla `tareas`
--
ALTER TABLE `tareas`
  MODIFY `id_tareas` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `tareas_alto_riesgo`
--
ALTER TABLE `tareas_alto_riesgo`
  MODIFY `id_tareas_alto_riesgo` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `unidades`
--
ALTER TABLE `unidades`
  MODIFY `id_unidades` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `upload_file`
--
ALTER TABLE `upload_file`
  MODIFY `id_upload_file` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
