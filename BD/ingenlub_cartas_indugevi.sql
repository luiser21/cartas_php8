-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 03-02-2025 a las 21:52:25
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
-- Base de datos: `ingenlub_cartas_indugevi`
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
(1, 1, 'CONVEYER', '0', 1, NULL, 0, 1, '2024-02-05 18:21:50', 0),
(2, 1, 'TRANSMISION', '0', 2, NULL, 0, 1, '2024-02-05 18:21:50', 0),
(3, 1, 'BOMBA', '0', 3, NULL, 0, 1, '2024-02-05 18:21:50', 0),
(4, 2, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:50', 0),
(5, 2, 'DRENAJE', '0', 2, NULL, 0, 1, '2024-02-05 18:21:50', 0),
(6, 2, 'BOMBA', '0', 3, NULL, 0, 1, '2024-02-05 18:21:50', 0),
(7, 3, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:50', 0),
(8, 3, 'VALVULAS', '0', 2, NULL, 0, 1, '2024-02-05 18:21:50', 0),
(9, 4, 'TRANSMISION', '0', 3, NULL, 0, 1, '2024-02-05 18:21:50', 0),
(10, 4, 'BOMBA', '0', 4, NULL, 0, 1, '2024-02-05 18:21:50', 0),
(11, 4, 'VALVULAS', '0', 5, NULL, 0, 1, '2024-02-05 18:21:50', 0),
(12, 5, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:50', 0),
(13, 5, 'BOMBA', '0', 2, NULL, 0, 1, '2024-02-05 18:21:50', 0),
(14, 5, 'VALVULAS', '0', 3, NULL, 0, 1, '2024-02-05 18:21:50', 0),
(15, 6, 'TRANSMISION', '0', 4, NULL, 0, 1, '2024-02-05 18:21:50', 0),
(16, 7, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:50', 0),
(17, 8, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:50', 0),
(18, 8, 'SISTEMA HIDRAULICO', '0', 2, NULL, 0, 1, '2024-02-05 18:21:50', 0),
(19, 9, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(20, 9, 'TUBERIA', '0', 2, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(21, 10, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(22, 10, 'TUBERIA', '0', 2, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(23, 11, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(24, 11, 'BOMBA A MP4', '0', 2, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(25, 11, 'BOMBA A MP5', '0', 3, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(26, 12, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(27, 12, 'BOMBA', '0', 2, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(28, 13, 'BOMBA', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(29, 14, 'BOMBA', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(30, 15, 'BOMBA', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(31, 16, 'BOMBA', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(32, 17, 'BOMBA', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(33, 18, 'BOMBA', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(34, 19, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(35, 19, 'VALVULAS', '0', 2, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(36, 20, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(37, 20, 'VALVULAS', '0', 2, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(38, 21, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(39, 21, 'VALVULAS', '0', 2, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(40, 22, 'SISTEMA HIDRAULICO', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(41, 23, 'GUILLOTINA', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(42, 24, 'VALVULAS HDC', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(43, 25, 'BOMBA', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(44, 26, 'BOMBA', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(45, 27, 'BOMBA', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(46, 28, 'MOTOR', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(47, 28, 'BOMBA', '0', 2, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(48, 29, 'BOMBA', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(49, 30, 'MOTOR', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(50, 30, 'BOMBA', '0', 2, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(51, 31, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(52, 31, 'BOMBA', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(53, 32, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(54, 33, 'MOTOR', '0', 2, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(55, 33, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(56, 34, 'BOMBA', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(57, 35, 'RODILLO COUCH', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(58, 35, 'RODILLOS DE TRANSPORTE', '0', 2, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(59, 35, 'TENSOR RODILLOS DE TRANSPORTE ENTRADA', '0', 3, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(60, 35, 'TENSOR RODILLOS DE TRANSPORTE SALIDA', '0', 4, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(61, 35, 'RODILLO DE PECHO', '0', 5, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(62, 36, 'RODILLOS DE TRANSPORTE', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(63, 36, 'RODILLO PRENSA SUPERIOR', '0', 2, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(64, 36, 'MOTOR', '0', 3, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(65, 36, 'REDUCTOR', '0', 4, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(66, 36, 'RODILLO PRENSA INFERIOR', '0', 5, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(67, 37, 'RODILLOS DE TRANSPORTE', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(68, 37, 'RODILLO PRENSA SUPERIOR', '0', 2, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(69, 37, 'TRANSMISION', '0', 3, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(70, 37, 'RODILLO PRENSA INFERIOR', '0', 4, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(71, 37, 'SISTEMA NEUMATICO', '0', 5, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(72, 38, 'RODILLOS DE TRANSPORTE', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(73, 38, 'TRANSMISION', '0', 2, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(74, 38, 'RODILLO PRENSA SUPERIOR', '0', 3, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(75, 38, 'RODILLO PRENSA INFERIOR', '0', 4, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(76, 39, 'BOMBA', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(77, 40, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(78, 41, 'BOMBA', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(79, 42, 'BOMBA DE VACIO', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(80, 43, 'MOTOR', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(81, 43, 'BOMBA DE VACIO', '0', 2, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(82, 44, 'MOTOR', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(83, 44, 'BOMBA DE VACIO', '0', 2, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(84, 45, 'MOTOR', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(85, 45, 'BOMBA DE VACIO', '0', 2, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(86, 46, 'BOMBA', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(87, 47, 'BOMBA', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(88, 48, 'RODILLOS TRANSPORTADORES ENTRADA', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(89, 48, 'LIMPIADOR', '0', 2, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(90, 48, 'TRANSMISION ENTRADA', '0', 3, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(91, 48, 'TRANSMISION SALIDA', '0', 4, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(92, 48, 'RODILLOS PEQUEÃ‘OS SECADOR 1', '0', 5, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(93, 48, 'SECADOR 2', '0', 7, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(94, 48, 'SECADOR 3', '0', 8, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(95, 48, 'RODILLOS PEQUEÃ‘OS SECADORES 2 Y 3', '0', 9, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(96, 48, 'SECADOR 4', '0', 10, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(97, 48, 'SECADOR 5', '0', 11, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(98, 48, 'RODILLOS PEQUEÃ‘OS SECADORES 4 Y 5', '0', 12, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(99, 48, 'SECADOR 6', '0', 13, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(100, 48, 'SECADOR 7', '0', 14, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(101, 48, 'RODILLOS PEQUEÃ‘OS SECADORES 6 Y 7', '0', 15, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(102, 48, 'SECADOR 8', '0', 16, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(103, 48, 'SECADOR 9', '0', 17, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(104, 48, 'RODILLOS PEQUEÃ‘OS SECADORES 8 Y 9', '0', 18, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(105, 48, 'SECADOR 10', '0', 19, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(106, 48, 'SECADOR 11', '0', 20, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(107, 48, 'RODILLOS PEQUEÃ‘OS SECADORES 10 Y 11', '0', 21, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(108, 48, 'SECADOR 12', '0', 22, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(109, 48, 'SECADOR 13', '0', 23, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(110, 48, 'RODILLOS PEQUEÃ‘OS SECADORES 12 Y 13', '0', 24, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(111, 48, 'SECADOR 14', '0', 25, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(112, 48, 'SECADOR 15', '0', 26, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(113, 48, 'RODILLOS PEQUEÃ‘OS SECADORES 14 Y 15', '0', 27, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(114, 48, 'SECADOR 16', '0', 28, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(115, 48, 'SECADOR 17', '0', 29, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(116, 48, 'RODILLOS PEQUEÃ‘OS SECADORES 16 Y 17', '0', 30, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(117, 48, 'SECADOR 18', '0', 31, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(118, 48, 'SECADOR 19', '0', 32, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(119, 48, 'RODILLOS PEQUEÃ‘OS SECADORES 18 Y 19', '0', 33, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(120, 48, 'SECADOR 20', '0', 34, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(121, 48, 'SECADOR 21', '0', 35, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(122, 48, 'RODILLOS PEQUEÃ‘OS SECADORES 20 Y 21', '0', 36, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(123, 48, 'SECADOR 22', '0', 37, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(124, 48, 'SECADOR 23', '0', 38, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(125, 48, 'RODILLOS PEQUEÃ‘OS SECADORES 22 Y 23', '0', 39, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(126, 48, 'SECADOR 24', '0', 40, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(127, 48, 'SECADOR 25', '0', 41, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(128, 48, 'RODILLOS PEQUEÃ‘OS SECADORES 24 Y 25', '0', 42, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(129, 48, 'SECADOR 26', '0', 43, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(130, 48, 'SECADOR 27', '0', 44, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(131, 48, 'RODILLOS PEQUEÃ‘OS SECADORES 26 Y 27', '0', 45, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(132, 48, 'SECADOR 28', '0', 46, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(133, 48, 'RODILLOS PEQUEÃ‘OS SALIDA', '0', 47, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(134, 48, 'RIATA', '0', 48, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(135, 49, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(136, 50, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(137, 50, 'CAMBIO ROLLO', '0', 2, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(138, 50, 'RODILLO CUCHILLA', '0', 3, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(139, 51, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(140, 52, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(141, 52, 'RODILLO MOVIL ENTRADA', '0', 2, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(142, 52, 'RODILLOS ALIMENTADORES', '0', 3, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(143, 52, 'ALTURA', '0', 4, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(144, 52, 'RODILLO ENROLLADOR', '0', 5, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(145, 53, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(146, 54, 'SISTEMA HIDRAULICO', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(147, 55, 'BANDA EXTRACTORA DE CENIZA', '0', 1, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(148, 55, 'PARRILLA VIAJERA 1', '0', 2, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(149, 55, 'PARRILLA VIAJERA 2', '0', 3, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(150, 55, 'COMPUERTA ALIMENTACION DE CARBON PARRILLA VIAJERA 1', '0', 4, NULL, 0, 1, '2024-02-05 18:21:51', 0),
(151, 55, 'COMPUERTA ALIMENTACION DE CARBON PARRILLA VIAJERA 2', '0', 5, NULL, 0, 1, '2024-02-05 18:21:52', 0),
(152, 56, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:52', 0),
(153, 57, 'BOMBA 1', '0', 1, NULL, 0, 1, '2024-02-05 18:21:52', 0),
(154, 57, 'BOMBA 2', '0', 2, NULL, 0, 1, '2024-02-05 18:21:52', 0),
(155, 58, 'DESENROLLADO', '0', 1, NULL, 0, 1, '2024-02-05 18:21:52', 0),
(156, 58, 'BRAZOS DESENROLLADO', '0', 2, NULL, 0, 1, '2024-02-05 18:21:52', 0),
(157, 58, 'ENROLLADO 1', '0', 3, NULL, 0, 1, '2024-02-05 18:21:52', 0),
(158, 58, 'ENROLLADO 2', '0', 4, NULL, 0, 1, '2024-02-05 18:21:52', 0),
(159, 59, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 18:21:52', 0),
(160, 59, 'BOMBA', '0', 2, NULL, 0, 1, '2024-02-05 18:21:52', 0),
(161, 60, 'BOMBA', '0', 1, NULL, 0, 1, '2024-02-05 18:21:52', 0),
(162, 61, 'BOMBA IZQUIERDA', '0', 1, NULL, 0, 1, '2024-02-05 18:21:52', 0),
(163, 61, 'BOMBA CENTRO', '0', 2, NULL, 0, 1, '2024-02-05 18:21:52', 0),
(164, 61, 'BOMBA DERECHA', '0', 3, NULL, 0, 1, '2024-02-05 18:21:52', 0),
(165, 62, 'AGITADOR', '0', 1, NULL, 0, 1, '2024-02-05 18:21:52', 0),
(166, 62, 'BARREDOR', '0', 2, NULL, 0, 1, '2024-02-05 18:21:52', 0),
(167, 63, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(168, 63, 'BOMBA', '0', 2, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(169, 64, 'BOMBA', '0', 1, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(170, 65, 'RODILLO COUCH 1', '0', 1, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(171, 65, 'RODILLO FORMADOR 6', '0', 2, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(172, 65, 'RODILLO COUCH 2', '0', 3, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(173, 65, 'RODILLO FORMADOR 5', '0', 4, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(174, 65, 'RODILLO COUCH 3', '0', 5, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(175, 65, 'RODILLO FORMADOR 4', '0', 6, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(176, 65, 'RODILLO COUCH 4', '0', 7, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(177, 65, 'RODILLO FORMADOR 3', '0', 8, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(178, 65, 'RODILLO COUCH 5', '0', 9, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(179, 65, 'RODILLO FORMADOR 2', '0', 10, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(180, 65, 'RODILLO COUCH 6', '0', 11, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(181, 65, 'RODILLO FORMADOR 1', '0', 12, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(182, 65, 'RODILLO COUCH 7', '0', 13, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(183, 65, 'SISTEMA NEUMATICO', '0', 14, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(184, 65, 'RODILLO TRANSPORTE', '0', 15, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(185, 66, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(186, 66, 'RODILLOS PRENSA', '0', 2, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(187, 66, 'RODILLOS DE TRANSPORTE', '0', 3, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(188, 67, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(189, 67, 'RODILLO INFERIOR', '0', 2, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(190, 67, 'RODILLO SUPERIOR', '0', 3, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(191, 67, 'RODILLOS DE TRANSPORTE', '0', 4, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(192, 68, 'BOMBA DE VACIO', '0', 1, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(193, 69, 'MOTOR', '0', 2, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(194, 69, 'BOMBA DE VACIO', '0', 3, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(195, 70, 'MOTOR', '0', 1, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(196, 70, 'BOMBA DE VACIO', '0', 2, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(197, 71, 'TRANSMISION 1', '0', 1, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(198, 71, 'TRANSMISION 2', '0', 2, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(199, 71, 'TRANSMISION 3', '0', 3, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(200, 71, 'RODILLO SECADOR 1', '0', 4, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(201, 71, 'RODILLO SECADOR 2', '0', 5, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(202, 71, 'RODILLO SECADOR 3', '0', 6, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(203, 71, 'RODILLO SECADOR 4', '0', 7, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(204, 71, 'RODILLO SECADOR 5', '0', 8, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(205, 71, 'RODILLO SECADOR 6', '0', 9, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(206, 71, 'RODILLO SECADOR 7', '0', 10, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(207, 71, 'RODILLO SECADOR 8', '0', 11, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(208, 71, 'RODILLO SECADOR 9', '0', 12, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(209, 71, 'RODILLO SECADOR 10', '0', 13, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(210, 71, 'RODILLO SECADOR 11', '0', 14, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(211, 71, 'RODILLO SECADOR 12', '0', 15, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(212, 71, 'RODILLO SECADOR 13', '0', 16, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(213, 71, 'RODILLO SECADOR 14', '0', 17, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(214, 71, 'RODILLO SECADOR 15', '0', 18, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(215, 71, 'RODILLO SECADOR 16', '0', 19, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(216, 71, 'RODILLO SECADOR 17', '0', 20, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(217, 71, 'RODILLO SECADOR 18', '0', 21, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(218, 71, 'RODILLO SECADOR 19', '0', 22, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(219, 71, 'RODILLO SECADOR 20', '0', 23, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(220, 71, 'RODILLO SECADOR 21', '0', 24, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(221, 71, 'RODILLO SECADOR 22', '0', 25, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(222, 71, 'RODILLO SECADOR 23', '0', 26, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(223, 71, 'RODILLO SECADOR 24', '0', 27, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(224, 71, 'RODILLO SECADOR 25', '0', 28, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(225, 71, 'RODILLO SECADOR 26', '0', 29, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(226, 71, 'RODILLO SECADOR 27', '0', 30, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(227, 71, 'RODILLO SECADOR 28', '0', 31, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(228, 71, 'RODILLO SECADOR 29', '0', 32, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(229, 71, 'RODILLO SECADOR 30', '0', 33, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(230, 71, 'RODILLOS DE TRANSPORTE', '0', 34, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(231, 71, 'RODILLOS ALIMENTADORES PRENSA', '0', 35, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(232, 71, 'RIATA', '0', 36, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(233, 72, 'BOMBA', '0', 1, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(234, 73, 'BOMBA', '0', 2, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(235, 74, 'BOMBA', '0', 3, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(236, 75, 'BOMBA', '0', 4, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(237, 76, 'BOMBA', '0', 5, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(238, 77, 'BOMBA', '0', 6, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(239, 78, 'BOMBA', '0', 7, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(240, 79, 'BOMBA', '0', 8, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(241, 80, 'BOMBA', '0', 9, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(242, 81, 'BOMBA', '0', 10, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(243, 82, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(244, 83, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(245, 83, 'CAMBIO ROLLO', '0', 2, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(246, 84, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(247, 85, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(248, 85, 'RODILLO MOVIL ENTRADA', '0', 2, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(249, 85, 'RODILLOS ALIMENTADORES', '0', 3, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(250, 85, 'ALTURA', '0', 4, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(251, 85, 'RODILLO ENROLLADOR', '0', 5, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(252, 86, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(253, 87, 'SISTEMA HIDRAULICO', '0', 1, NULL, 0, 1, '2024-02-05 21:25:46', 0),
(254, 48, 'SECADOR 1', '0', 6, '0', 60, 1, '2024-02-06 00:39:47', 2);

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
  `tipo_rotulo` int NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `empresas`
--

INSERT INTO `empresas` (`id_empresa`, `NOMBRE`, `ubicacion`, `TIPOACTIVIDAD`, `LOGO`, `LOGO2`, `activo`, `tipo_rotulo`) VALUES
(1, 'INDUGEVI', 'Guarne, Antioquia', 'FabricaciÃ³n de papel', 'INDUGEVI/imagenes/LOGOS_SOFTWARE_01.jpg', 'INDUGEVI/imagenes/LOGOS_SOFTWARE_02.jpg', 1, 1);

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
(1, 1, '0', 'PULPER', '0', 1, '0', 1, 0, '2024-02-05 18:21:50', 0, 0),
(2, 1, '0', 'TKL', '0', 2, '0', 1, 0, '2024-02-05 18:21:50', 0, 0),
(3, 1, '0', 'DETRASHER', '0', 3, '0', 1, 0, '2024-02-05 18:21:50', 0, 0),
(4, 1, '0', 'SCREEN', '0', 4, '0', 1, 0, '2024-02-05 18:21:50', 0, 0),
(5, 1, '0', 'SEPARADOR', '0', 5, '0', 1, 0, '2024-02-05 18:21:50', 0, 0),
(6, 1, '0', 'ZARANDA', '0', 6, '0', 1, 0, '2024-02-05 18:21:50', 0, 0),
(7, 1, '0', 'TROMMEL', '0', 7, '0', 1, 0, '2024-02-05 18:21:50', 0, 0),
(8, 1, '0', 'RAGGER', '0', 8, '0', 1, 0, '2024-02-05 18:21:50', 0, 0),
(9, 1, '0', 'TANQUE TKL', '0', 9, '0', 1, 0, '2024-02-05 18:21:50', 0, 0),
(10, 1, '0', 'TANQUE OCC', '0', 10, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(11, 1, '0', 'TANQUE PULPA LIMPIA', '0', 11, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(12, 1, '0', 'BOMBA PRIMERA ETAPA LIMPIADORES DE BAJA INTENSIDAD', '0', 12, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(13, 1, '0', 'BOMBA LLENADO DE PULPER DE OCC', '0', 13, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(14, 1, '0', 'BOMBA LLENADO DE POCETA MP5', '0', 14, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(15, 1, '0', 'BOMBA DILUSION O LAVADO DE SCREEN', '0', 15, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(16, 1, '0', 'BOMBA LLENADO DE POCETA MP4', '0', 16, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(17, 1, '0', 'BOMBA DILUCION EQUIPOS', '0', 17, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(18, 1, '0', 'BOMBA DE REGADERAS', '0', 18, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(19, 1, '0', 'TANQUE MAQUINA 5', '0', 19, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(20, 1, '0', 'TANQUE INTERMEDIO', '0', 20, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(21, 1, '0', 'TANQUE MAQUINA 4', '0', 21, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(22, 1, '0', 'COMPACTADORA DE PLASTICO', '0', 22, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(23, 1, '0', 'GUILLOTINA', '0', 23, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(24, 1, '0', 'DEPURADOR', '0', 24, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(25, 2, '0', 'BOMBA  DILUCION DE PULPER', '0', 1, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(26, 2, '0', 'BOMBA DILUCION DEL BROKER', '0', 2, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(27, 2, '0', 'BOMBA RECUPERACION', '0', 3, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(28, 2, '0', 'BOMBA NIVEL TANQUE PIERNAS BAROMETRICAS', '0', 4, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(29, 2, '0', 'BOMBA NIVEL TANQUE BOMBAS DE VACIO', '0', 5, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(30, 2, '0', 'BOMBA AGUA DE SELLO', '0', 6, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(31, 2, '0', 'REFINADOR', '0', 7, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(32, 2, '0', 'SCREEN', '0', 8, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(33, 2, '0', 'FAN PUMP', '0', 9, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(34, 2, '0', 'BOMBA CABEZA DE MAQUINA', '0', 10, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(35, 2, '0', 'MESA DE FORMACION', '0', 11, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(36, 2, '0', 'PRENSA 1', '0', 12, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(37, 2, '0', 'PRENSA 2', '0', 13, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(38, 2, '0', 'PRENSA 3', '0', 14, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(39, 2, '0', 'BOMBA RECUPERACION DE BROQUET', '0', 15, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(40, 2, '0', 'AGITADOR DEL BROQUET', '0', 16, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(41, 2, '0', 'BOMBA RECIRCULACION DEL BROQUET', '0', 17, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(42, 2, '0', 'BOMBA DE VACIO 1001', '0', 18, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(43, 2, '0', 'BOMBA DE VACIO 2000', '0', 19, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(44, 2, '0', 'BOMBA DE VACIO 1002', '0', 20, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(45, 2, '0', 'BOMBA DE VACIO 3000', '0', 21, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(46, 2, '0', 'BOMBA TANQUE SEPARADOR DE VACIO 1', '0', 22, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(47, 2, '0', 'BOMBA TANQUE SEPARADOR DE VACIO 2', '0', 23, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(48, 2, '0', 'TREN DE SECADO', '0', 24, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(49, 2, '0', 'CALANDRIA', '0', 25, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(50, 2, '0', 'POPE', '0', 26, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(51, 2, '0', 'FRENO', '0', 27, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(52, 2, '0', 'REBOBINADORA', '0', 28, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(53, 2, '0', 'EXTRACTOR DE GASES', '0', 29, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(54, 2, '0', 'COMPACTADORA', '0', 30, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(55, 3, '0', 'CALDERA', '0', 1, '0', 1, 0, '2024-02-05 18:21:51', 0, 0),
(56, 3, '0', 'MOTOR DE TIRO INDUCIDO', '0', 2, '0', 1, 0, '2024-02-05 18:21:52', 0, 0),
(57, 3, '0', 'BOMBAS TANQUE REPOSICION DE AGUA', '0', 3, '0', 1, 0, '2024-02-05 18:21:52', 0, 0),
(58, 4, '0', 'CORTADORA KFQ-2300', '0', 1, '0', 1, 0, '2024-02-05 18:21:52', 0, 0),
(59, 5, '0', 'DESHIDRATADOR DE LODOS', '0', 1, '0', 1, 0, '2024-02-05 18:21:52', 0, 0),
(60, 5, '0', 'BOMBA REPARTO DEL PULPER', '0', 2, '0', 1, 0, '2024-02-05 18:21:52', 0, 0),
(61, 5, '0', 'BOMBAS NOTIFICADORAS DE QUIMICOS', '0', 3, '0', 1, 0, '2024-02-05 18:21:52', 0, 0),
(62, 5, '0', 'BARREDOR DE LODOS', '0', 4, '0', 1, 0, '2024-02-05 18:21:52', 0, 0),
(63, 6, '0', 'REFINADOR', '0', 1, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(64, 6, '0', 'BOMBA CABEZA DE MAQUINA', '0', 2, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(65, 6, '0', 'FORMADORES', '0', 3, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(66, 6, '0', 'PRENSA 1', '0', 4, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(67, 6, '0', 'PRENSA 2', '0', 5, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(68, 6, '0', 'BOMBA DE VACIO 1001', '0', 6, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(69, 6, '0', 'BOMBA DE VACIO 1002', '0', 7, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(70, 6, '0', 'BOMBA DE VACIO 2000', '0', 8, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(71, 6, '0', 'TREN DE SECADO', '0', 9, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(72, 6, '0', 'BOMBA DILUCION FORMADOR 5', '0', 10, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(73, 6, '0', 'BOMBA RECUPERACION TANQUE POSETA', '0', 11, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(74, 6, '0', 'BOMBA DILUCION FORMADOR 1', '0', 12, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(75, 6, '0', 'BOMBA AGUA DE SELLO', '0', 13, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(76, 6, '0', 'BOMBA NIVEL TANQUE BOMBA DE VACIO', '0', 14, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(77, 6, '0', 'BOMBA SEPARACION TANQUE DE VACIO 2000', '0', 15, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(78, 6, '0', 'BOMBA SEPARACION TANQUE DE VACIO 1002', '0', 16, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(79, 6, '0', 'BOMBA SEPARACION TANQUE DE VACIO 1001', '0', 17, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(80, 6, '0', 'BOMBA DE CONDENSADO 1', '0', 18, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(81, 6, '0', 'BOMBA DE CONDENSADO 2', '0', 19, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(82, 6, '0', 'CALANDRIA', '0', 20, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(83, 6, '0', 'POPE', '0', 21, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(84, 6, '0', 'FRENO', '0', 22, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(85, 6, '0', 'REBOBINADORA', '0', 23, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(86, 6, '0', 'EXTRACTOR DE GASES', '0', 24, '0', 1, 0, '2024-02-05 21:25:46', 0, 0),
(87, 6, '0', 'COMPACTADORA', '0', 25, '0', 1, 0, '2024-02-05 21:25:46', 0, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `equipos_imagen`
--

CREATE TABLE `equipos_imagen` (
  `id_equipo_imagen` int NOT NULL COMMENT 'codigo imagen',
  `description` varchar(100) NOT NULL COMMENT 'descripcion',
  `file` varchar(100) NOT NULL COMMENT 'ruta archivo',
  `id_equipos` int NOT NULL,
  `orden` smallint NOT NULL DEFAULT '0',
  `width` int NOT NULL DEFAULT '700',
  `height` int NOT NULL DEFAULT '500'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `equipos_imagen`
--

INSERT INTO `equipos_imagen` (`id_equipo_imagen`, `description`, `file`, `id_equipos`, `orden`, `width`, `height`) VALUES
(4, 'INDUGEVI/', 'mp4bombadiluciÃ³npulper(1).jpg', 25, 0, 700, 500),
(5, 'INDUGEVI/', 'mp4bombadiluciÃ³npulper(2).jpg', 25, 0, 700, 500),
(7, 'INDUGEVI/', 'mp4bombadiluciÃ³nbroker(1).jpg', 26, 0, 700, 500),
(8, 'INDUGEVI/', 'mp4bombadiluciÃ³nbroker(2).jpg', 26, 0, 700, 500),
(9, 'INDUGEVI/', 'mp4bombadiluciÃ³nbroker(3).jpg', 26, 0, 700, 500),
(11, 'INDUGEVI/', 'mp4bombarecuperacion(1).jpg', 27, 0, 700, 500),
(12, 'INDUGEVI/', 'mp4bombarecuperacion(2).jpg', 27, 0, 700, 500),
(13, 'INDUGEVI/', 'mp4bombarecuperacion(3).jpg', 27, 0, 700, 500),
(15, 'INDUGEVI/', 'mp4bombaniveltanquepiernasbarometricas(1).jpg', 28, 0, 700, 500),
(16, 'INDUGEVI/', 'mp4bombaniveltanquepiernasbarometricas(2).jpg', 28, 0, 700, 500),
(17, 'INDUGEVI/', 'mp4bombaniveltanquepiernasbarometricas(3).jpg', 28, 0, 700, 500),
(19, 'INDUGEVI/', 'mp4bombaniveltanquebbasvacio(1).jpg', 29, 0, 700, 500),
(20, 'INDUGEVI/', 'mp4bombaniveltanquebbasvacio(2).jpg', 29, 0, 700, 500),
(22, 'INDUGEVI/', 'mp4bombaaguasello(1).jpg', 30, 0, 700, 500),
(23, 'INDUGEVI/', 'mp4bombaaguasello(2).jpg', 30, 0, 700, 500),
(24, 'INDUGEVI/', 'mp4bombaaguasello(3).jpg', 30, 0, 700, 500),
(26, 'INDUGEVI/', 'mp4refinador(1).jpg', 31, 0, 700, 500),
(27, 'INDUGEVI/', 'mp4refinador(2).jpg', 31, 0, 700, 500),
(28, 'INDUGEVI/', 'mp4refinador(3).jpg', 31, 0, 700, 500),
(30, 'INDUGEVI/', 'mp4screen(1).jpg', 32, 0, 700, 500),
(31, 'INDUGEVI/', 'mp4screen(2).jpg', 32, 0, 700, 500),
(33, 'INDUGEVI/', 'mp4fanpump(1).jpg', 33, 0, 700, 500),
(34, 'INDUGEVI/', 'mp4fanpump(2).jpg', 33, 0, 700, 500),
(35, 'INDUGEVI/', 'mp4fanpump(3).jpg', 33, 0, 700, 500),
(37, 'INDUGEVI/', 'mp4bombacabezademaquina(1).jpg', 34, 0, 700, 500),
(38, 'INDUGEVI/', 'mp4bombacabezademaquina(2).jpg', 34, 0, 700, 500),
(40, 'INDUGEVI/', 'mp4mesaformacion(1).jpg', 35, 0, 700, 500),
(41, 'INDUGEVI/', 'mp4mesaformacion(2).jpg', 35, 0, 700, 500),
(42, 'INDUGEVI/', 'mp4mesaformacion(3).jpg', 35, 0, 700, 500),
(43, 'INDUGEVI/', 'mp4mesaformacion(4).jpg', 35, 0, 700, 500),
(44, 'INDUGEVI/', 'mp4mesaformacion(5).jpg', 35, 0, 700, 500),
(45, 'INDUGEVI/', 'mp4mesaformacion(6).jpg', 35, 0, 700, 500),
(46, 'INDUGEVI/', 'mp4mesaformacion(7).jpg', 35, 0, 700, 500),
(47, 'INDUGEVI/', 'mp4mesaformacion(8).jpg', 35, 0, 700, 500),
(48, 'INDUGEVI/', 'mp4mesaformacion(9).jpg', 35, 0, 700, 500),
(49, 'INDUGEVI/', 'mp4mesaformacion(10).jpg', 35, 0, 700, 500),
(50, 'INDUGEVI/', 'mp4mesaformacion(11).jpg', 35, 0, 700, 500),
(51, 'INDUGEVI/', 'mp4mesaformacion(12).jpg', 35, 0, 700, 500),
(52, 'INDUGEVI/', 'mp4mesaformacion(13).jpg', 35, 0, 700, 500),
(54, 'INDUGEVI/', 'mp4prensa1(1).jpg', 36, 0, 700, 500),
(55, 'INDUGEVI/', 'mp4prensa1(2).jpg', 36, 0, 700, 500),
(56, 'INDUGEVI/', 'mp4prensa1(3).jpg', 36, 0, 700, 500),
(57, 'INDUGEVI/', 'mp4prensa1(4).jpg', 36, 0, 700, 500),
(58, 'INDUGEVI/', 'mp4prensa1(5).jpg', 36, 0, 700, 500),
(59, 'INDUGEVI/', 'mp4prensa1(6).jpg', 36, 0, 700, 500),
(60, 'INDUGEVI/', 'mp4prensa1(7).jpg', 36, 0, 700, 500),
(61, 'INDUGEVI/', 'mp4prensa1(8).jpg', 36, 0, 700, 500),
(62, 'INDUGEVI/', 'mp4prensa1(9).jpg', 36, 0, 700, 500),
(63, 'INDUGEVI/', 'mp4prensa1(10).jpg', 36, 0, 700, 500),
(64, 'INDUGEVI/', 'mp4prensa1(11).jpg', 36, 0, 700, 500),
(65, 'INDUGEVI/', 'mp4prensa1(12).jpg', 36, 0, 700, 500),
(66, 'INDUGEVI/', 'mp4prensa1(13).jpg', 36, 0, 700, 500),
(68, 'INDUGEVI/', 'mp4prensa2(1).jpg', 37, 0, 700, 500),
(69, 'INDUGEVI/', 'mp4prensa2(2).jpg', 37, 0, 700, 500),
(70, 'INDUGEVI/', 'mp4prensa2(3).jpg', 37, 0, 700, 500),
(71, 'INDUGEVI/', 'mp4prensa2(4).jpg', 37, 0, 700, 500),
(72, 'INDUGEVI/', 'mp4prensa2(5).jpg', 37, 0, 700, 500),
(73, 'INDUGEVI/', 'mp4prensa2(6).jpg', 37, 0, 700, 500),
(74, 'INDUGEVI/', 'mp4prensa2(7).jpg', 37, 0, 700, 500),
(75, 'INDUGEVI/', 'mp4prensa2(8).jpg', 37, 0, 700, 500),
(76, 'INDUGEVI/', 'mp4prensa2(9).jpg', 37, 0, 700, 500),
(77, 'INDUGEVI/', 'mp4prensa2(10).jpg', 37, 0, 700, 500),
(78, 'INDUGEVI/', 'mp4prensa2(11).jpg', 37, 0, 700, 500),
(79, 'INDUGEVI/', 'mp4prensa2(12).jpg', 37, 0, 700, 500),
(80, 'INDUGEVI/', 'mp4prensa2(13).jpg', 37, 0, 700, 500),
(82, 'INDUGEVI/', 'mp4prensa3(1).jpg', 38, 0, 700, 500),
(83, 'INDUGEVI/', 'mp4prensa3(2).jpg', 38, 0, 700, 500),
(84, 'INDUGEVI/', 'mp4prensa3(3).jpg', 38, 0, 700, 500),
(85, 'INDUGEVI/', 'mp4prensa3(4).jpg', 38, 0, 700, 500),
(86, 'INDUGEVI/', 'mp4prensa3(5).jpg', 38, 0, 700, 500),
(87, 'INDUGEVI/', 'mp4prensa3(6).jpg', 38, 0, 700, 500),
(88, 'INDUGEVI/', 'mp4prensa3(7).jpg', 38, 0, 700, 500),
(89, 'INDUGEVI/', 'mp4prensa3(8).jpg', 38, 0, 700, 500),
(90, 'INDUGEVI/', 'mp4prensa3(9).jpg', 38, 0, 700, 500),
(91, 'INDUGEVI/', 'mp4prensa3(10).jpg', 38, 0, 700, 500),
(93, 'INDUGEVI/', 'mp4bombarecupbroquet(1).jpg', 39, 0, 700, 500),
(94, 'INDUGEVI/', 'mp4bombarecupbroquet(2).jpg', 39, 0, 700, 500),
(95, 'INDUGEVI/', 'mp4bombarecupbroquet(3).jpg', 39, 0, 700, 500),
(97, 'INDUGEVI/', 'mp4agitadorbroquet(1).jpg', 40, 0, 700, 500),
(98, 'INDUGEVI/', 'mp4agitadorbroquet(2).jpg', 40, 0, 700, 500),
(99, 'INDUGEVI/', 'mp4agitadorbroquet(3).jpg', 40, 0, 700, 500),
(100, 'INDUGEVI/', 'mp4agitadorbroquet(4).jpg', 40, 0, 700, 500),
(102, 'INDUGEVI/', 'mp4bombarecirculacbroquet(1).jpg', 41, 0, 700, 500),
(103, 'INDUGEVI/', 'mp4bombarecirculacbroquet(2).jpg', 41, 0, 700, 500),
(104, 'INDUGEVI/', 'mp4bombarecirculacbroquet(3).jpg', 41, 0, 700, 500),
(106, 'INDUGEVI/', 'mp4bbavacio1001(1).jpg', 42, 0, 700, 500),
(107, 'INDUGEVI/', 'mp4bbavacio1001(2).jpg', 42, 0, 700, 500),
(109, 'INDUGEVI/', 'mp4bbavacio2000(1).jpg', 43, 0, 700, 500),
(110, 'INDUGEVI/', 'mp4bbavacio2000(2).jpg', 43, 0, 700, 500),
(111, 'INDUGEVI/', 'mp4bbavacio2000(3).jpg', 43, 0, 700, 500),
(113, 'INDUGEVI/', 'mp4bbavacio1002(1).jpg', 44, 0, 700, 500),
(114, 'INDUGEVI/', 'mp4bbavacio1002(2).jpg', 44, 0, 700, 500),
(115, 'INDUGEVI/', 'mp4bbavacio1002(3).jpg', 44, 0, 700, 500),
(117, 'INDUGEVI/', 'mp4bbavacio3000(1).jpg', 45, 0, 700, 500),
(118, 'INDUGEVI/', 'mp4bbavacio3000(2).jpg', 45, 0, 700, 500),
(119, 'INDUGEVI/', 'mp4bbavacio3000(3).jpg', 45, 0, 700, 500),
(121, 'INDUGEVI/', 'mp4bbatanqueseparadorvacio1(1).jpg', 46, 0, 700, 500),
(122, 'INDUGEVI/', 'mp4bbatanqueseparadorvacio1(2).jpg', 46, 0, 700, 500),
(124, 'INDUGEVI/', 'mp4bbatanqueseparadorvacio2(1).jpg', 47, 0, 700, 500),
(125, 'INDUGEVI/', 'mp4bbatanqueseparadorvacio2(2).jpg', 47, 0, 700, 500),
(127, 'INDUGEVI/', 'mp4trendesecado(1).jpg', 48, 0, 700, 500),
(128, 'INDUGEVI/', 'mp4trendesecado(2).jpg', 48, 0, 700, 500),
(129, 'INDUGEVI/', 'mp4trendesecado(3).jpg', 48, 0, 700, 500),
(130, 'INDUGEVI/', 'mp4trendesecado(4).jpg', 48, 0, 700, 500),
(131, 'INDUGEVI/', 'mp4trendesecado(5).jpg', 48, 0, 700, 500),
(132, 'INDUGEVI/', 'mp4trendesecado(6).jpg', 48, 0, 700, 500),
(133, 'INDUGEVI/', 'mp4trendesecado(7).jpg', 48, 0, 700, 500),
(134, 'INDUGEVI/', 'mp4trendesecado(8).jpg', 48, 0, 700, 500),
(135, 'INDUGEVI/', 'mp4trendesecado(9).jpg', 48, 0, 700, 500),
(136, 'INDUGEVI/', 'mp4trendesecado(10).jpg', 48, 0, 700, 500),
(137, 'INDUGEVI/', 'mp4trendesecado(11).jpg', 48, 0, 700, 500),
(138, 'INDUGEVI/', 'mp4trendesecado(12).jpg', 48, 0, 700, 500),
(139, 'INDUGEVI/', 'mp4trendesecado(13).jpg', 48, 0, 700, 500),
(140, 'INDUGEVI/', 'mp4trendesecado(14).jpg', 48, 0, 700, 500),
(141, 'INDUGEVI/', 'mp4trendesecado(15).jpg', 48, 0, 700, 500),
(142, 'INDUGEVI/', 'mp4trendesecado(16).jpg', 48, 0, 700, 500),
(143, 'INDUGEVI/', 'mp4trendesecado(17).jpg', 48, 0, 700, 500),
(144, 'INDUGEVI/', 'mp4trendesecado(18).jpg', 48, 0, 700, 500),
(145, 'INDUGEVI/', 'mp4trendesecado(19).jpg', 48, 0, 700, 500),
(146, 'INDUGEVI/', 'mp4trendesecado(20).jpg', 48, 0, 700, 500),
(148, 'INDUGEVI/', 'mp4trendesecado(21).jpg', 48, 0, 700, 500),
(149, 'INDUGEVI/', 'mp4trendesecado(22).jpg', 48, 0, 700, 500),
(150, 'INDUGEVI/', 'mp4trendesecado(23).jpg', 48, 0, 700, 500),
(151, 'INDUGEVI/', 'mp4trendesecado(24).jpg', 48, 0, 700, 500),
(152, 'INDUGEVI/', 'mp4trendesecado(25).jpg', 48, 0, 700, 500),
(153, 'INDUGEVI/', 'mp4trendesecado(26).jpg', 48, 0, 700, 500),
(154, 'INDUGEVI/', 'mp4trendesecado(27).jpg', 48, 0, 700, 500),
(155, 'INDUGEVI/', 'mp4trendesecado(28).jpg', 48, 0, 700, 500),
(156, 'INDUGEVI/', 'mp4trendesecado(29).jpg', 48, 0, 700, 500),
(157, 'INDUGEVI/', 'mp4trendesecado(30).jpg', 48, 0, 700, 500),
(158, 'INDUGEVI/', 'mp4trendesecado(31).jpg', 48, 0, 700, 500),
(159, 'INDUGEVI/', 'mp4trendesecado(32).jpg', 48, 0, 700, 500),
(160, 'INDUGEVI/', 'mp4trendesecado(33).jpg', 48, 0, 700, 500),
(161, 'INDUGEVI/', 'mp4trendesecado(34).jpg', 48, 0, 700, 500),
(162, 'INDUGEVI/', 'mp4trendesecado(35).jpg', 48, 0, 700, 500),
(163, 'INDUGEVI/', 'mp4trendesecado(36).jpg', 48, 0, 700, 500),
(164, 'INDUGEVI/', 'mp4trendesecado(37).jpg', 48, 0, 700, 500),
(165, 'INDUGEVI/', 'mp4trendesecado(38).jpg', 48, 0, 700, 500),
(166, 'INDUGEVI/', 'mp4trendesecado(39).jpg', 48, 0, 700, 500),
(167, 'INDUGEVI/', 'mp4trendesecado(40).jpg', 48, 0, 700, 500),
(169, 'INDUGEVI/', 'cortadorakfq2300(1).jpg', 58, 0, 700, 500),
(170, 'INDUGEVI/', 'cortadorakfq2300(2).jpg', 58, 0, 700, 500),
(171, 'INDUGEVI/', 'cortadorakfq2300(3).jpg', 58, 0, 700, 500),
(172, 'INDUGEVI/', 'cortadorakfq2300(4).jpg', 58, 0, 700, 500),
(173, 'INDUGEVI/', 'cortadorakfq2300(5).jpg', 58, 0, 700, 500),
(174, 'INDUGEVI/', 'cortadorakfq2300(6).jpg', 58, 0, 700, 500),
(175, 'INDUGEVI/', 'cortadorakfq2300(7).jpg', 58, 0, 700, 500),
(176, 'INDUGEVI/', 'cortadorakfq2300(8).jpg', 58, 0, 700, 500),
(177, 'INDUGEVI/', 'cortadorakfq2300(9).jpg', 58, 0, 700, 500),
(178, 'INDUGEVI/', 'cortadorakfq2300(10).jpg', 58, 0, 700, 500),
(179, 'INDUGEVI/', 'cortadorakfq2300(11).jpg', 58, 0, 700, 500),
(180, 'INDUGEVI/', 'cortadorakfq2300(12).jpg', 58, 0, 700, 500),
(182, 'INDUGEVI/', 'mp4trendesecado(41).jpg', 48, 0, 700, 500),
(183, 'INDUGEVI/', 'mp4trendesecado(42).jpg', 48, 0, 700, 500),
(184, 'INDUGEVI/', 'mp4trendesecado(43).jpg', 48, 0, 700, 500),
(185, 'INDUGEVI/', 'mp4trendesecado(44).jpg', 48, 0, 700, 500),
(186, 'INDUGEVI/', 'mp4trendesecado(45).jpg', 48, 0, 700, 500),
(187, 'INDUGEVI/', 'mp4trendesecado(46).jpg', 48, 0, 700, 500),
(188, 'INDUGEVI/', 'mp4trendesecado(47).jpg', 48, 0, 700, 500),
(189, 'INDUGEVI/', 'mp4trendesecado(48).jpg', 48, 0, 700, 500),
(190, 'INDUGEVI/', 'mp4trendesecado(49).jpg', 48, 0, 700, 500),
(191, 'INDUGEVI/', 'mp4trendesecado(50).jpg', 48, 0, 700, 500),
(192, 'INDUGEVI/', 'mp4trendesecado(51).jpg', 48, 0, 700, 500),
(193, 'INDUGEVI/', 'mp4trendesecado(52).jpg', 48, 0, 700, 500),
(194, 'INDUGEVI/', 'mp4trendesecado(53).jpg', 48, 0, 700, 500),
(195, 'INDUGEVI/', 'mp4trendesecado(54).jpg', 48, 0, 700, 500),
(196, 'INDUGEVI/', 'mp4trendesecado(55).jpg', 48, 0, 700, 500),
(197, 'INDUGEVI/', 'mp4trendesecado(56).jpg', 48, 0, 700, 500),
(198, 'INDUGEVI/', 'mp4trendesecado(57).jpg', 48, 0, 700, 500),
(199, 'INDUGEVI/', 'mp4trendesecado(58).jpg', 48, 0, 700, 500),
(200, 'INDUGEVI/', 'mp4trendesecado(59).jpg', 48, 0, 700, 500),
(202, 'INDUGEVI/', 'mp4calandra(1).jpg', 49, 0, 700, 500),
(203, 'INDUGEVI/', 'mp4calandra(2).jpg', 49, 0, 700, 500),
(204, 'INDUGEVI/', 'mp4calandra(3).jpg', 49, 0, 700, 500),
(205, 'INDUGEVI/', 'mp4calandra(4).jpg', 49, 0, 700, 500),
(207, 'INDUGEVI/', 'mp4pope(1).jpg', 50, 0, 700, 500),
(208, 'INDUGEVI/', 'mp4pope(2).jpg', 50, 0, 700, 500),
(209, 'INDUGEVI/', 'mp4pope(3).jpg', 50, 0, 700, 500),
(210, 'INDUGEVI/', 'mp4pope(4).jpg', 50, 0, 700, 500),
(211, 'INDUGEVI/', 'mp4pope(5).jpg', 50, 0, 700, 500),
(212, 'INDUGEVI/', 'mp4pope(6).jpg', 50, 0, 700, 500),
(213, 'INDUGEVI/', 'mp4pope(7).jpg', 50, 0, 700, 500),
(214, 'INDUGEVI/', 'mp4pope(8).jpg', 50, 0, 700, 500),
(215, 'INDUGEVI/', 'mp4pope(9).jpg', 50, 0, 700, 500),
(217, 'INDUGEVI/', 'mp4freno(1).jpg', 51, 0, 700, 500),
(218, 'INDUGEVI/', 'mp4freno(2).jpg', 51, 0, 700, 500),
(220, 'INDUGEVI/', 'mp4rebobinadora(1).jpg', 52, 0, 700, 500),
(221, 'INDUGEVI/', 'mp4rebobinadora(2).jpg', 52, 0, 700, 500),
(222, 'INDUGEVI/', 'mp4rebobinadora(3).jpg', 52, 0, 700, 500),
(223, 'INDUGEVI/', 'mp4rebobinadora(4).jpg', 52, 0, 700, 500),
(224, 'INDUGEVI/', 'mp4rebobinadora(5).jpg', 52, 0, 700, 500),
(225, 'INDUGEVI/', 'mp4rebobinadora(6).jpg', 52, 0, 700, 500),
(226, 'INDUGEVI/', 'mp4rebobinadora(7).jpg', 52, 0, 700, 500),
(227, 'INDUGEVI/', 'mp4rebobinadora(8).jpg', 52, 0, 700, 500),
(228, 'INDUGEVI/', 'mp4rebobinadora(9).jpg', 52, 0, 700, 500),
(229, 'INDUGEVI/', 'mp4rebobinadora(10).jpg', 52, 0, 700, 500),
(230, 'INDUGEVI/', 'mp4rebobinadora(11).jpg', 52, 0, 700, 500),
(231, 'INDUGEVI/', 'mp4rebobinadora(12).jpg', 52, 0, 700, 500),
(232, 'INDUGEVI/', 'mp4rebobinadora(13).jpg', 52, 0, 700, 500),
(234, 'INDUGEVI/', 'mp4extractorgases(1).jpg', 53, 0, 700, 500),
(235, 'INDUGEVI/', 'mp4extractorgases(2).jpg', 53, 0, 700, 500),
(237, 'INDUGEVI/', 'mp4compactadora(1).jpg', 54, 0, 700, 500),
(238, 'INDUGEVI/', 'mp4compactadora(2).jpg', 54, 0, 700, 500),
(240, 'INDUGEVI/', '1.caldera(1).jpg', 55, 0, 700, 500),
(241, 'INDUGEVI/', '1.caldera(2).jpg', 55, 0, 700, 500),
(242, 'INDUGEVI/', '1.caldera(3).jpg', 55, 0, 700, 500),
(243, 'INDUGEVI/', '1.caldera(4).jpg', 55, 0, 700, 500),
(244, 'INDUGEVI/', '1.caldera(5).jpg', 55, 0, 700, 500),
(245, 'INDUGEVI/', '1.caldera(6).jpg', 55, 0, 700, 500),
(246, 'INDUGEVI/', '1.caldera(7).jpg', 55, 0, 700, 500),
(247, 'INDUGEVI/', '1.caldera(8).jpg', 55, 0, 700, 500),
(248, 'INDUGEVI/', '1.caldera(9).jpg', 55, 0, 700, 500),
(249, 'INDUGEVI/', '1.caldera(10).jpg', 55, 0, 700, 500),
(250, 'INDUGEVI/', '1.caldera(11).jpg', 55, 0, 700, 500),
(251, 'INDUGEVI/', '1.caldera(12).jpg', 55, 0, 700, 500),
(252, 'INDUGEVI/', '1.caldera(13).jpg', 55, 0, 700, 500),
(253, 'INDUGEVI/', '1.caldera(14).jpg', 55, 0, 700, 500),
(254, 'INDUGEVI/', '1.caldera(15).jpg', 55, 0, 700, 500),
(255, 'INDUGEVI/', '1.caldera(16).jpg', 55, 0, 700, 500),
(256, 'INDUGEVI/', '1.caldera(17).jpg', 55, 0, 700, 500),
(257, 'INDUGEVI/', '1.caldera(18).jpg', 55, 0, 700, 500),
(258, 'INDUGEVI/', '1.caldera(19).jpg', 55, 0, 700, 500),
(259, 'INDUGEVI/', '1.caldera(20).jpg', 55, 0, 700, 500),
(261, 'INDUGEVI/', '1.caldera(21).jpg', 55, 1, 700, 500),
(262, 'INDUGEVI/', '1.caldera(22).jpg', 55, 1, 700, 500),
(263, 'INDUGEVI/', '1.caldera(23).jpg', 55, 1, 700, 500),
(264, 'INDUGEVI/', '1.caldera(24).jpg', 55, 1, 700, 500),
(265, 'INDUGEVI/', '1.caldera(25).jpg', 55, 1, 700, 500),
(267, 'INDUGEVI/', '2.motordetiroinducido(1).jpg', 56, 0, 700, 500),
(268, 'INDUGEVI/', '2.motordetiroinducido(2).jpg', 56, 0, 700, 500),
(269, 'INDUGEVI/', '2.motordetiroinducido(3).jpg', 56, 0, 700, 500),
(270, 'INDUGEVI/', '2.motordetiroinducido(4).jpg', 56, 0, 700, 500),
(271, 'INDUGEVI/', '2.motordetiroinducido(5).jpg', 56, 0, 700, 500),
(273, 'INDUGEVI/', '3.bombatanquereposiciondeagua(1).jpg', 57, 0, 700, 500),
(274, 'INDUGEVI/', '3.bombatanquereposiciondeagua(2).jpg', 57, 0, 700, 500),
(275, 'INDUGEVI/', '3.bombatanquereposiciondeagua(3).jpg', 57, 0, 700, 500),
(276, 'INDUGEVI/', '3.bombatanquereposiciondeagua(4).jpg', 57, 0, 700, 500),
(277, 'INDUGEVI/', '3.bombatanquereposiciondeagua(5).jpg', 57, 0, 700, 500),
(278, 'INDUGEVI/', '3.bombatanquereposiciondeagua(6).jpg', 57, 0, 700, 500),
(279, 'INDUGEVI/', '3.bombatanquereposiciondeagua(7).jpg', 57, 0, 700, 500),
(280, 'INDUGEVI/', '3.bombatanquereposiciondeagua(8).jpg', 57, 0, 700, 500),
(282, 'INDUGEVI/', '1.deshidratadordelodos(1).jpg', 59, 0, 700, 500),
(283, 'INDUGEVI/', '1.deshidratadordelodos(2).jpg', 59, 0, 700, 500),
(284, 'INDUGEVI/', '1.deshidratadordelodos(3).jpg', 59, 0, 700, 500),
(285, 'INDUGEVI/', '1.deshidratadordelodos(4).jpg', 59, 0, 700, 500),
(286, 'INDUGEVI/', '1.deshidratadordelodos(5).jpg', 59, 0, 700, 500),
(287, 'INDUGEVI/', '1.deshidratadordelodos(6).jpg', 59, 0, 700, 500),
(288, 'INDUGEVI/', '1.deshidratadordelodos(7).jpg', 59, 0, 700, 500),
(290, 'INDUGEVI/', '2.bombarepartodelpulper(1).jpg', 60, 0, 700, 500),
(291, 'INDUGEVI/', '2.bombarepartodelpulper(2).jpg', 60, 0, 700, 500),
(292, 'INDUGEVI/', '2.bombarepartodelpulper(3).jpg', 60, 0, 700, 500),
(293, 'INDUGEVI/', '2.bombarepartodelpulper(4).jpg', 60, 0, 700, 500),
(295, 'INDUGEVI/', '3.bombanotificadorasdequimicos(1).jpg', 61, 0, 700, 500),
(296, 'INDUGEVI/', '3.bombanotificadorasdequimicos(2).jpg', 61, 0, 700, 500),
(297, 'INDUGEVI/', '3.bombanotificadorasdequimicos(3).jpg', 61, 0, 700, 500),
(298, 'INDUGEVI/', '3.bombanotificadorasdequimicos(4).jpg', 61, 0, 700, 500),
(299, 'INDUGEVI/', '3.bombanotificadorasdequimicos(5).jpg', 61, 0, 700, 500),
(301, 'INDUGEVI/', '4.barredordelodos(1).jpg', 62, 0, 700, 500),
(302, 'INDUGEVI/', '4.barredordelodos(2).jpg', 62, 0, 700, 500),
(303, 'INDUGEVI/', '4.barredordelodos(3).jpg', 62, 0, 700, 500),
(304, 'INDUGEVI/', '4.barredordelodos(4).jpg', 62, 0, 700, 500),
(305, 'INDUGEVI/', '4.barredordelodos(5).jpg', 62, 0, 700, 500),
(306, 'INDUGEVI/', '4.barredordelodos(6).jpg', 62, 0, 700, 500),
(307, 'INDUGEVI/', '4.barredordelodos(7).jpg', 62, 0, 700, 500),
(309, 'INDUGEVI/', '1.pulper(1).jpg', 1, 0, 700, 500),
(310, 'INDUGEVI/', '1.pulper(2).jpg', 1, 0, 700, 500),
(311, 'INDUGEVI/', '1.pulper(3).jpg', 1, 0, 700, 500),
(312, 'INDUGEVI/', '1.pulper(4).jpg', 1, 0, 700, 500),
(313, 'INDUGEVI/', '1.pulper(5).jpg', 1, 0, 700, 500),
(314, 'INDUGEVI/', '1.pulper(6).jpg', 1, 0, 700, 500),
(315, 'INDUGEVI/', '1.pulper(7).jpg', 1, 0, 700, 500),
(316, 'INDUGEVI/', '1.pulper(8).jpg', 1, 0, 700, 500),
(317, 'INDUGEVI/', '1.pulper(9).jpg', 1, 0, 700, 500),
(319, 'INDUGEVI/', '2.tkl(1).jpg', 2, 0, 700, 500),
(320, 'INDUGEVI/', '2.tkl(2).jpg', 2, 0, 700, 500),
(321, 'INDUGEVI/', '2.tkl(3).jpg', 2, 0, 700, 500),
(322, 'INDUGEVI/', '2.tkl(4).jpg', 2, 0, 700, 500),
(323, 'INDUGEVI/', '2.tkl(5).jpg', 2, 0, 700, 500),
(324, 'INDUGEVI/', '2.tkl(6).jpg', 2, 0, 700, 500),
(326, 'INDUGEVI/', '3.detrasher(1).jpg', 3, 0, 700, 500),
(327, 'INDUGEVI/', '3.detrasher(2).jpg', 3, 0, 700, 500),
(328, 'INDUGEVI/', '3.detrasher(3).jpg', 3, 0, 700, 500),
(329, 'INDUGEVI/', '3.detrasher(4).jpg', 3, 0, 700, 500),
(330, 'INDUGEVI/', '3.detrasher(5).jpg', 3, 0, 700, 500),
(332, 'INDUGEVI/', '4.screen(1).jpg', 4, 0, 700, 500),
(333, 'INDUGEVI/', '4.screen(2).jpg', 4, 0, 700, 500),
(334, 'INDUGEVI/', '4.screen(3).jpg', 4, 0, 700, 500),
(335, 'INDUGEVI/', '4.screen(4).jpg', 4, 0, 700, 500),
(336, 'INDUGEVI/', '4.screen(5).jpg', 4, 0, 700, 500),
(337, 'INDUGEVI/', '4.screen(6).jpg', 4, 0, 700, 500),
(338, 'INDUGEVI/', '4.screen(7).jpg', 4, 0, 700, 500),
(340, 'INDUGEVI/', '5.separador(1).jpg', 5, 0, 700, 500),
(341, 'INDUGEVI/', '5.separador(2).jpg', 5, 0, 700, 500),
(342, 'INDUGEVI/', '5.separador(3).jpg', 5, 0, 700, 500),
(343, 'INDUGEVI/', '5.separador(4).jpg', 5, 0, 700, 500),
(344, 'INDUGEVI/', '5.separador(5).jpg', 5, 0, 700, 500),
(345, 'INDUGEVI/', '5.separador(6).jpg', 5, 0, 700, 500),
(347, 'INDUGEVI/', '6.zaranda(1).jpg', 6, 0, 700, 500),
(348, 'INDUGEVI/', '6.zaranda(2).jpg', 6, 0, 700, 500),
(349, 'INDUGEVI/', '6.zaranda(3).jpg', 6, 0, 700, 500),
(351, 'INDUGEVI/', '7.trommel(1).jpg', 7, 0, 700, 500),
(352, 'INDUGEVI/', '7.trommel(2).jpg', 7, 0, 700, 500),
(353, 'INDUGEVI/', '7.trommel(3).jpg', 7, 0, 700, 500),
(354, 'INDUGEVI/', '7.trommel(4).jpg', 7, 0, 700, 500),
(356, 'INDUGEVI/', '8.ragger(1).jpg', 8, 0, 700, 500),
(357, 'INDUGEVI/', '8.ragger(2).jpg', 8, 0, 700, 500),
(358, 'INDUGEVI/', '8.ragger(3).jpg', 8, 0, 700, 500),
(359, 'INDUGEVI/', '8.ragger(4).jpg', 8, 0, 700, 500),
(360, 'INDUGEVI/', '8.ragger(5).jpg', 8, 0, 700, 500),
(362, 'INDUGEVI/', '9.tanquetkl(1).jpg', 9, 0, 700, 500),
(363, 'INDUGEVI/', '9.tanquetkl(2).jpg', 9, 0, 700, 500),
(364, 'INDUGEVI/', '9.tanquetkl(3).jpg', 9, 0, 700, 500),
(365, 'INDUGEVI/', '9.tanquetkl(4).jpg', 9, 0, 700, 500),
(367, 'INDUGEVI/', '10.tanqueocc(1).jpg', 10, 0, 700, 500),
(368, 'INDUGEVI/', '10.tanqueocc(2).jpg', 10, 0, 700, 500),
(369, 'INDUGEVI/', '10.tanqueocc(3).jpg', 10, 0, 700, 500),
(370, 'INDUGEVI/', '10.tanqueocc(4).jpg', 10, 0, 700, 500),
(372, 'INDUGEVI/', '11.tanquepulpalimpia(1).jpg', 11, 0, 700, 500),
(373, 'INDUGEVI/', '11.tanquepulpalimpia(2).jpg', 11, 0, 700, 500),
(374, 'INDUGEVI/', '11.tanquepulpalimpia(3).jpg', 11, 0, 700, 500),
(375, 'INDUGEVI/', '11.tanquepulpalimpia(4).jpg', 11, 0, 700, 500),
(376, 'INDUGEVI/', '11.tanquepulpalimpia(5).jpg', 11, 0, 700, 500),
(377, 'INDUGEVI/', '11.tanquepulpalimpia(6).jpg', 11, 0, 700, 500),
(379, 'INDUGEVI/', '12.bombadeprimeraetapalimpiadoredebajaintensiada(1).jpg', 12, 0, 700, 500),
(380, 'INDUGEVI/', '12.bombadeprimeraetapalimpiadoredebajaintensiada(2).jpg', 12, 0, 700, 500),
(381, 'INDUGEVI/', '12.bombadeprimeraetapalimpiadoredebajaintensiada(3).jpg', 12, 0, 700, 500),
(382, 'INDUGEVI/', '12.bombadeprimeraetapalimpiadoredebajaintensiada(4).jpg', 12, 0, 700, 500),
(384, 'INDUGEVI/', '13.bomballenadodepulperdeocc(1).jpg', 13, 0, 700, 500),
(385, 'INDUGEVI/', '13.bomballenadodepulperdeocc(2).jpg', 13, 0, 700, 500),
(386, 'INDUGEVI/', '13.bomballenadodepulperdeocc(3).jpg', 13, 0, 700, 500),
(387, 'INDUGEVI/', '13.bomballenadodepulperdeocc(4).jpg', 13, 0, 700, 500),
(389, 'INDUGEVI/', '14.bomballenadodepocetamp5(1).jpg', 14, 0, 700, 500),
(390, 'INDUGEVI/', '14.bomballenadodepocetamp5(2).jpg', 14, 0, 700, 500),
(391, 'INDUGEVI/', '14.bomballenadodepocetamp5(3).jpg', 14, 0, 700, 500),
(392, 'INDUGEVI/', '14.bomballenadodepocetamp5(4).jpg', 14, 0, 700, 500),
(394, 'INDUGEVI/', '15.bombadilucionolavadoscreen(1).jpg', 15, 0, 700, 500),
(395, 'INDUGEVI/', '15.bombadilucionolavadoscreen(2).jpg', 15, 0, 700, 500),
(396, 'INDUGEVI/', '15.bombadilucionolavadoscreen(3).jpg', 15, 0, 700, 500),
(398, 'INDUGEVI/', '16.bomballenadopocetamp4(1).jpg', 16, 0, 700, 500),
(399, 'INDUGEVI/', '16.bomballenadopocetamp4(2).jpg', 16, 0, 700, 500),
(400, 'INDUGEVI/', '16.bomballenadopocetamp4(3).jpg', 16, 0, 700, 500),
(401, 'INDUGEVI/', '16.bomballenadopocetamp4(4).jpg', 16, 0, 700, 500),
(403, 'INDUGEVI/', '17.bombadilucionequipos(1).jpg', 17, 0, 700, 500),
(404, 'INDUGEVI/', '17.bombadilucionequipos(2).jpg', 17, 0, 700, 500),
(405, 'INDUGEVI/', '17.bombadilucionequipos(3).jpg', 17, 0, 700, 500),
(406, 'INDUGEVI/', '17.bombadilucionequipos(4).jpg', 17, 0, 700, 500),
(408, 'INDUGEVI/', '18.bombaregaderas(1).jpg', 18, 0, 700, 500),
(409, 'INDUGEVI/', '18.bombaregaderas(2).jpg', 18, 0, 700, 500),
(410, 'INDUGEVI/', '18.bombaregaderas(3).jpg', 18, 0, 700, 500),
(412, 'INDUGEVI/', '19.tanquemaquina5(1).jpg', 19, 0, 700, 500),
(413, 'INDUGEVI/', '19.tanquemaquina5(2).jpg', 19, 0, 700, 500),
(414, 'INDUGEVI/', '19.tanquemaquina5(3).jpg', 19, 0, 700, 500),
(415, 'INDUGEVI/', '19.tanquemaquina5(4).jpg', 19, 0, 700, 500),
(417, 'INDUGEVI/', '20.tanqueintermedio(1).jpg', 20, 0, 700, 500),
(418, 'INDUGEVI/', '20.tanqueintermedio(2).jpg', 20, 0, 700, 500),
(419, 'INDUGEVI/', '20.tanqueintermedio(3).jpg', 20, 0, 700, 500),
(420, 'INDUGEVI/', '20.tanqueintermedio(4).jpg', 20, 0, 700, 500),
(422, 'INDUGEVI/', '21.tanquemaquina4(1).jpg', 21, 0, 700, 500),
(423, 'INDUGEVI/', '21.tanquemaquina4(2).jpg', 21, 0, 700, 500),
(424, 'INDUGEVI/', '21.tanquemaquina4(3).jpg', 21, 0, 700, 500),
(425, 'INDUGEVI/', '21.tanquemaquina4(4).jpg', 21, 0, 700, 500),
(427, 'INDUGEVI/', '22.compactadoradeplastico(1).jpg', 22, 0, 700, 500),
(428, 'INDUGEVI/', '22.compactadoradeplastico(2).jpg', 22, 0, 700, 500),
(429, 'INDUGEVI/', '22.compactadoradeplastico(3).jpg', 22, 0, 700, 500),
(431, 'INDUGEVI/', '23.guillotina(1).jpg', 23, 0, 700, 500),
(432, 'INDUGEVI/', '23.guillotina(2).jpg', 23, 0, 700, 500),
(433, 'INDUGEVI/', '23.guillotina(3).jpg', 23, 0, 700, 500),
(435, 'INDUGEVI/', '24.depurador(1).jpg', 24, 0, 700, 500),
(436, 'INDUGEVI/', '24.depurador(2).jpg', 24, 0, 700, 500),
(437, 'INDUGEVI/', '24.depurador(3).jpg', 24, 0, 700, 500),
(439, 'INDUGEVI/', '1.refinador(1).jpg', 63, 0, 700, 500),
(440, 'INDUGEVI/', '1.refinador(2).jpg', 63, 0, 700, 500),
(441, 'INDUGEVI/', '1.refinador(3).jpg', 63, 0, 700, 500),
(442, 'INDUGEVI/', '1.refinador(4).jpg', 63, 0, 700, 500),
(443, 'INDUGEVI/', '1.refinador(5).jpg', 63, 0, 700, 500),
(445, 'INDUGEVI/', '2.bombacabezademaquina(1).jpg', 64, 0, 700, 500),
(446, 'INDUGEVI/', '2.bombacabezademaquina(2).jpg', 64, 0, 700, 500),
(447, 'INDUGEVI/', '2.bombacabezademaquina(3).jpg', 64, 0, 700, 500),
(449, 'INDUGEVI/', '3.formadores(1).jpg', 65, 0, 700, 500),
(450, 'INDUGEVI/', '3.formadores(2).jpg', 65, 0, 700, 500),
(451, 'INDUGEVI/', '3.formadores(3).jpg', 65, 0, 700, 500),
(452, 'INDUGEVI/', '3.formadores(4).jpg', 65, 0, 700, 500),
(453, 'INDUGEVI/', '3.formadores(5).jpg', 65, 0, 700, 500),
(454, 'INDUGEVI/', '3.formadores(6).jpg', 65, 0, 700, 500),
(455, 'INDUGEVI/', '3.formadores(7).jpg', 65, 0, 700, 500),
(456, 'INDUGEVI/', '3.formadores(8).jpg', 65, 0, 700, 500),
(457, 'INDUGEVI/', '3.formadores(9).jpg', 65, 0, 700, 500),
(458, 'INDUGEVI/', '3.formadores(10).jpg', 65, 0, 700, 500),
(459, 'INDUGEVI/', '3.formadores(11).jpg', 65, 0, 700, 500),
(460, 'INDUGEVI/', '3.formadores(12).jpg', 65, 0, 700, 500),
(461, 'INDUGEVI/', '3.formadores(13).jpg', 65, 0, 700, 500),
(462, 'INDUGEVI/', '3.formadores(14).jpg', 65, 0, 700, 500),
(463, 'INDUGEVI/', '3.formadores(15).jpg', 65, 0, 700, 500),
(464, 'INDUGEVI/', '3.formadores(16).jpg', 65, 0, 700, 500),
(465, 'INDUGEVI/', '3.formadores(17).jpg', 65, 0, 700, 500),
(466, 'INDUGEVI/', '3.formadores(18).jpg', 65, 0, 700, 500),
(467, 'INDUGEVI/', '3.formadores(19).jpg', 65, 0, 700, 500),
(469, 'INDUGEVI/', '4.prensa1(1).jpg', 66, 0, 700, 500),
(470, 'INDUGEVI/', '4.prensa1(2).jpg', 66, 0, 700, 500),
(471, 'INDUGEVI/', '4.prensa1(3).jpg', 66, 0, 700, 500),
(472, 'INDUGEVI/', '4.prensa1(4).jpg', 66, 0, 700, 500),
(473, 'INDUGEVI/', '4.prensa1(5).jpg', 66, 0, 700, 500),
(474, 'INDUGEVI/', '4.prensa1(6).jpg', 66, 0, 700, 500),
(475, 'INDUGEVI/', '4.prensa1(7).jpg', 66, 0, 700, 500),
(476, 'INDUGEVI/', '4.prensa1(8).jpg', 66, 0, 700, 500),
(477, 'INDUGEVI/', '4.prensa1(9).jpg', 66, 0, 700, 500),
(478, 'INDUGEVI/', '4.prensa1(10).jpg', 66, 0, 700, 500),
(479, 'INDUGEVI/', '4.prensa1(11).jpg', 66, 0, 700, 500),
(481, 'INDUGEVI/', '5.prensa2(1).jpg', 67, 0, 700, 500),
(482, 'INDUGEVI/', '5.prensa2(2).jpg', 67, 0, 700, 500),
(483, 'INDUGEVI/', '5.prensa2(3).jpg', 67, 0, 700, 500),
(484, 'INDUGEVI/', '5.prensa2(4).jpg', 67, 0, 700, 500),
(485, 'INDUGEVI/', '5.prensa2(5).jpg', 67, 0, 700, 500),
(486, 'INDUGEVI/', '5.prensa2(6).jpg', 67, 0, 700, 500),
(487, 'INDUGEVI/', '5.prensa2(7).jpg', 67, 0, 700, 500),
(488, 'INDUGEVI/', '5.prensa2(8).jpg', 67, 0, 700, 500),
(489, 'INDUGEVI/', '5.prensa2(9).jpg', 67, 0, 700, 500),
(490, 'INDUGEVI/', '5.prensa2(10).jpg', 67, 0, 700, 500),
(491, 'INDUGEVI/', '5.prensa2(11).jpg', 67, 0, 700, 500),
(493, 'INDUGEVI/', '6.bombadevacio1001(1).jpg', 68, 0, 700, 500),
(494, 'INDUGEVI/', '6.bombadevacio1001(2).jpg', 68, 0, 700, 500),
(495, 'INDUGEVI/', '6.bombadevacio1001(3).jpg', 68, 0, 700, 500),
(497, 'INDUGEVI/', '7.bombadevacio1002(1).jpg', 69, 0, 700, 500),
(498, 'INDUGEVI/', '7.bombadevacio1002(2).jpg', 69, 0, 700, 500),
(499, 'INDUGEVI/', '7.bombadevacio1002(3).jpg', 69, 0, 700, 500),
(500, 'INDUGEVI/', '7.bombadevacio1002(4).jpg', 69, 0, 700, 500),
(502, 'INDUGEVI/', '8.bombadevacio2000(1).jpg', 70, 0, 700, 500),
(503, 'INDUGEVI/', '8.bombadevacio2000(2).jpg', 70, 0, 700, 500),
(504, 'INDUGEVI/', '8.bombadevacio2000(3).jpg', 70, 0, 700, 500),
(505, 'INDUGEVI/', '8.bombadevacio2000(4).jpg', 70, 0, 700, 500),
(507, 'INDUGEVI/', '9.trendesecado(1).jpg', 71, 0, 700, 500),
(508, 'INDUGEVI/', '9.trendesecado(2).jpg', 71, 0, 700, 500),
(509, 'INDUGEVI/', '9.trendesecado(3).jpg', 71, 0, 700, 500),
(510, 'INDUGEVI/', '9.trendesecado(4).jpg', 71, 0, 700, 500),
(511, 'INDUGEVI/', '9.trendesecado(5).jpg', 71, 0, 700, 500),
(512, 'INDUGEVI/', '9.trendesecado(6).jpg', 71, 0, 700, 500),
(513, 'INDUGEVI/', '9.trendesecado(7).jpg', 71, 0, 700, 500),
(514, 'INDUGEVI/', '9.trendesecado(8).jpg', 71, 0, 700, 500),
(515, 'INDUGEVI/', '9.trendesecado(9).jpg', 71, 0, 700, 500),
(516, 'INDUGEVI/', '9.trendesecado(10).jpg', 71, 0, 700, 500),
(517, 'INDUGEVI/', '9.trendesecado(11).jpg', 71, 0, 700, 500),
(518, 'INDUGEVI/', '9.trendesecado(12).jpg', 71, 0, 700, 500),
(519, 'INDUGEVI/', '9.trendesecado(13).jpg', 71, 0, 700, 500),
(520, 'INDUGEVI/', '9.trendesecado(14).jpg', 71, 0, 700, 500),
(521, 'INDUGEVI/', '9.trendesecado(15).jpg', 71, 0, 700, 500),
(522, 'INDUGEVI/', '9.trendesecado(16).jpg', 71, 0, 700, 500),
(523, 'INDUGEVI/', '9.trendesecado(17).jpg', 71, 0, 700, 500),
(524, 'INDUGEVI/', '9.trendesecado(18).jpg', 71, 0, 700, 500),
(525, 'INDUGEVI/', '9.trendesecado(19).jpg', 71, 0, 700, 500),
(526, 'INDUGEVI/', '9.trendesecado(20).jpg', 71, 0, 700, 500),
(528, 'INDUGEVI/', '9.trendesecado(21).jpg', 71, 1, 700, 500),
(529, 'INDUGEVI/', '9.trendesecado(22).jpg', 71, 1, 700, 500),
(530, 'INDUGEVI/', '9.trendesecado(23).jpg', 71, 1, 700, 500),
(531, 'INDUGEVI/', '9.trendesecado(24).jpg', 71, 1, 700, 500),
(532, 'INDUGEVI/', '9.trendesecado(25).jpg', 71, 1, 700, 500),
(533, 'INDUGEVI/', '9.trendesecado(26).jpg', 71, 1, 700, 500),
(534, 'INDUGEVI/', '9.trendesecado(27).jpg', 71, 1, 700, 500),
(535, 'INDUGEVI/', '9.trendesecado(28).jpg', 71, 1, 700, 500),
(536, 'INDUGEVI/', '9.trendesecado(29).jpg', 71, 1, 700, 500),
(537, 'INDUGEVI/', '9.trendesecado(30).jpg', 71, 1, 700, 500),
(538, 'INDUGEVI/', '9.trendesecado(31).jpg', 71, 1, 700, 500),
(539, 'INDUGEVI/', '9.trendesecado(32).jpg', 71, 1, 700, 500),
(540, 'INDUGEVI/', '9.trendesecado(33).jpg', 71, 1, 700, 500),
(541, 'INDUGEVI/', '9.trendesecado(34).jpg', 71, 1, 700, 500),
(542, 'INDUGEVI/', '9.trendesecado(35).jpg', 71, 1, 700, 500),
(543, 'INDUGEVI/', '9.trendesecado(36).jpg', 71, 1, 700, 500),
(544, 'INDUGEVI/', '9.trendesecado(37).jpg', 71, 1, 700, 500),
(545, 'INDUGEVI/', '9.trendesecado(38).jpg', 71, 1, 700, 500),
(546, 'INDUGEVI/', '9.trendesecado(39).jpg', 71, 1, 700, 500),
(547, 'INDUGEVI/', '9.trendesecado(40).jpg', 71, 1, 700, 500),
(549, 'INDUGEVI/', '9.trendesecado(41).jpg', 71, 2, 700, 500),
(550, 'INDUGEVI/', '9.trendesecado(42).jpg', 71, 2, 700, 500),
(551, 'INDUGEVI/', '9.trendesecado(43).jpg', 71, 2, 700, 500),
(552, 'INDUGEVI/', '9.trendesecado(44).jpg', 71, 2, 700, 500),
(553, 'INDUGEVI/', '9.trendesecado(45).jpg', 71, 2, 700, 500),
(554, 'INDUGEVI/', '9.trendesecado(46).jpg', 71, 2, 700, 500),
(555, 'INDUGEVI/', '9.trendesecado(47).jpg', 71, 2, 700, 500),
(556, 'INDUGEVI/', '9.trendesecado(48).jpg', 71, 2, 700, 500),
(557, 'INDUGEVI/', '9.trendesecado(49).jpg', 71, 2, 700, 500),
(558, 'INDUGEVI/', '9.trendesecado(50).jpg', 71, 2, 700, 500),
(559, 'INDUGEVI/', '9.trendesecado(51).jpg', 71, 2, 700, 500),
(560, 'INDUGEVI/', '9.trendesecado(52).jpg', 71, 2, 700, 500),
(561, 'INDUGEVI/', '9.trendesecado(53).jpg', 71, 2, 700, 500),
(562, 'INDUGEVI/', '9.trendesecado(54).jpg', 71, 2, 700, 500),
(563, 'INDUGEVI/', '9.trendesecado(55).jpg', 71, 2, 700, 500),
(564, 'INDUGEVI/', '9.trendesecado(56).jpg', 71, 2, 700, 500),
(565, 'INDUGEVI/', '9.trendesecado(57).jpg', 71, 2, 700, 500),
(566, 'INDUGEVI/', '9.trendesecado(58).jpg', 71, 2, 700, 500),
(567, 'INDUGEVI/', '9.trendesecado(59).jpg', 71, 2, 700, 500),
(568, 'INDUGEVI/', '9.trendesecado(60).jpg', 71, 2, 700, 500),
(570, 'INDUGEVI/', '9.trendesecado(61).jpg', 71, 3, 700, 500),
(571, 'INDUGEVI/', '9.trendesecado(62).jpg', 71, 3, 700, 500),
(572, 'INDUGEVI/', '9.trendesecado(63).jpg', 71, 3, 700, 500),
(573, 'INDUGEVI/', '9.trendesecado(64).jpg', 71, 3, 700, 500),
(574, 'INDUGEVI/', '9.trendesecado(65).jpg', 71, 3, 700, 500),
(575, 'INDUGEVI/', '9.trendesecado(66).jpg', 71, 3, 700, 500),
(576, 'INDUGEVI/', '9.trendesecado(67).jpg', 71, 3, 700, 500),
(578, 'INDUGEVI/', '10.bombadilucionformador5(1).jpg', 72, 0, 700, 500),
(579, 'INDUGEVI/', '10.bombadilucionformador5(2).jpg', 72, 0, 700, 500),
(580, 'INDUGEVI/', '10.bombadilucionformador5(3).jpg', 72, 0, 700, 500),
(582, 'INDUGEVI/', '11.bombarecuperaciontanqueposeta(1).jpg', 73, 0, 700, 500),
(583, 'INDUGEVI/', '11.bombarecuperaciontanqueposeta(2).jpg', 73, 0, 700, 500),
(584, 'INDUGEVI/', '11.bombarecuperaciontanqueposeta(3).jpg', 73, 0, 700, 500),
(586, 'INDUGEVI/', '12.bombadilucionformador1(1).jpg', 74, 0, 700, 500),
(587, 'INDUGEVI/', '12.bombadilucionformador1(2).jpg', 74, 0, 700, 500),
(588, 'INDUGEVI/', '12.bombadilucionformador1(3).jpg', 74, 0, 700, 500),
(590, 'INDUGEVI/', '13.bombaaguadesello(1).jpg', 75, 0, 700, 500),
(591, 'INDUGEVI/', '13.bombaaguadesello(2).jpg', 75, 0, 700, 500),
(592, 'INDUGEVI/', '13.bombaaguadesello(3).jpg', 75, 0, 700, 500),
(594, 'INDUGEVI/', '14.bombaniveltanquebombadevacio(1).jpg', 76, 0, 700, 500),
(595, 'INDUGEVI/', '14.bombaniveltanquebombadevacio(2).jpg', 76, 0, 700, 500),
(596, 'INDUGEVI/', '14.bombaniveltanquebombadevacio(3).jpg', 76, 0, 700, 500),
(598, 'INDUGEVI/', '15.bombaseparaciontanquedevacio2000(1).jpg', 77, 0, 700, 500),
(599, 'INDUGEVI/', '15.bombaseparaciontanquedevacio2000(2).jpg', 77, 0, 700, 500),
(600, 'INDUGEVI/', '15.bombaseparaciontanquedevacio2000(3).jpg', 77, 0, 700, 500),
(602, 'INDUGEVI/', '16.bombaseparaciontanquedevacio1002(1).jpg', 78, 0, 700, 500),
(603, 'INDUGEVI/', '16.bombaseparaciontanquedevacio1002(2).jpg', 78, 0, 700, 500),
(604, 'INDUGEVI/', '16.bombaseparaciontanquedevacio1002(3).jpg', 78, 0, 700, 500),
(606, 'INDUGEVI/', '17.bombaseparaciontanquevacio1001(1).jpg', 79, 0, 700, 500),
(607, 'INDUGEVI/', '17.bombaseparaciontanquevacio1001(2).jpg', 79, 0, 700, 500),
(608, 'INDUGEVI/', '17.bombaseparaciontanquevacio1001(3).jpg', 79, 0, 700, 500),
(610, 'INDUGEVI/', '18.bombacondensado1(1).jpg', 80, 0, 700, 500),
(611, 'INDUGEVI/', '18.bombacondensado1(2).jpg', 80, 0, 700, 500),
(612, 'INDUGEVI/', '18.bombacondensado1(3).jpg', 80, 0, 700, 500),
(614, 'INDUGEVI/', '19.bombacondensado2(1).jpg', 81, 0, 700, 500),
(615, 'INDUGEVI/', '19.bombacondensado2(2).jpg', 81, 0, 700, 500),
(616, 'INDUGEVI/', '19.bombacondensado2(3).jpg', 81, 0, 700, 500),
(618, 'INDUGEVI/', '20.calandria(1).jpg', 82, 0, 700, 500),
(619, 'INDUGEVI/', '20.calandria(2).jpg', 82, 0, 700, 500),
(620, 'INDUGEVI/', '20.calandria(3).jpg', 82, 0, 700, 500),
(621, 'INDUGEVI/', '20.calandria(4).jpg', 82, 0, 700, 500),
(622, 'INDUGEVI/', '20.calandria(5).jpg', 82, 0, 700, 500),
(624, 'INDUGEVI/', '21.pope(1).jpg', 83, 0, 700, 500),
(625, 'INDUGEVI/', '21.pope(2).jpg', 83, 0, 700, 500),
(626, 'INDUGEVI/', '21.pope(3).jpg', 83, 0, 700, 500),
(627, 'INDUGEVI/', '21.pope(4).jpg', 83, 0, 700, 500),
(628, 'INDUGEVI/', '21.pope(5).jpg', 83, 0, 700, 500),
(629, 'INDUGEVI/', '21.pope(6).jpg', 83, 0, 700, 500),
(630, 'INDUGEVI/', '21.pope(7).jpg', 83, 0, 700, 500),
(631, 'INDUGEVI/', '21.pope(8).jpg', 83, 0, 700, 500),
(632, 'INDUGEVI/', '21.pope(9).jpg', 83, 0, 700, 500),
(633, 'INDUGEVI/', '21.pope(10).jpg', 83, 0, 700, 500),
(635, 'INDUGEVI/', '22.freno(1).jpg', 84, 0, 700, 500),
(636, 'INDUGEVI/', '22.freno(2).jpg', 84, 0, 700, 500),
(637, 'INDUGEVI/', '22.freno(3).jpg', 84, 0, 700, 500),
(639, 'INDUGEVI/', '23.rebobinadora(1).jpg', 85, 0, 700, 500),
(640, 'INDUGEVI/', '23.rebobinadora(2).jpg', 85, 0, 700, 500),
(641, 'INDUGEVI/', '23.rebobinadora(3).jpg', 85, 0, 700, 500),
(642, 'INDUGEVI/', '23.rebobinadora(4).jpg', 85, 0, 700, 500),
(643, 'INDUGEVI/', '23.rebobinadora(5).jpg', 85, 0, 700, 500),
(644, 'INDUGEVI/', '23.rebobinadora(6).jpg', 85, 0, 700, 500),
(645, 'INDUGEVI/', '23.rebobinadora(7).jpg', 85, 0, 700, 500),
(646, 'INDUGEVI/', '23.rebobinadora(8).jpg', 85, 0, 700, 500),
(647, 'INDUGEVI/', '23.rebobinadora(9).jpg', 85, 0, 700, 500),
(648, 'INDUGEVI/', '23.rebobinadora(10).jpg', 85, 0, 700, 500),
(649, 'INDUGEVI/', '23.rebobinadora(11).jpg', 85, 0, 700, 500),
(650, 'INDUGEVI/', '23.rebobinadora(12).jpg', 85, 0, 700, 500),
(651, 'INDUGEVI/', '23.rebobinadora(13).jpg', 85, 0, 700, 500),
(653, 'INDUGEVI/', '24.etractorgases(1).jpg', 86, 0, 700, 500),
(654, 'INDUGEVI/', '24.etractorgases(2).jpg', 86, 0, 700, 500),
(655, 'INDUGEVI/', '24.etractorgases(3).jpg', 86, 0, 700, 500),
(657, 'INDUGEVI/', '25.compactadora(1).jpg', 87, 0, 700, 500),
(658, 'INDUGEVI/', '25.compactadora(2).jpg', 87, 0, 700, 500),
(659, 'INDUGEVI/', '25.compactadora(3).jpg', 87, 0, 700, 500);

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
(42, 'FRIXO 177 PREMIUM', '', 'Sintetico', 'Grasa', 'H2', 'FRIXO', 11, 1, '2024-02-05 18:06:07', 2, NULL, NULL),
(43, 'FRIXO 315', '', 'Sintetico', 'Aceite', 'H2', 'FRIXO', 17, 1, '2024-02-05 18:11:10', 2, NULL, NULL),
(44, 'FRIXO 318', '', 'Mineral', 'Aceite', 'H2', 'FRIXO', 3, 1, '2024-02-05 18:13:19', 2, NULL, NULL),
(45, 'FRIXO 365', '', 'Sintetico', 'Aceite', 'H2', 'FRIXO', 16, 1, '2024-02-05 18:15:16', 2, NULL, NULL),
(46, 'MULTIPROPOSITO EP2', '', 'Mineral', 'Grasa', 'H2', 'TERPEL', 11, 1, '2024-02-05 18:16:42', 2, NULL, NULL),
(47, 'OKS 511', '', 'Mineral', 'Pelicula Solida', 'H2', 'OKS', 16, 1, '2024-02-05 18:19:14', 2, NULL, NULL);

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
  `qr` int NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `mecanismos`
--

INSERT INTO `mecanismos` (`id_mecanismos`, `codigoempresa`, `id_componente`, `descripcion`, `tipos_lub`, `consecutivo`, `tempoperacion`, `activo`, `fecha_registro`, `id_usuario`, `qr`) VALUES
(1, 'PP5-001', 1, 'RODILLOS DE PISO', NULL, 1, 0, 1, '2024-02-05 18:21:50', 0, 0),
(2, 'PP5-002', 1, 'REDUCTOR', NULL, 2, 0, 1, '2024-02-05 18:21:50', 0, 0),
(3, 'PP5-003', 1, 'CHUMACERAS SUPERIORES', NULL, 3, 0, 1, '2024-02-05 18:21:50', 0, 0),
(4, 'PP5-004', 1, 'CHUMACERAS INFERIORES', NULL, 4, 0, 1, '2024-02-05 18:21:50', 0, 0),
(5, 'PP5-005', 2, 'RODAMIENTOS MOTOR', NULL, 5, 0, 1, '2024-02-05 18:21:50', 0, 0),
(6, 'PP5-006', 2, 'RODAMIENTOS EJE PRINCIPAL', NULL, 6, 0, 1, '2024-02-05 18:21:50', 0, 0),
(7, 'PP5-007', 3, 'RODAMIENTOS MOTOR', NULL, 7, 0, 1, '2024-02-05 18:21:50', 0, 0),
(8, 'PP5-008', 3, 'BOMBA', NULL, 8, 0, 1, '2024-02-05 18:21:50', 0, 0),
(9, 'PP5-009', 4, 'RODAMIENTOS MOTOR', NULL, 9, 0, 1, '2024-02-05 18:21:50', 0, 0),
(10, 'PP5-010', 4, 'CHUMACERAS', NULL, 10, 0, 1, '2024-02-05 18:21:50', 0, 0),
(11, 'PP5-011', 5, 'HUSILLO', NULL, 11, 0, 1, '2024-02-05 18:21:50', 0, 0),
(12, 'PP5-012', 6, 'BOMBA', NULL, 12, 0, 1, '2024-02-05 18:21:50', 0, 0),
(13, 'PP5-013', 7, 'RODAMIENTOS MOTOR', NULL, 13, 0, 1, '2024-02-05 18:21:50', 0, 0),
(14, 'PP5-014', 7, 'CHUMACERAS', NULL, 14, 0, 1, '2024-02-05 18:21:50', 0, 0),
(15, 'PP5-015', 8, 'CILINDROS', NULL, 15, 0, 1, '2024-02-05 18:21:50', 0, 0),
(16, 'PP5-016', 9, 'RODAMIENTOS MOTOR', NULL, 16, 0, 1, '2024-02-05 18:21:50', 0, 0),
(17, 'PP5-017', 9, 'RODAMIENTO', NULL, 17, 0, 1, '2024-02-05 18:21:50', 0, 0),
(18, 'PP5-018', 10, 'RODAMIENTOS MOTOR', NULL, 18, 0, 1, '2024-02-05 18:21:50', 0, 0),
(19, 'PP5-019', 10, 'BOMBA', NULL, 19, 0, 1, '2024-02-05 18:21:50', 0, 0),
(20, 'PP5-020', 11, 'VALVULAS', NULL, 20, 0, 1, '2024-02-05 18:21:50', 0, 0),
(21, 'PP5-021', 12, 'RODAMIENTOS MOTOR', NULL, 21, 0, 1, '2024-02-05 18:21:50', 0, 0),
(22, 'PP5-022', 12, 'RODAMIENTOS', NULL, 22, 0, 1, '2024-02-05 18:21:50', 0, 0),
(23, 'PP5-023', 13, 'BOMBA', NULL, 23, 0, 1, '2024-02-05 18:21:50', 0, 0),
(24, 'PP5-024', 14, 'VALVULAS', NULL, 24, 0, 1, '2024-02-05 18:21:50', 0, 0),
(25, 'PP5-025', 15, 'RODAMIENTOS', NULL, 25, 0, 1, '2024-02-05 18:21:50', 0, 0),
(26, 'PP5-026', 16, 'MOTORREDUCTOR', NULL, 26, 0, 1, '2024-02-05 18:21:50', 0, 0),
(27, 'PP5-027', 16, 'ENGRANAJES', NULL, 27, 0, 1, '2024-02-05 18:21:50', 0, 0),
(28, 'PP5-028', 16, 'CHUMACERAS', NULL, 28, 0, 1, '2024-02-05 18:21:50', 0, 0),
(29, 'PP5-029', 17, 'REDUCTOR', NULL, 29, 0, 1, '2024-02-05 18:21:50', 0, 0),
(30, 'PP5-030', 17, 'RODAMIENTOS', NULL, 30, 0, 1, '2024-02-05 18:21:50', 0, 0),
(31, 'PP5-031', 18, 'UNIDAD HIDRAULICA', NULL, 31, 0, 1, '2024-02-05 18:21:50', 0, 0),
(32, 'PP5-032', 19, 'CHUMACERAS', NULL, 32, 0, 1, '2024-02-05 18:21:51', 0, 0),
(33, 'PP5-033', 20, 'VALVULA', NULL, 33, 0, 1, '2024-02-05 18:21:51', 0, 0),
(34, 'PP5-034', 21, 'CHUMACERAS', NULL, 34, 0, 1, '2024-02-05 18:21:51', 0, 0),
(35, 'PP5-035', 22, 'VALVULA', NULL, 35, 0, 1, '2024-02-05 18:21:51', 0, 0),
(36, 'PP5-036', 23, 'CHUMACERAS', NULL, 36, 0, 1, '2024-02-05 18:21:51', 0, 0),
(37, 'PP5-037', 24, 'BOMBA', NULL, 37, 0, 1, '2024-02-05 18:21:51', 0, 0),
(38, 'PP5-038', 25, 'BOMBA', NULL, 38, 0, 1, '2024-02-05 18:21:51', 0, 0),
(39, 'PP5-039', 25, 'VALVULA', NULL, 39, 0, 1, '2024-02-05 18:21:51', 0, 0),
(40, 'PP5-040', 26, 'RODAMIENTOS MOTOR', NULL, 40, 0, 1, '2024-02-05 18:21:51', 0, 0),
(41, 'PP5-041', 27, 'BOMBA', NULL, 41, 0, 1, '2024-02-05 18:21:51', 0, 0),
(42, 'PP5-042', 28, 'BOMBA', NULL, 42, 0, 1, '2024-02-05 18:21:51', 0, 0),
(43, 'PP5-043', 28, 'VALVULA', NULL, 43, 0, 1, '2024-02-05 18:21:51', 0, 0),
(44, 'PP5-044', 29, 'BOMBA', NULL, 44, 0, 1, '2024-02-05 18:21:51', 0, 0),
(45, 'PP5-045', 29, 'VALVULA', NULL, 45, 0, 1, '2024-02-05 18:21:51', 0, 0),
(46, 'PP5-046', 30, 'BOMBA', NULL, 46, 0, 1, '2024-02-05 18:21:51', 0, 0),
(47, 'PP5-047', 31, 'BOMBA', NULL, 47, 0, 1, '2024-02-05 18:21:51', 0, 0),
(48, 'PP5-048', 31, 'VALVULA', NULL, 48, 0, 1, '2024-02-05 18:21:51', 0, 0),
(49, 'PP5-049', 32, 'BOMBA', NULL, 49, 0, 1, '2024-02-05 18:21:51', 0, 0),
(50, 'PP5-050', 32, 'VALVULA', NULL, 50, 0, 1, '2024-02-05 18:21:51', 0, 0),
(51, 'PP5-051', 33, 'BOMBA', NULL, 51, 0, 1, '2024-02-05 18:21:51', 0, 0),
(52, 'PP5-052', 34, 'CHUMACERAS', NULL, 52, 0, 1, '2024-02-05 18:21:51', 0, 0),
(53, 'PP5-053', 35, 'VALVULA', NULL, 53, 0, 1, '2024-02-05 18:21:51', 0, 0),
(54, 'PP5-054', 36, 'CHUMACERAS', NULL, 54, 0, 1, '2024-02-05 18:21:51', 0, 0),
(55, 'PP5-055', 37, 'VALVULA', NULL, 55, 0, 1, '2024-02-05 18:21:51', 0, 0),
(56, 'PP5-056', 38, 'CHUMACERAS', NULL, 56, 0, 1, '2024-02-05 18:21:51', 0, 0),
(57, 'PP5-057', 39, 'VALVULA', NULL, 57, 0, 1, '2024-02-05 18:21:51', 0, 0),
(58, 'PP5-058', 40, 'UNIDAD HIDRAULICA', NULL, 58, 0, 1, '2024-02-05 18:21:51', 0, 0),
(59, 'PP5-059', 41, 'GUIAS', NULL, 59, 0, 1, '2024-02-05 18:21:51', 0, 0),
(60, 'PP5-060', 42, 'CILINDROS', NULL, 60, 0, 1, '2024-02-05 18:21:51', 0, 0),
(61, 'MP4-061', 43, 'BOMBA', NULL, 61, 0, 1, '2024-02-05 18:21:51', 0, 0),
(62, 'MP4-062', 44, 'BOMBA', NULL, 62, 0, 1, '2024-02-05 18:21:51', 0, 0),
(63, 'MP4-063', 44, 'VALVULA', NULL, 63, 0, 1, '2024-02-05 18:21:51', 0, 0),
(64, 'MP4-064', 45, 'BOMBA', NULL, 64, 0, 1, '2024-02-05 18:21:51', 0, 0),
(65, 'MP4-065', 45, 'VALVULA', NULL, 65, 0, 1, '2024-02-05 18:21:51', 0, 0),
(66, 'MP4-066', 46, 'RODAMIENTOS MOTOR', NULL, 66, 0, 1, '2024-02-05 18:21:51', 0, 0),
(67, 'MP4-067', 47, 'BOMBA', NULL, 67, 0, 1, '2024-02-05 18:21:51', 0, 0),
(68, 'MP4-068', 48, 'BOMBA', NULL, 68, 0, 1, '2024-02-05 18:21:51', 0, 0),
(69, 'MP4-069', 49, 'RODAMIENTO', NULL, 69, 0, 1, '2024-02-05 18:21:51', 0, 0),
(70, 'MP4-070', 50, 'BOMBA', NULL, 70, 0, 1, '2024-02-05 18:21:51', 0, 0),
(71, 'MP4-071', 51, 'RODAMIENTOS MOTOR', NULL, 71, 0, 1, '2024-02-05 18:21:51', 0, 0),
(72, 'MP4-072', 52, 'BOMBA', NULL, 72, 0, 1, '2024-02-05 18:21:51', 0, 0),
(73, 'MP4-073', 53, 'REDUCTOR', NULL, 73, 0, 1, '2024-02-05 18:21:51', 0, 0),
(74, 'MP4-074', 54, 'RODAMIENTOS', NULL, 74, 0, 1, '2024-02-05 18:21:51', 0, 0),
(75, 'MP4-075', 55, 'RODAMIENTOS', NULL, 75, 0, 1, '2024-02-05 18:21:51', 0, 0),
(76, 'MP4-076', 56, 'BOMBA', NULL, 76, 0, 1, '2024-02-05 18:21:51', 0, 0),
(77, 'MP4-077', 57, 'RODAMIENTOS LO Y LM', NULL, 77, 0, 1, '2024-02-05 18:21:51', 0, 0),
(78, 'MP4-078', 58, 'CHUMACERAS LO Y LM', NULL, 78, 0, 1, '2024-02-05 18:21:51', 0, 0),
(79, 'MP4-079', 59, 'CAJA ENGRANAJES LO Y LM', NULL, 79, 0, 1, '2024-02-05 18:21:51', 0, 0),
(80, 'MP4-080', 59, 'CHUMACERAS LO Y LM', NULL, 80, 0, 1, '2024-02-05 18:21:51', 0, 0),
(81, 'MP4-081', 60, 'CAJA ENGRANAJES LO Y LM', NULL, 81, 0, 1, '2024-02-05 18:21:51', 0, 0),
(82, 'MP4-082', 61, 'RODAMIENTOS LO Y LM', NULL, 82, 0, 1, '2024-02-05 18:21:51', 0, 0),
(83, 'MP4-083', 62, 'CHUMACERAS LO Y LM', NULL, 83, 0, 1, '2024-02-05 18:21:51', 0, 0),
(84, 'MP4-084', 63, 'RODAMIENTOS LO Y LM', NULL, 84, 0, 1, '2024-02-05 18:21:51', 0, 0),
(85, 'MP4-085', 63, 'BUJES LO Y LM', NULL, 85, 0, 1, '2024-02-05 18:21:51', 0, 0),
(86, 'MP4-086', 64, 'RODAMIENTOS', NULL, 86, 0, 1, '2024-02-05 18:21:51', 0, 0),
(87, 'MP4-087', 65, 'CARTER', NULL, 87, 0, 1, '2024-02-05 18:21:51', 0, 0),
(88, 'MP4-088', 66, 'CHUMACERAS LO Y LM', NULL, 88, 0, 1, '2024-02-05 18:21:51', 0, 0),
(89, 'MP4-089', 67, 'CHUMACERAS LO Y LM', NULL, 89, 0, 1, '2024-02-05 18:21:51', 0, 0),
(90, 'MP4-090', 68, 'RODAMIENTOS LO Y LM', NULL, 90, 0, 1, '2024-02-05 18:21:51', 0, 0),
(91, 'MP4-091', 68, 'BUJE LO Y LM', NULL, 91, 0, 1, '2024-02-05 18:21:51', 0, 0),
(92, 'MP4-092', 69, 'MOTORREDUCTOR', NULL, 92, 0, 1, '2024-02-05 18:21:51', 0, 0),
(93, 'MP4-093', 69, 'ACOPLE', NULL, 93, 0, 1, '2024-02-05 18:21:51', 0, 0),
(94, 'MP4-094', 70, 'CHUMACERAS LO Y LM', NULL, 94, 0, 1, '2024-02-05 18:21:51', 0, 0),
(95, 'MP4-095', 71, 'UNIDAD DE MANTENIMIENTO', NULL, 95, 0, 1, '2024-02-05 18:21:51', 0, 0),
(96, 'MP4-096', 72, 'CHUMACERAS LO Y LM', NULL, 96, 0, 1, '2024-02-05 18:21:51', 0, 0),
(97, 'MP4-097', 73, 'RODAMIENTOS MOTOR', NULL, 97, 0, 1, '2024-02-05 18:21:51', 0, 0),
(98, 'MP4-098', 73, 'REDUCTOR', NULL, 98, 0, 1, '2024-02-05 18:21:51', 0, 0),
(99, 'MP4-099', 73, 'ACOPLE', NULL, 99, 0, 1, '2024-02-05 18:21:51', 0, 0),
(100, 'MP4-100', 74, 'CHUMACERAS LO Y LM', NULL, 100, 0, 1, '2024-02-05 18:21:51', 0, 0),
(101, 'MP4-101', 74, 'BUJES LO Y LM', NULL, 101, 0, 1, '2024-02-05 18:21:51', 0, 0),
(102, 'MP4-102', 75, 'CHUMACERAS LO Y LM', NULL, 102, 0, 1, '2024-02-05 18:21:51', 0, 0),
(103, 'MP4-103', 76, 'BOMBA', NULL, 103, 0, 1, '2024-02-05 18:21:51', 0, 0),
(104, 'MP4-104', 76, 'VALVULA', NULL, 104, 0, 1, '2024-02-05 18:21:51', 0, 0),
(105, 'MP4-105', 77, 'REDUCTOR', NULL, 105, 0, 1, '2024-02-05 18:21:51', 0, 0),
(106, 'MP4-106', 77, 'ACOPLE', NULL, 106, 0, 1, '2024-02-05 18:21:51', 0, 0),
(107, 'MP4-107', 77, 'CHUMACERA', NULL, 107, 0, 1, '2024-02-05 18:21:51', 0, 0),
(108, 'MP4-108', 78, 'BOMBA', NULL, 108, 0, 1, '2024-02-05 18:21:51', 0, 0),
(109, 'MP4-109', 78, 'VALVULA', NULL, 109, 0, 1, '2024-02-05 18:21:51', 0, 0),
(110, 'MP4-110', 79, 'RODAMIENTOS', NULL, 110, 0, 1, '2024-02-05 18:21:51', 0, 0),
(111, 'MP4-111', 80, 'RODAMIENTOS', NULL, 111, 0, 1, '2024-02-05 18:21:51', 0, 0),
(112, 'MP4-112', 81, 'RODAMIENTOS', NULL, 112, 0, 1, '2024-02-05 18:21:51', 0, 0),
(113, 'MP4-113', 82, 'RODAMIENTOS', NULL, 113, 0, 1, '2024-02-05 18:21:51', 0, 0),
(114, 'MP4-114', 83, 'RODAMIENTOS', NULL, 114, 0, 1, '2024-02-05 18:21:51', 0, 0),
(115, 'MP4-115', 84, 'RODAMIENTOS', NULL, 115, 0, 1, '2024-02-05 18:21:51', 0, 0),
(116, 'MP4-116', 85, 'RODAMIENTOS', NULL, 116, 0, 1, '2024-02-05 18:21:51', 0, 0),
(117, 'MP4-117', 86, 'BOMBA', NULL, 117, 0, 1, '2024-02-05 18:21:51', 0, 0),
(118, 'MP4-118', 87, 'BOMBA', NULL, 118, 0, 1, '2024-02-05 18:21:51', 0, 0),
(119, 'MP4-119', 88, 'CHUMACERAS LO Y LM', NULL, 119, 0, 1, '2024-02-05 18:21:51', 0, 0),
(120, 'MP4-120', 89, 'CHUMACERAS LO Y LM', NULL, 120, 0, 1, '2024-02-05 18:21:51', 0, 0),
(121, 'MP4-121', 90, 'REDUCTOR', NULL, 121, 0, 1, '2024-02-05 18:21:51', 0, 0),
(122, 'MP4-122', 90, 'ACOPLE', NULL, 122, 0, 1, '2024-02-05 18:21:51', 0, 0),
(123, 'MP4-123', 90, 'CHUMACERAS', NULL, 123, 0, 1, '2024-02-05 18:21:51', 0, 0),
(124, 'MP4-124', 91, 'REDUCTOR', NULL, 124, 0, 1, '2024-02-05 18:21:51', 0, 0),
(125, 'MP4-125', 91, 'ACOPLE', NULL, 125, 0, 1, '2024-02-05 18:21:51', 0, 0),
(126, 'MP4-126', 91, 'CHUMACERAS', NULL, 126, 0, 1, '2024-02-05 18:21:51', 0, 0),
(127, 'MP4-127', 92, 'CHUMACERAS LO Y LM', NULL, 127, 0, 1, '2024-02-05 18:21:51', 0, 0),
(128, 'MP4-129', 93, 'CHUMACERAS LO Y LM', NULL, 129, 0, 1, '2024-02-05 18:21:51', 0, 0),
(129, 'MP4-130', 94, 'CHUMACERAS LO Y LM', NULL, 130, 0, 1, '2024-02-05 18:21:51', 0, 0),
(130, 'MP4-131', 95, 'CHUMACERAS LO Y LM', NULL, 131, 0, 1, '2024-02-05 18:21:51', 0, 0),
(131, 'MP4-132', 96, 'CHUMACERAS LO Y LM', NULL, 132, 0, 1, '2024-02-05 18:21:51', 0, 0),
(132, 'MP4-133', 97, 'CHUMACERAS LO Y LM', NULL, 133, 0, 1, '2024-02-05 18:21:51', 0, 0),
(133, 'MP4-134', 98, 'CHUMACERAS LO Y LM', NULL, 134, 0, 1, '2024-02-05 18:21:51', 0, 0),
(134, 'MP4-135', 99, 'CHUMACERAS LO Y LM', NULL, 135, 0, 1, '2024-02-05 18:21:51', 0, 0),
(135, 'MP4-136', 100, 'CHUMACERAS LO Y LM', NULL, 136, 0, 1, '2024-02-05 18:21:51', 0, 0),
(136, 'MP4-137', 101, 'CHUMACERAS LO Y LM', NULL, 137, 0, 1, '2024-02-05 18:21:51', 0, 0),
(137, 'MP4-138', 102, 'CHUMACERAS LO Y LM', NULL, 138, 0, 1, '2024-02-05 18:21:51', 0, 0),
(138, 'MP4-139', 103, 'CHUMACERAS LO Y LM', NULL, 139, 0, 1, '2024-02-05 18:21:51', 0, 0),
(139, 'MP4-140', 104, 'CHUMACERAS LO Y LM', NULL, 140, 0, 1, '2024-02-05 18:21:51', 0, 0),
(140, 'MP4-141', 105, 'CHUMACERAS LO Y LM', NULL, 141, 0, 1, '2024-02-05 18:21:51', 0, 0),
(141, 'MP4-142', 106, 'CHUMACERAS LO Y LM', NULL, 142, 0, 1, '2024-02-05 18:21:51', 0, 0),
(142, 'MP4-143', 107, 'CHUMACERAS LO Y LM', NULL, 143, 0, 1, '2024-02-05 18:21:51', 0, 0),
(143, 'MP4-144', 108, 'CHUMACERAS LO Y LM', NULL, 144, 0, 1, '2024-02-05 18:21:51', 0, 0),
(144, 'MP4-145', 109, 'CHUMACERAS LO Y LM', NULL, 145, 0, 1, '2024-02-05 18:21:51', 0, 0),
(145, 'MP4-146', 110, 'CHUMACERAS LO Y LM', NULL, 146, 0, 1, '2024-02-05 18:21:51', 0, 0),
(146, 'MP4-147', 111, 'CHUMACERAS LO Y LM', NULL, 147, 0, 1, '2024-02-05 18:21:51', 0, 0),
(147, 'MP4-148', 112, 'CHUMACERAS LO Y LM', NULL, 148, 0, 1, '2024-02-05 18:21:51', 0, 0),
(148, 'MP4-149', 113, 'CHUMACERAS LO Y LM', NULL, 149, 0, 1, '2024-02-05 18:21:51', 0, 0),
(149, 'MP4-150', 114, 'CHUMACERAS LO Y LM', NULL, 150, 0, 1, '2024-02-05 18:21:51', 0, 0),
(150, 'MP4-151', 115, 'CHUMACERAS LO Y LM', NULL, 151, 0, 1, '2024-02-05 18:21:51', 0, 0),
(151, 'MP4-152', 116, 'CHUMACERAS LO Y LM', NULL, 152, 0, 1, '2024-02-05 18:21:51', 0, 0),
(152, 'MP4-153', 117, 'CHUMACERAS LO Y LM', NULL, 153, 0, 1, '2024-02-05 18:21:51', 0, 0),
(153, 'MP4-154', 118, 'CHUMACERAS LO Y LM', NULL, 154, 0, 1, '2024-02-05 18:21:51', 0, 0),
(154, 'MP4-155', 119, 'CHUMACERAS LO Y LM', NULL, 155, 0, 1, '2024-02-05 18:21:51', 0, 0),
(155, 'MP4-156', 120, 'CHUMACERAS LO Y LM', NULL, 156, 0, 1, '2024-02-05 18:21:51', 0, 0),
(156, 'MP4-157', 121, 'CHUMACERAS LO Y LM', NULL, 157, 0, 1, '2024-02-05 18:21:51', 0, 0),
(157, 'MP4-158', 122, 'CHUMACERAS LO Y LM', NULL, 158, 0, 1, '2024-02-05 18:21:51', 0, 0),
(158, 'MP4-159', 123, 'CHUMACERAS LO Y LM', NULL, 159, 0, 1, '2024-02-05 18:21:51', 0, 0),
(159, 'MP4-160', 124, 'CHUMACERAS LO Y LM', NULL, 160, 0, 1, '2024-02-05 18:21:51', 0, 0),
(160, 'MP4-161', 125, 'CHUMACERAS LO Y LM', NULL, 161, 0, 1, '2024-02-05 18:21:51', 0, 0),
(161, 'MP4-162', 126, 'CHUMACERAS LO Y LM', NULL, 162, 0, 1, '2024-02-05 18:21:51', 0, 0),
(162, 'MP4-163', 127, 'CHUMACERAS LO Y LM', NULL, 163, 0, 1, '2024-02-05 18:21:51', 0, 0),
(163, 'MP4-164', 128, 'CHUMACERAS LO Y LM', NULL, 164, 0, 1, '2024-02-05 18:21:51', 0, 0),
(164, 'MP4-165', 129, 'CHUMACERAS LO Y LM', NULL, 165, 0, 1, '2024-02-05 18:21:51', 0, 0),
(165, 'MP4-166', 130, 'CHUMACERAS LO Y LM', NULL, 166, 0, 1, '2024-02-05 18:21:51', 0, 0),
(166, 'MP4-167', 131, 'CHUMACERAS LO Y LM', NULL, 167, 0, 1, '2024-02-05 18:21:51', 0, 0),
(167, 'MP4-168', 132, 'CHUMACERAS LO Y LM', NULL, 168, 0, 1, '2024-02-05 18:21:51', 0, 0),
(168, 'MP4-169', 133, 'CHUMACERAS LO Y LM', NULL, 169, 0, 1, '2024-02-05 18:21:51', 0, 0),
(169, 'MP4-170', 134, 'UNIDAD DE MANTENIMIENTO IZQUIERDA', NULL, 170, 0, 1, '2024-02-05 18:21:51', 0, 0),
(170, 'MP4-171', 134, 'UNIDAD DE MANTENIMIENTO DERECHA', NULL, 171, 0, 1, '2024-02-05 18:21:51', 0, 0),
(171, 'MP4-172', 135, 'REDUCTOR', NULL, 172, 0, 1, '2024-02-05 18:21:51', 0, 0),
(172, 'MP4-173', 135, 'ACOPLE', NULL, 173, 0, 1, '2024-02-05 18:21:51', 0, 0),
(173, 'MP4-174', 135, 'RODAMIENTOS', NULL, 174, 0, 1, '2024-02-05 18:21:51', 0, 0),
(174, 'MP4-175', 135, 'GUIAS', NULL, 175, 0, 1, '2024-02-05 18:21:51', 0, 0),
(175, 'MP4-176', 136, 'REDUCTOR', NULL, 176, 0, 1, '2024-02-05 18:21:51', 0, 0),
(176, 'MP4-177', 136, 'ACOPLE', NULL, 177, 0, 1, '2024-02-05 18:21:51', 0, 0),
(177, 'MP4-178', 136, 'RODAMIENTOS', NULL, 178, 0, 1, '2024-02-05 18:21:51', 0, 0),
(178, 'MP4-179', 137, 'REDUCTOR', NULL, 179, 0, 1, '2024-02-05 18:21:51', 0, 0),
(179, 'MP4-180', 137, 'CHUMACERAS', NULL, 180, 0, 1, '2024-02-05 18:21:51', 0, 0),
(180, 'MP4-181', 137, 'ENGRANAJES', NULL, 181, 0, 1, '2024-02-05 18:21:51', 0, 0),
(181, 'MP4-182', 137, 'RODILLOS', NULL, 182, 0, 1, '2024-02-05 18:21:51', 0, 0),
(182, 'MP4-183', 138, 'RODAMIENTOS', NULL, 183, 0, 1, '2024-02-05 18:21:51', 0, 0),
(183, 'MP4-184', 139, 'CHUMACERAS', NULL, 184, 0, 1, '2024-02-05 18:21:51', 0, 0),
(184, 'MP4-185', 140, 'RODAMIENTOS MOTOR', NULL, 185, 0, 1, '2024-02-05 18:21:51', 0, 0),
(185, 'MP4-186', 141, 'GUIAS', NULL, 186, 0, 1, '2024-02-05 18:21:51', 0, 0),
(186, 'MP4-187', 142, 'RODAMIENTOS', NULL, 187, 0, 1, '2024-02-05 18:21:51', 0, 0),
(187, 'MP4-188', 143, 'CADENA DE ELEVACION', NULL, 188, 0, 1, '2024-02-05 18:21:51', 0, 0),
(188, 'MP4-189', 144, 'GUIAS', NULL, 189, 0, 1, '2024-02-05 18:21:51', 0, 0),
(189, 'MP4-190', 144, 'CHUMACERAS', NULL, 190, 0, 1, '2024-02-05 18:21:51', 0, 0),
(190, 'MP4-191', 145, 'CHUMACERAS', NULL, 191, 0, 1, '2024-02-05 18:21:51', 0, 0),
(191, 'MP4-192', 146, 'UNIDAD HIDRAULICA', NULL, 192, 0, 1, '2024-02-05 18:21:51', 0, 0),
(192, 'CAL-193', 147, 'REDUCTOR ENTRADA', NULL, 193, 0, 1, '2024-02-05 18:21:51', 0, 0),
(193, 'CAL-194', 147, 'REDUCTOR SALIDA', NULL, 194, 0, 1, '2024-02-05 18:21:51', 0, 0),
(194, 'CAL-195', 147, 'CHUMACERAS RODILLO ENTRADA', NULL, 195, 0, 1, '2024-02-05 18:21:51', 0, 0),
(195, 'CAL-196', 147, 'CHUMACERAS', NULL, 196, 0, 1, '2024-02-05 18:21:51', 0, 0),
(196, 'CAL-197', 147, 'CHUMACERAS RODILLO SALIDA', NULL, 197, 0, 1, '2024-02-05 18:21:51', 0, 0),
(197, 'CAL-198', 148, 'REDUCTOR', NULL, 198, 0, 1, '2024-02-05 18:21:51', 0, 0),
(198, 'CAL-199', 148, 'CADENA DE TRANSMISION', NULL, 199, 0, 1, '2024-02-05 18:21:51', 0, 0),
(199, 'CAL-200', 148, 'RODAMIENTO', NULL, 200, 0, 1, '2024-02-05 18:21:51', 0, 0),
(200, 'CAL-201', 149, 'REDUCTOR', NULL, 201, 0, 1, '2024-02-05 18:21:51', 0, 0),
(201, 'CAL-202', 149, 'CADENA DE TRANSMISION', NULL, 202, 0, 1, '2024-02-05 18:21:51', 0, 0),
(202, 'CAL-203', 149, 'RODAMIENTO', NULL, 203, 0, 1, '2024-02-05 18:21:51', 0, 0),
(203, 'CAL-204', 150, 'CHUMACERAS MANIVELA', NULL, 204, 0, 1, '2024-02-05 18:21:51', 0, 0),
(204, 'CAL-205', 150, 'REDUCTOR', NULL, 205, 0, 1, '2024-02-05 18:21:52', 0, 0),
(205, 'CAL-206', 150, 'CHUMACERAS COMPUERTA', NULL, 206, 0, 1, '2024-02-05 18:21:52', 0, 0),
(206, 'CAL-207', 151, 'CHUMACERAS MANIVELA', NULL, 207, 0, 1, '2024-02-05 18:21:52', 0, 0),
(207, 'CAL-208', 151, 'REDUCTOR', NULL, 208, 0, 1, '2024-02-05 18:21:52', 0, 0),
(208, 'CAL-209', 151, 'CHUMACERAS COMPUERTA', NULL, 209, 0, 1, '2024-02-05 18:21:52', 0, 0),
(209, 'CAL-210', 152, 'RODAMIENTO LV', NULL, 210, 0, 1, '2024-02-05 18:21:52', 0, 0),
(210, 'CAL-211', 152, 'RODAMIENTO LA', NULL, 211, 0, 1, '2024-02-05 18:21:52', 0, 0),
(211, 'CAL-212', 152, 'CHUMACERAS', NULL, 212, 0, 1, '2024-02-05 18:21:52', 0, 0),
(212, 'CAL-213', 153, 'RODAMIENTO LA', NULL, 213, 0, 1, '2024-02-05 18:21:52', 0, 0),
(213, 'CAL-214', 153, 'RODAMIENTO LL', NULL, 214, 0, 1, '2024-02-05 18:21:52', 0, 0),
(214, 'CAL-215', 153, 'VALVULA', NULL, 215, 0, 1, '2024-02-05 18:21:52', 0, 0),
(215, 'CAL-216', 154, 'RODAMIENTO LA', NULL, 216, 0, 1, '2024-02-05 18:21:52', 0, 0),
(216, 'CAL-217', 154, 'RODAMIENTO LL', NULL, 217, 0, 1, '2024-02-05 18:21:52', 0, 0),
(217, 'CAL-218', 154, 'VALVULA', NULL, 218, 0, 1, '2024-02-05 18:21:52', 0, 0),
(218, 'KFQ-219', 155, 'RODAMIENTOS', NULL, 219, 0, 1, '2024-02-05 18:21:52', 0, 0),
(219, 'KFQ-220', 155, 'RODAMIENTOS LINEALES', NULL, 220, 0, 1, '2024-02-05 18:21:52', 0, 0),
(220, 'KFQ-221', 155, 'CHUMACERA MOVIL', NULL, 221, 0, 1, '2024-02-05 18:21:52', 0, 0),
(221, 'KFQ-222', 155, 'UNIDAD HIDRAULICA', NULL, 222, 0, 1, '2024-02-05 18:21:52', 0, 0),
(222, 'KFQ-223', 156, 'RODAMIENTOS LINEALES', NULL, 223, 0, 1, '2024-02-05 18:21:52', 0, 0),
(223, 'KFQ-224', 156, 'RODAMIENTOS', NULL, 224, 0, 1, '2024-02-05 18:21:52', 0, 0),
(224, 'KFQ-225', 157, 'RODAMIENTO LINEAL ROBOT', NULL, 225, 0, 1, '2024-02-05 18:21:52', 0, 0),
(225, 'KFQ-226', 157, 'RODAMIENTO LINEAL CUERPO', NULL, 226, 0, 1, '2024-02-05 18:21:52', 0, 0),
(226, 'KFQ-227', 158, 'RODAMIENTO LINEAL ROBOT', NULL, 227, 0, 1, '2024-02-05 18:21:52', 0, 0),
(227, 'KFQ-228', 158, 'RODAMIENTO LINEAL CUERPO', NULL, 228, 0, 1, '2024-02-05 18:21:52', 0, 0),
(228, 'PTA-229', 159, 'REDUCTOR ENTRADA IZQUIERDO', NULL, 229, 0, 1, '2024-02-05 18:21:52', 0, 0),
(229, 'PTA-230', 159, 'REDUCTOR ENTRADA DERECHO', NULL, 230, 0, 1, '2024-02-05 18:21:52', 0, 0),
(230, 'PTA-231', 159, 'REDUCTOR SALIDA IZQUIERDO', NULL, 231, 0, 1, '2024-02-05 18:21:52', 0, 0),
(231, 'PTA-232', 159, 'REDUCTOR SALIDA DERECHO', NULL, 232, 0, 1, '2024-02-05 18:21:52', 0, 0),
(232, 'PTA-233', 160, 'RODAMIENTOS', NULL, 233, 0, 1, '2024-02-05 18:21:52', 0, 0),
(233, 'PTA-234', 161, 'RODAMIENTOS', NULL, 234, 0, 1, '2024-02-05 18:21:52', 0, 0),
(234, 'PTA-235', 161, 'VALVULA', NULL, 235, 0, 1, '2024-02-05 18:21:52', 0, 0),
(235, 'PTA-236', 162, 'CARTER', NULL, 236, 0, 1, '2024-02-05 18:21:52', 0, 0),
(236, 'PTA-237', 163, 'CARTER', NULL, 237, 0, 1, '2024-02-05 18:21:52', 0, 0),
(237, 'PTA-238', 164, 'CARTER', NULL, 238, 0, 1, '2024-02-05 18:21:52', 0, 0),
(238, 'PTA-239', 165, 'CHUMACERAS', NULL, 239, 0, 1, '2024-02-05 18:21:52', 0, 0),
(239, 'PTA-240', 166, 'REDUCTOR', NULL, 240, 0, 1, '2024-02-05 18:21:52', 0, 0),
(240, 'PTA-241', 166, 'CHUMACERAS', NULL, 241, 0, 1, '2024-02-05 18:21:52', 0, 0),
(241, 'PTA-242', 166, 'CADENAS', NULL, 242, 0, 1, '2024-02-05 18:21:52', 0, 0),
(242, 'MP5-243', 167, 'RODAMIENTOS MOTOR', NULL, 243, 0, 1, '2024-02-05 21:25:46', 0, 0),
(243, 'MP5-244', 168, 'ANILLO', NULL, 244, 0, 1, '2024-02-05 21:25:46', 0, 0),
(244, 'MP5-245', 168, 'RODAMIENTOS', NULL, 245, 0, 1, '2024-02-05 21:25:46', 0, 0),
(245, 'MP5-246', 169, 'BOMBA', NULL, 246, 0, 1, '2024-02-05 21:25:46', 0, 0),
(246, 'MP5-247', 170, 'RODAMIENTO LO Y LM', NULL, 247, 0, 1, '2024-02-05 21:25:46', 0, 0),
(247, 'MP5-248', 171, 'RODAMIENTO LO Y LM', NULL, 248, 0, 1, '2024-02-05 21:25:46', 0, 0),
(248, 'MP5-249', 172, 'CHUMACERA LO Y LM', NULL, 249, 0, 1, '2024-02-05 21:25:46', 0, 0),
(249, 'MP5-250', 173, 'CHUMACERA LO Y LM', NULL, 250, 0, 1, '2024-02-05 21:25:46', 0, 0),
(250, 'MP5-251', 174, 'CHUMACERA LO Y LM', NULL, 251, 0, 1, '2024-02-05 21:25:46', 0, 0),
(251, 'MP5-252', 175, 'CHUMACERA LO Y LM', NULL, 252, 0, 1, '2024-02-05 21:25:46', 0, 0),
(252, 'MP5-253', 176, 'CHUMACERA LO Y LM', NULL, 253, 0, 1, '2024-02-05 21:25:46', 0, 0),
(253, 'MP5-254', 177, 'CHUMACERA LO Y LM', NULL, 254, 0, 1, '2024-02-05 21:25:46', 0, 0),
(254, 'MP5-255', 178, 'CHUMACERA LO Y LM', NULL, 255, 0, 1, '2024-02-05 21:25:46', 0, 0),
(255, 'MP5-256', 179, 'CHUMACERA LO Y LM', NULL, 256, 0, 1, '2024-02-05 21:25:46', 0, 0),
(256, 'MP5-257', 180, 'CHUMACERA LO Y LM', NULL, 257, 0, 1, '2024-02-05 21:25:46', 0, 0),
(257, 'MP5-258', 181, 'CHUMACERA LO Y LM', NULL, 258, 0, 1, '2024-02-05 21:25:46', 0, 0),
(258, 'MP5-259', 182, 'CHUMACERA LO Y LM', NULL, 259, 0, 1, '2024-02-05 21:25:46', 0, 0),
(259, 'MP5-260', 183, 'UNIDAD DE MANTENIMIENTO', NULL, 260, 0, 1, '2024-02-05 21:25:46', 0, 0),
(260, 'MP5-261', 184, 'CHUMACERA LO Y LM', NULL, 261, 0, 1, '2024-02-05 21:25:46', 0, 0),
(261, 'MP5-262', 185, 'RODAMIENTOS MOTOR', NULL, 262, 0, 1, '2024-02-05 21:25:46', 0, 0),
(262, 'MP5-263', 185, 'REDUCTOR', NULL, 263, 0, 1, '2024-02-05 21:25:46', 0, 0),
(263, 'MP5-264', 185, 'ACOPLE', NULL, 264, 0, 1, '2024-02-05 21:25:46', 0, 0),
(264, 'MP5-265', 186, 'RODAMIENTOS LO Y LM', NULL, 265, 0, 1, '2024-02-05 21:25:46', 0, 0),
(265, 'MP5-266', 187, 'RODAMIENTOS LO Y LM', NULL, 266, 0, 1, '2024-02-05 21:25:46', 0, 0),
(266, 'MP5-267', 188, 'REDUCTOR', NULL, 267, 0, 1, '2024-02-05 21:25:46', 0, 0),
(267, 'MP5-268', 188, 'ACOPLE', NULL, 268, 0, 1, '2024-02-05 21:25:46', 0, 0),
(268, 'MP5-269', 189, 'RODAMIENTOS LO Y LM', NULL, 269, 0, 1, '2024-02-05 21:25:46', 0, 0),
(269, 'MP5-270', 190, 'RODAMIENTOS LO Y LM', NULL, 270, 0, 1, '2024-02-05 21:25:46', 0, 0),
(270, 'MP5-271', 191, 'RODAMIENTOS LO Y LM', NULL, 271, 0, 1, '2024-02-05 21:25:46', 0, 0),
(271, 'MP5-272', 192, 'RODAMIENTOS', NULL, 272, 0, 1, '2024-02-05 21:25:46', 0, 0),
(272, 'MP5-273', 193, 'RODAMIENTOS', NULL, 273, 0, 1, '2024-02-05 21:25:46', 0, 0),
(273, 'MP5-274', 194, 'RODAMIENTOS', NULL, 274, 0, 1, '2024-02-05 21:25:46', 0, 0),
(274, 'MP5-275', 195, 'RODAMIENTOS', NULL, 275, 0, 1, '2024-02-05 21:25:46', 0, 0),
(275, 'MP5-276', 196, 'RODAMIENTOS', NULL, 276, 0, 1, '2024-02-05 21:25:46', 0, 0),
(276, 'MP5-277', 197, 'REDUCTOR', NULL, 277, 0, 1, '2024-02-05 21:25:46', 0, 0),
(277, 'MP5-278', 197, 'ACOPLE', NULL, 278, 0, 1, '2024-02-05 21:25:46', 0, 0),
(278, 'MP5-279', 197, 'CHUMACERA', NULL, 279, 0, 1, '2024-02-05 21:25:46', 0, 0),
(279, 'MP5-280', 198, 'REDUCTOR', NULL, 280, 0, 1, '2024-02-05 21:25:46', 0, 0),
(280, 'MP5-281', 198, 'ACOPLE', NULL, 281, 0, 1, '2024-02-05 21:25:46', 0, 0),
(281, 'MP5-282', 198, 'CHUMACERA', NULL, 282, 0, 1, '2024-02-05 21:25:46', 0, 0),
(282, 'MP5-283', 199, 'REDUCTOR', NULL, 283, 0, 1, '2024-02-05 21:25:46', 0, 0),
(283, 'MP5-284', 199, 'ACOPLE', NULL, 284, 0, 1, '2024-02-05 21:25:46', 0, 0),
(284, 'MP5-285', 199, 'CHUMACERA', NULL, 285, 0, 1, '2024-02-05 21:25:46', 0, 0),
(285, 'MP5-286', 200, 'CHUMACERA LO Y LM', NULL, 286, 0, 1, '2024-02-05 21:25:46', 0, 0),
(286, 'MP5-287', 201, 'CHUMACERA LO Y LM', NULL, 287, 0, 1, '2024-02-05 21:25:46', 0, 0),
(287, 'MP5-288', 202, 'CHUMACERA LO Y LM', NULL, 288, 0, 1, '2024-02-05 21:25:46', 0, 0),
(288, 'MP5-289', 203, 'CHUMACERA LO Y LM', NULL, 289, 0, 1, '2024-02-05 21:25:46', 0, 0),
(289, 'MP5-290', 204, 'CHUMACERA LO Y LM', NULL, 290, 0, 1, '2024-02-05 21:25:46', 0, 0),
(290, 'MP5-291', 205, 'CHUMACERA LO Y LM', NULL, 291, 0, 1, '2024-02-05 21:25:46', 0, 0),
(291, 'MP5-292', 206, 'CHUMACERA LO Y LM', NULL, 292, 0, 1, '2024-02-05 21:25:46', 0, 0),
(292, 'MP5-293', 207, 'CHUMACERA LO Y LM', NULL, 293, 0, 1, '2024-02-05 21:25:46', 0, 0),
(293, 'MP5-294', 208, 'CHUMACERA LO Y LM', NULL, 294, 0, 1, '2024-02-05 21:25:46', 0, 0),
(294, 'MP5-295', 209, 'CHUMACERA LO Y LM', NULL, 295, 0, 1, '2024-02-05 21:25:46', 0, 0),
(295, 'MP5-296', 210, 'CHUMACERA LO Y LM', NULL, 296, 0, 1, '2024-02-05 21:25:46', 0, 0),
(296, 'MP5-297', 211, 'CHUMACERA LO Y LM', NULL, 297, 0, 1, '2024-02-05 21:25:46', 0, 0),
(297, 'MP5-298', 212, 'CHUMACERA LO Y LM', NULL, 298, 0, 1, '2024-02-05 21:25:46', 0, 0),
(298, 'MP5-299', 213, 'CHUMACERA LO Y LM', NULL, 299, 0, 1, '2024-02-05 21:25:46', 0, 0),
(299, 'MP5-300', 214, 'CHUMACERA LO Y LM', NULL, 300, 0, 1, '2024-02-05 21:25:46', 0, 0),
(300, 'MP5-301', 215, 'CHUMACERA LO Y LM', NULL, 301, 0, 1, '2024-02-05 21:25:46', 0, 0),
(301, 'MP5-302', 216, 'CHUMACERA LO Y LM', NULL, 302, 0, 1, '2024-02-05 21:25:46', 0, 0),
(302, 'MP5-303', 217, 'CHUMACERA LO Y LM', NULL, 303, 0, 1, '2024-02-05 21:25:46', 0, 0),
(303, 'MP5-304', 218, 'CHUMACERA LO Y LM', NULL, 304, 0, 1, '2024-02-05 21:25:46', 0, 0),
(304, 'MP5-305', 219, 'CHUMACERA LO Y LM', NULL, 305, 0, 1, '2024-02-05 21:25:46', 0, 0),
(305, 'MP5-306', 220, 'CHUMACERA LO Y LM', NULL, 306, 0, 1, '2024-02-05 21:25:46', 0, 0),
(306, 'MP5-307', 221, 'CHUMACERA LO Y LM', NULL, 307, 0, 1, '2024-02-05 21:25:46', 0, 0),
(307, 'MP5-308', 222, 'CHUMACERA LO Y LM', NULL, 308, 0, 1, '2024-02-05 21:25:46', 0, 0),
(308, 'MP5-309', 223, 'CHUMACERA LO Y LM', NULL, 309, 0, 1, '2024-02-05 21:25:46', 0, 0),
(309, 'MP5-310', 224, 'CHUMACERA LO Y LM', NULL, 310, 0, 1, '2024-02-05 21:25:46', 0, 0),
(310, 'MP5-311', 225, 'CHUMACERA LO Y LM', NULL, 311, 0, 1, '2024-02-05 21:25:46', 0, 0),
(311, 'MP5-312', 226, 'CHUMACERA LO Y LM', NULL, 312, 0, 1, '2024-02-05 21:25:46', 0, 0),
(312, 'MP5-313', 227, 'CHUMACERA LO Y LM', NULL, 313, 0, 1, '2024-02-05 21:25:46', 0, 0),
(313, 'MP5-314', 228, 'CHUMACERA LO Y LM', NULL, 314, 0, 1, '2024-02-05 21:25:46', 0, 0),
(314, 'MP5-315', 229, 'CHUMACERA LO Y LM', NULL, 315, 0, 1, '2024-02-05 21:25:46', 0, 0),
(315, 'MP5-316', 230, 'CHUMACERA LO Y LM', NULL, 316, 0, 1, '2024-02-05 21:25:46', 0, 0),
(316, 'MP5-317', 231, 'CHUMACERA LO Y LM', NULL, 317, 0, 1, '2024-02-05 21:25:46', 0, 0),
(317, 'MP5-318', 232, 'UNIDAD DE MANTENIMIENTO IZQUIERDA', NULL, 318, 0, 1, '2024-02-05 21:25:46', 0, 0),
(318, 'MP5-319', 232, 'UNIDAD DE MANTENIMIENTO DERECHA', NULL, 319, 0, 1, '2024-02-05 21:25:46', 0, 0),
(319, 'MP5-320', 233, 'CARTER', NULL, 320, 0, 1, '2024-02-05 21:25:46', 0, 0),
(320, 'MP5-321', 234, 'CARTER', NULL, 321, 0, 1, '2024-02-05 21:25:46', 0, 0),
(321, 'MP5-322', 235, 'CARTER', NULL, 322, 0, 1, '2024-02-05 21:25:46', 0, 0),
(322, 'MP5-323', 236, 'CARTER', NULL, 323, 0, 1, '2024-02-05 21:25:46', 0, 0),
(323, 'MP5-324', 237, 'CARTER', NULL, 324, 0, 1, '2024-02-05 21:25:46', 0, 0),
(324, 'MP5-325', 238, 'CARTER', NULL, 325, 0, 1, '2024-02-05 21:25:46', 0, 0),
(325, 'MP5-326', 239, 'CARTER', NULL, 326, 0, 1, '2024-02-05 21:25:46', 0, 0),
(326, 'MP5-327', 240, 'CARTER', NULL, 327, 0, 1, '2024-02-05 21:25:46', 0, 0),
(327, 'MP5-328', 241, 'CARTER', NULL, 328, 0, 1, '2024-02-05 21:25:46', 0, 0),
(328, 'MP5-329', 242, 'CARTER', NULL, 329, 0, 1, '2024-02-05 21:25:46', 0, 0),
(329, 'MP5-330', 243, 'REDUCTOR', NULL, 330, 0, 1, '2024-02-05 21:25:46', 0, 0),
(330, 'MP5-331', 243, 'ACOPLE', NULL, 331, 0, 1, '2024-02-05 21:25:46', 0, 0),
(331, 'MP5-332', 243, 'RODAMIENTOS LO Y LM', NULL, 332, 0, 1, '2024-02-05 21:25:46', 0, 0),
(332, 'MP5-333', 243, 'GUIAS', NULL, 333, 0, 1, '2024-02-05 21:25:46', 0, 0),
(333, 'MP5-334', 244, 'REDUCTOR', NULL, 334, 0, 1, '2024-02-05 21:25:46', 0, 0),
(334, 'MP5-335', 244, 'ACOPLE', NULL, 335, 0, 1, '2024-02-05 21:25:46', 0, 0),
(335, 'MP5-336', 244, 'RODAMIENTOS', NULL, 336, 0, 1, '2024-02-05 21:25:46', 0, 0),
(336, 'MP5-337', 245, 'REDUCTOR', NULL, 337, 0, 1, '2024-02-05 21:25:46', 0, 0),
(337, 'MP5-338', 245, 'CHUMACERAS', NULL, 338, 0, 1, '2024-02-05 21:25:46', 0, 0),
(338, 'MP5-339', 245, 'ENGRANAJES', NULL, 339, 0, 1, '2024-02-05 21:25:46', 0, 0),
(339, 'MP5-340', 245, 'RODILLOS', NULL, 340, 0, 1, '2024-02-05 21:25:46', 0, 0),
(340, 'MP5-341', 245, 'BUJES', NULL, 341, 0, 1, '2024-02-05 21:25:46', 0, 0),
(341, 'MP5-342', 246, 'CHUMACERAS', NULL, 342, 0, 1, '2024-02-05 21:25:46', 0, 0),
(342, 'MP5-343', 247, 'RODAMIENTOS MOTOR', NULL, 343, 0, 1, '2024-02-05 21:25:46', 0, 0),
(343, 'MP5-344', 248, 'GUIAS', NULL, 344, 0, 1, '2024-02-05 21:25:46', 0, 0),
(344, 'MP5-345', 249, 'RODAMIENTOS', NULL, 345, 0, 1, '2024-02-05 21:25:46', 0, 0),
(345, 'MP5-346', 250, 'CADENA DE ELEVACION', NULL, 346, 0, 1, '2024-02-05 21:25:46', 0, 0),
(346, 'MP5-347', 251, 'GUIAS', NULL, 347, 0, 1, '2024-02-05 21:25:46', 0, 0),
(347, 'MP5-348', 251, 'CHUMACERAS', NULL, 348, 0, 1, '2024-02-05 21:25:46', 0, 0),
(348, 'MP5-349', 252, 'CHUMACERAS', NULL, 349, 0, 1, '2024-02-05 21:25:46', 0, 0),
(349, 'MP5-350', 253, 'UNIDAD HIDRAULICA', NULL, 350, 0, 1, '2024-02-05 21:25:46', 0, 0),
(350, 'MP4-128', 254, 'CHUMACERAS LO Y LM', NULL, 1, 0, 1, '2024-02-06 00:41:08', 2, 0);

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
  `id_tareas_alto_riesgo` int DEFAULT NULL,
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
  `cantidad` float(10,1) NOT NULL DEFAULT '0.0',
  `fecha_registro` datetime DEFAULT NULL,
  `id_usuario` int NOT NULL DEFAULT '0',
  `id_migracion` int DEFAULT '0',
  `dias_ult` int NOT NULL DEFAULT '0',
  `dias_prox` int NOT NULL DEFAULT '0',
  `id_simbologia2` int NOT NULL DEFAULT '0',
  `rotulo` varchar(200) DEFAULT NULL,
  `ejecutar_en_parada` varchar(10) DEFAULT 'NO',
  `id_procedimiento` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `mec_met`
--

INSERT INTO `mec_met` (`id_mec_met`, `id_mecanismos`, `id_metodos`, `id_tareas`, `id_frecuencias`, `id_aplicacion`, `id_tareas_alto_riesgo`, `minutos_ejecucion`, `puntos`, `id_unidad_cant`, `id_simbologia`, `cod_lubricante`, `observaciones`, `ultima_fecha_ejec`, `proxima_fecha_ejec`, `horas_acum_ult_prog`, `horas_acum_prox_prog`, `indnivel`, `indnivel_Diametro`, `indnivel_Longitud`, `tuboventeo`, `valvuladrenaje`, `rotulolubaceite`, `indtemp`, `valvulatomamuestra`, `valvulafiltracionaceite`, `grasera`, `tipograsera`, `protectorplastico`, `rotulolubgrasa`, `tapondrenaje`, `cantidad`, `fecha_registro`, `id_usuario`, `id_migracion`, `dias_ult`, `dias_prox`, `id_simbologia2`, `rotulo`, `ejecutar_en_parada`, `id_procedimiento`) VALUES
(1, 1, 23, 8, 5, 26, 5, 100, 1000, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2000.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(2, 2, 16, 9, 7, 9, 5, 30, 1, 1, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(3, 3, 23, 8, 5, 26, 5, 25, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(4, 4, 23, 8, 5, 26, 5, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(5, 5, 23, 8, 11, 26, NULL, 5, 2, 2, 320, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(6, 6, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(7, 7, 23, 8, 8, 26, NULL, 5, 2, 2, 318, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(8, 8, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(9, 9, 23, 8, 8, 26, NULL, 5, 2, 2, 318, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(10, 10, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(11, 11, 21, 11, 5, 7, NULL, 5, 1, 4, 310, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(12, 12, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(13, 13, 23, 8, 8, 26, NULL, 5, 2, 2, 318, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(14, 14, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(15, 15, 21, 11, 5, 7, 5, 5, 2, 4, 310, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(16, 16, 23, 8, 8, 26, NULL, 5, 2, 2, 318, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(17, 17, 21, 9, 4, 26, NULL, 5, 2, 2, 309, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(18, 18, 23, 8, 8, 26, NULL, 5, 2, 2, 318, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(19, 19, 15, 9, 7, 7, 5, 5, 1, 3, 314, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(20, 20, 23, 8, 5, 26, NULL, 5, 3, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(21, 21, 23, 8, 11, 26, NULL, 5, 2, 2, 320, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(22, 22, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(23, 23, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(24, 24, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(25, 25, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(26, 26, 16, 9, 7, 9, NULL, 5, 1, 3, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(27, 27, 21, 11, 5, 7, 5, 15, 2, 4, 310, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(28, 28, 23, 8, 5, 26, 5, 20, 8, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(29, 29, 16, 9, 7, 9, NULL, 5, 1, 1, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(30, 30, 23, 8, 5, 26, NULL, 10, 6, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(31, 31, 12, 9, 4, 6, NULL, 5, 1, 3, 305, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 180.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(32, 31, 12, 10, 7, 6, NULL, 15, 1, 4, 313, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(33, 32, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(34, 33, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(35, 34, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(36, 35, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(37, 36, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(38, 37, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(39, 38, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(40, 39, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(41, 40, 23, 8, 8, 26, NULL, 5, 2, 2, 318, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(42, 41, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(43, 42, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(44, 43, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(45, 44, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(46, 45, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(47, 46, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(48, 47, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(49, 48, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(50, 49, 15, 9, 7, 7, NULL, 5, 1, 3, 306, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(51, 50, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(52, 51, 15, 9, 7, 7, NULL, 5, 1, 3, 306, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(53, 52, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(54, 53, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(55, 54, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(56, 55, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(57, 56, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(58, 57, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(59, 58, 12, 9, 4, 6, NULL, 5, 1, 1, 305, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(60, 58, 12, 10, 7, 6, NULL, 15, 1, 4, 313, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(61, 59, 21, 11, 5, 7, NULL, 5, 2, 4, 310, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(62, 60, 21, 11, 5, 7, NULL, 5, 2, 4, 310, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(63, 61, 15, 9, 7, 7, NULL, 5, 1, 3, 314, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(64, 62, 15, 9, 7, 7, NULL, 5, 1, 3, 314, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(65, 63, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(66, 64, 15, 9, 7, 7, NULL, 5, 1, 3, 314, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(67, 65, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(68, 66, 23, 8, 8, 26, NULL, 5, 2, 2, 318, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(69, 67, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(70, 68, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(71, 69, 23, 8, 8, 26, NULL, 5, 1, 2, 318, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(72, 70, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(73, 71, 23, 8, 11, 26, NULL, 5, 2, 2, 320, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(74, 72, 15, 9, 7, 7, NULL, 5, 1, 3, 314, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(75, 73, 16, 9, 3, 9, NULL, 5, 1, 1, 304, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(76, 74, 23, 8, 11, 26, NULL, 5, 2, 2, 320, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(77, 75, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(78, 76, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(79, 77, 23, 8, 4, 23, NULL, 10, 2, 2, 308, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(80, 78, 23, 8, 4, 23, NULL, 35, 14, 2, 308, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 28.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(81, 79, 23, 8, 4, 23, NULL, 10, 2, 2, 308, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(82, 80, 23, 8, 4, 23, NULL, 10, 4, 2, 308, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(83, 81, 23, 8, 4, 23, NULL, 10, 2, 2, 308, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(84, 82, 23, 8, 4, 23, NULL, 10, 2, 2, 308, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(85, 83, 23, 8, 5, 23, NULL, 30, 12, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(86, 84, 23, 8, 5, 23, NULL, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(87, 85, 23, 8, 5, 23, 5, 10, 4, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(88, 86, 23, 8, 11, 26, NULL, 5, 2, 2, 320, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(89, 87, 16, 9, 7, 9, 5, 15, 1, 1, 315, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(90, 88, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(91, 89, 23, 8, 5, 23, NULL, 30, 12, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(92, 90, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(93, 91, 23, 8, 5, 23, 5, 10, 4, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(94, 92, 16, 9, 7, 9, NULL, 15, 1, 1, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(95, 93, 22, 13, 8, 23, 5, 15, 1, 2, 317, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(96, 94, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(97, 95, 21, 9, 4, 6, NULL, 5, 1, 4, 305, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(98, 96, 23, 8, 5, 23, NULL, 35, 14, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 28.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(99, 97, 23, 8, 11, 26, NULL, 5, 2, 2, 320, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(100, 98, 16, 9, 7, 9, NULL, 15, 1, 1, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(101, 99, 22, 13, 8, 23, 5, 15, 1, 2, 317, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(102, 100, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(103, 101, 23, 8, 5, 23, 5, 10, 4, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(104, 102, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(105, 103, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(106, 104, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(107, 105, 16, 9, 7, 9, NULL, 15, 1, 3, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(108, 106, 22, 13, 8, 23, 5, 15, 1, 2, 317, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(109, 107, 23, 8, 5, 23, NULL, 5, 1, 2, 311, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(110, 108, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(111, 109, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(112, 110, 23, 8, 5, 26, 5, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(113, 111, 23, 8, 11, 26, 5, 5, 2, 2, 320, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(114, 112, 23, 8, 5, 26, 5, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(115, 113, 23, 8, 11, 26, 5, 5, 2, 2, 320, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(116, 114, 23, 8, 5, 26, 5, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(117, 115, 23, 8, 11, 26, 5, 5, 2, 2, 320, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(118, 116, 23, 8, 5, 26, 5, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(119, 117, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(120, 118, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(121, 119, 23, 8, 5, 23, NULL, 10, 4, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(122, 120, 23, 8, 5, 23, NULL, 5, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(123, 121, 16, 9, 7, 9, NULL, 15, 1, 1, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(124, 122, 22, 13, 8, 23, 5, 15, 1, 2, 317, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(125, 123, 23, 8, 5, 23, 5, 5, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(126, 124, 16, 9, 7, 9, NULL, 15, 1, 1, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(127, 125, 22, 13, 8, 23, 5, 15, 1, 2, 317, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(128, 126, 23, 8, 5, 23, 5, 5, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(129, 127, 23, 8, 5, 23, 5, 10, 4, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(131, 128, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(132, 129, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(133, 130, 23, 8, 5, 23, 5, 10, 4, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(134, 131, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(135, 132, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(136, 133, 23, 8, 5, 23, 5, 40, 16, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(137, 134, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(138, 135, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(139, 136, 23, 8, 5, 23, 5, 30, 6, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(140, 137, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(141, 138, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(142, 139, 23, 8, 5, 23, 5, 10, 4, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(143, 140, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(144, 141, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(145, 142, 23, 8, 5, 23, 5, 40, 8, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(146, 143, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(147, 144, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(148, 145, 23, 8, 5, 23, 5, 20, 4, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(149, 146, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(150, 147, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(151, 148, 23, 8, 5, 23, 5, 20, 4, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(152, 149, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(153, 150, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(154, 151, 23, 8, 5, 23, 5, 20, 4, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(155, 152, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(156, 153, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(157, 154, 23, 8, 5, 23, 5, 20, 4, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(158, 155, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(159, 156, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(160, 157, 23, 8, 5, 23, 5, 20, 4, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(161, 158, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(162, 159, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(163, 160, 23, 8, 5, 23, 5, 20, 4, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(164, 161, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(165, 162, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(166, 163, 23, 8, 5, 23, 5, 20, 4, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(167, 164, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(168, 165, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(169, 166, 23, 8, 5, 23, 5, 30, 6, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(170, 167, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(171, 168, 23, 8, 5, 23, 5, 30, 6, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(172, 169, 21, 9, 4, 6, NULL, 5, 1, 4, 305, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(173, 170, 21, 9, 4, 6, NULL, 5, 1, 4, 305, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(174, 171, 16, 9, 7, 9, NULL, 15, 1, 1, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(175, 172, 22, 13, 8, 23, 5, 15, 1, 2, 317, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(176, 173, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(177, 174, 21, 11, 5, 7, NULL, 10, 4, 4, 310, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(178, 175, 16, 9, 7, 9, NULL, 15, 1, 1, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(179, 176, 22, 13, 8, 23, 5, 15, 1, 2, 317, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(180, 177, 23, 8, 5, 26, NULL, 5, 4, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(181, 178, 16, 9, 7, 9, NULL, 15, 1, 3, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(182, 179, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(183, 180, 21, 11, 5, 7, NULL, 10, 4, 4, 310, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(184, 181, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(185, 182, 23, 8, 5, 26, 5, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(186, 183, 23, 8, 5, 26, 5, 15, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(187, 184, 23, 8, 11, 26, NULL, 5, 2, 2, 320, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(188, 185, 21, 11, 5, 7, NULL, 5, 4, 4, 310, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(189, 186, 23, 8, 5, 26, 5, 35, 14, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 56.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(190, 187, 21, 11, 5, 7, 6, 30, 2, 4, 310, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(191, 188, 21, 11, 5, 7, 5, 5, 4, 4, 310, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(192, 189, 23, 8, 5, 26, 5, 20, 4, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(193, 190, 23, 8, 5, 23, NULL, 5, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(194, 191, 12, 9, 4, 6, NULL, 5, 1, 1, 305, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(195, 191, 12, 10, 7, 6, NULL, 15, 1, 4, 313, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(196, 192, 16, 9, 7, 9, NULL, 15, 1, 4, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(197, 193, 16, 9, 7, 9, NULL, 15, 1, 3, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(198, 194, 23, 8, 5, 23, NULL, 5, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(199, 195, 23, 8, 5, 23, NULL, 15, 6, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(200, 196, 23, 8, 5, 23, NULL, 5, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(201, 197, 16, 9, 7, 9, NULL, 15, 1, 4, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(202, 198, 21, 11, 5, 7, NULL, 5, 1, 4, 310, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(203, 199, 23, 8, 5, 23, NULL, 5, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(204, 200, 16, 9, 7, 9, NULL, 15, 1, 4, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(205, 201, 21, 11, 5, 7, NULL, 5, 1, 4, 310, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(206, 202, 23, 8, 5, 23, NULL, 5, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(207, 203, 23, 8, 5, 23, NULL, 5, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(208, 204, 16, 9, 7, 9, NULL, 15, 1, 4, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(209, 205, 23, 8, 5, 23, NULL, 5, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(210, 206, 23, 8, 5, 23, NULL, 5, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(211, 207, 16, 9, 7, 9, NULL, 15, 1, 4, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(212, 208, 23, 8, 5, 23, NULL, 5, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(213, 209, 23, 8, 8, 26, NULL, 5, 1, 2, 318, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(214, 210, 23, 8, 8, 26, NULL, 5, 1, 2, 318, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(215, 211, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(216, 212, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(217, 213, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(218, 214, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(219, 215, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(220, 216, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(221, 217, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(222, 218, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(223, 219, 23, 8, 5, 26, NULL, 10, 4, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(224, 220, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(225, 221, 12, 9, 4, 6, NULL, 5, 1, 1, 305, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(226, 222, 23, 8, 5, 26, 5, 5, 8, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(227, 223, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(228, 224, 23, 8, 5, 26, 5, 5, 1, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(229, 225, 23, 8, 5, 26, 5, 5, 8, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(230, 226, 23, 8, 5, 26, 5, 5, 1, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(231, 227, 23, 8, 5, 26, 5, 5, 8, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(232, 228, 16, 9, 7, 9, NULL, 15, 1, 4, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(233, 229, 16, 9, 7, 9, NULL, 15, 1, 4, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(234, 230, 16, 9, 7, 9, NULL, 15, 1, 3, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(235, 231, 16, 9, 7, 9, NULL, 15, 1, 3, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(236, 232, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(237, 233, 15, 9, 7, 7, NULL, 15, 1, 4, 314, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL);
INSERT INTO `mec_met` (`id_mec_met`, `id_mecanismos`, `id_metodos`, `id_tareas`, `id_frecuencias`, `id_aplicacion`, `id_tareas_alto_riesgo`, `minutos_ejecucion`, `puntos`, `id_unidad_cant`, `id_simbologia`, `cod_lubricante`, `observaciones`, `ultima_fecha_ejec`, `proxima_fecha_ejec`, `horas_acum_ult_prog`, `horas_acum_prox_prog`, `indnivel`, `indnivel_Diametro`, `indnivel_Longitud`, `tuboventeo`, `valvuladrenaje`, `rotulolubaceite`, `indtemp`, `valvulatomamuestra`, `valvulafiltracionaceite`, `grasera`, `tipograsera`, `protectorplastico`, `rotulolubgrasa`, `tapondrenaje`, `cantidad`, `fecha_registro`, `id_usuario`, `id_migracion`, `dias_ult`, `dias_prox`, `id_simbologia2`, `rotulo`, `ejecutar_en_parada`, `id_procedimiento`) VALUES
(238, 234, 23, 8, 5, 26, NULL, 5, 1, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(239, 235, 15, 9, 4, 7, NULL, 5, 1, 4, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(240, 236, 15, 9, 4, 7, NULL, 5, 1, 4, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(241, 237, 15, 9, 4, 7, NULL, 5, 1, 4, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(242, 238, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(243, 239, 16, 9, 7, 9, NULL, 15, 1, 3, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(244, 240, 23, 8, 5, 26, NULL, 10, 4, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(245, 241, 21, 11, 4, 7, 5, 10, 2, 4, 307, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(246, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(247, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(248, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(249, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(250, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(251, 242, 23, 8, 11, 26, NULL, 10, 2, 2, 320, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(252, 243, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(253, 244, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(254, 245, 15, 9, 7, 7, NULL, 15, 1, 3, 314, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(255, 246, 23, 8, 5, 23, NULL, 10, 2, 2, 308, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(256, 247, 23, 8, 5, 23, NULL, 10, 2, 2, 308, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(257, 248, 23, 8, 5, 23, NULL, 10, 2, 2, 308, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(258, 249, 23, 8, 5, 23, NULL, 10, 2, 2, 308, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(259, 250, 23, 8, 5, 23, NULL, 10, 2, 2, 308, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(260, 251, 23, 8, 5, 23, NULL, 10, 2, 2, 308, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(261, 252, 23, 8, 5, 23, NULL, 10, 2, 2, 308, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(262, 253, 23, 8, 5, 23, NULL, 10, 2, 2, 308, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(263, 254, 23, 8, 5, 23, NULL, 10, 2, 2, 308, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(264, 255, 23, 8, 5, 23, NULL, 10, 2, 2, 308, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(265, 256, 23, 8, 5, 23, NULL, 10, 2, 2, 308, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(266, 257, 23, 8, 5, 23, NULL, 10, 2, 2, 308, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(267, 258, 23, 8, 5, 23, NULL, 10, 2, 2, 308, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(268, 259, 21, 9, 4, 6, NULL, 20, 9, 4, 305, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 900.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(269, 260, 23, 8, 4, 23, NULL, 5, 2, 2, 308, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(270, 261, 23, 8, 11, 26, NULL, 5, 2, 2, 320, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(271, 262, 16, 9, 7, 9, NULL, 15, 1, 1, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(272, 263, 22, 13, 8, 23, 5, 15, 1, 2, 317, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(273, 264, 23, 8, 5, 23, NULL, 20, 4, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(274, 265, 23, 8, 5, 23, NULL, 30, 12, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(275, 266, 16, 9, 7, 9, NULL, 15, 1, 1, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(276, 267, 22, 13, 8, 23, 5, 15, 1, 2, 317, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(277, 268, 23, 8, 5, 23, NULL, 10, 3, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(278, 269, 23, 8, 5, 23, NULL, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(279, 270, 23, 8, 5, 23, NULL, 30, 12, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(280, 271, 23, 8, 5, 23, 5, 5, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(281, 272, 23, 8, 11, 26, 5, 5, 2, 2, 319, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(282, 273, 23, 8, 5, 23, 5, 5, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(283, 274, 23, 8, 11, 26, 5, 5, 2, 2, 319, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(284, 275, 23, 8, 5, 23, 5, 5, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(285, 276, 16, 9, 7, 9, NULL, 15, 1, 1, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(286, 277, 22, 13, 8, 23, 5, 15, 1, 2, 317, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(287, 278, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(288, 279, 16, 9, 7, 9, NULL, 15, 1, 1, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(289, 280, 22, 13, 8, 23, 5, 15, 1, 2, 317, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(290, 281, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(291, 282, 16, 9, 7, 9, NULL, 15, 1, 1, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(292, 283, 22, 13, 8, 23, 5, 15, 1, 2, 317, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(293, 284, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(294, 285, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(295, 286, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(296, 287, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(297, 288, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(298, 289, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(299, 290, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(300, 291, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(301, 292, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(302, 293, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(303, 294, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(304, 295, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(305, 296, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(306, 297, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(307, 298, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(308, 299, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(309, 300, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(310, 301, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(311, 302, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(312, 303, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(313, 304, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(314, 305, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(315, 306, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(316, 307, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(317, 308, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(318, 309, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(319, 310, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(320, 311, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(321, 312, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(322, 313, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(323, 314, 23, 8, 5, 23, 5, 10, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(324, 315, 23, 8, 5, 23, 5, 395, 158, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 316.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(325, 316, 23, 8, 5, 23, NULL, 5, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(326, 317, 21, 9, 4, 6, NULL, 5, 1, 4, 305, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(327, 318, 21, 9, 4, 6, NULL, 5, 1, 4, 305, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(328, 319, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(329, 320, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(330, 321, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(331, 322, 15, 9, 7, 7, NULL, 15, 1, 3, 314, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(332, 323, 15, 9, 7, 7, NULL, 15, 1, 3, 314, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(333, 324, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(334, 325, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(335, 326, 15, 9, 4, 7, NULL, 5, 1, 3, 306, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(336, 327, 15, 9, 7, 7, NULL, 15, 1, 3, 314, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(337, 328, 15, 9, 7, 7, NULL, 15, 1, 3, 314, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(338, 329, 16, 9, 7, 9, NULL, 15, 1, 1, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(339, 330, 22, 13, 8, 23, 5, 15, 1, 2, 317, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(340, 331, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(341, 332, 21, 11, 5, 7, NULL, 10, 4, 4, 310, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(342, 333, 16, 9, 7, 9, NULL, 15, 1, 1, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(343, 334, 22, 13, 8, 23, 5, 15, 1, 2, 317, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(344, 335, 23, 8, 5, 26, NULL, 5, 4, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(345, 336, 16, 9, 7, 9, NULL, 15, 1, 3, 315, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(346, 337, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(347, 338, 21, 11, 5, 7, NULL, 10, 4, 4, 310, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(348, 339, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(349, 340, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(350, 341, 23, 8, 5, 26, NULL, 5, 2, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(351, 342, 23, 8, 11, 26, NULL, 5, 2, 2, 320, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(352, 343, 21, 11, 5, 7, NULL, 5, 4, 4, 310, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(353, 344, 23, 8, 5, 26, 5, 30, 12, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 60.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(354, 345, 21, 11, 5, 7, 6, 30, 2, 4, 310, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(355, 346, 21, 11, 5, 7, 5, 5, 4, 4, 310, 47, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(356, 347, 23, 8, 5, 26, 5, 20, 4, 2, 312, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(357, 348, 23, 8, 5, 23, NULL, 5, 2, 2, 311, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(358, 349, 12, 9, 4, 6, NULL, 5, 1, 1, 305, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(359, 349, 12, 10, 7, 6, NULL, 15, 1, 4, 313, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', NULL),
(360, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(361, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(362, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(363, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(364, 350, 23, 8, 5, 23, 0, 5, 2, 2, 311, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 0),
(365, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(366, 87, 16, 10, 8, 9, 5, 15, 1, 4, 316, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 0),
(367, 92, 16, 10, 8, 9, 5, 15, 1, 4, 316, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 0),
(368, 98, 16, 10, 8, 9, 5, 15, 1, 4, 316, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 0),
(369, 121, 16, 10, 8, 9, 5, 15, 1, 4, 316, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 0),
(370, 124, 16, 10, 8, 9, 5, 15, 1, 4, 316, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 0),
(371, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(372, 171, 16, 10, 8, 9, 5, 15, 1, 4, 316, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 0),
(373, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(374, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(375, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(376, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(377, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(378, 6, 23, 16, 5, 26, 0, 5, 2, 0, 0, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 0),
(379, 17, 21, 16, 5, 26, 0, 5, 2, 0, 0, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 0),
(380, 22, 21, 16, 5, 26, 0, 5, 2, 0, 0, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 0),
(381, 25, 21, 16, 5, 26, 0, 5, 2, 0, 0, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 0),
(382, 30, 23, 16, 5, 26, 0, 5, 6, 0, 0, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', 0);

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
  `rutas_dependencia` tinyint DEFAULT '0',
  `activo` tinyint DEFAULT '0'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `parametros`
--

INSERT INTO `parametros` (`id_parametro`, `empresa`, `ruta`, `lubrimaq`, `rutas_dependencia`, `activo`) VALUES
(1, 'INDUGEVI', 'cartas_indugevi', 0, 0, 1);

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
(1, 'GUARNE', '0', 0, 1, '2024-02-05 18:21:50', 0, 'GUARNE');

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
(1, 1, 'PP5', NULL, 1, 1, '2024-02-05 18:21:50', 0),
(2, 1, 'MP4', NULL, 2, 1, '2024-02-05 18:21:51', 0),
(3, 1, 'CALDERA', NULL, 3, 1, '2024-02-05 18:21:51', 0),
(4, 1, 'CORTADORA', NULL, 4, 1, '2024-02-05 18:21:52', 0),
(5, 1, 'PTA', NULL, 5, 1, '2024-02-05 18:21:52', 0),
(6, 1, 'MP5', NULL, 6, 1, '2024-02-05 21:25:46', 0);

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
(304, 3, 9, 45, 'Semanal_Azul_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'INDUGEVI/imagenes/rotulos/', '', '', '2024-02-06 21:08:26', 2, 1),
(305, 4, 6, 43, 'Quincenal_Azul_VERDE CLARO_Circulo_LILA_ISO 32.png', 'INDUGEVI/imagenes/rotulos/', '', '', '2024-02-06 21:08:26', 2, 1),
(306, 4, 7, 44, 'Quincenal_Amarillo_NEGRO_Circulo_BLANCO_ISO 100.png', 'INDUGEVI/imagenes/rotulos/', '', '', '2024-02-06 21:08:26', 2, 1),
(307, 4, 7, 47, 'Quincenal_Amarillo_NEGRO_Circulo_AZUL OSCURO_ISO 220.png', 'INDUGEVI/imagenes/rotulos/', '', '', '2024-02-06 21:08:26', 2, 1),
(308, 4, 23, 42, 'Quincenal_Azul_VERDE OSCURO_Circulo_BLANCO_NLGI 2.png', 'INDUGEVI/imagenes/rotulos/', '', '', '2024-02-06 21:08:26', 2, 1),
(309, 4, 26, 46, 'Quincenal_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'INDUGEVI/imagenes/rotulos/', '', '', '2024-02-06 21:08:26', 2, 1),
(310, 5, 7, 47, 'Mensual_Amarillo_NEGRO_Circulo_AZUL OSCURO_ISO 220.png', 'INDUGEVI/imagenes/rotulos/', '', '', '2024-02-06 21:08:26', 2, 1),
(311, 5, 23, 42, 'Mensual_Azul_VERDE OSCURO_Circulo_BLANCO_NLGI 2.png', 'INDUGEVI/imagenes/rotulos/', '', '', '2024-02-06 21:08:26', 2, 1),
(312, 5, 26, 46, 'Mensual_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'INDUGEVI/imagenes/rotulos/', '', '', '2024-02-06 21:08:26', 2, 1),
(313, 7, 6, 43, 'Trimestral_Azul_VERDE CLARO_Circulo_LILA_ISO 32.png', 'INDUGEVI/imagenes/rotulos/', '', '', '2024-02-06 21:08:26', 2, 1),
(314, 7, 7, 44, 'Trimestral_Amarillo_NEGRO_Circulo_BLANCO_ISO 100.png', 'INDUGEVI/imagenes/rotulos/', '', '', '2024-02-06 21:08:26', 2, 1),
(315, 7, 9, 45, 'Trimestral_Azul_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'INDUGEVI/imagenes/rotulos/', '', '', '2024-02-06 21:08:26', 2, 1),
(316, 8, 9, 45, 'Semestral_Azul_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'INDUGEVI/imagenes/rotulos/', '', '', '2024-02-06 21:08:26', 2, 1),
(317, 8, 23, 42, 'Semestral_Azul_VERDE OSCURO_Circulo_BLANCO_NLGI 2.png', 'INDUGEVI/imagenes/rotulos/', '', '', '2024-02-06 21:08:26', 2, 1),
(318, 8, 26, 46, 'Semestral_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'INDUGEVI/imagenes/rotulos/', '', '', '2024-02-06 21:08:26', 2, 1),
(319, 11, 26, 42, 'Predictiva_Azul_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'INDUGEVI/imagenes/rotulos/', '', '', '2024-02-06 21:08:26', 2, 1),
(320, 11, 26, 46, 'Predictiva_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'INDUGEVI/imagenes/rotulos/', '', '', '2024-02-06 21:08:26', 2, 1);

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
(15, 'Revisar estado del aceite', 1, '2018-02-10 18:56:47', 3),
(16, 'Inspeccionar puntos', 1, '2024-02-06 21:32:46', 2);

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

--
-- Volcado de datos para la tabla `tareas_alto_riesgo`
--

INSERT INTO `tareas_alto_riesgo` (`id_tareas_alto_riesgo`, `codigo_tarea`, `descripcion`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(5, 'EP', 'ENERGIAS PELIGROSAS', 1, '2024-02-05 21:29:21', 2),
(6, 'TA', 'TRABAJO EN ALTURAS', 1, '2024-02-05 21:29:40', 2);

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
(3, 'Consulta', 1, '2018-06-06 00:55:01', 0);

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

--
-- Volcado de datos para la tabla `upload_file`
--

INSERT INTO `upload_file` (`id_upload_file`, `FILE`, `TRANSFERIR`, `INVALIDAR`, `DATOSVALIDOOS`, `DATOSINVALIDOS`, `ESTADO`, `CREADO`) VALUES
(152, 'PLANTILLA_CARGUE (1).csv', 245, NULL, 245, 0, 'A', '2024-02-05 18:21:52'),
(153, 'PLANTILLA_CARGUE (2).csv', 109, NULL, 109, 0, 'A', '2024-02-05 21:25:46');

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
  MODIFY `id_componentes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=255;

--
-- AUTO_INCREMENT de la tabla `empresas`
--
ALTER TABLE `empresas`
  MODIFY `id_empresa` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `equipos`
--
ALTER TABLE `equipos`
  MODIFY `id_equipos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=88;

--
-- AUTO_INCREMENT de la tabla `equipos_imagen`
--
ALTER TABLE `equipos_imagen`
  MODIFY `id_equipo_imagen` int NOT NULL AUTO_INCREMENT COMMENT 'codigo imagen', AUTO_INCREMENT=660;

--
-- AUTO_INCREMENT de la tabla `frecuencias`
--
ALTER TABLE `frecuencias`
  MODIFY `id_frecuencias` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `lubricantes`
--
ALTER TABLE `lubricantes`
  MODIFY `id_lubricantes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT de la tabla `mecanismos`
--
ALTER TABLE `mecanismos`
  MODIFY `id_mecanismos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=351;

--
-- AUTO_INCREMENT de la tabla `mec_met`
--
ALTER TABLE `mec_met`
  MODIFY `id_mec_met` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=383;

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
  MODIFY `id_secciones` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `simbologia`
--
ALTER TABLE `simbologia`
  MODIFY `id_simbologia` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=321;

--
-- AUTO_INCREMENT de la tabla `tareas`
--
ALTER TABLE `tareas`
  MODIFY `id_tareas` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `tareas_alto_riesgo`
--
ALTER TABLE `tareas_alto_riesgo`
  MODIFY `id_tareas_alto_riesgo` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `unidades`
--
ALTER TABLE `unidades`
  MODIFY `id_unidades` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `upload_file`
--
ALTER TABLE `upload_file`
  MODIFY `id_upload_file` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=154;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
