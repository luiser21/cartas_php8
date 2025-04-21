-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 03-02-2025 a las 21:54:19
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
-- Base de datos: `ingenlub_cartas_tenaris`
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
(1, 1, 'RODILLO 1', '0', 1, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(2, 1, 'RODILLO 2', '0', 2, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(3, 1, 'RODILLO 3', '0', 3, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(4, 1, 'RODILLO 4', '0', 4, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(5, 1, 'RODILLO 5', '0', 5, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(6, 1, 'RODILLO 6', '0', 6, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(7, 1, 'TRANSMISION BRAZOS DE CARGA', '0', 7, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(8, 1, 'BRAZOS DE CARGA 1', '0', 8, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(9, 1, 'BRAZOS DE CARGA 2', '0', 9, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(10, 1, 'BRAZOS DE CARGA 3', '0', 10, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(11, 1, 'BRAZOS DE CARGA 4', '0', 11, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(12, 1, 'BRAZOS DE CARGA 5', '0', 12, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(13, 1, 'BRAZOS DE CARGA 6', '0', 13, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(14, 1, 'TRANSMISION SISTEMA DE DETECCION', '0', 14, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(15, 1, 'APOYO DEL EJE 1 Y 2', '0', 15, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(16, 1, 'APOYO DEL EJE 3', '0', 16, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(17, 1, 'APOYO DEL EJE 4', '0', 17, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(18, 1, 'APOYO DEL EJE 5', '0', 18, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(19, 1, 'APOYO DEL EJE 6', '0', 19, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(20, 1, 'APOYO DEL EJE 7', '0', 20, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(21, 1, 'APOYO DEL EJE 8', '0', 21, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(22, 2, 'RODILLO 1', '0', 1, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(23, 2, 'RODILLO 2', '0', 2, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(24, 2, 'RODILLO 3', '0', 3, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(25, 2, 'RODILLO 4', '0', 4, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(26, 2, 'RODILLO 5', '0', 5, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(27, 2, 'RODILLO 6', '0', 6, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(28, 2, 'RODILLO 7', '0', 7, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(29, 2, 'RODILLO 8', '0', 8, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(30, 3, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(31, 4, 'SPINDLE', '0', 1, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(32, 4, 'DESPLAZAMIENTO', '0', 2, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(33, 5, 'LUBRICADOR', '0', 1, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(34, 6, 'UNIDAD HIDRAULICA', '0', 1, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(35, 7, 'TRANSMISION', '0', 1, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(36, 8, 'TRANSMISION  RODILLO 1', '0', 1, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(37, 8, 'TRANSMISION  RODILLO 2', '0', 2, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(38, 8, 'TRANSMISION  RODILLO 3', '0', 3, NULL, 0, 1, '2024-12-02 16:29:48', 0),
(39, 8, 'TRANSMISION  RODILLO 4', '0', 4, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(40, 9, 'RODILLO 1', '0', 1, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(41, 9, 'RODILLO 2', '0', 2, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(42, 9, 'EMPUJADOR 1', '0', 3, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(43, 9, 'RODILLO 3', '0', 4, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(44, 9, 'EMPUJADOR 2', '0', 5, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(45, 9, 'RODILLO 4', '0', 6, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(46, 9, 'EMPUJADOR 3', '0', 7, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(47, 9, 'RODILLO 5', '0', 8, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(48, 9, 'EMPUJADOR 4', '0', 9, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(49, 9, 'RODILLO 6', '0', 10, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(50, 9, 'EMPUJADOR 5', '0', 11, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(51, 9, 'RODILLO 7', '0', 12, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(52, 9, 'EMPUJADOR 6', '0', 13, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(53, 9, 'EMPUJADOR 7', '0', 15, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(54, 9, 'EMPUJADOR LAVADO', '0', 16, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(55, 10, 'RODILLO BORDE', '0', 1, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(56, 10, 'ESTACION 1', '0', 2, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(57, 10, 'ESTACION 2', '0', 3, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(58, 10, 'ESTACION 3', '0', 4, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(59, 10, 'ESTACION 4', '0', 5, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(60, 10, 'ESTACION 5', '0', 6, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(61, 10, 'ESTACION 6', '0', 7, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(62, 10, 'ESTACION 7', '0', 8, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(63, 11, 'RODILLO 1', '0', 1, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(64, 11, 'EMPUJADOR 1', '0', 2, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(65, 11, 'RODILLO 2', '0', 3, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(66, 11, 'EMPUJADOR 2', '0', 4, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(67, 11, 'RODILLO 3', '0', 5, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(68, 11, 'EMPUJADOR 3', '0', 6, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(69, 11, 'RODILLO 4', '0', 7, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(70, 11, 'EMPUJADOR 4', '0', 8, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(71, 11, 'RODILLO 5', '0', 9, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(72, 11, 'EMPUJADOR 5', '0', 10, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(73, 11, 'RODILLO 6', '0', 11, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(74, 11, 'EMPUJADOR 6', '0', 12, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(75, 11, 'RODILLO 7', '0', 13, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(76, 11, 'EMPUJADOR 7', '0', 14, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(77, 12, 'EMPUJADOR 1', '0', 1, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(78, 12, 'EMPUJADOR 2', '0', 2, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(79, 12, 'EMPUJADOR 3', '0', 3, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(80, 12, 'EMPUJADOR 4', '0', 4, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(81, 12, 'EMPUJADOR 5', '0', 5, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(82, 12, 'EMPUJADOR 6', '0', 6, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(83, 12, 'EMPUJADOR 7', '0', 7, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(84, 12, 'RODILLO 1', '0', 8, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(85, 12, 'RUEDAS 1', '0', 9, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(86, 12, 'RODILLO 2', '0', 10, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(87, 12, 'RODILLO 3', '0', 11, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(88, 12, 'RUEDAS 2', '0', 12, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(89, 12, 'RODILLO 4', '0', 13, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(90, 12, 'RUEDAS 3', '0', 14, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(91, 12, 'RODILLO 5', '0', 15, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(92, 12, 'RODILLO 6', '0', 16, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(93, 12, 'RODILLO 7', '0', 17, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(94, 12, 'RUEDAS 4', '0', 18, NULL, 0, 1, '2024-12-02 16:29:49', 0),
(95, 9, 'RODILLO 8', '0', 14, NULL, 0, 1, '2024-12-02 21:12:04', 0);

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
(1, 'TENARIS', 'Cartagena', 'Manufactura de tuberias', 'TENARIS/imagenes/LOGOS_SOFTWARE_01.jpg', 'TENARIS/imagenes/LOGOS_SOFTWARE_02.jpg', 1, 1);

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
(1, 1, 'LAZZARI', 'RODILLOS CONDUCTORES ENTRADA', '0', 1, '0', 1, 0, '2024-12-02 16:29:48', 0, 0),
(2, 1, 'LAZZARI', 'RODILLOS CONDUCTORES RANURADORA', '0', 2, '0', 1, 0, '2024-12-02 16:29:48', 0, 0),
(3, 1, 'LAZZARI', 'STOPPER', '0', 3, '0', 1, 0, '2024-12-02 16:29:48', 0, 0),
(4, 1, 'LAZZARI', 'CABEZAL', '0', 4, '0', 1, 0, '2024-12-02 16:29:48', 0, 0),
(5, 1, 'LAZZARI', 'SISTEMA DE LUBRICACION', '0', 5, '0', 1, 0, '2024-12-02 16:29:48', 0, 0),
(6, 1, 'LAZZARI', 'SISTEMA HIDRAULICO', '0', 6, '0', 1, 0, '2024-12-02 16:29:48', 0, 0),
(7, 1, 'LAZZARI', 'RANURADORA', '0', 7, '0', 1, 0, '2024-12-02 16:29:48', 0, 0),
(8, 1, '0', 'RODILLOS ALINEADORES', '0', 8, '0', 1, 0, '2024-12-02 16:29:48', 0, 0),
(9, 1, '0', 'RODILLOS CONDUCTORES SALIDA', '0', 9, '0', 1, 0, '2024-12-02 16:29:49', 0, 0),
(10, 1, '0', 'LAVADO', '0', 10, '0', 1, 0, '2024-12-02 16:29:49', 0, 0),
(11, 1, '0', 'MESA DE INSPECCION', '0', 11, '0', 1, 0, '2024-12-02 16:29:49', 0, 0),
(12, 1, '0', 'RODILLOS CONDUCTORES SALIDA LAVADORA', '0', 12, '0', 1, 0, '2024-12-02 16:29:49', 0, 0);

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
(2, 'TENARIS/', 'rodillosconductoresentrada(1).jpg', 1, 0, 700, 500),
(3, 'TENARIS/', 'rodillosconductoresentrada(2).jpg', 1, 0, 700, 500),
(4, 'TENARIS/', 'rodillosconductoresentrada(3).jpg', 1, 0, 700, 500),
(5, 'TENARIS/', 'rodillosconductoresentrada(4).jpg', 1, 0, 700, 500),
(6, 'TENARIS/', 'rodillosconductoresentrada(5).jpg', 1, 0, 700, 500),
(7, 'TENARIS/', 'rodillosconductoresentrada(6).jpg', 1, 0, 700, 500),
(8, 'TENARIS/', 'rodillosconductoresentrada(7).jpg', 1, 0, 700, 500),
(9, 'TENARIS/', 'rodillosconductoresentrada(8).jpg', 1, 0, 700, 500),
(10, 'TENARIS/', 'rodillosconductoresentrada(9).jpg', 1, 0, 700, 500),
(11, 'TENARIS/', 'rodillosconductoresentrada(10).jpg', 1, 0, 700, 500),
(12, 'TENARIS/', 'rodillosconductoresentrada(11).jpg', 1, 0, 700, 500),
(13, 'TENARIS/', 'rodillosconductoresentrada(12).jpg', 1, 0, 700, 500),
(14, 'TENARIS/', 'rodillosconductoresentrada(13).jpg', 1, 0, 700, 500),
(15, 'TENARIS/', 'rodillosconductoresentrada(14).jpg', 1, 0, 700, 500),
(16, 'TENARIS/', 'rodillosconductoresentrada(15).jpg', 1, 0, 700, 500),
(17, 'TENARIS/', 'rodillosconductoresentrada(16).jpg', 1, 0, 700, 500),
(18, 'TENARIS/', 'rodillosconductoresentrada(17).jpg', 1, 0, 700, 500),
(19, 'TENARIS/', 'rodillosconductoresentrada(18).jpg', 1, 0, 700, 500),
(20, 'TENARIS/', 'rodillosconductoresentrada(19).jpg', 1, 0, 700, 500),
(21, 'TENARIS/', 'rodillosconductoresentrada(20).jpg', 1, 0, 700, 500),
(23, 'TENARIS/', 'rodillosconductoresentrada(21).jpg', 1, 1, 700, 500),
(24, 'TENARIS/', 'rodillosconductoresentrada(22).jpg', 1, 1, 700, 500),
(25, 'TENARIS/', 'rodillosconductoresentrada(23).jpg', 1, 1, 700, 500),
(26, 'TENARIS/', 'rodillosconductoresentrada(24).jpg', 1, 1, 700, 500),
(27, 'TENARIS/', 'rodillosconductoresentrada(25).jpg', 1, 1, 700, 500),
(28, 'TENARIS/', 'rodillosconductoresentrada(26).jpg', 1, 1, 700, 500),
(29, 'TENARIS/', 'rodillosconductoresentrada(27).jpg', 1, 1, 700, 500),
(31, 'TENARIS/', 'rodillosconductoresranuradora(1).jpg', 2, 0, 700, 500),
(32, 'TENARIS/', 'rodillosconductoresranuradora(2).jpg', 2, 0, 700, 500),
(33, 'TENARIS/', 'rodillosconductoresranuradora(3).jpg', 2, 0, 700, 500),
(34, 'TENARIS/', 'rodillosconductoresranuradora(4).jpg', 2, 0, 700, 500),
(35, 'TENARIS/', 'rodillosconductoresranuradora(5).jpg', 2, 0, 700, 500),
(36, 'TENARIS/', 'rodillosconductoresranuradora(6).jpg', 2, 0, 700, 500),
(37, 'TENARIS/', 'rodillosconductoresranuradora(7).jpg', 2, 0, 700, 500),
(38, 'TENARIS/', 'rodillosconductoresranuradora(8).jpg', 2, 0, 700, 500),
(39, 'TENARIS/', 'rodillosconductoresranuradora(9).jpg', 2, 0, 700, 500),
(40, 'TENARIS/', 'rodillosconductoresranuradora(10).jpg', 2, 0, 700, 500),
(71, 'TENARIS/', 'stopper(1).jpg', 3, 0, 700, 500),
(72, 'TENARIS/', 'stopper(2).jpg', 3, 0, 700, 500),
(73, 'TENARIS/', 'stopper(3).jpg', 3, 0, 700, 500),
(74, 'TENARIS/', 'stopper(4).jpg', 3, 0, 700, 500),
(76, 'TENARIS/', 'cabezal(1).jpg', 4, 0, 700, 500),
(77, 'TENARIS/', 'cabezal(2).jpg', 4, 0, 700, 500),
(78, 'TENARIS/', 'cabezal(3).jpg', 4, 0, 700, 500),
(79, 'TENARIS/', 'cabezal(4).jpg', 4, 0, 700, 500),
(80, 'TENARIS/', 'cabezal(5).jpg', 4, 0, 700, 500),
(82, 'TENARIS/', 'sistemadelubricacion(1).jpg', 5, 0, 700, 500),
(83, 'TENARIS/', 'sistemadelubricacion(2).jpg', 5, 0, 700, 500),
(85, 'TENARIS/', 'ranuradora(1).jpg', 7, 0, 700, 500),
(86, 'TENARIS/', 'ranuradora(2).jpg', 7, 0, 700, 500),
(87, 'TENARIS/', 'ranuradora(3).jpg', 7, 0, 700, 500),
(88, 'TENARIS/', 'ranuradora(4).jpg', 7, 0, 700, 500),
(89, 'TENARIS/', 'ranuradora(5).jpg', 7, 0, 700, 500),
(90, 'TENARIS/', 'ranuradora(6).jpg', 7, 0, 700, 500),
(91, 'TENARIS/', 'ranuradora(7).jpg', 7, 0, 700, 500),
(92, 'TENARIS/', 'ranuradora(8).jpg', 7, 0, 700, 500),
(93, 'TENARIS/', 'ranuradora(9).jpg', 7, 0, 700, 500),
(94, 'TENARIS/', 'ranuradora(10).jpg', 7, 0, 700, 500),
(95, 'TENARIS/', 'ranuradora(11).jpg', 7, 0, 700, 500),
(96, 'TENARIS/', 'ranuradora(12).jpg', 7, 0, 700, 500),
(97, 'TENARIS/', 'ranuradora(13).jpg', 7, 0, 700, 500),
(98, 'TENARIS/', 'ranuradora(14).jpg', 7, 0, 700, 500),
(99, 'TENARIS/', 'ranuradora(15).jpg', 7, 0, 700, 500),
(101, 'TENARIS/', 'rodillosalineadores(1).jpg', 8, 0, 700, 500),
(102, 'TENARIS/', 'rodillosalineadores(2).jpg', 8, 0, 700, 500),
(103, 'TENARIS/', 'rodillosalineadores(3).jpg', 8, 0, 700, 500),
(104, 'TENARIS/', 'rodillosalineadores(4).jpg', 8, 0, 700, 500),
(105, 'TENARIS/', 'rodillosalineadores(5).jpg', 8, 0, 700, 500),
(106, 'TENARIS/', 'rodillosalineadores(6).jpg', 8, 0, 700, 500),
(108, 'TENARIS/', 'rodillosconductoressalida(1).jpg', 9, 0, 700, 500),
(109, 'TENARIS/', 'rodillosconductoressalida(2).jpg', 9, 0, 700, 500),
(110, 'TENARIS/', 'rodillosconductoressalida(3).jpg', 9, 0, 700, 500),
(111, 'TENARIS/', 'rodillosconductoressalida(4).jpg', 9, 0, 700, 500),
(112, 'TENARIS/', 'rodillosconductoressalida(5).jpg', 9, 0, 700, 500),
(113, 'TENARIS/', 'rodillosconductoressalida(6).jpg', 9, 0, 700, 500),
(114, 'TENARIS/', 'rodillosconductoressalida(7).jpg', 9, 0, 700, 500),
(115, 'TENARIS/', 'rodillosconductoressalida(8).jpg', 9, 0, 700, 500),
(116, 'TENARIS/', 'rodillosconductoressalida(9).jpg', 9, 0, 700, 500),
(117, 'TENARIS/', 'rodillosconductoressalida(10).jpg', 9, 0, 700, 500),
(118, 'TENARIS/', 'rodillosconductoressalida(11).jpg', 9, 0, 700, 500),
(119, 'TENARIS/', 'rodillosconductoressalida(12).jpg', 9, 0, 700, 500),
(120, 'TENARIS/', 'rodillosconductoressalida(13).jpg', 9, 0, 700, 500),
(121, 'TENARIS/', 'rodillosconductoressalida(14).jpg', 9, 0, 700, 500),
(122, 'TENARIS/', 'rodillosconductoressalida(15).jpg', 9, 0, 700, 500),
(123, 'TENARIS/', 'rodillosconductoressalida(16).jpg', 9, 0, 700, 500),
(124, 'TENARIS/', 'rodillosconductoressalida(17).jpg', 9, 0, 700, 500),
(125, 'TENARIS/', 'rodillosconductoressalida(18).jpg', 9, 0, 700, 500),
(126, 'TENARIS/', 'rodillosconductoressalida(19).jpg', 9, 0, 700, 500),
(128, 'TENARIS/', 'lavado(1).jpg', 10, 0, 700, 500),
(129, 'TENARIS/', 'lavado(2).jpg', 10, 0, 700, 500),
(130, 'TENARIS/', 'lavado(3).jpg', 10, 0, 700, 500),
(131, 'TENARIS/', 'lavado(4).jpg', 10, 0, 700, 500),
(132, 'TENARIS/', 'lavado(5).jpg', 10, 0, 700, 500),
(133, 'TENARIS/', 'lavado(6).jpg', 10, 0, 700, 500),
(134, 'TENARIS/', 'lavado(7).jpg', 10, 0, 700, 500),
(135, 'TENARIS/', 'lavado(8).jpg', 10, 0, 700, 500),
(136, 'TENARIS/', 'lavado(9).jpg', 10, 0, 700, 500),
(137, 'TENARIS/', 'lavado(10).jpg', 10, 0, 700, 500),
(138, 'TENARIS/', 'lavado(11).jpg', 10, 0, 700, 500),
(139, 'TENARIS/', 'lavado(12).jpg', 10, 0, 700, 500),
(140, 'TENARIS/', 'lavado(13).jpg', 10, 0, 700, 500),
(141, 'TENARIS/', 'lavado(14).jpg', 10, 0, 700, 500),
(142, 'TENARIS/', 'lavado(15).jpg', 10, 0, 700, 500),
(143, 'TENARIS/', 'lavado(16).jpg', 10, 0, 700, 500),
(144, 'TENARIS/', 'lavado(17).jpg', 10, 0, 700, 500),
(145, 'TENARIS/', 'lavado(18).jpg', 10, 0, 700, 500),
(146, 'TENARIS/', 'lavado(19).jpg', 10, 0, 700, 500),
(147, 'TENARIS/', 'lavado(20).jpg', 10, 0, 700, 500),
(149, 'TENARIS/', 'lavado(21).jpg', 10, 1, 700, 500),
(150, 'TENARIS/', 'lavado(22).jpg', 10, 1, 700, 500),
(151, 'TENARIS/', 'lavado(23).jpg', 10, 1, 700, 500),
(152, 'TENARIS/', 'lavado(24).jpg', 10, 1, 700, 500),
(153, 'TENARIS/', 'lavado(25).jpg', 10, 1, 700, 500),
(154, 'TENARIS/', 'lavado(26).jpg', 10, 1, 700, 500),
(155, 'TENARIS/', 'lavado(27).jpg', 10, 1, 700, 500),
(156, 'TENARIS/', 'lavado(28).jpg', 10, 1, 700, 500),
(157, 'TENARIS/', 'lavado(29).jpg', 10, 1, 700, 500),
(159, 'TENARIS/', 'mesadeinspeccion(1).jpg', 11, 0, 700, 500),
(160, 'TENARIS/', 'mesadeinspeccion(2).jpg', 11, 0, 700, 500),
(161, 'TENARIS/', 'mesadeinspeccion(3).jpg', 11, 0, 700, 500),
(162, 'TENARIS/', 'mesadeinspeccion(4).jpg', 11, 0, 700, 500),
(163, 'TENARIS/', 'mesadeinspeccion(5).jpg', 11, 0, 700, 500),
(164, 'TENARIS/', 'mesadeinspeccion(6).jpg', 11, 0, 700, 500),
(165, 'TENARIS/', 'mesadeinspeccion(7).jpg', 11, 0, 700, 500),
(166, 'TENARIS/', 'mesadeinspeccion(8).jpg', 11, 0, 700, 500),
(167, 'TENARIS/', 'mesadeinspeccion(9).jpg', 11, 0, 700, 500),
(168, 'TENARIS/', 'mesadeinspeccion(10).jpg', 11, 0, 700, 500),
(169, 'TENARIS/', 'mesadeinspeccion(11).jpg', 11, 0, 700, 500),
(170, 'TENARIS/', 'mesadeinspeccion(12).jpg', 11, 0, 700, 500),
(171, 'TENARIS/', 'mesadeinspeccion(13).jpg', 11, 0, 700, 500),
(172, 'TENARIS/', 'mesadeinspeccion(14).jpg', 11, 0, 700, 500),
(173, 'TENARIS/', 'mesadeinspeccion(15).jpg', 11, 0, 700, 500),
(174, 'TENARIS/', 'mesadeinspeccion(16).jpg', 11, 0, 700, 500),
(176, 'TENARIS/', 'rodillosconductoressalidalavadora(1).jpg', 12, 0, 700, 500),
(177, 'TENARIS/', 'rodillosconductoressalidalavadora(2).jpg', 12, 0, 700, 500),
(178, 'TENARIS/', 'rodillosconductoressalidalavadora(3).jpg', 12, 0, 700, 500),
(179, 'TENARIS/', 'rodillosconductoressalidalavadora(4).jpg', 12, 0, 700, 500),
(180, 'TENARIS/', 'rodillosconductoressalidalavadora(5).jpg', 12, 0, 700, 500),
(181, 'TENARIS/', 'rodillosconductoressalidalavadora(6).jpg', 12, 0, 700, 500),
(182, 'TENARIS/', 'rodillosconductoressalidalavadora(7).jpg', 12, 0, 700, 500),
(183, 'TENARIS/', 'rodillosconductoressalidalavadora(8).jpg', 12, 0, 700, 500),
(184, 'TENARIS/', 'rodillosconductoressalidalavadora(9).jpg', 12, 0, 700, 500),
(185, 'TENARIS/', 'rodillosconductoressalidalavadora(10).jpg', 12, 0, 700, 500),
(186, 'TENARIS/', 'rodillosconductoressalidalavadora(11).jpg', 12, 0, 700, 500),
(187, 'TENARIS/', 'rodillosconductoressalidalavadora(12).jpg', 12, 0, 700, 500),
(188, 'TENARIS/', 'rodillosconductoressalidalavadora(13).jpg', 12, 0, 700, 500),
(189, 'TENARIS/', 'rodillosconductoressalidalavadora(14).jpg', 12, 0, 700, 500),
(190, 'TENARIS/', 'rodillosconductoressalidalavadora(15).jpg', 12, 0, 700, 500),
(191, 'TENARIS/', 'rodillosconductoressalidalavadora(16).jpg', 12, 0, 700, 500),
(192, 'TENARIS/', 'rodillosconductoressalidalavadora(17).jpg', 12, 0, 700, 500),
(193, 'TENARIS/', 'rodillosconductoressalidalavadora(18).jpg', 12, 0, 700, 500),
(194, 'TENARIS/', 'rodillosconductoressalidalavadora(19).jpg', 12, 0, 700, 500),
(195, 'TENARIS/', 'rodillosconductoressalidalavadora(20).jpg', 12, 0, 700, 500),
(197, 'TENARIS/', 'rodillosconductoressalidalavadora(21).jpg', 12, 1, 700, 500),
(198, 'TENARIS/', 'rodillosconductoressalidalavadora(22).jpg', 12, 1, 700, 500),
(199, 'TENARIS/', 'rodillosconductoressalidalavadora(23).jpg', 12, 1, 700, 500),
(200, 'TENARIS/', 'rodillosconductoressalidalavadora(24).jpg', 12, 1, 700, 500),
(201, 'TENARIS/', 'rodillosconductoressalidalavadora(25).jpg', 12, 1, 700, 500),
(202, 'TENARIS/', 'rodillosconductoressalidalavadora(26).jpg', 12, 1, 700, 500),
(203, 'TENARIS/', 'rodillosconductoressalidalavadora(27).jpg', 12, 1, 700, 500),
(205, 'TENARIS/', 'ranuradosh01.jpg', 6, 0, 700, 500),
(206, 'TENARIS/', 'ranuradosh02.jpg', 6, 0, 700, 500);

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
(42, 'BEACON EP 2 MOLY', '', 'Mineral', 'Grasa', 'H2', 'EXXON', 11, 1, '2024-12-02 16:19:34', 4, NULL, NULL),
(43, 'ISO 46', '', 'Mineral', 'Aceite', 'H2', 'ISO 46', 9, 1, '2024-12-02 16:20:12', 4, NULL, NULL),
(44, 'OKS 451', '', 'Sintetico', 'Pelicula Solida', 'H2', 'OKS', 7, 1, '2024-12-02 16:22:47', 4, NULL, NULL);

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
(1, 'RA - 001', 1, 'CHUMACERAS', NULL, 1, 0, 1, '2024-12-02 16:29:48', 0, 0),
(2, 'RA - 002', 2, 'CHUMACERAS', NULL, 2, 0, 1, '2024-12-02 16:29:48', 0, 0),
(3, 'RA - 003', 3, 'CHUMACERAS', NULL, 3, 0, 1, '2024-12-02 16:29:48', 0, 0),
(4, 'RA - 004', 4, 'CHUMACERAS', NULL, 4, 0, 1, '2024-12-02 16:29:48', 0, 0),
(5, 'RA - 005', 5, 'CHUMACERAS', NULL, 5, 0, 1, '2024-12-02 16:29:48', 0, 0),
(6, 'RA - 006', 6, 'CHUMACERAS', NULL, 6, 0, 1, '2024-12-02 16:29:48', 0, 0),
(7, 'RA - 007', 7, 'ARTICULACION', NULL, 7, 0, 1, '2024-12-02 16:29:48', 0, 0),
(8, 'RA - 008', 7, 'EJE', NULL, 8, 0, 1, '2024-12-02 16:29:48', 0, 0),
(9, 'RA - 009', 8, 'ARTICULACION', NULL, 9, 0, 1, '2024-12-02 16:29:48', 0, 0),
(10, 'RA - 010', 8, 'CHUMACERAS', NULL, 10, 0, 1, '2024-12-02 16:29:48', 0, 0),
(11, 'RA - 011', 9, 'ARTICULACION', NULL, 11, 0, 1, '2024-12-02 16:29:48', 0, 0),
(12, 'RA - 012', 9, 'CHUMACERAS', NULL, 12, 0, 1, '2024-12-02 16:29:48', 0, 0),
(13, 'RA - 013', 10, 'ARTICULACION', NULL, 13, 0, 1, '2024-12-02 16:29:48', 0, 0),
(14, 'RA - 014', 10, 'CHUMACERAS', NULL, 14, 0, 1, '2024-12-02 16:29:48', 0, 0),
(15, 'RA - 015', 11, 'ARTICULACION', NULL, 15, 0, 1, '2024-12-02 16:29:48', 0, 0),
(16, 'RA - 016', 11, 'CHUMACERAS', NULL, 16, 0, 1, '2024-12-02 16:29:48', 0, 0),
(17, 'RA - 017', 12, 'ARTICULACION', NULL, 17, 0, 1, '2024-12-02 16:29:48', 0, 0),
(18, 'RA - 018', 12, 'CHUMACERAS', NULL, 18, 0, 1, '2024-12-02 16:29:48', 0, 0),
(19, 'RA - 019', 13, 'ARTICULACION', NULL, 19, 0, 1, '2024-12-02 16:29:48', 0, 0),
(20, 'RA - 020', 13, 'CHUMACERAS', NULL, 20, 0, 1, '2024-12-02 16:29:48', 0, 0),
(21, 'RA - 021', 14, 'CHUMACERAS', NULL, 21, 0, 1, '2024-12-02 16:29:48', 0, 0),
(22, 'RA - 022', 14, 'ARTICULACION', NULL, 22, 0, 1, '2024-12-02 16:29:48', 0, 0),
(23, 'RA - 023', 14, 'ACOPLE 1', NULL, 23, 0, 1, '2024-12-02 16:29:48', 0, 0),
(24, 'RA - 024', 14, 'ACOPLE 2', NULL, 24, 0, 1, '2024-12-02 16:29:48', 0, 0),
(25, 'RA - 025', 14, 'ACOPLE 3', NULL, 25, 0, 1, '2024-12-02 16:29:48', 0, 0),
(26, 'RA - 026', 14, 'ACOPLE 4', NULL, 26, 0, 1, '2024-12-02 16:29:48', 0, 0),
(27, 'RA - 027', 15, 'CHUMACERAS', NULL, 27, 0, 1, '2024-12-02 16:29:48', 0, 0),
(28, 'RA - 028', 16, 'CHUMACERAS', NULL, 28, 0, 1, '2024-12-02 16:29:48', 0, 0),
(29, 'RA - 029', 17, 'CHUMACERAS', NULL, 29, 0, 1, '2024-12-02 16:29:48', 0, 0),
(30, 'RA - 030', 18, 'CHUMACERAS', NULL, 30, 0, 1, '2024-12-02 16:29:48', 0, 0),
(31, 'RA - 031', 19, 'CHUMACERAS', NULL, 31, 0, 1, '2024-12-02 16:29:48', 0, 0),
(32, 'RA - 032', 20, 'CHUMACERAS', NULL, 32, 0, 1, '2024-12-02 16:29:48', 0, 0),
(33, 'RA - 033', 21, 'CHUMACERAS', NULL, 33, 0, 1, '2024-12-02 16:29:48', 0, 0),
(34, 'RA - 034', 22, 'CHUMACERAS', NULL, 34, 0, 1, '2024-12-02 16:29:48', 0, 0),
(35, 'RA - 035', 23, 'CHUMACERAS', NULL, 35, 0, 1, '2024-12-02 16:29:48', 0, 0),
(36, 'RA - 036', 24, 'CHUMACERAS', NULL, 36, 0, 1, '2024-12-02 16:29:48', 0, 0),
(37, 'RA - 037', 25, 'CHUMACERAS', NULL, 37, 0, 1, '2024-12-02 16:29:48', 0, 0),
(38, 'RA - 038', 26, 'CHUMACERAS', NULL, 38, 0, 1, '2024-12-02 16:29:48', 0, 0),
(39, 'RA - 039', 27, 'CHUMACERAS', NULL, 39, 0, 1, '2024-12-02 16:29:48', 0, 0),
(40, 'RA - 040', 28, 'CHUMACERAS', NULL, 40, 0, 1, '2024-12-02 16:29:48', 0, 0),
(41, 'RA - 041', 29, 'CHUMACERAS', NULL, 41, 0, 1, '2024-12-02 16:29:48', 0, 0),
(42, 'RA - 042', 30, 'CILINDRO', NULL, 42, 0, 1, '2024-12-02 16:29:48', 0, 0),
(43, 'RA - 043', 30, 'CHUMACERAS', NULL, 43, 0, 1, '2024-12-02 16:29:48', 0, 0),
(44, 'RA - 044', 31, 'COJINETES', NULL, 44, 0, 1, '2024-12-02 16:29:48', 0, 0),
(45, 'RA - 045', 32, 'GUIAS VERTICALES', NULL, 45, 0, 1, '2024-12-02 16:29:48', 0, 0),
(46, 'RA - 046', 32, 'GUIAS HORIZONTALES', NULL, 46, 0, 1, '2024-12-02 16:29:48', 0, 0),
(47, 'RA - 047', 33, 'UNIDAD DE LUBRICACION AUTOMATICA', NULL, 47, 0, 1, '2024-12-02 16:29:48', 0, 0),
(48, 'RA - 048', 34, 'DEPOSITO DE ACEITE', NULL, 48, 0, 1, '2024-12-02 16:29:48', 0, 0),
(49, 'RA - 049', 35, 'MOTORREDUCTOR 1', NULL, 49, 0, 1, '2024-12-02 16:29:48', 0, 0),
(50, 'RA - 050', 35, 'MOTORREDUCTOR 2', NULL, 50, 0, 1, '2024-12-02 16:29:48', 0, 0),
(51, 'RA - 051', 35, 'MOTORREDUCTOR 3', NULL, 51, 0, 1, '2024-12-02 16:29:48', 0, 0),
(52, 'RA - 052', 35, 'MOTORREDUCTOR 4', NULL, 52, 0, 1, '2024-12-02 16:29:48', 0, 0),
(53, 'RA - 053', 35, 'MOTORREDUCTOR 5', NULL, 53, 0, 1, '2024-12-02 16:29:48', 0, 0),
(54, 'RA - 054', 35, 'MOTORREDUCTOR 6', NULL, 54, 0, 1, '2024-12-02 16:29:48', 0, 0),
(55, 'RA - 055', 35, 'MOTORREDUCTOR 7', NULL, 55, 0, 1, '2024-12-02 16:29:48', 0, 0),
(56, 'RA - 056', 35, 'MOTORREDUCTOR 8', NULL, 56, 0, 1, '2024-12-02 16:29:48', 0, 0),
(57, 'RA - 057', 35, 'MOTORREDUCTOR 9', NULL, 57, 0, 1, '2024-12-02 16:29:48', 0, 0),
(58, 'RA - 058', 35, 'MOTORREDUCTOR 10', NULL, 58, 0, 1, '2024-12-02 16:29:48', 0, 0),
(59, 'RA - 059', 35, 'MOTORREDUCTOR 11', NULL, 59, 0, 1, '2024-12-02 16:29:48', 0, 0),
(60, 'RA - 060', 35, 'MOTORREDUCTOR 12', NULL, 60, 0, 1, '2024-12-02 16:29:48', 0, 0),
(61, 'RA - 061', 35, 'MOTORREDUCTOR 13', NULL, 61, 0, 1, '2024-12-02 16:29:48', 0, 0),
(62, 'RA - 062', 36, 'MOTORREDUCTOR', NULL, 62, 0, 1, '2024-12-02 16:29:48', 0, 0),
(63, 'RA - 063', 36, 'CHUMACERAS', NULL, 63, 0, 1, '2024-12-02 16:29:48', 0, 0),
(64, 'RA - 064', 37, 'MOTORREDUCTOR', NULL, 64, 0, 1, '2024-12-02 16:29:48', 0, 0),
(65, 'RA - 065', 37, 'CHUMACERAS', NULL, 65, 0, 1, '2024-12-02 16:29:48', 0, 0),
(66, 'RA - 066', 38, 'MOTORREDUCTOR', NULL, 66, 0, 1, '2024-12-02 16:29:49', 0, 0),
(67, 'RA - 067', 38, 'CHUMACERAS', NULL, 67, 0, 1, '2024-12-02 16:29:49', 0, 0),
(68, 'RA - 068', 39, 'MOTORREDUCTOR', NULL, 68, 0, 1, '2024-12-02 16:29:49', 0, 0),
(69, 'RA - 069', 39, 'CHUMACERAS', NULL, 69, 0, 1, '2024-12-02 16:29:49', 0, 0),
(70, 'RA - 070', 40, 'MOTORREDUCTOR', NULL, 70, 0, 1, '2024-12-02 16:29:49', 0, 0),
(71, 'RA - 071', 40, 'CHUMACERAS', NULL, 71, 0, 1, '2024-12-02 16:29:49', 0, 0),
(72, 'RA - 072', 41, 'MOTORREDUCTOR', NULL, 72, 0, 1, '2024-12-02 16:29:49', 0, 0),
(73, 'RA - 073', 41, 'CHUMACERAS', NULL, 73, 0, 1, '2024-12-02 16:29:49', 0, 0),
(74, 'RA - 074', 42, 'CHUMACERAS', NULL, 74, 0, 1, '2024-12-02 16:29:49', 0, 0),
(75, 'RA - 075', 43, 'MOTORREDUCTOR', NULL, 75, 0, 1, '2024-12-02 16:29:49', 0, 0),
(76, 'RA - 076', 43, 'CHUMACERAS', NULL, 76, 0, 1, '2024-12-02 16:29:49', 0, 0),
(77, 'RA - 077', 44, 'CHUMACERAS', NULL, 77, 0, 1, '2024-12-02 16:29:49', 0, 0),
(78, 'RA - 078', 45, 'MOTORREDUCTOR', NULL, 78, 0, 1, '2024-12-02 16:29:49', 0, 0),
(79, 'RA - 079', 45, 'CHUMACERAS', NULL, 79, 0, 1, '2024-12-02 16:29:49', 0, 0),
(80, 'RA - 080', 46, 'CHUMACERAS', NULL, 80, 0, 1, '2024-12-02 16:29:49', 0, 0),
(81, 'RA - 081', 47, 'MOTORREDUCTOR', NULL, 81, 0, 1, '2024-12-02 16:29:49', 0, 0),
(82, 'RA - 082', 47, 'CHUMACERAS', NULL, 82, 0, 1, '2024-12-02 16:29:49', 0, 0),
(83, 'RA - 083', 48, 'CHUMACERAS', NULL, 83, 0, 1, '2024-12-02 16:29:49', 0, 0),
(84, 'RA - 084', 49, 'MOTORREDUCTOR', NULL, 84, 0, 1, '2024-12-02 16:29:49', 0, 0),
(85, 'RA - 085', 49, 'CHUMACERAS', NULL, 85, 0, 1, '2024-12-02 16:29:49', 0, 0),
(86, 'RA - 086', 50, 'CHUMACERAS', NULL, 86, 0, 1, '2024-12-02 16:29:49', 0, 0),
(87, 'RA - 087', 51, 'MOTORREDUCTOR', NULL, 87, 0, 1, '2024-12-02 16:29:49', 0, 0),
(88, 'RA - 088', 51, 'CHUMACERAS', NULL, 88, 0, 1, '2024-12-02 16:29:49', 0, 0),
(89, 'RA - 089', 52, 'CHUMACERAS', NULL, 89, 0, 1, '2024-12-02 16:29:49', 0, 0),
(90, 'RA - 092', 53, 'CHUMACERAS', NULL, 92, 0, 1, '2024-12-02 16:29:49', 0, 0),
(91, 'RA - 093', 54, 'CHUMACERAS', NULL, 93, 0, 1, '2024-12-02 16:29:49', 0, 0),
(92, 'RA - 094', 55, 'RODAMIENTOS LINEALES', NULL, 94, 0, 1, '2024-12-02 16:29:49', 0, 0),
(93, 'RA - 095', 55, 'MOTORREDUCTOR', NULL, 95, 0, 1, '2024-12-02 16:29:49', 0, 0),
(94, 'RA - 096', 55, 'HUSILLO', NULL, 96, 0, 1, '2024-12-02 16:29:49', 0, 0),
(95, 'RA - 097', 56, 'GUIAS', NULL, 97, 0, 1, '2024-12-02 16:29:49', 0, 0),
(96, 'RA - 098', 56, 'MOTORREDUCTOR', NULL, 98, 0, 1, '2024-12-02 16:29:49', 0, 0),
(97, 'RA - 099', 56, 'MOTORREDUCTOR RODILLO', NULL, 99, 0, 1, '2024-12-02 16:29:49', 0, 0),
(98, 'RA - 100', 56, 'CHUMACERAS', NULL, 100, 0, 1, '2024-12-02 16:29:49', 0, 0),
(99, 'RA - 101', 56, 'CHUMACERAS RODILLOS', NULL, 101, 0, 1, '2024-12-02 16:29:49', 0, 0),
(100, 'RA - 170', 57, 'MOTORREDUCTOR', NULL, 170, 0, 1, '2024-12-02 16:29:49', 0, 0),
(101, 'RA - 171', 57, 'MOTORREDUCTOR RODILLO', NULL, 171, 0, 1, '2024-12-02 16:29:49', 0, 0),
(102, 'RA - 102', 57, 'CHUMACERAS', NULL, 102, 0, 1, '2024-12-02 16:29:49', 0, 0),
(103, 'RA - 103', 57, 'CHUMACERAS RODILLOS', NULL, 103, 0, 1, '2024-12-02 16:29:49', 0, 0),
(104, 'RA - 104', 58, 'GUIAS', NULL, 104, 0, 1, '2024-12-02 16:29:49', 0, 0),
(105, 'RA - 105', 58, 'MOTORREDUCTOR', NULL, 105, 0, 1, '2024-12-02 16:29:49', 0, 0),
(106, 'RA - 106', 58, 'MOTORREDUCTOR RODILLO', NULL, 106, 0, 1, '2024-12-02 16:29:49', 0, 0),
(107, 'RA - 107', 58, 'CHUMACERAS', NULL, 107, 0, 1, '2024-12-02 16:29:49', 0, 0),
(108, 'RA - 108', 58, 'CHUMACERAS RODILLOS', NULL, 108, 0, 1, '2024-12-02 16:29:49', 0, 0),
(109, 'RA - 172', 59, 'MOTORREDUCTOR', NULL, 172, 0, 1, '2024-12-02 16:29:49', 0, 0),
(110, 'RA - 173', 59, 'MOTORREDUCTOR RODILLO', NULL, 173, 0, 1, '2024-12-02 16:29:49', 0, 0),
(111, 'RA - 109', 59, 'CHUMACERAS', NULL, 109, 0, 1, '2024-12-02 16:29:49', 0, 0),
(112, 'RA - 110', 59, 'CHUMACERAS RODILLOS', NULL, 110, 0, 1, '2024-12-02 16:29:49', 0, 0),
(113, 'RA - 111', 60, 'GUIAS', NULL, 111, 0, 1, '2024-12-02 16:29:49', 0, 0),
(114, 'RA - 112', 60, 'MOTORREDUCTOR', NULL, 112, 0, 1, '2024-12-02 16:29:49', 0, 0),
(115, 'RA - 113', 60, 'MOTORREDUCTOR RODILLO', NULL, 113, 0, 1, '2024-12-02 16:29:49', 0, 0),
(116, 'RA - 114', 60, 'CHUMACERAS', NULL, 114, 0, 1, '2024-12-02 16:29:49', 0, 0),
(117, 'RA - 115', 60, 'CHUMACERAS RODILLOS', NULL, 115, 0, 1, '2024-12-02 16:29:49', 0, 0),
(118, 'RA - 174', 61, 'MOTORREDUCTOR', NULL, 174, 0, 1, '2024-12-02 16:29:49', 0, 0),
(119, 'RA - 175', 61, 'MOTORREDUCTOR RODILLO', NULL, 175, 0, 1, '2024-12-02 16:29:49', 0, 0),
(120, 'RA - 116', 61, 'CHUMACERAS', NULL, 116, 0, 1, '2024-12-02 16:29:49', 0, 0),
(121, 'RA - 117', 61, 'CHUMACERAS RODILLOS', NULL, 117, 0, 1, '2024-12-02 16:29:49', 0, 0),
(122, 'RA - 118', 62, 'GUIAS', NULL, 118, 0, 1, '2024-12-02 16:29:49', 0, 0),
(123, 'RA - 119', 62, 'MOTORREDUCTOR', NULL, 119, 0, 1, '2024-12-02 16:29:49', 0, 0),
(124, 'RA - 120', 62, 'MOTORREDUCTOR RODILLO', NULL, 120, 0, 1, '2024-12-02 16:29:49', 0, 0),
(125, 'RA - 121', 62, 'CHUMACERAS', NULL, 121, 0, 1, '2024-12-02 16:29:49', 0, 0),
(126, 'RA - 122', 62, 'CHUMACERAS RODILLOS', NULL, 122, 0, 1, '2024-12-02 16:29:49', 0, 0),
(127, 'RA - 123', 63, 'MOTORREDUCTOR', NULL, 123, 0, 1, '2024-12-02 16:29:49', 0, 0),
(128, 'RA - 124', 63, 'CHUMACERAS', NULL, 124, 0, 1, '2024-12-02 16:29:49', 0, 0),
(129, 'RA - 125', 64, 'CHUMACERAS', NULL, 125, 0, 1, '2024-12-02 16:29:49', 0, 0),
(130, 'RA - 126', 65, 'MOTORREDUCTOR', NULL, 126, 0, 1, '2024-12-02 16:29:49', 0, 0),
(131, 'RA - 127', 65, 'CHUMACERAS', NULL, 127, 0, 1, '2024-12-02 16:29:49', 0, 0),
(132, 'RA - 128', 66, 'CHUMACERAS', NULL, 128, 0, 1, '2024-12-02 16:29:49', 0, 0),
(133, 'RA - 129', 67, 'CHUMACERAS', NULL, 129, 0, 1, '2024-12-02 16:29:49', 0, 0),
(134, 'RA - 130', 68, 'CHUMACERAS', NULL, 130, 0, 1, '2024-12-02 16:29:49', 0, 0),
(135, 'RA - 131', 69, 'MOTORREDUCTOR', NULL, 131, 0, 1, '2024-12-02 16:29:49', 0, 0),
(136, 'RA - 132', 69, 'CHUMACERAS', NULL, 132, 0, 1, '2024-12-02 16:29:49', 0, 0),
(137, 'RA - 133', 70, 'CHUMACERAS', NULL, 133, 0, 1, '2024-12-02 16:29:49', 0, 0),
(138, 'RA - 134', 71, 'CHUMACERAS', NULL, 134, 0, 1, '2024-12-02 16:29:49', 0, 0),
(139, 'RA - 135', 72, 'CHUMACERAS', NULL, 135, 0, 1, '2024-12-02 16:29:49', 0, 0),
(140, 'RA - 136', 73, 'MOTORREDUCTOR', NULL, 136, 0, 1, '2024-12-02 16:29:49', 0, 0),
(141, 'RA - 137', 73, 'CHUMACERAS', NULL, 137, 0, 1, '2024-12-02 16:29:49', 0, 0),
(142, 'RA - 138', 74, 'CHUMACERAS', NULL, 138, 0, 1, '2024-12-02 16:29:49', 0, 0),
(143, 'RA - 139', 75, 'MOTORREDUCTOR', NULL, 139, 0, 1, '2024-12-02 16:29:49', 0, 0),
(144, 'RA - 140', 75, 'CHUMACERAS', NULL, 140, 0, 1, '2024-12-02 16:29:49', 0, 0),
(145, 'RA - 141', 76, 'CHUMACERAS', NULL, 141, 0, 1, '2024-12-02 16:29:49', 0, 0),
(146, 'RA - 142', 77, 'CHUMACERAS', NULL, 142, 0, 1, '2024-12-02 16:29:49', 0, 0),
(147, 'RA - 143', 78, 'CHUMACERAS', NULL, 143, 0, 1, '2024-12-02 16:29:49', 0, 0),
(148, 'RA - 144', 79, 'CHUMACERAS', NULL, 144, 0, 1, '2024-12-02 16:29:49', 0, 0),
(149, 'RA - 145', 80, 'CHUMACERAS', NULL, 145, 0, 1, '2024-12-02 16:29:49', 0, 0),
(150, 'RA - 146', 81, 'CHUMACERAS', NULL, 146, 0, 1, '2024-12-02 16:29:49', 0, 0),
(151, 'RA - 147', 82, 'CHUMACERAS', NULL, 147, 0, 1, '2024-12-02 16:29:49', 0, 0),
(152, 'RA - 148', 83, 'CHUMACERAS', NULL, 148, 0, 1, '2024-12-02 16:29:49', 0, 0),
(153, 'RA - 149', 84, 'CHUMACERAS', NULL, 149, 0, 1, '2024-12-02 16:29:49', 0, 0),
(154, 'RA - 150', 85, 'MOTORREDUCTOR', NULL, 150, 0, 1, '2024-12-02 16:29:49', 0, 0),
(155, 'RA - 151', 85, 'CHUMACERAS', NULL, 151, 0, 1, '2024-12-02 16:29:49', 0, 0),
(156, 'RA - 152', 86, 'MOTORREDUCTOR', NULL, 152, 0, 1, '2024-12-02 16:29:49', 0, 0),
(157, 'RA - 153', 86, 'CHUMACERAS', NULL, 153, 0, 1, '2024-12-02 16:29:49', 0, 0),
(158, 'RA - 154', 87, 'MOTORREDUCTOR', NULL, 154, 0, 1, '2024-12-02 16:29:49', 0, 0),
(159, 'RA - 155', 87, 'CHUMACERAS', NULL, 155, 0, 1, '2024-12-02 16:29:49', 0, 0),
(160, 'RA - 156', 88, 'MOTORREDUCTOR', NULL, 156, 0, 1, '2024-12-02 16:29:49', 0, 0),
(161, 'RA - 157', 88, 'CHUMACERAS', NULL, 157, 0, 1, '2024-12-02 16:29:49', 0, 0),
(162, 'RA - 158', 89, 'MOTORREDUCTOR', NULL, 158, 0, 1, '2024-12-02 16:29:49', 0, 0),
(163, 'RA - 159', 89, 'CHUMACERAS', NULL, 159, 0, 1, '2024-12-02 16:29:49', 0, 0),
(164, 'RA - 160', 90, 'MOTORREDUCTOR', NULL, 160, 0, 1, '2024-12-02 16:29:49', 0, 0),
(165, 'RA - 161', 90, 'CHUMACERAS', NULL, 161, 0, 1, '2024-12-02 16:29:49', 0, 0),
(166, 'RA - 162', 91, 'MOTORREDUCTOR', NULL, 162, 0, 1, '2024-12-02 16:29:49', 0, 0),
(167, 'RA - 163', 91, 'CHUMACERAS', NULL, 163, 0, 1, '2024-12-02 16:29:49', 0, 0),
(168, 'RA - 164', 92, 'MOTORREDUCTOR', NULL, 164, 0, 1, '2024-12-02 16:29:49', 0, 0),
(169, 'RA - 165', 92, 'CHUMACERAS', NULL, 165, 0, 1, '2024-12-02 16:29:49', 0, 0),
(170, 'RA - 166', 93, 'MOTORREDUCTOR', NULL, 166, 0, 1, '2024-12-02 16:29:49', 0, 0),
(171, 'RA - 167', 93, 'CHUMACERAS', NULL, 167, 0, 1, '2024-12-02 16:29:49', 0, 0),
(172, 'RA - 168', 94, 'MOTORREDUCTOR', NULL, 168, 0, 1, '2024-12-02 16:29:49', 0, 0),
(173, 'RA - 169', 94, 'CHUMACERAS', NULL, 169, 0, 1, '2024-12-02 16:29:49', 0, 0),
(174, 'RA - 91', 95, 'CHUMACERAS', NULL, 91, 0, 1, '2024-12-02 21:12:04', 0, 0),
(175, 'RA - 90', 95, 'MOTORREDUCTOR', NULL, 90, 0, 1, '2024-12-02 21:16:19', 4, 0);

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
(1, 1, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(2, 2, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(3, 3, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(4, 4, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(5, 5, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(6, 6, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(7, 7, 23, 8, 5, 26, 5, 3, 1, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(8, 8, 23, 8, 5, 26, 5, 3, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(9, 9, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(10, 10, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(11, 11, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(12, 12, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(13, 13, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(14, 14, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(15, 15, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(16, 16, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(17, 17, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(18, 18, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(19, 19, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(20, 20, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(21, 21, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(22, 22, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(23, 23, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(24, 24, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(25, 25, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(26, 26, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(27, 27, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(28, 28, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(29, 29, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(30, 30, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(31, 31, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(32, 32, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(33, 33, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(34, 34, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(35, 35, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(36, 36, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(37, 37, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(38, 38, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(39, 39, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(40, 40, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(41, 41, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(42, 42, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(43, 43, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(44, 44, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(45, 45, 23, 8, 5, 26, 5, 5, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(46, 46, 23, 8, 5, 26, 5, 5, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(47, 47, 21, 9, 3, 26, 5, 15, 1, 0, 94, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', 7),
(48, 48, 12, 9, 3, 6, NULL, 5, 1, 3, 93, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, 'NO', 7),
(49, 48, 12, 10, 7, 6, NULL, 5, 1, 4, 97, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 4, 0, 0, 0, 0, NULL, 'NO', NULL),
(50, 49, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(51, 50, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(52, 51, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(53, 52, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(54, 53, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(55, 54, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(56, 55, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(57, 56, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(58, 57, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(59, 58, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(60, 59, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(61, 60, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(62, 61, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(63, 62, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(64, 63, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(65, 64, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(66, 65, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(67, 66, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(68, 67, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(69, 68, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(70, 69, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(71, 70, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(72, 71, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(73, 72, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(74, 73, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(75, 74, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(76, 75, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(77, 76, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(78, 77, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(79, 78, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(80, 79, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(81, 80, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(82, 81, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(83, 82, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(84, 83, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(85, 84, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(86, 85, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(87, 86, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(88, 87, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(89, 88, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(90, 89, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(91, 90, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(92, 91, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(93, 92, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(94, 93, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(95, 94, 21, 11, 5, 7, 5, 5, 1, 4, 95, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(96, 95, 21, 11, 5, 7, 5, 5, 1, 4, 95, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(97, 96, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(98, 97, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(99, 98, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(100, 99, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(101, 100, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(102, 101, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(103, 102, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(104, 103, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(105, 104, 21, 11, 5, 7, 5, 5, 1, 4, 95, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(106, 105, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(107, 106, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(108, 107, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(109, 108, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(110, 109, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(111, 110, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(112, 111, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(113, 112, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(114, 113, 21, 11, 5, 7, 5, 5, 1, 4, 95, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(115, 114, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(116, 115, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(117, 116, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(118, 117, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(119, 118, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(120, 119, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(121, 120, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(122, 121, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(123, 122, 21, 11, 5, 7, 5, 5, 1, 4, 95, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(124, 123, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(125, 124, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(126, 125, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(127, 126, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(128, 127, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(129, 128, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(130, 129, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(131, 130, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(132, 131, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(133, 132, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(134, 133, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(135, 134, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(136, 135, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(137, 136, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(138, 137, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(139, 138, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(140, 139, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(141, 140, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(142, 141, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(143, 142, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(144, 143, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(145, 144, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(146, 145, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(147, 146, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(148, 147, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(149, 148, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(150, 149, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(151, 150, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(152, 151, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(153, 152, 23, 8, 5, 26, 5, 10, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(154, 153, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(155, 154, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(156, 155, 23, 8, 5, 26, 5, 5, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(157, 156, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(158, 157, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(159, 158, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(160, 159, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(161, 160, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(162, 161, 23, 8, 5, 26, 5, 5, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(163, 162, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(164, 163, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(165, 164, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(166, 165, 23, 8, 5, 26, 5, 5, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(167, 166, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(168, 167, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(169, 168, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(170, 169, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(171, 170, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(172, 171, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(173, 172, 18, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, '', NULL),
(174, 173, 23, 8, 5, 26, 5, 5, 4, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(175, 47, 21, 16, 3, 26, 5, 15, 4, 2, 94, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 4, 0, 0, 0, 0, NULL, 'SI', 7),
(176, 174, 23, 8, 5, 26, 5, 5, 2, 2, 96, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, 'SI', NULL),
(178, 175, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, '0', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 4, 0, 0, 0, 0, NULL, '', 0),
(179, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(180, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(181, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(182, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(183, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(184, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(185, 0, 0, 0, 7, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(186, 0, 0, 0, 7, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(187, 0, 0, 0, 7, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(188, 0, 0, 0, 7, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(189, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(190, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL),
(191, 0, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, 'NO', NULL);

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
(1, 'TENARIS', 'ingenlub_cartas_tenaris', 0, 0, 1);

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
(1, 'TENARIS', '0', 0, 1, '2024-12-02 16:29:48', 0, 'CARTAGENA');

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

--
-- Volcado de datos para la tabla `procedimientos`
--

INSERT INTO `procedimientos` (`id_procedimiento`, `descripcion`, `codigo_procedimiento`, `archivo`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(7, 'Tube Slotting Machine SM200', '1', NULL, 1, '2024-12-02 16:38:30', 4);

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
(1, 1, 'RANURADO', NULL, 1, 1, '2024-12-02 16:29:48', 0);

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
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COMMENT='tabla que contiene datos para el manejo de la simbolog';

--
-- Volcado de datos para la tabla `simbologia`
--

INSERT INTO `simbologia` (`id_simbologia`, `id_frecuencia`, `id_aplicacion`, `id_lubricante`, `descripcion`, `ruta`, `categoria`, `clase`, `fecha_registro`, `id_usuario`, `activo`) VALUES
(93, 3, 6, 43, 'Semanal_Amarillo_VERDE CLARO_Circulo_AZUL CLARO_ISO 46.png', 'TENARIS/imagenes/rotulos/', '', '', '2025-01-07 19:26:46', 4, 1),
(94, 3, 26, 42, 'Semanal_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'TENARIS/imagenes/rotulos/', '', '', '2025-01-07 19:26:46', 4, 1),
(95, 5, 7, 44, 'Mensual_Azul_NEGRO_Circulo_GRIS OSCURO_ISO 320.png', 'TENARIS/imagenes/rotulos/', '', '', '2025-01-07 19:26:46', 4, 1),
(96, 5, 26, 42, 'Mensual_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'TENARIS/imagenes/rotulos/', '', '', '2025-01-07 19:26:46', 4, 1),
(97, 7, 6, 43, 'Trimestral_Amarillo_VERDE CLARO_Circulo_AZUL CLARO_ISO 46.png', 'TENARIS/imagenes/rotulos/', '', '', '2025-01-07 19:26:46', 4, 1);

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
(16, 'REVISAR LINEAS DE CENTRALIZADO', 1, '2024-12-02 16:23:37', 4);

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
(5, '2', 'Energias peligrosas', 1, '2024-12-02 16:36:08', 4);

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
(152, 'file (3).csv', 177, NULL, 177, 0, 'A', '2024-12-02 16:29:49'),
(153, 'file (3).csv', 1, NULL, 1, 0, 'A', '2024-12-02 21:08:24'),
(154, 'file (3).csv', 1, NULL, 1, 0, 'A', '2024-12-02 21:12:04'),
(155, 'file (3).csv', 1, NULL, 1, 0, 'A', '2024-12-02 21:12:43');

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
  `fecha_recordar` datetime NOT NULL COMMENT 'fecha en la que solicito reseteo de contrase',
  `codigo_reseteo` varchar(100) CHARACTER SET latin1 COLLATE latin1_spanish_ci NOT NULL COMMENT 'C?digo ?nico generado para el reseteo de la contrase',
  `duenocliente` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `id_facebook`, `tipo_usuario`, `email`, `nombres`, `apellidos`, `tipo_documento`, `numero_documento`, `telefono`, `pass`, `fecha_registro`, `pais`, `ciudad`, `activo`, `foto`, `fecha_recordar`, `codigo_reseteo`, `duenocliente`) VALUES
(1, NULL, 1, 'amartinezgomez@hotmail.com', 'Agustin', 'Martinez Gomez', 1, '91257236', '0', 'e10adc3949ba59abbe56e057f20f883e', '0000-00-00', 0, 0, 1, 0, '0000-00-00 00:00:00', '', 1),
(2, NULL, 2, 'Ingenieros de Lubricacion', 'Nueva', 'Empresa', 1, '0', '0', 'e10adc3949ba59abbe56e057f20f883e', '0000-00-00', 0, 0, 1, 0, '0000-00-00 00:00:00', '', 1),
(4, NULL, 1, 'confiabilidad1@ingenierosdelubricacion.com', 'Alejandro', 'Garcia', 1, '4514852', NULL, 'e10adc3949ba59abbe56e057f20f883e', '2024-12-02', NULL, NULL, 1, 0, '2024-12-02 11:08:51', '', NULL);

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
  MODIFY `id_componentes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=96;

--
-- AUTO_INCREMENT de la tabla `empresas`
--
ALTER TABLE `empresas`
  MODIFY `id_empresa` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `equipos`
--
ALTER TABLE `equipos`
  MODIFY `id_equipos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `equipos_imagen`
--
ALTER TABLE `equipos_imagen`
  MODIFY `id_equipo_imagen` int NOT NULL AUTO_INCREMENT COMMENT 'codigo imagen', AUTO_INCREMENT=207;

--
-- AUTO_INCREMENT de la tabla `frecuencias`
--
ALTER TABLE `frecuencias`
  MODIFY `id_frecuencias` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `lubricantes`
--
ALTER TABLE `lubricantes`
  MODIFY `id_lubricantes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT de la tabla `mecanismos`
--
ALTER TABLE `mecanismos`
  MODIFY `id_mecanismos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=177;

--
-- AUTO_INCREMENT de la tabla `mec_met`
--
ALTER TABLE `mec_met`
  MODIFY `id_mec_met` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=192;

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
  MODIFY `id_procedimiento` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `procedimientos_tareas`
--
ALTER TABLE `procedimientos_tareas`
  MODIFY `id_procedimientos_tareas` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `rutas`
--
ALTER TABLE `rutas`
  MODIFY `id_rutas` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `rutas_componentes`
--
ALTER TABLE `rutas_componentes`
  MODIFY `id_rc` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `secciones`
--
ALTER TABLE `secciones`
  MODIFY `id_secciones` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `simbologia`
--
ALTER TABLE `simbologia`
  MODIFY `id_simbologia` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=98;

--
-- AUTO_INCREMENT de la tabla `tareas`
--
ALTER TABLE `tareas`
  MODIFY `id_tareas` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `tareas_alto_riesgo`
--
ALTER TABLE `tareas_alto_riesgo`
  MODIFY `id_tareas_alto_riesgo` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `unidades`
--
ALTER TABLE `unidades`
  MODIFY `id_unidades` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `upload_file`
--
ALTER TABLE `upload_file`
  MODIFY `id_upload_file` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=156;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
