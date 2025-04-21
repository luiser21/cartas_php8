-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 03-02-2025 a las 21:51:37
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
-- Base de datos: `ingenlub_cartas_bioenergy`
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
(4, 'ISO 100AW', 'ISO 100AW', 11, 0, '2018-04-15 01:05:11', 2),
(5, 'ISO 15', 'ISO 15', 18, 1, '2017-07-28 21:02:46', 2),
(6, 'ISO 150', 'ISO 150', 8, 1, '2017-07-28 03:06:54', 2),
(7, 'ISO 320', 'ISO 320', 19, 1, '2017-07-28 21:03:34', 2),
(8, 'SAE 40', 'SAE 40', 11, 1, '2017-07-28 21:03:49', 2),
(9, 'ISO 46', 'ISO 46', 14, 1, '2017-07-28 03:09:15', 2),
(10, 'ISO 68', 'ISO 68', 6, 1, '2017-07-28 21:05:31', 2),
(11, 'NLGI 2', 'NLGI 2', 11, 1, '2017-07-28 03:10:33', 2),
(12, 'SAE 15W40', 'SAE 15W40', 4, 1, '2017-07-28 03:11:04', 2),
(13, 'N/A', 'N/A', 15, 1, '2017-07-27 12:00:00', 2),
(14, 'NLGI 00', 'NLGI 00', 10, 1, '2018-04-14 12:00:00', 2),
(15, 'ISO 10', 'ISO 10', 20, 1, '2018-04-14 12:00:00', 2),
(16, 'ISO 220', 'ISO 220', 18, 1, '2018-04-14 12:00:00', 2),
(17, 'ISO 32', 'ISO 32', 4, 1, '2018-04-14 12:00:00', 2),
(18, 'ISO 460', 'ISO 460', 17, 1, '2018-04-14 12:00:00', 2),
(19, 'ISO 680', 'ISO 680', 5, 1, '2018-04-22 18:57:49', 2),
(20, 'NLGI 1', 'NLGI 1', 6, 1, '2018-05-04 18:03:25', 2),
(21, 'NLGI 3', 'NLGI 3', 3, 1, '2021-10-05 22:41:46', 2),
(22, 'NLGI 0', 'NLGI 0', 12, 1, '2021-10-14 00:21:39', 2);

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
(1, 1, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-05 19:27:34', 2),
(2, 1, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-05 19:29:18', 2),
(9, 17, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-05 19:34:14', 2),
(10, 17, 'BOMBA', '-', 2, '-', 60, 1, '2021-10-05 19:34:34', 2),
(11, 13, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-05 19:35:01', 2),
(12, 13, 'BOMBA', '-', 2, '-', 60, 1, '2021-10-05 19:35:29', 2),
(13, 21, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-05 19:35:59', 2),
(14, 21, 'BOMBA', '-', 2, '-', 60, 1, '2021-10-05 19:36:23', 2),
(15, 23, 'SISTEMA HIDRÃULICO Y LUBRICACIÃ“N', '-', 1, '-', 60, 1, '2021-10-05 19:37:46', 2),
(16, 4, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-05 19:50:08', 2),
(17, 4, 'EJE DE TRANSMISIÃ“N', '-', 2, '-', 60, 1, '2021-10-05 19:51:57', 2),
(18, 4, 'COMPUERTAS', '-', 3, '-', 60, 1, '2021-10-05 19:52:48', 2),
(19, 4, 'SISTEMA NEUMÃTICO', '-', 4, '-', 60, 1, '2021-10-05 19:53:12', 2),
(23, 8, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-05 19:55:39', 2),
(24, 8, 'EJE DE TRANSMISIÃ“N', '-', 2, '-', 60, 1, '2021-10-05 19:56:18', 2),
(25, 8, 'COMPUERTA VERTICAL', '-', 3, '-', 60, 1, '2021-10-05 20:08:17', 2),
(26, 8, 'COMPUERTA HORIZONTAL', '-', 4, '-', 60, 1, '2021-10-05 20:08:45', 2),
(27, 10, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-05 20:09:43', 2),
(28, 10, 'BOMBA', '-', 2, '-', 60, 1, '2021-10-05 20:09:58', 2),
(33, 30, 'TRANSMISIÃ“N', '-', 1, '-', 60, 1, '2021-10-06 19:43:30', 2),
(34, 30, 'RODILLO CONDUCTOR', '-', 2, '-', 60, 1, '2021-10-06 19:43:49', 2),
(35, 30, 'RODILLO TENSOR 1', '-', 3, '-', 60, 1, '2021-10-06 19:44:44', 2),
(36, 31, 'TRANSMISIÃ“N', '-', 1, '-', 60, 1, '2021-10-06 19:45:22', 2),
(37, 31, 'RODILLO CONDUCTOR', '-', 2, '-', 60, 1, '2021-10-06 19:46:21', 2),
(38, 32, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-12 18:42:41', 2),
(39, 32, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-12 18:42:55', 2),
(40, 32, 'ACOPLE', '-', 3, '-', 60, 1, '2021-10-12 18:43:20', 2),
(41, 32, 'RODILLO CONDUCTOR', '-', 4, '-', 60, 1, '2021-10-12 18:43:51', 2),
(42, 32, 'RODILLO TENSOR 1', '-', 5, '-', 60, 1, '2021-10-12 18:44:09', 2),
(43, 32, 'RODILLO TENSOR 2', '-', 6, '-', 60, 1, '2021-10-12 18:44:24', 2),
(44, 32, 'RODILLO TENSOR 3 (PESAS)', '-', 7, '-', 60, 1, '2021-10-12 18:44:44', 2),
(45, 32, 'RODILLO CONDUCIDO', '-', 10, '-', 60, 1, '2021-10-12 18:45:02', 2),
(46, 32, 'RODILLO TENSOR 4 (PESAS)', '-', 8, '-', 60, 1, '2021-10-13 19:52:17', 2),
(47, 32, 'RODILLO TENSOR INFERIOR (PESAS)', '-', 9, '-', 60, 1, '2021-10-13 19:53:05', 2),
(48, 35, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-13 20:17:20', 2),
(49, 35, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-13 20:17:37', 2),
(50, 35, 'ACOPLE', '-', 3, '-', 60, 1, '2021-10-13 20:17:52', 2),
(51, 35, 'RODILLO CONDUCTOR', '-', 4, '-', 60, 1, '2021-10-13 20:18:11', 2),
(52, 35, 'RODILLO TENSOR 1', '-', 5, '-', 60, 1, '2021-10-13 20:20:15', 2),
(53, 35, 'RODILLO TENSOR 2 (PESAS)', '-', 6, '-', 60, 1, '2021-10-13 20:20:39', 2),
(54, 35, 'RODILLO TENSOR INFERIOR (PESAS)', '-', 8, '-', 60, 1, '2021-10-13 20:20:55', 2),
(55, 35, 'RODILLO CONDUCIDO', '-', 9, '-', 60, 1, '2021-10-13 20:21:10', 2),
(56, 35, 'RODILLO TENSOR 3 (PESAS)', '-', 7, '-', 60, 1, '2021-10-13 20:44:55', 2),
(57, 36, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-13 21:12:34', 2),
(58, 36, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-13 21:12:54', 2),
(59, 36, 'ACOPLE', '-', 3, '-', 60, 1, '2021-10-13 21:13:08', 2),
(60, 36, 'RODILLO CONDUCTOR', '-', 4, '-', 60, 1, '2021-10-13 21:13:32', 2),
(61, 36, 'RODILLO TENSOR', '-', 5, '-', 60, 1, '2021-10-13 21:13:47', 2),
(62, 36, 'RODILLO CONDUCIDO', '-', 6, '-', 60, 1, '2021-10-13 21:14:02', 2),
(63, 37, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-14 00:58:09', 2),
(64, 37, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-14 00:58:34', 2),
(65, 37, 'ACOPLE', '-', 3, '-', 60, 1, '2021-10-14 00:58:57', 2),
(66, 37, 'RODILLO CONDUCTOR', '-', 4, '-', 60, 1, '2021-10-14 00:59:15', 2),
(67, 37, 'RODILLO TENSOR 1', '-', 5, '-', 60, 1, '2021-10-14 01:00:48', 2),
(68, 37, 'SISTEMA DE DESPLAZAMIENTO TRIPEL', '-', 6, '-', 60, 1, '2021-10-14 01:01:18', 2),
(69, 37, 'COMPUERTA TRIPEL', '-', 7, '-', 60, 1, '2021-10-14 01:01:41', 2),
(70, 37, 'RODILLO TENSOR 2 (TRIPEL)', '-', 8, '-', 60, 1, '2021-10-14 01:02:20', 2),
(71, 37, 'RODILLO TENSOR 3 (TRIPEL)', '-', 9, '-', 60, 1, '2021-10-14 01:02:37', 2),
(72, 37, 'RODILLO TENSOR 4 (PESAS)', '-', 10, '-', 60, 1, '2021-10-14 01:02:53', 2),
(73, 37, 'RODILLO TENSOR 5 (PESAS)', '-', 11, '-', 60, 1, '2021-10-14 01:03:09', 2),
(74, 37, 'RODILLO TENSOR INFERIOR (PESAS)', '-', 12, '-', 60, 1, '2021-10-14 01:03:29', 2),
(75, 37, 'RODILLO CONDUCIDO', '-', 13, '-', 60, 1, '2021-10-14 01:03:53', 2),
(76, 38, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-14 01:54:29', 2),
(77, 38, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-14 01:54:43', 2),
(78, 38, 'ACOPLE', '-', 3, '-', 60, 1, '2021-10-14 01:54:57', 2),
(79, 38, 'RODILLO CONDUCTOR', '-', 4, '-', 60, 1, '2021-10-14 01:55:09', 2),
(80, 38, 'RODILLO TENSOR', '-', 5, '-', 60, 1, '2021-10-14 01:55:35', 2),
(81, 38, 'RODILLO CONDUCIDO', '-', 6, '-', 60, 1, '2021-10-14 01:56:00', 2),
(82, 39, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-14 02:15:34', 2),
(83, 39, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-14 02:15:54', 2),
(84, 39, 'ACOPLE', '-', 3, '-', 60, 1, '2021-10-14 02:16:10', 2),
(85, 39, 'RODILLO CONDUCTOR', '-', 4, '-', 60, 1, '2021-10-14 02:16:23', 2),
(86, 39, 'RODILLO TENSOR 1', '-', 5, '-', 60, 1, '2021-10-14 02:16:48', 2),
(87, 39, 'RODILLO TENSOR 2 (PESAS)', '-', 6, '-', 60, 1, '2021-10-14 02:17:05', 2),
(88, 39, 'RODILLO TENSOR 3 (PESAS)', '-', 7, '-', 60, 1, '2021-10-14 02:17:21', 2),
(89, 39, 'RODILLO TENSOR INFERIOR (PESAS)', '-', 8, '-', 60, 1, '2021-10-14 02:17:37', 2),
(90, 39, 'RODILLO CONDUCIDO', '-', 9, '-', 60, 1, '2021-10-14 02:17:51', 2),
(91, 40, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-14 03:20:02', 2),
(92, 40, 'REDUCTOR', '-', 3, '-', 60, 1, '2021-10-14 03:20:19', 2),
(93, 40, 'ACOPLE DE ENGRANAJES', '-', 4, '-', 60, 1, '2021-10-14 03:20:33', 2),
(94, 40, 'RODILLO CONDUCTOR', '-', 5, '-', 60, 1, '2021-10-14 03:20:53', 2),
(95, 40, 'CADENA', '-', 6, '-', 60, 1, '2021-10-14 03:21:06', 2),
(96, 40, 'RODILLO CONDUCIDO', '-', 7, '-', 60, 1, '2021-10-14 03:21:20', 2),
(97, 41, 'SISTEMA DE LUBRICACION', '-', 1, '-', 60, 1, '2021-10-14 03:21:58', 2),
(98, 42, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-14 03:22:16', 2),
(99, 42, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-14 03:22:29', 2),
(100, 42, 'CAJA DE ENGRANAJES', '-', 3, '-', 60, 1, '2021-10-14 03:22:47', 2),
(101, 42, 'TAMBOR 1', '-', 4, '-', 60, 1, '2021-10-14 03:23:30', 2),
(102, 42, 'TAMBOR 2', '-', 5, '-', 60, 1, '2021-10-14 03:23:46', 2),
(103, 48, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-14 03:24:25', 2),
(104, 48, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-14 03:24:38', 2),
(105, 48, 'TORNILLO SINFIN', '-', 3, '-', 60, 1, '2021-10-14 03:24:54', 2),
(106, 40, 'ACOPLE HIDRAULICO', '-', 2, '-', 60, 1, '2021-10-14 19:05:38', 2),
(107, 41, 'MOTOR BOMBA AUXILIAR', '-', 2, '-', 60, 1, '2021-10-14 22:25:05', 2),
(108, 41, 'MOTOR BOMBA DE EMERGENCIA', '-', 3, '-', 60, 1, '2021-10-14 22:25:31', 2),
(109, 23, 'TRANSMISIÃ“N', '-', 3, '-', 60, 1, '2021-10-19 20:29:54', 2),
(111, 30, 'RODILLO TENSOR 2', '-', 4, '-', 60, 1, '2021-10-20 17:48:24', 2),
(112, 30, 'RODILLO TENSOR 3', '-', 5, '-', 60, 1, '2021-10-20 17:48:42', 2),
(113, 30, 'RODILLO CONDUCIDO', '-', 6, '-', 60, 1, '2021-10-20 17:48:58', 2),
(114, 30, 'RUEDA GUIA 1', '-', 7, '-', 60, 1, '2021-10-20 17:49:15', 2),
(115, 30, 'RUEDA GUIA 2', '-', 8, '-', 60, 1, '2021-10-20 17:49:29', 2),
(116, 30, 'RUEDA GUIA 3', '-', 9, '-', 60, 1, '2021-10-20 17:49:45', 2),
(117, 31, 'RODILLO TENSOR', '-', 3, '-', 60, 1, '2021-10-20 17:51:12', 2),
(118, 31, 'RODILLO CONDUCIDO', '-', 4, '-', 60, 1, '2021-10-20 17:51:28', 2),
(119, 42, 'ACOPLE', '-', 3, '-', 60, 1, '2021-10-20 22:25:24', 2),
(120, 48, 'ACOPLE', '-', 3, '-', 60, 1, '2021-10-20 22:31:38', 2),
(121, 2, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:17:03', 0),
(122, 2, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-20 23:17:03', 0),
(123, 3, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:17:11', 0),
(124, 3, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-20 23:17:11', 0),
(125, 14, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:17:25', 0),
(126, 14, 'BOMBA', '-', 2, '-', 60, 1, '2021-10-20 23:17:25', 0),
(127, 15, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:17:32', 0),
(128, 15, 'BOMBA', '-', 2, '-', 60, 1, '2021-10-20 23:17:32', 0),
(129, 16, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:17:38', 0),
(130, 16, 'BOMBA', '-', 2, '-', 60, 1, '2021-10-20 23:17:38', 0),
(131, 18, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:18:02', 0),
(132, 18, 'BOMBA', '-', 2, '-', 60, 1, '2021-10-20 23:18:02', 0),
(133, 19, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:20:07', 0),
(134, 19, 'BOMBA', '-', 2, '-', 60, 1, '2021-10-20 23:20:07', 0),
(135, 20, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:20:14', 0),
(136, 20, 'BOMBA', '-', 2, '-', 60, 1, '2021-10-20 23:20:14', 0),
(137, 5, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:21:08', 0),
(138, 5, 'EJE DE TRANSMISIÃ“N', '-', 2, '-', 60, 1, '2021-10-20 23:21:08', 0),
(139, 5, 'COMPUERTAS', '-', 3, '-', 60, 1, '2021-10-20 23:21:08', 0),
(140, 5, 'SISTEMA NEUMÃTICO', '-', 4, '-', 60, 1, '2021-10-20 23:21:08', 0),
(141, 6, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:22:21', 0),
(142, 6, 'EJE DE TRANSMISIÃ“N', '-', 2, '-', 60, 1, '2021-10-20 23:22:21', 0),
(143, 6, 'COMPUERTAS', '-', 3, '-', 60, 1, '2021-10-20 23:22:21', 0),
(144, 6, 'SISTEMA NEUMÃTICO', '-', 4, '-', 60, 1, '2021-10-20 23:22:21', 0),
(145, 7, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:22:27', 0),
(146, 7, 'EJE DE TRANSMISIÃ“N', '-', 2, '-', 60, 1, '2021-10-20 23:22:27', 0),
(147, 7, 'COMPUERTAS', '-', 3, '-', 60, 1, '2021-10-20 23:22:27', 0),
(148, 7, 'SISTEMA NEUMÃTICO', '-', 4, '-', 60, 1, '2021-10-20 23:22:27', 0),
(149, 9, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:22:51', 0),
(150, 9, 'EJE DE TRANSMISIÃ“N', '-', 2, '-', 60, 1, '2021-10-20 23:22:51', 0),
(151, 9, 'COMPUERTA VERTICAL', '-', 3, '-', 60, 1, '2021-10-20 23:22:51', 0),
(152, 9, 'COMPUERTA HORIZONTAL', '-', 4, '-', 60, 1, '2021-10-20 23:22:51', 0),
(153, 11, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:23:11', 0),
(154, 11, 'BOMBA', '-', 2, '-', 60, 1, '2021-10-20 23:23:11', 0),
(155, 12, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:23:16', 0),
(156, 12, 'BOMBA', '-', 2, '-', 60, 1, '2021-10-20 23:23:16', 0),
(157, 22, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:23:46', 0),
(158, 22, 'BOMBA', '-', 2, '-', 60, 1, '2021-10-20 23:23:46', 0),
(159, 24, 'SISTEMA HIDRÃULICO Y LUBRICACIÃ“N', '-', 1, '-', 60, 1, '2021-10-20 23:24:36', 0),
(160, 24, 'TRANSMISIÃ“N', '-', 3, '-', 60, 1, '2021-10-20 23:24:36', 0),
(169, 33, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:26:04', 0),
(170, 33, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-20 23:26:04', 0),
(171, 33, 'ACOPLE', '-', 3, '-', 60, 1, '2021-10-20 23:26:04', 0),
(172, 33, 'RODILLO CONDUCTOR', '-', 4, '-', 60, 1, '2021-10-20 23:26:04', 0),
(173, 33, 'RODILLO TENSOR 1', '-', 5, '-', 60, 1, '2021-10-20 23:26:04', 0),
(174, 33, 'RODILLO TENSOR 2', '-', 6, '-', 60, 1, '2021-10-20 23:26:04', 0),
(175, 33, 'RODILLO TENSOR 3 (PESAS)', '-', 7, '-', 60, 1, '2021-10-20 23:26:04', 0),
(176, 33, 'RODILLO CONDUCIDO', '-', 10, '-', 60, 1, '2021-10-20 23:26:04', 0),
(177, 33, 'RODILLO TENSOR 4 (PESAS)', '-', 8, '-', 60, 1, '2021-10-20 23:26:04', 0),
(178, 33, 'RODILLO TENSOR INFERIOR (PESAS)', '-', 9, '-', 60, 1, '2021-10-20 23:26:04', 0),
(179, 54, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:26:13', 0),
(180, 54, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-20 23:26:13', 0),
(181, 54, 'ACOPLE', '-', 3, '-', 60, 1, '2021-10-20 23:26:13', 0),
(182, 54, 'RODILLO CONDUCTOR', '-', 4, '-', 60, 1, '2021-10-20 23:26:13', 0),
(183, 54, 'RODILLO TENSOR 1', '-', 5, '-', 60, 1, '2021-10-20 23:26:13', 0),
(184, 54, 'RODILLO TENSOR 2', '-', 6, '-', 60, 1, '2021-10-20 23:26:13', 0),
(185, 54, 'RODILLO TENSOR 3 (PESAS)', '-', 7, '-', 60, 1, '2021-10-20 23:26:13', 0),
(186, 54, 'RODILLO CONDUCIDO', '-', 10, '-', 60, 1, '2021-10-20 23:26:13', 0),
(187, 54, 'RODILLO TENSOR 4 (PESAS)', '-', 8, '-', 60, 1, '2021-10-20 23:26:13', 0),
(188, 54, 'RODILLO TENSOR INFERIOR (PESAS)', '-', 9, '-', 60, 1, '2021-10-20 23:26:13', 0),
(189, 34, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:26:27', 0),
(190, 34, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-20 23:26:27', 0),
(191, 34, 'ACOPLE', '-', 3, '-', 60, 1, '2021-10-20 23:26:27', 0),
(192, 34, 'RODILLO CONDUCTOR', '-', 4, '-', 60, 1, '2021-10-20 23:26:27', 0),
(193, 34, 'RODILLO TENSOR 1', '-', 5, '-', 60, 1, '2021-10-20 23:26:27', 0),
(194, 34, 'RODILLO TENSOR 2', '-', 6, '-', 60, 1, '2021-10-20 23:26:27', 0),
(195, 34, 'RODILLO TENSOR 3 (PESAS)', '-', 7, '-', 60, 1, '2021-10-20 23:26:27', 0),
(196, 34, 'RODILLO CONDUCIDO', '-', 10, '-', 60, 1, '2021-10-20 23:26:27', 0),
(197, 34, 'RODILLO TENSOR 4 (PESAS)', '-', 8, '-', 60, 1, '2021-10-20 23:26:27', 0),
(198, 34, 'RODILLO TENSOR INFERIOR (PESAS)', '-', 9, '-', 60, 1, '2021-10-20 23:26:27', 0),
(199, 43, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:26:52', 0),
(200, 43, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-20 23:26:52', 0),
(201, 43, 'CAJA DE ENGRANAJES', '-', 3, '-', 60, 1, '2021-10-20 23:26:52', 0),
(202, 43, 'TAMBOR 1', '-', 4, '-', 60, 1, '2021-10-20 23:26:52', 0),
(203, 43, 'TAMBOR 2', '-', 5, '-', 60, 1, '2021-10-20 23:26:53', 0),
(204, 43, 'ACOPLE', '-', 3, '-', 60, 1, '2021-10-20 23:26:53', 0),
(205, 44, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:26:58', 0),
(206, 44, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-20 23:26:58', 0),
(207, 44, 'CAJA DE ENGRANAJES', '-', 3, '-', 60, 1, '2021-10-20 23:26:58', 0),
(208, 44, 'TAMBOR 1', '-', 4, '-', 60, 1, '2021-10-20 23:26:58', 0),
(209, 44, 'TAMBOR 2', '-', 5, '-', 60, 1, '2021-10-20 23:26:58', 0),
(210, 44, 'ACOPLE', '-', 3, '-', 60, 1, '2021-10-20 23:26:58', 0),
(211, 45, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:27:02', 0),
(212, 45, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-20 23:27:02', 0),
(213, 45, 'CAJA DE ENGRANAJES', '-', 3, '-', 60, 1, '2021-10-20 23:27:02', 0),
(214, 45, 'TAMBOR 1', '-', 4, '-', 60, 1, '2021-10-20 23:27:02', 0),
(215, 45, 'TAMBOR 2', '-', 5, '-', 60, 1, '2021-10-20 23:27:02', 0),
(216, 45, 'ACOPLE', '-', 3, '-', 60, 1, '2021-10-20 23:27:02', 0),
(217, 46, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:27:06', 0),
(218, 46, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-20 23:27:06', 0),
(219, 46, 'CAJA DE ENGRANAJES', '-', 3, '-', 60, 1, '2021-10-20 23:27:06', 0),
(220, 46, 'TAMBOR 1', '-', 4, '-', 60, 1, '2021-10-20 23:27:06', 0),
(221, 46, 'TAMBOR 2', '-', 5, '-', 60, 1, '2021-10-20 23:27:06', 0),
(222, 46, 'ACOPLE', '-', 3, '-', 60, 1, '2021-10-20 23:27:06', 0),
(223, 47, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:28:56', 0),
(224, 47, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-20 23:28:56', 0),
(225, 47, 'CAJA DE ENGRANAJES', '-', 3, '-', 60, 1, '2021-10-20 23:28:56', 0),
(226, 47, 'TAMBOR 1', '-', 4, '-', 60, 1, '2021-10-20 23:28:56', 0),
(227, 47, 'TAMBOR 2', '-', 5, '-', 60, 1, '2021-10-20 23:28:56', 0),
(228, 47, 'ACOPLE', '-', 3, '-', 60, 1, '2021-10-20 23:28:56', 0),
(229, 49, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:30:39', 0),
(230, 49, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-20 23:30:39', 0),
(231, 49, 'TORNILLO SINFIN', '-', 3, '-', 60, 1, '2021-10-20 23:30:39', 0),
(232, 49, 'ACOPLE', '-', 3, '-', 60, 1, '2021-10-20 23:30:39', 0),
(233, 50, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:30:43', 0),
(234, 50, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-20 23:30:43', 0),
(235, 50, 'TORNILLO SINFIN', '-', 3, '-', 60, 1, '2021-10-20 23:30:43', 0),
(236, 50, 'ACOPLE', '-', 3, '-', 60, 1, '2021-10-20 23:30:43', 0),
(237, 51, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:30:46', 0),
(238, 51, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-20 23:30:46', 0),
(239, 51, 'TORNILLO SINFIN', '-', 3, '-', 60, 1, '2021-10-20 23:30:46', 0),
(240, 51, 'ACOPLE', '-', 3, '-', 60, 1, '2021-10-20 23:30:46', 0),
(241, 53, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:30:49', 0),
(242, 53, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-20 23:30:49', 0),
(243, 53, 'TORNILLO SINFIN', '-', 3, '-', 60, 1, '2021-10-20 23:30:49', 0),
(244, 53, 'ACOPLE', '-', 3, '-', 60, 1, '2021-10-20 23:30:49', 0),
(245, 52, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-20 23:30:53', 0),
(246, 52, 'REDUCTOR', '-', 2, '-', 60, 1, '2021-10-20 23:30:53', 0),
(247, 52, 'TORNILLO SINFIN', '-', 3, '-', 60, 1, '2021-10-20 23:30:53', 0),
(248, 52, 'ACOPLE', '-', 3, '-', 60, 1, '2021-10-20 23:30:53', 0),
(249, 25, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-21 02:01:02', 0),
(250, 25, 'BOMBA', '-', 2, '-', 60, 1, '2021-10-21 02:01:02', 0),
(251, 26, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-21 02:01:05', 0),
(252, 26, 'BOMBA', '-', 2, '-', 60, 1, '2021-10-21 02:01:05', 0),
(253, 27, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-21 02:01:07', 0),
(254, 27, 'BOMBA', '-', 2, '-', 60, 1, '2021-10-21 02:01:07', 0),
(255, 28, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-21 02:01:53', 0),
(256, 28, 'BOMBA', '-', 2, '-', 60, 1, '2021-10-21 02:01:53', 0),
(257, 29, 'MOTOR', '-', 1, '-', 60, 1, '2021-10-21 02:01:56', 0),
(258, 29, 'BOMBA', '-', 2, '-', 60, 1, '2021-10-21 02:01:56', 0);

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
(1, 'BIOENERGY', 'San Pedro de Macoris, RepÃºblica Dominicana', 'GeneraciÃ³n de energÃ­a', 'BIOENERGY/imagenes/LOGOILSASJPEG.JPG', 'BIOENERGY/imagenes/SPBELOGOJPEG.JPG', 1, 1);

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
(1, 1, '-', 'VENTILADOR TORRE 1', 'RT01-AF-0101', 1, 'RT01-AF-0101', 1, 0, '2021-10-05 18:29:53', 2, 0),
(2, 1, '-', 'VENTILADOR TORRE 2', 'RT01-AF-0102', 2, 'RT01-AF-0102', 1, 0, '2021-10-05 18:32:24', 2, 0),
(3, 1, '-', 'VENTILADOR TORRE 3', 'RT01-AF-0103', 3, 'RT01-AF-0103', 1, 0, '2021-10-05 18:32:42', 2, 0),
(4, 2, '-', 'VENTILADOR TIRO FORZADO 1', 'CB01-AF-4001', 12, 'CB01-AF-4001', 1, 0, '2021-10-05 18:33:14', 2, 0),
(5, 2, '-', 'VENTILADOR TIRO FORZADO 2', 'CB01-AF-4002', 13, 'CB01-AF-4002', 1, 0, '2021-10-05 18:33:58', 2, 0),
(6, 2, '-', 'VENTILADOR SECUNDARIO 1', 'CB01-AF-4003', 14, 'CB01-AF-4003', 1, 0, '2021-10-05 18:34:25', 2, 0),
(7, 2, '-', 'VENTILADOR SECUNDARIO 2', 'CB01-AF-4004', 15, 'CB01-AF-4004', 1, 0, '2021-10-05 18:34:52', 2, 0),
(8, 3, '-', 'VENTILADOR TIRO INDUCIDO 1', 'CB01-AF-5001', 16, 'CB01-AF-5001', 1, 0, '2021-10-05 18:35:17', 2, 0),
(9, 3, '-', 'VENTILADOR TIRO INDUCIDO 2', 'CB01-AF-5002', 17, 'CB01-AF-5002', 1, 0, '2021-10-05 18:35:44', 2, 0),
(10, 4, '-', 'BOMBA 1 ALIMENTACION CALDERA', 'CB01-AP-7001', 18, 'CB01-AP-7001', 1, 0, '2021-10-05 18:44:42', 2, 0),
(11, 4, '-', 'BOMBA 2 ALIMENTACION CALDERA', 'CB01-AP-7002', 19, 'CB01-AP-7002', 1, 0, '2021-10-05 18:45:06', 2, 0),
(12, 4, '-', 'BOMBA 3 ALIMENTACION CALDERA', 'CB01-AP-7003', 20, 'CB01-AP-7003', 1, 0, '2021-10-05 18:45:34', 2, 0),
(13, 1, '-', 'BOMBA DE CIRCULACION 1', 'RT01-AP-0001', 4, 'RT01-AP-0001', 1, 0, '2021-10-05 18:46:08', 2, 0),
(14, 1, '-', 'BOMBA DE CIRCULACION 2', 'RT01-AP-0002', 5, 'RT01-AP-0002', 1, 0, '2021-10-05 18:46:29', 2, 0),
(15, 1, '-', 'BOMBA DE CIRCULACION 3', 'RT01-AP-0003', 6, 'RT01-AP-0003', 1, 0, '2021-10-05 18:46:50', 2, 0),
(16, 1, '-', 'BOMBA DE CIRCULACION 4', 'RT01-AP-0004', 7, 'RT01-AP-0004', 1, 0, '2021-10-05 18:47:24', 2, 0),
(17, 1, '-', 'BOMBA DE CIRCUITO ABIERTO 1', 'RT01-AP-005A', 8, 'RT01-AP-005A', 1, 0, '2021-10-05 18:48:26', 2, 0),
(18, 1, '-', 'BOMBA DE CIRCUITO ABIERTO 2', 'RT01-AP-005B', 9, 'RT01-AP-005B', 1, 0, '2021-10-05 18:48:51', 2, 0),
(19, 1, '-', 'BOMBA DE CIRCUITO CERRADO 1', 'RT01-AP-006A', 10, 'RT01-AP-006A', 1, 0, '2021-10-05 18:49:17', 2, 0),
(20, 1, '-', 'BOMBA DE CIRCUITO CERRADO 2', 'RT01-AP-006B', 11, 'RT01-AP-006B', 1, 0, '2021-10-05 18:49:46', 2, 0),
(21, 5, '-', 'BOMBA 1 CONDENSADOR', 'TG01-AP-0100', 21, 'TG01-AP-0100', 1, 0, '2021-10-05 18:50:23', 2, 0),
(22, 5, '-', 'BOMBA 2 CONDENSADOR', 'TG01-AP-0101', 22, 'TG01-AP-0101', 1, 0, '2021-10-05 18:50:51', 2, 0),
(23, 6, '-', 'BOMBA HIDRAULICA 1', 'M-4005', 23, 'M-4005', 1, 0, '2021-10-05 18:51:34', 2, 0),
(24, 6, '-', 'BOMBA HIDRAULICA 2', 'M-4006', 24, 'M-4006', 1, 0, '2021-10-05 18:52:02', 2, 0),
(25, 7, '-', 'BOMBA 1', 'TA01-AP-U201', 25, 'TA01-AP-U201', 1, 0, '2021-10-05 19:05:32', 2, 0),
(26, 7, '-', 'BOMBA 2', 'TA01-AP-U202', 26, 'TA01-AP-U202', 1, 0, '2021-10-05 19:06:00', 2, 0),
(27, 7, '-', 'BOMBA 3', 'TA01-AP-U203', 27, 'TA01-AP-U203', 1, 0, '2021-10-05 19:06:23', 2, 0),
(28, 8, '-', 'BOMBA 1', 'TA01-AP-0601', 29, 'TA01-AP-0601', 1, 0, '2021-10-05 19:08:24', 2, 0),
(29, 8, '-', 'BOMBA 2', 'TA01-AP-0602', 30, 'TA01-AP-0602', 1, 0, '2021-10-05 19:08:51', 2, 0),
(30, 9, '-', 'BANDA CENIZA HUMEDA 1', 'BCH01', 31, 'BCH01', 1, 0, '2021-10-05 19:09:52', 2, 0),
(31, 9, '-', 'BANDA CENIZA HUMEDA 2', 'BCH02', 32, 'BCH02', 1, 0, '2021-10-05 19:10:20', 2, 0),
(32, 10, '-', 'CINTA BAGAZO 1', 'AB01-CT-0001', 33, 'AB01-CT-0001', 1, 0, '2021-10-05 19:11:15', 2, 0),
(33, 10, '-', 'CINTA BAGAZO 2', 'AB01-CT-0002', 34, 'AB01-CT-0002', 1, 0, '2021-10-05 19:11:40', 2, 0),
(34, 10, '-', 'CINTA BAGAZO 3', 'AB01-CT-0003', 35, 'AB01-CT-0003', 1, 0, '2021-10-05 19:12:05', 2, 0),
(35, 10, '-', 'CINTA BAGAZO 7', 'AB01-CT-0007', 37, 'AB01-CT-0007', 1, 0, '2021-10-05 19:12:33', 2, 0),
(36, 10, '-', 'CINTA BAGAZO 7A', 'AB01-CT-0007A', 38, 'AB01-CT-0007A', 1, 0, '2021-10-05 19:13:00', 2, 0),
(37, 10, '-', 'CINTA DE BAGAZO 8', 'AB01-MCT-0008', 39, 'AB01-CT-0008', 1, 0, '2021-10-05 19:13:17', 2, 0),
(38, 10, '-', 'CINTA BAGAZO 9', 'AB01-CT-0009', 40, 'AB01-CT-0009', 1, 0, '2021-10-05 19:13:39', 2, 0),
(39, 10, '-', 'CINTA BAGAZO 10', 'AB01-CT-0010', 41, 'AB01-CT-0010', 1, 0, '2021-10-05 19:14:05', 2, 0),
(40, 10, '-', 'SLAT CHAIN', 'SC01', 42, 'SC01', 1, 0, '2021-10-05 19:19:27', 2, 0),
(41, 11, 'SIEMENS', 'TURBO GENERADOR', 'TGEN01', 55, 'TGEN01', 1, 0, '2021-10-05 19:20:02', 2, 0),
(42, 10, '-', 'BAGASSE DRUM FEEDER MOTOR 1', 'M-6001', 43, 'M-6001', 1, 0, '2021-10-05 19:20:28', 2, 0),
(43, 10, '-', 'BAGASSE DRUM FEEDER MOTOR 2', 'M-6002', 44, 'M-6002', 1, 0, '2021-10-05 19:20:48', 2, 0),
(44, 10, '-', 'BAGASSE DRUM FEEDER MOTOR 3', 'M-6003', 45, 'M-6003', 1, 0, '2021-10-05 19:21:07', 2, 0),
(45, 10, '-', 'BAGASSE DRUM FEEDER MOTOR 4', 'M-6004', 46, 'M-6004', 1, 0, '2021-10-05 19:21:27', 2, 0),
(46, 10, '-', 'BAGASSE DRUM FEEDER MOTOR 5', 'M-6005', 47, 'M-6005', 1, 0, '2021-10-05 19:21:44', 2, 0),
(47, 10, '-', 'BAGASSE DRUM FEEDER MOTOR 6', 'M-6006', 48, 'M-6006', 1, 0, '2021-10-05 19:22:07', 2, 0),
(48, 10, '-', 'BAGASSE SCREW FEDEER MOTOR 1', 'M-6007', 49, 'M-6007', 1, 0, '2021-10-05 19:22:33', 2, 0),
(49, 10, '-', 'BAGASSE SCREW FEDEER MOTOR 2', 'M-6008', 50, 'M-6008', 1, 0, '2021-10-05 19:22:57', 2, 0),
(50, 10, '-', 'BAGASSE SCREW FEDEER MOTOR 3', 'M-6009', 51, 'M-6009', 1, 0, '2021-10-05 19:23:17', 2, 0),
(51, 10, '-', 'BAGASSE SCREW FEDEER MOTOR 4', 'M-6010', 52, 'M-6010', 1, 0, '2021-10-05 19:23:34', 2, 0),
(52, 10, '-', 'BAGASSE SCREW FEDEER MOTOR 6', 'M-6011', 54, 'M-6011', 1, 0, '2021-10-05 19:23:55', 2, 0),
(53, 10, '-', 'BAGASSE SCREW FEDEER MOTOR 5', 'M-6012', 53, 'M-6012', 1, 0, '2021-10-05 19:24:16', 2, 0),
(54, 10, '-', 'CINTA RETORNO 1', 'AB01-CT-0011', 36, 'AB01-CT-0011', 1, 0, '2021-10-12 18:40:10', 2, 0);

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
(2, 'BIOENERGY/', 'enfriamientoventiladortorre1(1).jpg', 1, 0, 700, 500),
(3, 'BIOENERGY/', 'enfriamientoventiladortorre1(2).jpg', 1, 0, 700, 500),
(4, 'BIOENERGY/', 'enfriamientoventiladortorre1(3).jpg', 1, 0, 700, 500),
(6, 'BIOENERGY/', 'enfriamientoventiladortorre2(1).jpg', 2, 0, 700, 500),
(7, 'BIOENERGY/', 'enfriamientoventiladortorre2(2).jpg', 2, 0, 700, 500),
(8, 'BIOENERGY/', 'enfriamientoventiladortorre2(3).jpg', 2, 0, 700, 500),
(10, 'BIOENERGY/', 'enfriamientoventiladortorre3(1).jpg', 3, 0, 700, 500),
(11, 'BIOENERGY/', 'enfriamientoventiladortorre3(2).jpg', 3, 0, 700, 500),
(12, 'BIOENERGY/', 'enfriamientoventiladortorre3(3).jpg', 3, 0, 700, 500),
(14, 'BIOENERGY/', 'enfriamientobomba1circulacion(1).jpg', 13, 0, 700, 500),
(15, 'BIOENERGY/', 'enfriamientobomba1circulacion(2).jpg', 13, 0, 700, 500),
(16, 'BIOENERGY/', 'enfriamientobomba1circulacion(3).jpg', 13, 0, 700, 500),
(18, 'BIOENERGY/', 'enfriamientobomba2circulacion(1).jpg', 14, 0, 700, 500),
(19, 'BIOENERGY/', 'enfriamientobomba2circulacion(2).jpg', 14, 0, 700, 500),
(20, 'BIOENERGY/', 'enfriamientobomba2circulacion(3).jpg', 14, 0, 700, 500),
(22, 'BIOENERGY/', 'enfriamientobomba3circulacion(1).jpg', 15, 0, 700, 500),
(23, 'BIOENERGY/', 'enfriamientobomba3circulacion(2).jpg', 15, 0, 700, 500),
(24, 'BIOENERGY/', 'enfriamientobomba3circulacion(3).jpg', 15, 0, 700, 500),
(26, 'BIOENERGY/', 'enfriamientobomba4circulacion(1).jpg', 16, 0, 700, 500),
(27, 'BIOENERGY/', 'enfriamientobomba4circulacion(2).jpg', 16, 0, 700, 500),
(28, 'BIOENERGY/', 'enfriamientobomba4circulacion(3).jpg', 16, 0, 700, 500),
(30, 'BIOENERGY/', 'enfriamientobomba1circuitoabierto(1).jpg', 17, 0, 700, 500),
(31, 'BIOENERGY/', 'enfriamientobomba1circuitoabierto(2).jpg', 17, 0, 700, 500),
(32, 'BIOENERGY/', 'enfriamientobomba1circuitoabierto(3).jpg', 17, 0, 700, 500),
(34, 'BIOENERGY/', 'enfriamientobomba2circuitoabierto(1).jpg', 18, 0, 700, 500),
(35, 'BIOENERGY/', 'enfriamientobomba2circuitoabierto(2).jpg', 18, 0, 700, 500),
(36, 'BIOENERGY/', 'enfriamientobomba2circuitoabierto(3).jpg', 18, 0, 700, 500),
(38, 'BIOENERGY/', 'enfriamientobomba1circuitocerrado(1).jpg', 19, 0, 700, 500),
(39, 'BIOENERGY/', 'enfriamientobomba1circuitocerrado(2).jpg', 19, 0, 700, 500),
(40, 'BIOENERGY/', 'enfriamientobomba1circuitocerrado(3).jpg', 19, 0, 700, 500),
(42, 'BIOENERGY/', 'enfriamientobomba2circuitocerrado(1).jpg', 20, 0, 700, 500),
(43, 'BIOENERGY/', 'enfriamientobomba2circuitocerrado(2).jpg', 20, 0, 700, 500),
(44, 'BIOENERGY/', 'enfriamientobomba2circuitocerrado(3).jpg', 20, 0, 700, 500),
(46, 'BIOENERGY/', 'calderaventiladortiroforzado1(1).jpg', 4, 0, 700, 500),
(47, 'BIOENERGY/', 'calderaventiladortiroforzado1(2).jpg', 4, 0, 700, 500),
(48, 'BIOENERGY/', 'calderaventiladortiroforzado1(3).jpg', 4, 0, 700, 500),
(49, 'BIOENERGY/', 'calderaventiladortiroforzado1(4).jpg', 4, 0, 700, 500),
(51, 'BIOENERGY/', 'calderaventiladortiroforzado2(1).jpg', 5, 0, 700, 500),
(52, 'BIOENERGY/', 'calderaventiladortiroforzado2(2).jpg', 5, 0, 700, 500),
(53, 'BIOENERGY/', 'calderaventiladortiroforzado2(3).jpg', 5, 0, 700, 500),
(54, 'BIOENERGY/', 'calderaventiladortiroforzado2(4).jpg', 5, 0, 700, 500),
(56, 'BIOENERGY/', 'calderaventiladorsecundario1(1).jpg', 6, 0, 700, 500),
(57, 'BIOENERGY/', 'calderaventiladorsecundario1(2).jpg', 6, 0, 700, 500),
(58, 'BIOENERGY/', 'calderaventiladorsecundario1(3).jpg', 6, 0, 700, 500),
(59, 'BIOENERGY/', 'calderaventiladorsecundario1(4).jpg', 6, 0, 700, 500),
(61, 'BIOENERGY/', 'calderaventiladorsecundario2(1).jpg', 7, 0, 700, 500),
(62, 'BIOENERGY/', 'calderaventiladorsecundario2(2).jpg', 7, 0, 700, 500),
(63, 'BIOENERGY/', 'calderaventiladorsecundario2(3).jpg', 7, 0, 700, 500),
(64, 'BIOENERGY/', 'calderaventiladorsecundario2(4).jpg', 7, 0, 700, 500),
(66, 'BIOENERGY/', 'calderaventiladortiroinducido1(1).jpg', 8, 0, 700, 500),
(67, 'BIOENERGY/', 'calderaventiladortiroinducido1(2).jpg', 8, 0, 700, 500),
(68, 'BIOENERGY/', 'calderaventiladortiroinducido1(3).jpg', 8, 0, 700, 500),
(69, 'BIOENERGY/', 'calderaventiladortiroinducido1(4).jpg', 8, 0, 700, 500),
(70, 'BIOENERGY/', 'calderaventiladortiroinducido1(5).jpg', 8, 0, 700, 500),
(72, 'BIOENERGY/', 'calderaventiladortiroinducido2(1).jpg', 9, 0, 700, 500),
(73, 'BIOENERGY/', 'calderaventiladortiroinducido2(2).jpg', 9, 0, 700, 500),
(74, 'BIOENERGY/', 'calderaventiladortiroinducido2(3).jpg', 9, 0, 700, 500),
(75, 'BIOENERGY/', 'calderaventiladortiroinducido2(4).jpg', 9, 0, 700, 500),
(76, 'BIOENERGY/', 'calderaventiladortiroinducido2(5).jpg', 9, 0, 700, 500),
(78, 'BIOENERGY/', 'calderabomba1alimentacioncaldera(1).jpg', 10, 0, 700, 500),
(79, 'BIOENERGY/', 'calderabomba1alimentacioncaldera(2).jpg', 10, 0, 700, 500),
(80, 'BIOENERGY/', 'calderabomba1alimentacioncaldera(3).jpg', 10, 0, 700, 500),
(82, 'BIOENERGY/', 'calderabomba2alimentacioncaldera(1).jpg', 11, 0, 700, 500),
(83, 'BIOENERGY/', 'calderabomba2alimentacioncaldera(2).jpg', 11, 0, 700, 500),
(84, 'BIOENERGY/', 'calderabomba2alimentacioncaldera(3).jpg', 11, 0, 700, 500),
(86, 'BIOENERGY/', 'calderabomba3alimentacioncaldera(1).jpg', 12, 0, 700, 500),
(87, 'BIOENERGY/', 'calderabomba3alimentacioncaldera(2).jpg', 12, 0, 700, 500),
(88, 'BIOENERGY/', 'calderabomba3alimentacioncaldera(3).jpg', 12, 0, 700, 500),
(90, 'BIOENERGY/', 'calderabomba1condensador(1).jpg', 21, 0, 700, 500),
(91, 'BIOENERGY/', 'calderabomba1condensador(2).jpg', 21, 0, 700, 500),
(92, 'BIOENERGY/', 'calderabomba1condensador(3).jpg', 21, 0, 700, 500),
(94, 'BIOENERGY/', 'calderabomba2condensador(1).jpg', 22, 0, 700, 500),
(95, 'BIOENERGY/', 'calderabomba2condensador(2).jpg', 22, 0, 700, 500),
(96, 'BIOENERGY/', 'calderabomba2condensador(3).jpg', 22, 0, 700, 500),
(98, 'BIOENERGY/', 'calderabombahidraulica1(1).jpg', 23, 0, 700, 500),
(99, 'BIOENERGY/', 'calderabombahidraulica1(2).jpg', 23, 0, 700, 500),
(100, 'BIOENERGY/', 'calderabombahidraulica1(3).jpg', 23, 0, 700, 500),
(101, 'BIOENERGY/', 'calderabombahidraulica1(4).jpg', 23, 0, 700, 500),
(103, 'BIOENERGY/', 'calderabombahidraulica2(1).jpg', 24, 0, 700, 500),
(104, 'BIOENERGY/', 'calderabombahidraulica2(2).jpg', 24, 0, 700, 500),
(105, 'BIOENERGY/', 'calderabombahidraulica2(3).jpg', 24, 0, 700, 500),
(106, 'BIOENERGY/', 'calderabombahidraulica2(4).jpg', 24, 0, 700, 500),
(108, 'BIOENERGY/', 'calderabomba1aguacruda(1).jpg', 25, 0, 700, 500),
(109, 'BIOENERGY/', 'calderabomba1aguacruda(2).jpg', 25, 0, 700, 500),
(110, 'BIOENERGY/', 'calderabomba1aguacruda(3).jpg', 25, 0, 700, 500),
(112, 'BIOENERGY/', 'calderabomba2aguacruda(1).jpg', 26, 0, 700, 500),
(113, 'BIOENERGY/', 'calderabomba2aguacruda(2).jpg', 26, 0, 700, 500),
(114, 'BIOENERGY/', 'calderabomba2aguacruda(3).jpg', 26, 0, 700, 500),
(116, 'BIOENERGY/', 'calderabomba3aguacruda(1).jpg', 27, 0, 700, 500),
(117, 'BIOENERGY/', 'calderabomba3aguacruda(2).jpg', 27, 0, 700, 500),
(118, 'BIOENERGY/', 'calderabomba3aguacruda(3).jpg', 27, 0, 700, 500),
(120, 'BIOENERGY/', 'calderabomba1aguatratada(1).jpg', 28, 0, 700, 500),
(121, 'BIOENERGY/', 'calderabomba1aguatratada(2).jpg', 28, 0, 700, 500),
(122, 'BIOENERGY/', 'calderabomba1aguatratada(3).jpg', 28, 0, 700, 500),
(124, 'BIOENERGY/', 'calderabomba2aguatratada(1).jpg', 29, 0, 700, 500),
(125, 'BIOENERGY/', 'calderabomba2aguatratada(2).jpg', 29, 0, 700, 500),
(126, 'BIOENERGY/', 'calderabomba2aguatratada(3).jpg', 29, 0, 700, 500),
(128, 'BIOENERGY/', 'cenizabandacenizahumeda1(1).jpg', 30, 0, 700, 500),
(129, 'BIOENERGY/', 'cenizabandacenizahumeda1(2).jpg', 30, 0, 700, 500),
(130, 'BIOENERGY/', 'cenizabandacenizahumeda1(3).jpg', 30, 0, 700, 500),
(131, 'BIOENERGY/', 'cenizabandacenizahumeda1(4).jpg', 30, 0, 700, 500),
(132, 'BIOENERGY/', 'cenizabandacenizahumeda1(5).jpg', 30, 0, 700, 500),
(133, 'BIOENERGY/', 'cenizabandacenizahumeda1(6).jpg', 30, 0, 700, 500),
(134, 'BIOENERGY/', 'cenizabandacenizahumeda1(7).jpg', 30, 0, 700, 500),
(135, 'BIOENERGY/', 'cenizabandacenizahumeda1(8).jpg', 30, 0, 700, 500),
(136, 'BIOENERGY/', 'cenizabandacenizahumeda1(9).jpg', 30, 0, 700, 500),
(137, 'BIOENERGY/', 'cenizabandacenizahumeda1(10).jpg', 30, 0, 700, 500),
(138, 'BIOENERGY/', 'cenizabandacenizahumeda1(11).jpg', 30, 0, 700, 500),
(139, 'BIOENERGY/', 'cenizabandacenizahumeda1(12).jpg', 30, 0, 700, 500),
(141, 'BIOENERGY/', 'cenizabandacenizahumeda2(1).jpg', 31, 0, 700, 500),
(142, 'BIOENERGY/', 'cenizabandacenizahumeda2(2).jpg', 31, 0, 700, 500),
(143, 'BIOENERGY/', 'cenizabandacenizahumeda2(3).jpg', 31, 0, 700, 500),
(144, 'BIOENERGY/', 'cenizabandacenizahumeda2(4).jpg', 31, 0, 700, 500),
(145, 'BIOENERGY/', 'cenizabandacenizahumeda2(5).jpg', 31, 0, 700, 500),
(146, 'BIOENERGY/', 'cenizabandacenizahumeda2(6).jpg', 31, 0, 700, 500),
(148, 'BIOENERGY/', 'bagazocintabagazo1(1).jpg', 32, 0, 700, 500),
(149, 'BIOENERGY/', 'bagazocintabagazo1(2).jpg', 32, 0, 700, 500),
(150, 'BIOENERGY/', 'bagazocintabagazo1(3).jpg', 32, 0, 700, 500),
(151, 'BIOENERGY/', 'bagazocintabagazo1(4).jpg', 32, 0, 700, 500),
(152, 'BIOENERGY/', 'bagazocintabagazo1(5).jpg', 32, 0, 700, 500),
(153, 'BIOENERGY/', 'bagazocintabagazo1(6).jpg', 32, 0, 700, 500),
(154, 'BIOENERGY/', 'bagazocintabagazo1(7).jpg', 32, 0, 700, 500),
(155, 'BIOENERGY/', 'bagazocintabagazo1(8).jpg', 32, 0, 700, 500),
(156, 'BIOENERGY/', 'bagazocintabagazo1(9).jpg', 32, 0, 700, 500),
(158, 'BIOENERGY/', 'bagazocintabagazo2(1).jpg', 33, 0, 700, 500),
(159, 'BIOENERGY/', 'bagazocintabagazo2(2).jpg', 33, 0, 700, 500),
(160, 'BIOENERGY/', 'bagazocintabagazo2(3).jpg', 33, 0, 700, 500),
(161, 'BIOENERGY/', 'bagazocintabagazo2(4).jpg', 33, 0, 700, 500),
(162, 'BIOENERGY/', 'bagazocintabagazo2(5).jpg', 33, 0, 700, 500),
(163, 'BIOENERGY/', 'bagazocintabagazo2(6).jpg', 33, 0, 700, 500),
(164, 'BIOENERGY/', 'bagazocintabagazo2(7).jpg', 33, 0, 700, 500),
(165, 'BIOENERGY/', 'bagazocintabagazo2(8).jpg', 33, 0, 700, 500),
(166, 'BIOENERGY/', 'bagazocintabagazo2(9).jpg', 33, 0, 700, 500),
(168, 'BIOENERGY/', 'bagazocintabagazo3(1).jpg', 34, 0, 700, 500),
(169, 'BIOENERGY/', 'bagazocintabagazo3(2).jpg', 34, 0, 700, 500),
(170, 'BIOENERGY/', 'bagazocintabagazo3(3).jpg', 34, 0, 700, 500),
(171, 'BIOENERGY/', 'bagazocintabagazo3(4).jpg', 34, 0, 700, 500),
(172, 'BIOENERGY/', 'bagazocintabagazo3(5).jpg', 34, 0, 700, 500),
(173, 'BIOENERGY/', 'bagazocintabagazo3(6).jpg', 34, 0, 700, 500),
(174, 'BIOENERGY/', 'bagazocintabagazo3(7).jpg', 34, 0, 700, 500),
(175, 'BIOENERGY/', 'bagazocintabagazo3(8).jpg', 34, 0, 700, 500),
(176, 'BIOENERGY/', 'bagazocintabagazo3(9).jpg', 34, 0, 700, 500),
(178, 'BIOENERGY/', 'bagazocintabagazo7(1).jpg', 35, 0, 700, 500),
(179, 'BIOENERGY/', 'bagazocintabagazo7(2).jpg', 35, 0, 700, 500),
(180, 'BIOENERGY/', 'bagazocintabagazo7(3).jpg', 35, 0, 700, 500),
(181, 'BIOENERGY/', 'bagazocintabagazo7(4).jpg', 35, 0, 700, 500),
(182, 'BIOENERGY/', 'bagazocintabagazo7(5).jpg', 35, 0, 700, 500),
(183, 'BIOENERGY/', 'bagazocintabagazo7(6).jpg', 35, 0, 700, 500),
(184, 'BIOENERGY/', 'bagazocintabagazo7(7).jpg', 35, 0, 700, 500),
(186, 'BIOENERGY/', 'bagazocintabagazo7a(1).jpg', 36, 0, 700, 500),
(187, 'BIOENERGY/', 'bagazocintabagazo7a(2).jpg', 36, 0, 700, 500),
(188, 'BIOENERGY/', 'bagazocintabagazo7a(3).jpg', 36, 0, 700, 500),
(189, 'BIOENERGY/', 'bagazocintabagazo7a(4).jpg', 36, 0, 700, 500),
(190, 'BIOENERGY/', 'bagazocintabagazo7a(5).jpg', 36, 0, 700, 500),
(192, 'BIOENERGY/', 'bagazocintabagazo8(1).jpg', 37, 0, 700, 500),
(193, 'BIOENERGY/', 'bagazocintabagazo8(2).jpg', 37, 0, 700, 500),
(194, 'BIOENERGY/', 'bagazocintabagazo8(3).jpg', 37, 0, 700, 500),
(195, 'BIOENERGY/', 'bagazocintabagazo8(4).jpg', 37, 0, 700, 500),
(196, 'BIOENERGY/', 'bagazocintabagazo8(5).jpg', 37, 0, 700, 500),
(197, 'BIOENERGY/', 'bagazocintabagazo8(6).jpg', 37, 0, 700, 500),
(198, 'BIOENERGY/', 'bagazocintabagazo8(7).jpg', 37, 0, 700, 500),
(199, 'BIOENERGY/', 'bagazocintabagazo8(8).jpg', 37, 0, 700, 500),
(200, 'BIOENERGY/', 'bagazocintabagazo8(9).jpg', 37, 0, 700, 500),
(201, 'BIOENERGY/', 'bagazocintabagazo8(10).jpg', 37, 0, 700, 500),
(202, 'BIOENERGY/', 'bagazocintabagazo8(11).jpg', 37, 0, 700, 500),
(204, 'BIOENERGY/', 'bagazocintabagazo9(1).jpg', 38, 0, 700, 500),
(205, 'BIOENERGY/', 'bagazocintabagazo9(2).jpg', 38, 0, 700, 500),
(206, 'BIOENERGY/', 'bagazocintabagazo9(3).jpg', 38, 0, 700, 500),
(207, 'BIOENERGY/', 'bagazocintabagazo9(4).jpg', 38, 0, 700, 500),
(208, 'BIOENERGY/', 'bagazocintabagazo9(5).jpg', 38, 0, 700, 500),
(210, 'BIOENERGY/', 'bagazocintabagazo10(1).jpg', 39, 0, 700, 500),
(211, 'BIOENERGY/', 'bagazocintabagazo10(2).jpg', 39, 0, 700, 500),
(212, 'BIOENERGY/', 'bagazocintabagazo10(3).jpg', 39, 0, 700, 500),
(213, 'BIOENERGY/', 'bagazocintabagazo10(4).jpg', 39, 0, 700, 500),
(214, 'BIOENERGY/', 'bagazocintabagazo10(5).jpg', 39, 0, 700, 500),
(215, 'BIOENERGY/', 'bagazocintabagazo10(6).jpg', 39, 0, 700, 500),
(216, 'BIOENERGY/', 'bagazocintabagazo10(7).jpg', 39, 0, 700, 500),
(218, 'BIOENERGY/', 'slatchain(1).jpg', 40, 0, 700, 500),
(219, 'BIOENERGY/', 'slatchain(2).jpg', 40, 0, 700, 500),
(220, 'BIOENERGY/', 'slatchain(3).jpg', 40, 0, 700, 500),
(221, 'BIOENERGY/', 'slatchain(4).jpg', 40, 0, 700, 500),
(222, 'BIOENERGY/', 'slatchain(5).jpg', 40, 0, 700, 500),
(223, 'BIOENERGY/', 'slatchain(6).jpg', 40, 0, 700, 500),
(225, 'BIOENERGY/', 'bagassedrumfeedermotor1(1).jpg', 42, 0, 700, 500),
(226, 'BIOENERGY/', 'bagassedrumfeedermotor1(2).jpg', 42, 0, 700, 500),
(227, 'BIOENERGY/', 'bagassedrumfeedermotor1(3).jpg', 42, 0, 700, 500),
(228, 'BIOENERGY/', 'bagassedrumfeedermotor1(4).jpg', 42, 0, 700, 500),
(229, 'BIOENERGY/', 'bagassedrumfeedermotor1(5).jpg', 42, 0, 700, 500),
(230, 'BIOENERGY/', 'bagassedrumfeedermotor1(6).jpg', 42, 0, 700, 500),
(232, 'BIOENERGY/', 'bagassedrumfeedermotor2(1).jpg', 43, 0, 700, 500),
(233, 'BIOENERGY/', 'bagassedrumfeedermotor2(2).jpg', 43, 0, 700, 500),
(234, 'BIOENERGY/', 'bagassedrumfeedermotor2(3).jpg', 43, 0, 700, 500),
(235, 'BIOENERGY/', 'bagassedrumfeedermotor2(4).jpg', 43, 0, 700, 500),
(236, 'BIOENERGY/', 'bagassedrumfeedermotor2(5).jpg', 43, 0, 700, 500),
(237, 'BIOENERGY/', 'bagassedrumfeedermotor2(6).jpg', 43, 0, 700, 500),
(239, 'BIOENERGY/', 'bagassedrumfeedermotor3(1).jpg', 44, 0, 700, 500),
(240, 'BIOENERGY/', 'bagassedrumfeedermotor3(2).jpg', 44, 0, 700, 500),
(241, 'BIOENERGY/', 'bagassedrumfeedermotor3(3).jpg', 44, 0, 700, 500),
(242, 'BIOENERGY/', 'bagassedrumfeedermotor3(4).jpg', 44, 0, 700, 500),
(243, 'BIOENERGY/', 'bagassedrumfeedermotor3(5).jpg', 44, 0, 700, 500),
(244, 'BIOENERGY/', 'bagassedrumfeedermotor3(6).jpg', 44, 0, 700, 500),
(246, 'BIOENERGY/', 'bagassedrumfeedermotor4(1).jpg', 45, 0, 700, 500),
(247, 'BIOENERGY/', 'bagassedrumfeedermotor4(2).jpg', 45, 0, 700, 500),
(248, 'BIOENERGY/', 'bagassedrumfeedermotor4(3).jpg', 45, 0, 700, 500),
(249, 'BIOENERGY/', 'bagassedrumfeedermotor4(4).jpg', 45, 0, 700, 500),
(250, 'BIOENERGY/', 'bagassedrumfeedermotor4(5).jpg', 45, 0, 700, 500),
(251, 'BIOENERGY/', 'bagassedrumfeedermotor4(6).jpg', 45, 0, 700, 500),
(253, 'BIOENERGY/', 'bagassedrumfeedermotor5(1).jpg', 46, 0, 700, 500),
(254, 'BIOENERGY/', 'bagassedrumfeedermotor5(2).jpg', 46, 0, 700, 500),
(255, 'BIOENERGY/', 'bagassedrumfeedermotor5(3).jpg', 46, 0, 700, 500),
(256, 'BIOENERGY/', 'bagassedrumfeedermotor5(4).jpg', 46, 0, 700, 500),
(257, 'BIOENERGY/', 'bagassedrumfeedermotor5(5).jpg', 46, 0, 700, 500),
(258, 'BIOENERGY/', 'bagassedrumfeedermotor5(6).jpg', 46, 0, 700, 500),
(260, 'BIOENERGY/', 'bagassedrumfeedermotor6(1).jpg', 47, 0, 700, 500),
(261, 'BIOENERGY/', 'bagassedrumfeedermotor6(2).jpg', 47, 0, 700, 500),
(262, 'BIOENERGY/', 'bagassedrumfeedermotor6(3).jpg', 47, 0, 700, 500),
(263, 'BIOENERGY/', 'bagassedrumfeedermotor6(4).jpg', 47, 0, 700, 500),
(264, 'BIOENERGY/', 'bagassedrumfeedermotor6(5).jpg', 47, 0, 700, 500),
(265, 'BIOENERGY/', 'bagassedrumfeedermotor6(6).jpg', 47, 0, 700, 500),
(267, 'BIOENERGY/', 'bagassescrewfeedermotor1(1).jpg', 48, 0, 700, 500),
(268, 'BIOENERGY/', 'bagassescrewfeedermotor1(2).jpg', 48, 0, 700, 500),
(269, 'BIOENERGY/', 'bagassescrewfeedermotor1(3).jpg', 48, 0, 700, 500),
(270, 'BIOENERGY/', 'bagassescrewfeedermotor1(4).jpg', 48, 0, 700, 500),
(272, 'BIOENERGY/', 'bagassescrewfeedermotor2(1).jpg', 49, 0, 700, 500),
(273, 'BIOENERGY/', 'bagassescrewfeedermotor2(2).jpg', 49, 0, 700, 500),
(274, 'BIOENERGY/', 'bagassescrewfeedermotor2(3).jpg', 49, 0, 700, 500),
(275, 'BIOENERGY/', 'bagassescrewfeedermotor2(4).jpg', 49, 0, 700, 500),
(277, 'BIOENERGY/', 'bagassescrewfeedermotor3(1).jpg', 50, 0, 700, 500),
(278, 'BIOENERGY/', 'bagassescrewfeedermotor3(2).jpg', 50, 0, 700, 500),
(279, 'BIOENERGY/', 'bagassescrewfeedermotor3(3).jpg', 50, 0, 700, 500),
(280, 'BIOENERGY/', 'bagassescrewfeedermotor3(4).jpg', 50, 0, 700, 500),
(282, 'BIOENERGY/', 'bagassescrewfeedermotor4(1).jpg', 51, 0, 700, 500),
(283, 'BIOENERGY/', 'bagassescrewfeedermotor4(2).jpg', 51, 0, 700, 500),
(284, 'BIOENERGY/', 'bagassescrewfeedermotor4(3).jpg', 51, 0, 700, 500),
(285, 'BIOENERGY/', 'bagassescrewfeedermotor4(4).jpg', 51, 0, 700, 500),
(287, 'BIOENERGY/', 'bagassescrewfeedermotor6(1).jpg', 52, 0, 700, 500),
(288, 'BIOENERGY/', 'bagassescrewfeedermotor6(2).jpg', 52, 0, 700, 500),
(289, 'BIOENERGY/', 'bagassescrewfeedermotor6(3).jpg', 52, 0, 700, 500),
(290, 'BIOENERGY/', 'bagassescrewfeedermotor6(4).jpg', 52, 0, 700, 500),
(292, 'BIOENERGY/', 'bagassescrewfeedermotor5(1).jpg', 53, 0, 700, 500),
(293, 'BIOENERGY/', 'bagassescrewfeedermotor5(2).jpg', 53, 0, 700, 500),
(294, 'BIOENERGY/', 'bagassescrewfeedermotor5(3).jpg', 53, 0, 700, 500),
(295, 'BIOENERGY/', 'bagassescrewfeedermotor5(4).jpg', 53, 0, 700, 500),
(297, 'BIOENERGY/', 'bagazocintaretorno1(1).jpg', 54, 0, 700, 500),
(298, 'BIOENERGY/', 'bagazocintaretorno1(2).jpg', 54, 0, 700, 500),
(299, 'BIOENERGY/', 'bagazocintaretorno1(3).jpg', 54, 0, 700, 500),
(300, 'BIOENERGY/', 'bagazocintaretorno1(4).jpg', 54, 0, 700, 500),
(301, 'BIOENERGY/', 'bagazocintaretorno1(5).jpg', 54, 0, 700, 500),
(302, 'BIOENERGY/', 'bagazocintaretorno1(6).jpg', 54, 0, 700, 500),
(303, 'BIOENERGY/', 'bagazocintaretorno1(7).jpg', 54, 0, 700, 500),
(304, 'BIOENERGY/', 'bagazocintaretorno1(8).jpg', 54, 0, 700, 500),
(305, 'BIOENERGY/', 'bagazocintaretorno1(9).jpg', 54, 0, 700, 500),
(306, 'BIOENERGY/', 'turbina(1).jpg', 41, 0, 700, 500),
(307, 'BIOENERGY/', 'turbina(2).jpg', 41, 0, 700, 500);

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
(42, 'AZOLLA ZS 46', '', 'Mineral', 'Aceite', 'H2', 'TOTAL', 9, 1, '2021-10-05 21:12:02', 2, NULL, NULL),
(43, 'MULTIS EP2', '', 'Mineral', 'Grasa', 'H2', 'TOTAL', 11, 1, '2021-10-05 22:12:29', 2, NULL, NULL),
(44, 'MULTIS 3', '', 'Mineral', 'Grasa', 'H2', 'TOTAL', 21, 1, '2021-10-05 22:43:53', 2, NULL, NULL),
(45, 'AZOLLA ZS 68', '', 'Mineral', 'Aceite', 'H2', 'TOTAL', 10, 1, '2021-10-05 22:56:32', 2, NULL, NULL),
(46, 'CARTER EP 220', '', 'Mineral', 'Aceite', 'H2', 'TOTAL', 16, 1, '2021-10-05 23:10:04', 2, NULL, NULL),
(47, 'CARTER EP 320', '', 'Mineral', 'Aceite', 'H2', 'TOTAL', 7, 1, '2021-10-05 23:13:49', 2, NULL, NULL),
(48, 'CARTER EP 460', '', 'Mineral', 'Aceite', 'H2', 'TOTAL', 18, 1, '2021-10-05 23:14:08', 2, NULL, NULL),
(49, 'REGAL R&O 46', '', 'Mineral', 'Aceite', 'H2', 'CHEVRON', 9, 1, '2021-10-05 23:24:44', 2, NULL, NULL),
(50, 'LGHP 2', '', 'Mineral', 'Grasa', 'H2', 'SKF', 11, 1, '2021-10-05 23:44:07', 2, NULL, NULL),
(51, 'MULTIS COMPLEX SHD 100', '', 'Sintetico', 'Grasa', 'H2', 'TOTAL', 11, 1, '2021-10-06 00:49:57', 2, NULL, NULL),
(52, 'ALTIS EM2', '', 'Mineral', 'Grasa', 'H2', 'TOTAL', 11, 1, '2021-10-13 17:39:28', 2, NULL, NULL),
(53, 'OKS 451', '', 'Sintetico', 'Pelicula Solida', 'H2', 'OKS', 7, 1, '2021-10-13 20:10:42', 2, NULL, NULL),
(54, 'COUPLING GREASE', '', 'Mineral', 'Grasa', 'H2', 'TEXACO', 20, 1, '2021-10-14 00:22:31', 2, NULL, NULL);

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
(1, 'PT-1', 1, 'Rodamiento lado libre', NULL, 1, 0, 1, '2021-10-06 21:28:48', 2, 0),
(2, 'PT-2', 1, 'Rodamiento lado acople', NULL, 2, 0, 1, '2021-10-06 22:01:10', 2, 0),
(3, 'PT-3', 2, 'Carter', NULL, 3, 0, 1, '2021-10-06 22:03:16', 2, 0),
(4, 'PT-42', 16, 'Rodamiento lado libre', NULL, 42, 0, 1, '2021-10-06 22:08:14', 2, 0),
(5, 'PT-43', 16, 'Rodamiento lado acople', NULL, 43, 0, 1, '2021-10-06 22:10:56', 2, 0),
(6, 'PT-44', 17, 'Chumacera lado acople', NULL, 44, 0, 1, '2021-10-06 22:11:50', 2, 0),
(7, 'PT-45', 17, 'Chumacera lado libre', NULL, 45, 0, 1, '2021-10-06 22:20:48', 2, 0),
(8, 'PT-46', 18, 'Chumaceras', NULL, 46, 0, 1, '2021-10-06 22:25:18', 2, 0),
(9, 'PT-62', 23, 'Rodamiento lado libre', NULL, 62, 0, 1, '2021-10-06 22:29:23', 2, 0),
(10, 'PT-63', 23, 'Rodamiento lado acople', NULL, 63, 0, 1, '2021-10-06 22:30:45', 2, 0),
(11, 'PT-64', 24, 'Chumacera lado acople', NULL, 64, 0, 1, '2021-10-06 22:31:56', 2, 0),
(12, 'PT-65', 24, 'Chumacera lado libre', NULL, 65, 0, 1, '2021-10-06 22:37:37', 2, 0),
(13, 'PT-66', 25, 'Chumaceras', NULL, 66, 0, 1, '2021-10-06 22:39:35', 2, 0),
(14, 'PT-67', 26, 'Chumaceras', NULL, 67, 0, 1, '2021-10-06 22:42:14', 2, 0),
(15, 'PT-74', 27, 'Rodamiento lado libre', NULL, 74, 0, 1, '2021-10-06 22:44:16', 2, 0),
(16, 'PT-75', 27, 'Rodamiento lado acople', NULL, 75, 0, 1, '2021-10-06 22:46:29', 2, 0),
(17, 'PT-76', 28, 'Rodamiento lado acople', NULL, 76, 0, 1, '2021-10-06 22:47:55', 2, 0),
(18, 'PT-77', 28, 'Rodamiento lado libre', NULL, 77, 0, 1, '2021-10-06 22:55:07', 2, 0),
(19, 'PT-10', 11, 'Rodamiento lado libre', NULL, 10, 0, 1, '2021-10-06 22:56:59', 2, 0),
(20, 'PT-11', 11, 'Rodamiento lado acople', NULL, 11, 0, 1, '2021-10-06 22:58:36', 2, 0),
(21, 'PT-12', 12, 'Rodamiento lado acople', NULL, 12, 0, 1, '2021-10-06 22:59:49', 2, 0),
(22, 'PT-13', 12, 'Rodamiento lado libre', NULL, 13, 0, 1, '2021-10-06 23:02:03', 2, 0),
(23, 'PT-26', 9, 'Rodamiento lado libre', NULL, 26, 0, 1, '2021-10-06 23:03:52', 2, 0),
(24, 'PT-27', 9, 'Rodamiento lado acople', NULL, 27, 0, 1, '2021-10-06 23:04:38', 2, 0),
(25, 'PT-28', 10, 'Rodamiento lado acople', NULL, 28, 0, 1, '2021-10-06 23:05:57', 2, 0),
(26, 'PT-29', 10, 'Rodamiento lado impulsor', NULL, 29, 0, 1, '2021-10-06 23:10:00', 2, 0),
(27, 'PT-86', 13, 'Rodamiento lado libre', NULL, 86, 0, 1, '2021-10-06 23:11:22', 2, 0),
(28, 'PT-87', 13, 'Rodamiento lado acople', NULL, 87, 0, 1, '2021-10-06 23:13:16', 2, 0),
(29, 'PT-88', 14, 'Rodamientos', NULL, 88, 0, 1, '2021-10-06 23:14:39', 2, 0),
(30, 'PT-92', 15, 'DepÃ³sito de aceite', NULL, 92, 0, 1, '2021-10-06 23:17:09', 2, 0),
(31, 'PT-118', 33, 'Rodamientos motor', NULL, 118, 0, 1, '2021-10-06 23:22:48', 2, 0),
(32, 'PT-119', 33, 'Reductor 1', NULL, 119, 0, 1, '2021-10-06 23:23:29', 2, 0),
(33, 'PT-120', 33, 'Reductor 2', NULL, 120, 0, 1, '2021-10-06 23:24:50', 2, 0),
(34, 'PT-121', 33, 'Cadena doble de rodillos', NULL, 121, 0, 1, '2021-10-06 23:25:42', 2, 0),
(35, 'PT-122', 34, 'Chumacera lado libre', NULL, 122, 0, 1, '2021-10-06 23:31:14', 2, 0),
(36, 'PT-123', 34, 'Chumacera lado transmisiÃ³n', NULL, 123, 0, 1, '2021-10-06 23:32:46', 2, 0),
(37, 'PT-124', 35, 'Chumacera lado libre', NULL, 124, 0, 1, '2021-10-06 23:33:44', 2, 0),
(38, 'PT-125', 35, 'Chumacera lado transmisiÃ³n', NULL, 125, 0, 1, '2021-10-06 23:34:32', 2, 0),
(39, 'PT-126', 111, 'Chumacera lado libre', NULL, 126, 0, 1, '2021-10-06 23:35:08', 2, 0),
(40, 'PT-127', 111, 'Chumacera lado transmisiÃ³n', NULL, 127, 0, 1, '2021-10-06 23:35:56', 2, 0),
(41, 'PT-128', 112, 'Chumacera lado libre', NULL, 128, 0, 1, '2021-10-06 23:36:58', 2, 0),
(42, 'PT-129', 112, 'Chumacera lado transmisiÃ³n', NULL, 129, 0, 1, '2021-10-06 23:37:47', 2, 0),
(43, 'PT-138', 36, 'Rodamientos motor', NULL, 138, 0, 1, '2021-10-06 23:38:46', 2, 0),
(44, 'PT-139', 36, 'Reductor', NULL, 139, 0, 1, '2021-10-06 23:39:13', 2, 0),
(45, 'PT-140', 37, 'Chumacera lado libre', NULL, 140, 0, 1, '2021-10-06 23:43:06', 2, 0),
(46, 'PT-141', 37, 'Chumacera lado transmisiÃ³n', NULL, 141, 0, 1, '2021-10-06 23:43:47', 2, 0),
(47, 'PT-142', 117, 'Chumacera lado libre', NULL, 142, 0, 1, '2021-10-06 23:44:34', 2, 0),
(48, 'PT-146', 38, 'Rodamiento lado libre', NULL, 146, 0, 1, '2021-10-13 17:48:08', 2, 0),
(49, 'PT-147', 38, 'Rodamiento lado acople', NULL, 147, 0, 1, '2021-10-13 19:01:52', 2, 0),
(50, 'PT-148', 39, 'CÃ¡rter de aceite', NULL, 148, 0, 1, '2021-10-13 19:02:41', 2, 0),
(51, 'PT-149', 40, 'Acople de piÃ±ones con brida', NULL, 149, 0, 1, '2021-10-13 19:35:13', 2, 0),
(52, 'PT-150', 41, 'Chumacera lado transmisiÃ³n', NULL, 150, 0, 1, '2021-10-13 19:38:05', 2, 0),
(53, 'PT-151', 41, 'Chumacera lado libre', NULL, 151, 0, 1, '2021-10-13 19:41:37', 2, 0),
(54, 'PT-152', 42, 'Chumacera lado transmisiÃ³n', NULL, 152, 0, 1, '2021-10-13 19:42:55', 2, 0),
(55, 'PT-153', 42, 'Chumacera lado libre', NULL, 153, 0, 1, '2021-10-13 19:45:02', 2, 0),
(56, 'PT-154', 43, 'Chumaceras', NULL, 154, 0, 1, '2021-10-13 19:46:21', 2, 0),
(57, 'PT-155', 44, 'Chumacera lado transmisiÃ³n', NULL, 155, 0, 1, '2021-10-13 19:56:17', 2, 0),
(58, 'PT-156', 44, 'Chumacera lado libre', NULL, 156, 0, 1, '2021-10-13 19:58:01', 2, 0),
(59, 'PT-159', 46, 'Chumacera lado transmisiÃ³n', NULL, 159, 0, 1, '2021-10-13 19:59:19', 2, 0),
(60, 'PT-160', 46, 'Chumacera lado libre', NULL, 160, 0, 1, '2021-10-13 20:00:19', 2, 0),
(61, 'PT-161', 47, 'Chumacera lado transmisiÃ³n', NULL, 161, 0, 1, '2021-10-13 20:01:36', 2, 0),
(62, 'PT-162', 47, 'Chumacera lado libre', NULL, 162, 0, 1, '2021-10-13 20:03:43', 2, 0),
(63, 'PT-163', 47, 'Cables pesas', NULL, 163, 0, 1, '2021-10-13 20:05:15', 2, 0),
(64, 'PT-157', 45, 'Chumacera lado transmisiÃ³n', NULL, 157, 0, 1, '2021-10-13 20:12:35', 2, 0),
(65, 'PT-158', 45, 'Chumacera lado libre', NULL, 158, 0, 1, '2021-10-13 20:13:55', 2, 0),
(66, 'PT-218', 48, 'Rodamiento lado libre', NULL, 218, 0, 1, '2021-10-13 20:22:45', 2, 0),
(67, 'PT-219', 48, 'Rodamiento lado acople', NULL, 219, 0, 1, '2021-10-13 20:25:21', 2, 0),
(68, 'PT-220', 49, 'CÃ¡rter de aceite', NULL, 220, 0, 1, '2021-10-13 20:25:59', 2, 0),
(69, 'PT-221', 50, 'Acople de piÃ±ones con brida', NULL, 221, 0, 1, '2021-10-13 20:27:37', 2, 0),
(70, 'PT-222', 51, 'Chumacera lado transmisiÃ³n', NULL, 222, 0, 1, '2021-10-13 20:28:53', 2, 0),
(71, 'PT-223', 51, 'Chumacera lado libre', NULL, 223, 0, 1, '2021-10-13 20:31:54', 2, 0),
(72, 'PT-224', 52, 'Chumacera lado transmisiÃ³n', NULL, 224, 0, 1, '2021-10-13 20:33:00', 2, 0),
(73, 'PT-225', 52, 'Chumacera lado libre', NULL, 225, 0, 1, '2021-10-13 20:45:52', 2, 0),
(74, 'PT-226', 53, 'Chumacera lado transmisiÃ³n', NULL, 226, 0, 1, '2021-10-13 20:47:21', 2, 0),
(75, 'PT-227', 53, 'Chumacera lado libre', NULL, 227, 0, 1, '2021-10-13 20:52:17', 2, 0),
(76, 'PT-232', 56, 'Chumacera lado transmisiÃ³n', NULL, 232, 0, 1, '2021-10-13 20:53:44', 2, 0),
(77, 'PT-233', 56, 'Chumacera lado libre', NULL, 233, 0, 1, '2021-10-13 20:54:52', 2, 0),
(78, 'PT-228', 54, 'Chumacera lado transmisiÃ³n', NULL, 228, 0, 1, '2021-10-13 20:58:20', 2, 0),
(79, 'PT-229', 54, 'Chumacera lado libre', NULL, 229, 0, 1, '2021-10-13 20:59:33', 2, 0),
(80, 'PT-230', 55, 'Chumacera lado transmisiÃ³n', NULL, 230, 0, 1, '2021-10-13 21:00:50', 2, 0),
(81, 'PT-231', 55, 'Chumacera lado libre', NULL, 231, 0, 1, '2021-10-13 21:03:30', 2, 0),
(82, 'PT-234', 57, 'Rodamiento lado acople', NULL, 234, 0, 1, '2021-10-13 21:14:36', 2, 0),
(83, 'PT-235', 57, 'Rodamiento lado libre', NULL, 235, 0, 1, '2021-10-13 21:14:56', 2, 0),
(84, 'PT-236', 58, 'CÃ¡rter de aceite', NULL, 236, 0, 1, '2021-10-13 21:15:17', 2, 0),
(85, 'PT-237', 59, 'Acople de piÃ±ones con brida', NULL, 237, 0, 1, '2021-10-13 21:55:41', 2, 0),
(86, 'PT-238', 60, 'Chumacera lado transmisiÃ³n', NULL, 238, 0, 1, '2021-10-14 00:27:21', 2, 0),
(87, 'PT-239', 60, 'Chumacera lado libre', NULL, 239, 0, 1, '2021-10-14 00:31:19', 2, 0),
(88, 'PT-240', 61, 'Chumacera lado transmisiÃ³n', NULL, 240, 0, 1, '2021-10-14 00:36:21', 2, 0),
(89, 'PT-241', 61, 'Chumacera lado libre', NULL, 241, 0, 1, '2021-10-14 00:46:45', 2, 0),
(90, 'PT-242', 62, 'Chumacera lado transmisiÃ³n', NULL, 242, 0, 1, '2021-10-14 00:48:34', 2, 0),
(91, 'PT-243', 62, 'Chumacera lado libre', NULL, 243, 0, 1, '2021-10-14 00:51:36', 2, 0),
(92, 'PT-244', 63, 'Rodamiento lado libre', NULL, 244, 0, 1, '2021-10-14 01:06:23', 2, 0),
(93, 'PT-245', 63, 'Rodamiento lado acople', NULL, 245, 0, 1, '2021-10-14 01:07:04', 2, 0),
(94, 'PT-246', 64, 'CÃ¡rter de aceite', NULL, 246, 0, 1, '2021-10-14 01:07:46', 2, 0),
(95, 'PT-247', 65, 'Acople de piÃ±ones con brida', NULL, 247, 0, 1, '2021-10-14 01:08:58', 2, 0),
(96, 'PT-248', 66, 'Chumacera lado transmisiÃ³n', NULL, 248, 0, 1, '2021-10-14 01:09:44', 2, 0),
(97, 'PT-249', 66, 'Chumacera lado libre', NULL, 249, 0, 1, '2021-10-14 01:13:07', 2, 0),
(98, 'PT-250', 67, 'Chumacera lado transmisiÃ³n', NULL, 250, 0, 1, '2021-10-14 01:14:19', 2, 0),
(99, 'PT-251', 67, 'Chumacera lado libre', NULL, 251, 0, 1, '2021-10-14 01:16:15', 2, 0),
(100, 'PT-252', 68, 'CÃ¡rter de aceite reductor', NULL, 252, 0, 1, '2021-10-14 01:18:33', 2, 0),
(101, 'PT-253', 68, 'GuÃ­as de desplazamiento', NULL, 253, 0, 1, '2021-10-14 01:20:15', 2, 0),
(102, 'PT-254', 68, 'Chumaceras ejes de desplazamiento', NULL, 254, 0, 1, '2021-10-14 01:22:22', 2, 0),
(103, 'PT-255', 69, 'CÃ¡rter de aceite reductor', NULL, 255, 0, 1, '2021-10-14 01:24:56', 2, 0),
(104, 'PT-256', 69, 'Chumaceras compuerta', NULL, 256, 0, 1, '2021-10-14 01:26:24', 2, 0),
(105, 'PT-257', 70, 'Chumacera lado transmisiÃ³n', NULL, 257, 0, 1, '2021-10-14 01:27:47', 2, 0),
(106, 'PT-258', 70, 'Chumacera lado libre', NULL, 258, 0, 1, '2021-10-14 01:32:24', 2, 0),
(107, 'PT-259', 71, 'Chumacera lado transmisiÃ³n', NULL, 259, 0, 1, '2021-10-14 01:33:31', 2, 0),
(108, 'PT-260', 71, 'Chumacera lado libre', NULL, 260, 0, 1, '2021-10-14 01:34:41', 2, 0),
(109, 'PT-261', 72, 'Chumacera lado transmisiÃ³n', NULL, 261, 0, 1, '2021-10-14 01:42:26', 2, 0),
(110, 'PT-262', 72, 'Chumacera lado libre', NULL, 262, 0, 1, '2021-10-14 01:44:53', 2, 0),
(111, 'PT-263', 73, 'Chumacera lado transmisiÃ³n', NULL, 263, 0, 1, '2021-10-14 01:45:54', 2, 0),
(112, 'PT-264', 73, 'Chumacera lado libre', NULL, 264, 0, 1, '2021-10-14 01:46:53', 2, 0),
(113, 'PT-265', 74, 'Chumacera lado transmisiÃ³n', NULL, 265, 0, 1, '2021-10-14 01:48:53', 2, 0),
(114, 'PT-266', 74, 'Chumacera lado libre', NULL, 266, 0, 1, '2021-10-14 01:50:14', 2, 0),
(115, 'PT-267', 76, 'Rodamiento lado libre', NULL, 267, 0, 1, '2021-10-14 01:56:49', 2, 0),
(116, 'PT-268', 76, 'Rodamiento lado acople', NULL, 268, 0, 1, '2021-10-14 01:57:44', 2, 0),
(117, 'PT-269', 77, 'CÃ¡rter de aceite', NULL, 269, 0, 1, '2021-10-14 01:58:38', 2, 0),
(118, 'PT-270', 78, 'Acople de piÃ±ones con brida', NULL, 270, 0, 1, '2021-10-14 02:04:35', 2, 0),
(119, 'PT-271', 79, 'Chumacera lado transmisiÃ³n', NULL, 271, 0, 1, '2021-10-14 02:05:25', 2, 0),
(120, 'PT-272', 79, 'Chumacera lado libre', NULL, 272, 0, 1, '2021-10-14 02:08:37', 2, 0),
(121, 'PT-273', 80, 'Chumacera lado transmisiÃ³n', NULL, 273, 0, 1, '2021-10-14 02:09:36', 2, 0),
(122, 'PT-274', 80, 'Chumacera lado libre', NULL, 274, 0, 1, '2021-10-14 02:11:09', 2, 0),
(123, 'PT-275', 81, 'Chumacera lado transmisiÃ³n', NULL, 275, 0, 1, '2021-10-14 02:12:27', 2, 0),
(124, 'PT-276', 81, 'Chumacera lado libre', NULL, 276, 0, 1, '2021-10-14 02:13:45', 2, 0),
(125, 'PT-277', 82, 'Rodamiento lado libre', NULL, 277, 0, 1, '2021-10-14 02:27:53', 2, 0),
(126, 'PT-278', 82, 'Rodamiento lado acople', NULL, 278, 0, 1, '2021-10-14 02:28:36', 2, 0),
(127, 'PT-279', 83, 'CÃ¡rter de aceite', NULL, 279, 0, 1, '2021-10-14 02:29:58', 2, 0),
(128, 'PT-280', 84, 'Acople de piÃ±ones con brida', NULL, 280, 0, 1, '2021-10-14 03:01:49', 2, 0),
(129, 'PT-281', 85, 'Chumacera lado transmisiÃ³n', NULL, 281, 0, 1, '2021-10-14 03:02:36', 2, 0),
(130, 'PT-282', 85, 'Chumacera lado libre', NULL, 282, 0, 1, '2021-10-14 03:04:54', 2, 0),
(131, 'PT-283', 86, 'Chumacera lado transmisiÃ³n', NULL, 283, 0, 1, '2021-10-14 03:05:57', 2, 0),
(132, 'PT-284', 86, 'Chumacera lado libre', NULL, 284, 0, 1, '2021-10-14 03:07:53', 2, 0),
(133, 'PT-285', 87, 'Chumacera lado transmisiÃ³n', NULL, 285, 0, 1, '2021-10-14 03:08:59', 2, 0),
(134, 'PT-286', 87, 'Chumacera lado libre', NULL, 286, 0, 1, '2021-10-14 03:10:47', 2, 0),
(135, 'PT-287', 88, 'Chumacera lado transmisiÃ³n', NULL, 287, 0, 1, '2021-10-14 03:11:48', 2, 0),
(136, 'PT-288', 88, 'Chumacera lado libre', NULL, 288, 0, 1, '2021-10-14 03:12:50', 2, 0),
(137, 'PT-289', 89, 'Chumacera lado transmisiÃ³n', NULL, 289, 0, 1, '2021-10-14 03:13:51', 2, 0),
(138, 'PT-290', 89, 'Chumacera lado libre', NULL, 290, 0, 1, '2021-10-14 03:14:48', 2, 0),
(139, 'PT-291', 90, 'Chumacera lado transmisiÃ³n', NULL, 291, 0, 1, '2021-10-14 03:16:02', 2, 0),
(140, 'PT-292', 90, 'Chumacera lado libre', NULL, 292, 0, 1, '2021-10-14 03:17:28', 2, 0),
(141, 'PT-293', 91, 'Rodamiento lado libre', NULL, 293, 0, 1, '2021-10-14 03:26:30', 2, 0),
(142, 'PT-294', 91, 'Rodamiento lado acople', NULL, 294, 0, 1, '2021-10-14 03:27:49', 2, 0),
(143, 'PT-295', 92, 'CÃ¡rter de aceite', NULL, 295, 0, 1, '2021-10-14 03:28:19', 2, 0),
(144, 'PT-302', 106, 'Acople hidrÃ¡ulico DFC 320', NULL, 302, 0, 1, '2021-10-14 19:10:43', 2, 0),
(145, 'PT-296', 93, 'Acople de piÃ±ones con brida', NULL, 296, 0, 1, '2021-10-14 19:43:39', 2, 0),
(146, 'PT-297', 94, 'Chumacera lado transmisiÃ³n', NULL, 297, 0, 1, '2021-10-14 20:08:43', 2, 0),
(147, 'PT-298', 94, 'Chumacera lado libre', NULL, 298, 0, 1, '2021-10-14 20:22:17', 2, 0),
(148, 'PT-299', 95, 'Cadena de rodillos', NULL, 299, 0, 1, '2021-10-14 20:25:41', 2, 0),
(149, 'PT-300', 96, 'Rodamiento lado transmisiÃ³n', NULL, 300, 0, 1, '2021-10-14 20:41:35', 2, 0),
(150, 'PT-301', 96, 'Rodamiento lado libre', NULL, 301, 0, 1, '2021-10-14 20:42:06', 2, 0),
(151, 'PT-303', 98, 'Rodamiento lado libre', NULL, 303, 0, 1, '2021-10-14 20:43:03', 2, 0),
(152, 'PT-304', 98, 'Rodamiento lado acople', NULL, 304, 0, 1, '2021-10-14 20:45:04', 2, 0),
(153, 'PT-305', 99, 'CÃ¡rter de aceite', NULL, 305, 0, 1, '2021-10-14 20:45:41', 2, 0),
(154, 'PT-306', 100, 'CÃ¡rter de aceite', NULL, 306, 0, 1, '2021-10-14 21:00:45', 2, 0),
(155, 'PT-307', 101, 'Rodamiento eje lado transmisiÃ³n', NULL, 307, 0, 1, '2021-10-14 21:02:41', 2, 0),
(156, 'PT-308', 101, 'Rodamiento eje lado libre', NULL, 308, 0, 1, '2021-10-14 21:09:20', 2, 0),
(157, 'PT-309', 102, 'Rodamiento eje lado transmisiÃ³n', NULL, 309, 0, 1, '2021-10-14 21:10:18', 2, 0),
(158, 'PT-310', 102, 'Rodamiento eje lado libre', NULL, 310, 0, 1, '2021-10-14 21:11:08', 2, 0),
(159, 'PT-357', 103, 'Rodamiento lado libre', NULL, 357, 0, 1, '2021-10-14 21:16:32', 2, 0),
(160, 'PT-358', 103, 'Rodamiento lado acople', NULL, 358, 0, 1, '2021-10-14 21:17:27', 2, 0),
(161, 'PT-359', 104, 'CÃ¡rter de aceite', NULL, 359, 0, 1, '2021-10-14 22:04:54', 2, 0),
(162, 'PT-360', 105, 'Chumacera lado transmisiÃ³n', NULL, 360, 0, 1, '2021-10-14 22:06:40', 2, 0),
(163, 'PT-361', 105, 'Chumacera lado libre', NULL, 361, 0, 1, '2021-10-14 22:16:04', 2, 0),
(164, 'PT-393', 97, 'DepÃ³sito de aceite', NULL, 393, 0, 1, '2021-10-14 22:17:15', 2, 0),
(165, 'PT-394', 107, 'Rodamiento lado libre', NULL, 394, 0, 1, '2021-10-14 22:20:34', 2, 0),
(166, 'PT-395', 107, 'Rodamiento lado acople', NULL, 395, 0, 1, '2021-10-14 22:21:22', 2, 0),
(167, 'PT-396', 108, 'Rodamiento lado libre', NULL, 396, 0, 1, '2021-10-14 22:26:55', 2, 0),
(168, 'PT-397', 108, 'Rodamiento lado acople', NULL, 397, 0, 1, '2021-10-14 22:27:20', 2, 0),
(169, 'PT-93', 15, 'Rodamientos motor', NULL, 93, 0, 1, '2021-10-19 19:44:46', 2, 0),
(170, 'PT-94', 109, 'Acople de piÃ±ones con brida', NULL, 94, 0, 1, '2021-10-19 20:30:36', 2, 0),
(172, 'PT-130', 113, 'Chumacera lado libre', NULL, 130, 0, 1, '2021-10-20 18:22:38', 2, 0),
(173, 'PT-131', 113, 'Chumacera lado transmisiÃ³n', NULL, 131, 0, 1, '2021-10-20 18:23:29', 2, 0),
(174, 'PT-132', 114, 'Chumacera lado libre', NULL, 132, 0, 1, '2021-10-20 18:26:51', 2, 0),
(175, 'PT-133', 114, 'Chumacera lado transmisiÃ³n', NULL, 133, 0, 1, '2021-10-20 18:27:35', 2, 0),
(176, 'PT-134', 115, 'Chumacera lado libre', NULL, 134, 0, 1, '2021-10-20 18:33:06', 2, 0),
(177, 'PT-135', 115, 'Chumacera lado transmisiÃ³n', NULL, 135, 0, 1, '2021-10-20 18:33:46', 2, 0),
(178, 'PT-136', 116, 'Chumacera lado libre', NULL, 136, 0, 1, '2021-10-20 18:34:29', 2, 0),
(179, 'PT-137', 116, 'Chumacera lado transmisiÃ³n', NULL, 137, 0, 1, '2021-10-20 18:35:14', 2, 0),
(180, 'PT-143', 117, 'Chumacera lado transmisiÃ³n', NULL, 143, 0, 1, '2021-10-20 18:36:54', 2, 0),
(181, 'PT-144', 118, 'Chumacera lado libre', NULL, 144, 0, 1, '2021-10-20 18:38:28', 2, 0),
(182, 'PT-145', 118, 'Chumacera lado transmisiÃ³n', NULL, 145, 0, 1, '2021-10-20 18:39:24', 2, 0),
(183, 'PT-311', 119, 'Acople de piÃ±ones con brida', NULL, 311, 0, 1, '2021-10-20 22:26:20', 2, 0),
(184, 'PT-362', 120, 'Acople de piÃ±ones con brida', NULL, 362, 0, 1, '2021-10-20 22:31:59', 2, 0),
(185, 'PT-4', 121, 'Rodamiento lado libre', NULL, 4, 0, 1, '2021-10-20 23:17:03', 0, 0),
(186, 'PT-5', 121, 'Rodamiento lado acople', NULL, 5, 0, 1, '2021-10-20 23:17:03', 0, 0),
(187, 'PT-6', 122, 'CÃ¡rter', NULL, 6, 0, 1, '2021-10-20 23:17:03', 0, 0),
(188, 'PT-7', 123, 'Rodamiento lado libre', NULL, 7, 0, 1, '2021-10-20 23:17:11', 0, 0),
(189, 'PT-8', 123, 'Rodamiento lado acople', NULL, 8, 0, 1, '2021-10-20 23:17:11', 0, 0),
(190, 'PT-9', 124, 'CÃ¡rter', NULL, 9, 0, 1, '2021-10-20 23:17:11', 0, 0),
(191, 'PT-14', 125, 'Rodamiento lado libre', NULL, 14, 0, 1, '2021-10-20 23:17:25', 0, 0),
(192, 'PT-15', 125, 'Rodamiento lado acople', NULL, 15, 0, 1, '2021-10-20 23:17:25', 0, 0),
(193, 'PT-16', 126, 'Rodamiento lado acople', NULL, 16, 0, 1, '2021-10-20 23:17:25', 0, 0),
(194, 'PT-17', 126, 'Rodamiento lado libre', NULL, 17, 0, 1, '2021-10-20 23:17:25', 0, 0),
(195, 'PT-18', 127, 'Rodamiento lado libre', NULL, 18, 0, 1, '2021-10-20 23:17:32', 0, 0),
(196, 'PT-19', 127, 'Rodamiento lado acople', NULL, 19, 0, 1, '2021-10-20 23:17:32', 0, 0),
(197, 'PT-20', 128, 'Rodamiento lado acople', NULL, 20, 0, 1, '2021-10-20 23:17:32', 0, 0),
(198, 'PT-21', 128, 'Rodamiento lado libre', NULL, 21, 0, 1, '2021-10-20 23:17:32', 0, 0),
(199, 'PT-22', 129, 'Rodamiento lado libre', NULL, 22, 0, 1, '2021-10-20 23:17:38', 0, 0),
(200, 'PT-23', 129, 'Rodamiento lado acople', NULL, 23, 0, 1, '2021-10-20 23:17:38', 0, 0),
(201, 'PT-24', 130, 'Rodamiento lado acople', NULL, 24, 0, 1, '2021-10-20 23:17:38', 0, 0),
(202, 'PT-25', 130, 'Rodamiento lado libre', NULL, 25, 0, 1, '2021-10-20 23:17:38', 0, 0),
(203, 'PT-30', 131, 'Rodamiento lado libre', NULL, 30, 0, 1, '2021-10-20 23:18:02', 0, 0),
(204, 'PT-31', 131, 'Rodamiento lado acople', NULL, 31, 0, 1, '2021-10-20 23:18:02', 0, 0),
(205, 'PT-32', 132, 'Rodamiento lado acople', NULL, 32, 0, 1, '2021-10-20 23:18:02', 0, 0),
(206, 'PT-33', 132, 'Rodamiento lado impulsor', NULL, 33, 0, 1, '2021-10-20 23:18:02', 0, 0),
(207, 'PT-34', 133, 'Rodamiento lado libre', NULL, 34, 0, 1, '2021-10-20 23:20:07', 0, 0),
(208, 'PT-35', 133, 'Rodamiento lado acople', NULL, 35, 0, 1, '2021-10-20 23:20:07', 0, 0),
(209, 'PT-36', 134, 'Rodamiento lado acople', NULL, 36, 0, 1, '2021-10-20 23:20:07', 0, 0),
(210, 'PT-37', 134, 'Rodamiento lado impulsor', NULL, 37, 0, 1, '2021-10-20 23:20:07', 0, 0),
(211, 'PT-38', 135, 'Rodamiento lado libre', NULL, 38, 0, 1, '2021-10-20 23:20:14', 0, 0),
(212, 'PT-39', 135, 'Rodamiento lado acople', NULL, 39, 0, 1, '2021-10-20 23:20:14', 0, 0),
(213, 'PT-40', 136, 'Rodamiento lado acople', NULL, 40, 0, 1, '2021-10-20 23:20:14', 0, 0),
(214, 'PT-41', 136, 'Rodamiento lado impulsor', NULL, 41, 0, 1, '2021-10-20 23:20:14', 0, 0),
(215, 'PT-47', 137, 'Rodamiento lado libre', NULL, 47, 0, 1, '2021-10-20 23:21:08', 0, 0),
(216, 'PT-48', 137, 'Rodamiento lado acople', NULL, 48, 0, 1, '2021-10-20 23:21:08', 0, 0),
(217, 'PT-49', 138, 'Chumacera lado acople', NULL, 49, 0, 1, '2021-10-20 23:21:08', 0, 0),
(218, 'PT-50', 138, 'Chumacera lado libre', NULL, 50, 0, 1, '2021-10-20 23:21:08', 0, 0),
(219, 'PT-51', 139, 'Chumaceras', NULL, 51, 0, 1, '2021-10-20 23:21:08', 0, 0),
(220, 'PT-52', 141, 'Rodamiento lado libre', NULL, 52, 0, 1, '2021-10-20 23:22:21', 0, 0),
(221, 'PT-53', 141, 'Rodamiento lado acople', NULL, 53, 0, 1, '2021-10-20 23:22:21', 0, 0),
(222, 'PT-54', 142, 'Chumacera lado acople', NULL, 54, 0, 1, '2021-10-20 23:22:21', 0, 0),
(223, 'PT-55', 142, 'Chumacera lado libre', NULL, 55, 0, 1, '2021-10-20 23:22:21', 0, 0),
(224, 'PT-56', 143, 'Chumaceras', NULL, 56, 0, 1, '2021-10-20 23:22:21', 0, 0),
(225, 'PT-57', 145, 'Rodamiento lado libre', NULL, 57, 0, 1, '2021-10-20 23:22:27', 0, 0),
(226, 'PT-58', 145, 'Rodamiento lado acople', NULL, 58, 0, 1, '2021-10-20 23:22:27', 0, 0),
(227, 'PT-59', 146, 'Chumacera lado acople', NULL, 59, 0, 1, '2021-10-20 23:22:27', 0, 0),
(228, 'PT-60', 146, 'Chumacera lado libre', NULL, 60, 0, 1, '2021-10-20 23:22:27', 0, 0),
(229, 'PT-61', 147, 'Chumaceras', NULL, 61, 0, 1, '2021-10-20 23:22:27', 0, 0),
(230, 'PT-68', 149, 'Rodamiento lado libre', NULL, 68, 0, 1, '2021-10-20 23:22:51', 0, 0),
(231, 'PT-69', 149, 'Rodamiento lado acople', NULL, 69, 0, 1, '2021-10-20 23:22:51', 0, 0),
(232, 'PT-70', 150, 'Chumacera lado acople', NULL, 70, 0, 1, '2021-10-20 23:22:51', 0, 0),
(233, 'PT-71', 150, 'Chumacera lado libre', NULL, 71, 0, 1, '2021-10-20 23:22:51', 0, 0),
(234, 'PT-72', 151, 'Chumaceras', NULL, 72, 0, 1, '2021-10-20 23:22:51', 0, 0),
(235, 'PT-73', 152, 'Chumaceras', NULL, 73, 0, 1, '2021-10-20 23:22:51', 0, 0),
(236, 'PT-78', 153, 'Rodamiento lado libre', NULL, 78, 0, 1, '2021-10-20 23:23:11', 0, 0),
(237, 'PT-79', 153, 'Rodamiento lado acople', NULL, 79, 0, 1, '2021-10-20 23:23:11', 0, 0),
(238, 'PT-80', 154, 'Rodamiento lado acople', NULL, 80, 0, 1, '2021-10-20 23:23:11', 0, 0),
(239, 'PT-81', 154, 'Rodamiento lado libre', NULL, 81, 0, 1, '2021-10-20 23:23:11', 0, 0),
(240, 'PT-82', 155, 'Rodamiento lado libre', NULL, 82, 0, 1, '2021-10-20 23:23:16', 0, 0),
(241, 'PT-83', 155, 'Rodamiento lado acople', NULL, 83, 0, 1, '2021-10-20 23:23:16', 0, 0),
(242, 'PT-84', 156, 'Rodamiento lado acople', NULL, 84, 0, 1, '2021-10-20 23:23:16', 0, 0),
(243, 'PT-85', 156, 'Rodamiento lado libre', NULL, 85, 0, 1, '2021-10-20 23:23:16', 0, 0),
(244, 'PT-89', 157, 'Rodamiento lado libre', NULL, 89, 0, 1, '2021-10-20 23:23:46', 0, 0),
(245, 'PT-90', 157, 'Rodamiento lado acople', NULL, 90, 0, 1, '2021-10-20 23:23:46', 0, 0),
(246, 'PT-91', 158, 'Rodamientos', NULL, 91, 0, 1, '2021-10-20 23:23:46', 0, 0),
(247, 'PT-95', 159, 'DepÃ³sito de aceite', NULL, 95, 0, 1, '2021-10-20 23:24:36', 0, 0),
(248, 'PT-96', 159, 'Rodamientos motor', NULL, 96, 0, 1, '2021-10-20 23:24:36', 0, 0),
(249, 'PT-97', 160, 'Acople de piÃ±ones con brida', NULL, 97, 0, 1, '2021-10-20 23:24:36', 0, 0),
(250, 'PT-164', 169, 'Rodamiento lado libre', NULL, 164, 0, 1, '2021-10-20 23:26:04', 0, 0),
(251, 'PT-165', 169, 'Rodamiento lado acople', NULL, 165, 0, 1, '2021-10-20 23:26:04', 0, 0),
(252, 'PT-166', 170, 'CÃ¡rter de aceite', NULL, 166, 0, 1, '2021-10-20 23:26:04', 0, 0),
(253, 'PT-167', 171, 'Acople de piÃ±ones con brida', NULL, 167, 0, 1, '2021-10-20 23:26:04', 0, 0),
(254, 'PT-168', 172, 'Chumacera lado transmisiÃ³n', NULL, 168, 0, 1, '2021-10-20 23:26:04', 0, 0),
(255, 'PT-169', 172, 'Chumacera lado libre', NULL, 169, 0, 1, '2021-10-20 23:26:04', 0, 0),
(256, 'PT-170', 173, 'Chumacera lado transmisiÃ³n', NULL, 170, 0, 1, '2021-10-20 23:26:04', 0, 0),
(257, 'PT-171', 173, 'Chumacera lado libre', NULL, 171, 0, 1, '2021-10-20 23:26:04', 0, 0),
(258, 'PT-172', 174, 'Chumaceras', NULL, 172, 0, 1, '2021-10-20 23:26:04', 0, 0),
(259, 'PT-173', 175, 'Chumacera lado transmisiÃ³n', NULL, 173, 0, 1, '2021-10-20 23:26:04', 0, 0),
(260, 'PT-174', 175, 'Chumacera lado libre', NULL, 174, 0, 1, '2021-10-20 23:26:04', 0, 0),
(261, 'PT-175', 176, 'Chumacera lado transmisiÃ³n', NULL, 175, 0, 1, '2021-10-20 23:26:04', 0, 0),
(262, 'PT-176', 176, 'Chumacera lado libre', NULL, 176, 0, 1, '2021-10-20 23:26:04', 0, 0),
(263, 'PT-177', 177, 'Chumacera lado transmisiÃ³n', NULL, 177, 0, 1, '2021-10-20 23:26:04', 0, 0),
(264, 'PT-178', 177, 'Chumacera lado libre', NULL, 178, 0, 1, '2021-10-20 23:26:04', 0, 0),
(265, 'PT-179', 178, 'Chumacera lado transmisiÃ³n', NULL, 179, 0, 1, '2021-10-20 23:26:04', 0, 0),
(266, 'PT-180', 178, 'Chumacera lado libre', NULL, 180, 0, 1, '2021-10-20 23:26:04', 0, 0),
(267, 'PT-181', 178, 'Cables pesas', NULL, 181, 0, 1, '2021-10-20 23:26:04', 0, 0),
(268, 'PT-200', 179, 'Rodamiento lado libre', NULL, 200, 0, 1, '2021-10-20 23:26:13', 0, 0),
(269, 'PT-201', 179, 'Rodamiento lado acople', NULL, 201, 0, 1, '2021-10-20 23:26:13', 0, 0),
(270, 'PT-202', 180, 'CÃ¡rter de aceite', NULL, 202, 0, 1, '2021-10-20 23:26:13', 0, 0),
(271, 'PT-203', 181, 'Acople de piÃ±ones con brida', NULL, 203, 0, 1, '2021-10-20 23:26:13', 0, 0),
(272, 'PT-204', 182, 'Chumacera lado transmisiÃ³n', NULL, 204, 0, 1, '2021-10-20 23:26:13', 0, 0),
(273, 'PT-205', 182, 'Chumacera lado libre', NULL, 205, 0, 1, '2021-10-20 23:26:13', 0, 0),
(274, 'PT-206', 183, 'Chumacera lado transmisiÃ³n', NULL, 206, 0, 1, '2021-10-20 23:26:13', 0, 0),
(275, 'PT-207', 183, 'Chumacera lado libre', NULL, 207, 0, 1, '2021-10-20 23:26:13', 0, 0),
(276, 'PT-208', 184, 'Chumaceras', NULL, 208, 0, 1, '2021-10-20 23:26:13', 0, 0),
(277, 'PT-209', 185, 'Chumacera lado transmisiÃ³n', NULL, 209, 0, 1, '2021-10-20 23:26:13', 0, 0),
(278, 'PT-210', 185, 'Chumacera lado libre', NULL, 210, 0, 1, '2021-10-20 23:26:13', 0, 0),
(279, 'PT-211', 186, 'Chumacera lado transmisiÃ³n', NULL, 211, 0, 1, '2021-10-20 23:26:13', 0, 0),
(280, 'PT-212', 186, 'Chumacera lado libre', NULL, 212, 0, 1, '2021-10-20 23:26:13', 0, 0),
(281, 'PT-213', 187, 'Chumacera lado transmisiÃ³n', NULL, 213, 0, 1, '2021-10-20 23:26:13', 0, 0),
(282, 'PT-214', 187, 'Chumacera lado libre', NULL, 214, 0, 1, '2021-10-20 23:26:13', 0, 0),
(283, 'PT-215', 188, 'Chumacera lado transmisiÃ³n', NULL, 215, 0, 1, '2021-10-20 23:26:13', 0, 0),
(284, 'PT-216', 188, 'Chumacera lado libre', NULL, 216, 0, 1, '2021-10-20 23:26:13', 0, 0),
(285, 'PT-217', 188, 'Cables pesas', NULL, 217, 0, 1, '2021-10-20 23:26:13', 0, 0),
(286, 'PT-182', 189, 'Rodamiento lado libre', NULL, 182, 0, 1, '2021-10-20 23:26:27', 0, 0),
(287, 'PT-183', 189, 'Rodamiento lado acople', NULL, 183, 0, 1, '2021-10-20 23:26:27', 0, 0),
(288, 'PT-184', 190, 'CÃ¡rter de aceite', NULL, 184, 0, 1, '2021-10-20 23:26:27', 0, 0),
(289, 'PT-185', 191, 'Acople de piÃ±ones con brida', NULL, 185, 0, 1, '2021-10-20 23:26:27', 0, 0),
(290, 'PT-186', 192, 'Chumacera lado transmisiÃ³n', NULL, 186, 0, 1, '2021-10-20 23:26:27', 0, 0),
(291, 'PT-187', 192, 'Chumacera lado libre', NULL, 187, 0, 1, '2021-10-20 23:26:27', 0, 0),
(292, 'PT-188', 193, 'Chumacera lado transmisiÃ³n', NULL, 188, 0, 1, '2021-10-20 23:26:27', 0, 0),
(293, 'PT-189', 193, 'Chumacera lado libre', NULL, 189, 0, 1, '2021-10-20 23:26:27', 0, 0),
(294, 'PT-190', 194, 'Chumaceras', NULL, 190, 0, 1, '2021-10-20 23:26:27', 0, 0),
(295, 'PT-191', 195, 'Chumacera lado transmisiÃ³n', NULL, 191, 0, 1, '2021-10-20 23:26:27', 0, 0),
(296, 'PT-192', 195, 'Chumacera lado libre', NULL, 192, 0, 1, '2021-10-20 23:26:27', 0, 0),
(297, 'PT-193', 196, 'Chumacera lado transmisiÃ³n', NULL, 193, 0, 1, '2021-10-20 23:26:27', 0, 0),
(298, 'PT-194', 196, 'Chumacera lado libre', NULL, 194, 0, 1, '2021-10-20 23:26:27', 0, 0),
(299, 'PT-195', 197, 'Chumacera lado transmisiÃ³n', NULL, 195, 0, 1, '2021-10-20 23:26:27', 0, 0),
(300, 'PT-196', 197, 'Chumacera lado libre', NULL, 196, 0, 1, '2021-10-20 23:26:27', 0, 0),
(301, 'PT-197', 198, 'Chumacera lado transmisiÃ³n', NULL, 197, 0, 1, '2021-10-20 23:26:27', 0, 0),
(302, 'PT-198', 198, 'Chumacera lado libre', NULL, 198, 0, 1, '2021-10-20 23:26:27', 0, 0),
(303, 'PT-199', 198, 'Cables pesas', NULL, 199, 0, 1, '2021-10-20 23:26:27', 0, 0),
(304, 'PT-312', 199, 'Rodamiento lado libre', NULL, 312, 0, 1, '2021-10-20 23:26:52', 0, 0),
(305, 'PT-313', 199, 'Rodamiento lado acople', NULL, 313, 0, 1, '2021-10-20 23:26:52', 0, 0),
(306, 'PT-314', 200, 'CÃ¡rter de aceite', NULL, 314, 0, 1, '2021-10-20 23:26:52', 0, 0),
(307, 'PT-315', 201, 'CÃ¡rter de aceite', NULL, 315, 0, 1, '2021-10-20 23:26:52', 0, 0),
(308, 'PT-316', 202, 'Rodamiento eje lado transmisiÃ³n', NULL, 316, 0, 1, '2021-10-20 23:26:52', 0, 0),
(309, 'PT-317', 202, 'Rodamiento eje lado libre', NULL, 317, 0, 1, '2021-10-20 23:26:53', 0, 0),
(310, 'PT-318', 203, 'Rodamiento eje lado transmisiÃ³n', NULL, 318, 0, 1, '2021-10-20 23:26:53', 0, 0),
(311, 'PT-319', 203, 'Rodamiento eje lado libre', NULL, 319, 0, 1, '2021-10-20 23:26:53', 0, 0),
(312, 'PT-320', 204, 'Acople de piÃ±ones con brida', NULL, 320, 0, 1, '2021-10-20 23:26:53', 0, 0),
(313, 'PT-321', 205, 'Rodamiento lado libre', NULL, 321, 0, 1, '2021-10-20 23:26:58', 0, 0),
(314, 'PT-322', 205, 'Rodamiento lado acople', NULL, 322, 0, 1, '2021-10-20 23:26:58', 0, 0),
(315, 'PT-323', 206, 'CÃ¡rter de aceite', NULL, 323, 0, 1, '2021-10-20 23:26:58', 0, 0),
(316, 'PT-324', 207, 'CÃ¡rter de aceite', NULL, 324, 0, 1, '2021-10-20 23:26:58', 0, 0),
(317, 'PT-325', 208, 'Rodamiento eje lado transmisiÃ³n', NULL, 325, 0, 1, '2021-10-20 23:26:58', 0, 0),
(318, 'PT-326', 208, 'Rodamiento eje lado libre', NULL, 326, 0, 1, '2021-10-20 23:26:58', 0, 0),
(319, 'PT-327', 209, 'Rodamiento eje lado transmisiÃ³n', NULL, 327, 0, 1, '2021-10-20 23:26:58', 0, 0),
(320, 'PT-328', 209, 'Rodamiento eje lado libre', NULL, 328, 0, 1, '2021-10-20 23:26:58', 0, 0),
(321, 'PT-329', 210, 'Acople de piÃ±ones con brida', NULL, 329, 0, 1, '2021-10-20 23:26:58', 0, 0),
(322, 'PT-330', 211, 'Rodamiento lado libre', NULL, 330, 0, 1, '2021-10-20 23:27:02', 0, 0),
(323, 'PT-331', 211, 'Rodamiento lado acople', NULL, 331, 0, 1, '2021-10-20 23:27:02', 0, 0),
(324, 'PT-332', 212, 'CÃ¡rter de aceite', NULL, 332, 0, 1, '2021-10-20 23:27:02', 0, 0),
(325, 'PT-333', 213, 'CÃ¡rter de aceite', NULL, 333, 0, 1, '2021-10-20 23:27:02', 0, 0),
(326, 'PT-334', 214, 'Rodamiento eje lado transmisiÃ³n', NULL, 334, 0, 1, '2021-10-20 23:27:02', 0, 0),
(327, 'PT-335', 214, 'Rodamiento eje lado libre', NULL, 335, 0, 1, '2021-10-20 23:27:02', 0, 0),
(328, 'PT-336', 215, 'Rodamiento eje lado transmisiÃ³n', NULL, 336, 0, 1, '2021-10-20 23:27:02', 0, 0),
(329, 'PT-337', 215, 'Rodamiento eje lado libre', NULL, 337, 0, 1, '2021-10-20 23:27:02', 0, 0),
(330, 'PT-338', 216, 'Acople de piÃ±ones con brida', NULL, 338, 0, 1, '2021-10-20 23:27:02', 0, 0),
(331, 'PT-339', 217, 'Rodamiento lado libre', NULL, 339, 0, 1, '2021-10-20 23:27:06', 0, 0),
(332, 'PT-340', 217, 'Rodamiento lado acople', NULL, 340, 0, 1, '2021-10-20 23:27:06', 0, 0),
(333, 'PT-341', 218, 'CÃ¡rter de aceite', NULL, 341, 0, 1, '2021-10-20 23:27:06', 0, 0),
(334, 'PT-342', 219, 'CÃ¡rter de aceite', NULL, 342, 0, 1, '2021-10-20 23:27:06', 0, 0),
(335, 'PT-343', 220, 'Rodamiento eje lado transmisiÃ³n', NULL, 343, 0, 1, '2021-10-20 23:27:06', 0, 0),
(336, 'PT-344', 220, 'Rodamiento eje lado libre', NULL, 344, 0, 1, '2021-10-20 23:27:06', 0, 0),
(337, 'PT-345', 221, 'Rodamiento eje lado transmisiÃ³n', NULL, 345, 0, 1, '2021-10-20 23:27:06', 0, 0),
(338, 'PT-346', 221, 'Rodamiento eje lado libre', NULL, 346, 0, 1, '2021-10-20 23:27:06', 0, 0),
(339, 'PT-347', 222, 'Acople de piÃ±ones con brida', NULL, 347, 0, 1, '2021-10-20 23:27:06', 0, 0),
(340, 'PT-348', 223, 'Rodamiento lado libre', NULL, 348, 0, 1, '2021-10-20 23:28:56', 0, 0),
(341, 'PT-349', 223, 'Rodamiento lado acople', NULL, 349, 0, 1, '2021-10-20 23:28:56', 0, 0),
(342, 'PT-350', 224, 'CÃ¡rter de aceite', NULL, 350, 0, 1, '2021-10-20 23:28:56', 0, 0),
(343, 'PT-351', 225, 'CÃ¡rter de aceite', NULL, 351, 0, 1, '2021-10-20 23:28:56', 0, 0),
(344, 'PT-352', 226, 'Rodamiento eje lado transmisiÃ³n', NULL, 352, 0, 1, '2021-10-20 23:28:56', 0, 0),
(345, 'PT-353', 226, 'Rodamiento eje lado libre', NULL, 353, 0, 1, '2021-10-20 23:28:56', 0, 0),
(346, 'PT-354', 227, 'Rodamiento eje lado transmisiÃ³n', NULL, 354, 0, 1, '2021-10-20 23:28:56', 0, 0),
(347, 'PT-355', 227, 'Rodamiento eje lado libre', NULL, 355, 0, 1, '2021-10-20 23:28:56', 0, 0),
(348, 'PT-356', 228, 'Acople de piÃ±ones con brida', NULL, 356, 0, 1, '2021-10-20 23:28:56', 0, 0),
(349, 'PT-363', 229, 'Rodamiento lado libre', NULL, 363, 0, 1, '2021-10-20 23:30:39', 0, 0),
(350, 'PT-364', 229, 'Rodamiento lado acople', NULL, 364, 0, 1, '2021-10-20 23:30:39', 0, 0),
(351, 'PT-365', 230, 'CÃ¡rter de aceite', NULL, 365, 0, 1, '2021-10-20 23:30:39', 0, 0),
(352, 'PT-366', 231, 'Chumacera lado transmisiÃ³n', NULL, 366, 0, 1, '2021-10-20 23:30:39', 0, 0),
(353, 'PT-367', 231, 'Chumacera lado libre', NULL, 367, 0, 1, '2021-10-20 23:30:39', 0, 0),
(354, 'PT-368', 232, 'Acople de piÃ±ones con brida', NULL, 368, 0, 1, '2021-10-20 23:30:39', 0, 0),
(355, 'PT-369', 233, 'Rodamiento lado libre', NULL, 369, 0, 1, '2021-10-20 23:30:43', 0, 0),
(356, 'PT-370', 233, 'Rodamiento lado acople', NULL, 370, 0, 1, '2021-10-20 23:30:43', 0, 0),
(357, 'PT-371', 234, 'CÃ¡rter de aceite', NULL, 371, 0, 1, '2021-10-20 23:30:43', 0, 0),
(358, 'PT-372', 235, 'Chumacera lado transmisiÃ³n', NULL, 372, 0, 1, '2021-10-20 23:30:43', 0, 0),
(359, 'PT-373', 235, 'Chumacera lado libre', NULL, 373, 0, 1, '2021-10-20 23:30:43', 0, 0),
(360, 'PT-374', 236, 'Acople de piÃ±ones con brida', NULL, 374, 0, 1, '2021-10-20 23:30:43', 0, 0),
(361, 'PT-375', 237, 'Rodamiento lado libre', NULL, 375, 0, 1, '2021-10-20 23:30:46', 0, 0),
(362, 'PT-376', 237, 'Rodamiento lado acople', NULL, 376, 0, 1, '2021-10-20 23:30:46', 0, 0),
(363, 'PT-377', 238, 'CÃ¡rter de aceite', NULL, 377, 0, 1, '2021-10-20 23:30:46', 0, 0),
(364, 'PT-378', 239, 'Chumacera lado transmisiÃ³n', NULL, 378, 0, 1, '2021-10-20 23:30:46', 0, 0),
(365, 'PT-379', 239, 'Chumacera lado libre', NULL, 379, 0, 1, '2021-10-20 23:30:46', 0, 0),
(366, 'PT-380', 240, 'Acople de piÃ±ones con brida', NULL, 380, 0, 1, '2021-10-20 23:30:46', 0, 0),
(367, 'PT-381', 241, 'Rodamiento lado libre', NULL, 381, 0, 1, '2021-10-20 23:30:49', 0, 0),
(368, 'PT-382', 241, 'Rodamiento lado acople', NULL, 382, 0, 1, '2021-10-20 23:30:49', 0, 0),
(369, 'PT-383', 242, 'CÃ¡rter de aceite', NULL, 383, 0, 1, '2021-10-20 23:30:49', 0, 0),
(370, 'PT-384', 243, 'Chumacera lado transmisiÃ³n', NULL, 384, 0, 1, '2021-10-20 23:30:49', 0, 0),
(371, 'PT-385', 243, 'Chumacera lado libre', NULL, 385, 0, 1, '2021-10-20 23:30:49', 0, 0),
(372, 'PT-386', 244, 'Acople de piÃ±ones con brida', NULL, 386, 0, 1, '2021-10-20 23:30:49', 0, 0),
(373, 'PT-387', 245, 'Rodamiento lado libre', NULL, 387, 0, 1, '2021-10-20 23:30:53', 0, 0),
(374, 'PT-388', 245, 'Rodamiento lado acople', NULL, 388, 0, 1, '2021-10-20 23:30:53', 0, 0),
(375, 'PT-389', 246, 'CÃ¡rter de aceite', NULL, 389, 0, 1, '2021-10-20 23:30:53', 0, 0),
(376, 'PT-390', 247, 'Chumacera lado transmisiÃ³n', NULL, 390, 0, 1, '2021-10-20 23:30:53', 0, 0),
(377, 'PT-391', 247, 'Chumacera lado libre', NULL, 391, 0, 1, '2021-10-20 23:30:53', 0, 0),
(378, 'PT-392', 248, 'Acople de piÃ±ones con brida', NULL, 392, 0, 1, '2021-10-20 23:30:53', 0, 0),
(379, 'PT-98', 249, 'Rodamiento lado libre', NULL, 98, 0, 1, '2021-10-21 02:01:02', 0, 0),
(380, 'PT-99', 249, 'Rodamiento lado acople', NULL, 99, 0, 1, '2021-10-21 02:01:02', 0, 0),
(381, 'PT-100', 250, 'Rodamiento lado acople', NULL, 100, 0, 1, '2021-10-21 02:01:02', 0, 0),
(382, 'PT-101', 250, 'Rodamiento lado impulsor', NULL, 101, 0, 1, '2021-10-21 02:01:02', 0, 0),
(383, 'PT-102', 251, 'Rodamiento lado libre', NULL, 102, 0, 1, '2021-10-21 02:01:05', 0, 0),
(384, 'PT-103', 251, 'Rodamiento lado acople', NULL, 103, 0, 1, '2021-10-21 02:01:05', 0, 0),
(385, 'PT-104', 252, 'Rodamiento lado acople', NULL, 104, 0, 1, '2021-10-21 02:01:05', 0, 0),
(386, 'PT-105', 252, 'Rodamiento lado impulsor', NULL, 105, 0, 1, '2021-10-21 02:01:05', 0, 0),
(387, 'PT-106', 253, 'Rodamiento lado libre', NULL, 106, 0, 1, '2021-10-21 02:01:07', 0, 0),
(388, 'PT-107', 253, 'Rodamiento lado acople', NULL, 107, 0, 1, '2021-10-21 02:01:07', 0, 0),
(389, 'PT-108', 254, 'Rodamiento lado acople', NULL, 108, 0, 1, '2021-10-21 02:01:07', 0, 0),
(390, 'PT-109', 254, 'Rodamiento lado impulsor', NULL, 109, 0, 1, '2021-10-21 02:01:08', 0, 0),
(391, 'PT-110', 255, 'Rodamiento lado libre', NULL, 110, 0, 1, '2021-10-21 02:01:53', 0, 0),
(392, 'PT-111', 255, 'Rodamiento lado acople', NULL, 111, 0, 1, '2021-10-21 02:01:53', 0, 0),
(393, 'PT-112', 256, 'Rodamiento lado acople', NULL, 112, 0, 1, '2021-10-21 02:01:53', 0, 0),
(394, 'PT-113', 256, 'Rodamiento lado impulsor', NULL, 113, 0, 1, '2021-10-21 02:01:53', 0, 0),
(395, 'PT-114', 257, 'Rodamiento lado libre', NULL, 114, 0, 1, '2021-10-21 02:01:56', 0, 0),
(396, 'PT-115', 257, 'Rodamiento lado acople', NULL, 115, 0, 1, '2021-10-21 02:01:56', 0, 0),
(397, 'PT-116', 258, 'Rodamiento lado acople', NULL, 116, 0, 1, '2021-10-21 02:01:56', 0, 0),
(398, 'PT-117', 258, 'Rodamiento lado impulsor', NULL, 117, 0, 1, '2021-10-21 02:01:56', 0, 0);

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
  `cantidad` float(10,1) NOT NULL DEFAULT '0.0',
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
(1, 1, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(2, 2, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(3, 3, 16, 9, 3, 9, 15, 1, 1, 367, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(5, 4, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(6, 5, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(7, 6, 22, 12, 8, 26, 90, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 300.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(8, 6, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(9, 7, 22, 12, 8, 26, 90, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 300.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(10, 7, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(11, 8, 23, 8, 5, 26, 20, 15, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(12, 9, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(13, 10, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(14, 11, 22, 12, 8, 26, 90, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 300.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(15, 11, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(16, 12, 22, 12, 8, 26, 90, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 300.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(17, 12, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(18, 13, 23, 8, 5, 26, 10, 2, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(19, 14, 23, 8, 5, 26, 30, 18, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 36.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(20, 15, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(21, 16, 23, 8, 11, 28, 5, 1, 2, 386, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(22, 17, 15, 9, 3, 6, 5, 2, 3, 365, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(23, 18, 15, 9, 3, 6, 5, 2, 3, 365, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(24, 19, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(25, 20, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(26, 21, 15, 9, 3, 6, 5, 1, 3, 366, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.7, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(27, 22, 15, 9, 3, 6, 5, 1, 3, 366, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.7, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(28, 23, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(29, 24, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(30, 25, 24, 9, 5, 28, 5, 1, 4, 375, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 125.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(31, 26, 24, 9, 5, 28, 5, 1, 4, 375, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 125.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(32, 27, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(33, 28, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(34, 29, 15, 9, 3, 6, 5, 1, 3, 365, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(35, 30, 17, 9, 5, 6, 5, 1, 1, 370, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(36, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(37, 32, 16, 9, 5, 9, 5, 1, 3, 372, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(38, 33, 16, 9, 5, 9, 5, 1, 1, 372, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(39, 34, 21, 11, 5, 7, 15, 1, 2, 371, 53, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(40, 35, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(41, 36, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(42, 37, 23, 8, 11, 26, 10, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(43, 38, 23, 8, 11, 26, 10, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(44, 39, 23, 8, 11, 26, 10, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(45, 40, 23, 8, 11, 26, 10, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(46, 41, 23, 8, 11, 26, 10, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(47, 42, 23, 8, 11, 26, 10, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(48, 43, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(49, 44, 16, 9, 5, 9, 5, 1, 1, 372, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(50, 45, 23, 8, 11, 26, 10, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(51, 46, 23, 8, 11, 26, 10, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(52, 47, 23, 8, 11, 26, 10, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(53, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(54, 48, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 27.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(55, 49, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 27.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(56, 50, 16, 9, 3, 9, 10, 1, 1, 368, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(57, 51, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1000.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(58, 52, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1800.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(59, 52, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(60, 53, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1800.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(61, 53, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(62, 54, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1600.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(63, 54, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(64, 55, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1600.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(65, 55, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(66, 56, 23, 8, 5, 26, 5, 2, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(67, 57, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1600.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(68, 57, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(69, 58, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1600.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(70, 58, 23, 8, 8, 26, 5, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(71, 59, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1600.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(72, 59, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(73, 60, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1600.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(74, 60, 23, 8, 11, 26, 1, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(75, 61, 22, 12, 8, 26, 120, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(76, 61, 23, 8, 11, 26, 10, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(77, 62, 22, 12, 8, 26, 120, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(78, 62, 23, 8, 11, 26, 10, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(79, 63, 21, 11, 8, 7, 60, 2, 4, 382, 53, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(80, 64, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1600.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(81, 64, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(82, 65, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1600.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(83, 65, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(84, 66, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(85, 67, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(86, 68, 16, 9, 3, 9, 10, 1, 1, 368, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(87, 69, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 800.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(88, 70, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1600.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(89, 70, 23, 8, 11, 26, 10, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(90, 71, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1600.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(91, 71, 23, 8, 11, 26, 10, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(92, 72, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(93, 72, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(94, 73, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(95, 73, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(96, 74, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(97, 74, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(98, 75, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(99, 75, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(100, 76, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(101, 76, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(102, 77, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(103, 77, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(104, 78, 22, 12, 8, 26, 120, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(105, 78, 23, 8, 11, 26, 15, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(106, 79, 22, 12, 8, 26, 120, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(107, 79, 23, 8, 11, 26, 15, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(108, 80, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 150.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(109, 80, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(110, 81, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 450.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(111, 81, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(112, 82, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(113, 83, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(114, 84, 16, 9, 3, 9, 5, 1, 3, 368, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(115, 85, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 800.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(116, 86, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(117, 87, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(118, 87, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(119, 86, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(120, 88, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 250.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(121, 88, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(122, 89, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 250.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(123, 89, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(124, 90, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(125, 90, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(126, 91, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(127, 91, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(128, 92, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(129, 93, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(130, 94, 16, 9, 3, 9, 5, 1, 3, 368, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(131, 95, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 800.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(132, 96, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1600.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(133, 96, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(134, 97, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1600.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(135, 97, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(136, 98, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(137, 98, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(138, 99, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(139, 99, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(140, 100, 16, 9, 7, 9, 30, 1, 3, 378, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(141, 101, 21, 11, 5, 7, 30, 2, 4, 371, 53, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(142, 102, 23, 8, 5, 26, 20, 4, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(143, 103, 16, 9, 7, 9, 20, 1, 3, 378, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(144, 104, 23, 8, 7, 26, 30, 2, 2, 380, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(145, 105, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 400.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(146, 105, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(147, 106, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 400.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(148, 106, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(149, 107, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 400.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(150, 107, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(151, 108, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 400.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(152, 108, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(153, 109, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(154, 109, 23, 8, 8, 26, 5, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(155, 110, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(156, 110, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(157, 111, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(158, 111, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(159, 112, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(160, 112, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(161, 113, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(162, 113, 23, 8, 11, 26, 15, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(163, 114, 22, 12, 8, 26, 120, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(164, 114, 23, 8, 11, 26, 15, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(165, 115, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(166, 116, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(167, 117, 16, 9, 3, 9, 5, 1, 3, 368, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(168, 118, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 800.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(169, 119, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(170, 119, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(171, 120, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(172, 120, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(173, 121, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(174, 121, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(175, 122, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(176, 122, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(177, 123, 22, 12, 8, 26, 80, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(178, 123, 23, 8, 11, 26, 15, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(179, 124, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(180, 124, 23, 8, 11, 26, 15, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(181, 125, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(182, 126, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(183, 127, 16, 9, 3, 9, 5, 1, 3, 368, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(184, 128, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1000.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(185, 129, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1800.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(186, 129, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(187, 130, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1800.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(188, 130, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(189, 131, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(190, 131, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(191, 132, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(192, 132, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(193, 133, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(194, 133, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(195, 134, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(196, 134, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(197, 135, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(198, 135, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(199, 136, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(200, 136, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(201, 137, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(202, 137, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(203, 138, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(204, 138, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(205, 139, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(206, 139, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(207, 140, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(208, 140, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(209, 141, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(210, 142, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(211, 143, 16, 9, 3, 9, 10, 1, 3, 367, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(212, 144, 12, 9, 8, 6, 20, 1, 3, 381, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 7.2, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(213, 145, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 800.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(214, 146, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3000.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(215, 146, 23, 8, 11, 26, 15, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 190.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(216, 147, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3000.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(217, 147, 23, 8, 11, 26, 15, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 190.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(218, 148, 21, 11, 4, 7, 20, 4, 3, 369, 53, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(219, 149, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(220, 150, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(221, 151, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(222, 152, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(223, 153, 16, 9, 7, 9, 15, 1, 3, 377, 46, 'Instalar visor de nivel', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(224, 154, 16, 9, 5, 9, 5, 1, 1, 372, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(225, 155, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(226, 155, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(227, 156, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(228, 156, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(229, 157, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(230, 157, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(231, 158, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(232, 158, 23, 8, 11, 26, 4, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(233, 159, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(234, 160, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(235, 161, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(236, 162, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 800.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL);
INSERT INTO `mec_met` (`id_mec_met`, `id_mecanismos`, `id_metodos`, `id_tareas`, `id_frecuencias`, `id_aplicacion`, `minutos_ejecucion`, `puntos`, `id_unidad_cant`, `id_simbologia`, `cod_lubricante`, `observaciones`, `ultima_fecha_ejec`, `proxima_fecha_ejec`, `horas_acum_ult_prog`, `horas_acum_prox_prog`, `indnivel`, `indnivel_Diametro`, `indnivel_Longitud`, `tuboventeo`, `valvuladrenaje`, `rotulolubaceite`, `indtemp`, `valvulatomamuestra`, `valvulafiltracionaceite`, `grasera`, `tipograsera`, `protectorplastico`, `rotulolubgrasa`, `tapondrenaje`, `cantidad`, `fecha_registro`, `id_usuario`, `id_migracion`, `dias_ult`, `dias_prox`, `id_simbologia2`, `rotulo`, `id_tareas_alto_riesgo`, `ejecutar_en_parada`, `id_procedimiento`) VALUES
(237, 162, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(238, 163, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 800.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(239, 163, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(240, 164, 12, 9, 5, 12, 10, 1, 3, 373, 49, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8000.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(241, 164, 12, 10, 7, 12, 15, 1, 4, 379, 49, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(242, 165, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(243, 166, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(244, 167, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(245, 168, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(246, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(247, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(248, 169, 23, 8, 11, 28, 5, 2, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(249, 170, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 800.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(251, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(252, 35, 23, 8, 11, 26, 5, 2, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(253, 36, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(254, 37, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(255, 38, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(256, 39, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(257, 40, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(258, 41, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(259, 42, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(260, 45, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(261, 46, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(262, 47, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(263, 172, 23, 8, 5, 26, 10, 1, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(265, 173, 23, 8, 5, 26, 10, 1, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(267, 174, 23, 8, 5, 26, 5, 1, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(268, 175, 23, 8, 5, 26, 10, 1, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(269, 176, 23, 8, 5, 26, 10, 1, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(270, 177, 23, 8, 5, 26, 10, 1, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(271, 178, 23, 8, 5, 26, 10, 1, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(272, 179, 23, 8, 5, 26, 10, 1, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(273, 180, 23, 8, 11, 26, 10, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(274, 180, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(275, 181, 23, 8, 5, 26, 10, 1, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(276, 182, 23, 8, 5, 26, 10, 1, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(277, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(278, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(279, 183, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1000.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(280, 184, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1000.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(281, 185, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(282, 186, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(283, 187, 16, 9, 3, 9, 15, 1, 1, 367, 46, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 3.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(284, 188, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(285, 189, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(286, 190, 16, 9, 3, 9, 15, 1, 1, 367, 46, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 3.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(287, 191, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 20.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(288, 192, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 20.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(289, 193, 15, 9, 3, 6, 5, 1, 3, 366, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.7, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(290, 194, 15, 9, 3, 6, 5, 1, 3, 366, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.7, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(291, 195, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 20.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(292, 196, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 20.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(293, 197, 15, 9, 3, 6, 5, 1, 3, 366, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.7, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(294, 198, 15, 9, 3, 6, 5, 1, 3, 366, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.7, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(295, 199, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 20.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(296, 200, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 20.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(297, 201, 15, 9, 3, 6, 5, 1, 3, 366, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.7, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(298, 202, 15, 9, 3, 6, 5, 1, 3, 366, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.7, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(299, 203, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(300, 204, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(301, 205, 24, 9, 5, 28, 5, 1, 4, 375, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 125.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(302, 206, 24, 9, 5, 28, 5, 1, 4, 375, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 125.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(303, 207, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(304, 208, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(305, 209, 24, 9, 5, 28, 5, 1, 4, 375, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 125.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(306, 210, 24, 9, 5, 28, 5, 1, 4, 375, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 125.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(307, 211, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(308, 212, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(309, 213, 24, 9, 5, 28, 5, 1, 4, 375, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 125.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(310, 214, 24, 9, 5, 28, 5, 1, 4, 375, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 125.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(311, 215, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(312, 216, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(313, 217, 22, 12, 8, 26, 90, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 300.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(314, 217, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 12.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(315, 218, 22, 12, 8, 26, 90, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 300.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(316, 218, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 12.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(317, 219, 23, 8, 5, 26, 20, 15, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 30.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(318, 220, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(319, 221, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(320, 222, 22, 12, 8, 26, 90, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 300.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(321, 222, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 12.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(322, 223, 22, 12, 8, 26, 90, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 300.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(323, 223, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 12.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(324, 224, 23, 8, 5, 26, 20, 15, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 30.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(325, 225, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(326, 226, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(327, 227, 22, 12, 8, 26, 90, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 300.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(328, 227, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 12.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(329, 228, 22, 12, 8, 26, 90, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 300.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(330, 228, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 12.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(331, 229, 23, 8, 5, 26, 20, 15, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 30.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(332, 230, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(333, 231, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(334, 232, 22, 12, 8, 26, 90, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 300.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(335, 232, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(336, 233, 22, 12, 8, 26, 90, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 300.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(337, 233, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(338, 234, 23, 8, 5, 26, 10, 2, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 20.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(339, 235, 23, 8, 5, 26, 30, 18, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 36.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(340, 236, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(341, 237, 23, 8, 11, 28, 5, 1, 2, 386, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(342, 238, 15, 9, 3, 6, 5, 2, 3, 365, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.5, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(343, 239, 15, 9, 3, 6, 5, 2, 3, 365, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.5, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(344, 240, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(345, 241, 23, 8, 11, 28, 5, 1, 2, 386, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(346, 242, 15, 9, 3, 6, 5, 2, 3, 365, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.5, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(347, 243, 15, 9, 3, 6, 5, 2, 3, 365, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.5, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(348, 244, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(349, 245, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(350, 246, 15, 9, 3, 6, 5, 1, 3, 365, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.5, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(351, 247, 17, 9, 5, 6, 5, 1, 1, 370, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 40.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(352, 248, 18, 0, 0, 0, 0, 0, 0, 229, 0, '0', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(353, 249, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 800.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(354, 250, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 27.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(355, 251, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 27.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(356, 252, 16, 9, 3, 9, 10, 1, 1, 368, 47, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(357, 253, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1000.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(358, 254, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1800.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(359, 254, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(360, 255, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1800.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(361, 255, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(362, 256, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(363, 256, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(364, 257, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(365, 257, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(366, 258, 23, 8, 5, 26, 5, 2, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 3.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(367, 259, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(368, 259, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(369, 260, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(370, 260, 23, 8, 8, 26, 5, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(371, 261, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(372, 261, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(373, 262, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(374, 262, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(375, 263, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(376, 263, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(377, 264, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(378, 264, 23, 8, 11, 26, 1, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(379, 265, 22, 12, 8, 26, 120, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(380, 265, 23, 8, 11, 26, 10, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 18.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(381, 266, 22, 12, 8, 26, 120, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(382, 266, 23, 8, 11, 26, 10, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 18.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(383, 267, 21, 11, 8, 7, 60, 2, 4, 382, 53, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(384, 268, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 27.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(385, 269, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 27.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(386, 270, 16, 9, 3, 9, 10, 1, 1, 368, 47, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(387, 271, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1000.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(388, 272, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1800.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(389, 272, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(390, 273, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1800.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(391, 273, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(392, 274, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(393, 274, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(394, 275, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(395, 275, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(396, 276, 23, 8, 5, 26, 5, 2, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 3.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(397, 277, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(398, 277, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(399, 278, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(400, 278, 23, 8, 8, 26, 5, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(401, 279, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(402, 279, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(403, 280, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(404, 280, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(405, 281, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(406, 281, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(407, 282, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(408, 282, 23, 8, 11, 26, 1, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(409, 283, 22, 12, 8, 26, 120, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(410, 283, 23, 8, 11, 26, 10, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 18.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(411, 284, 22, 12, 8, 26, 120, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(412, 284, 23, 8, 11, 26, 10, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 18.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(413, 285, 21, 11, 8, 7, 60, 2, 4, 382, 53, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(414, 286, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 27.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(415, 287, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 27.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(416, 288, 16, 9, 3, 9, 10, 1, 1, 368, 47, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(417, 289, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1000.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(418, 290, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1800.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(419, 290, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(420, 291, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1800.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(421, 291, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(422, 292, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(423, 292, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(424, 293, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(425, 293, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(426, 294, 23, 8, 5, 26, 5, 2, 2, 374, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 3.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(427, 295, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(428, 295, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(429, 296, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(430, 296, 23, 8, 8, 26, 5, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(431, 297, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(432, 297, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(433, 298, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(434, 298, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(435, 299, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(436, 299, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(437, 300, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1600.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(438, 300, 23, 8, 11, 26, 1, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 22.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(439, 301, 22, 12, 8, 26, 120, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(440, 301, 23, 8, 11, 26, 10, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 18.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(441, 302, 22, 12, 8, 26, 120, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(442, 302, 23, 8, 11, 26, 10, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 18.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(443, 303, 21, 11, 8, 7, 60, 2, 4, 382, 53, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(444, 304, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(445, 305, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(446, 306, 16, 9, 7, 9, 15, 1, 3, 377, 46, 'Instalar visor de nivel', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 20.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(447, 307, 16, 9, 5, 9, 5, 1, 1, 372, 47, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 5.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(448, 308, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(449, 308, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(450, 309, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(451, 309, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(452, 310, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(453, 310, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(454, 311, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(455, 311, 23, 8, 11, 26, 4, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(456, 312, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1000.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(457, 313, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(458, 314, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(459, 315, 16, 9, 7, 9, 15, 1, 3, 377, 46, 'Instalar visor de nivel', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 20.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(460, 316, 16, 9, 5, 9, 5, 1, 1, 372, 47, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 5.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(461, 317, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(462, 317, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(463, 318, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(464, 318, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(465, 319, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(466, 319, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(467, 320, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(468, 320, 23, 8, 11, 26, 4, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(469, 321, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1000.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(470, 322, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(471, 323, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(472, 324, 16, 9, 7, 9, 15, 1, 3, 377, 46, 'Instalar visor de nivel', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 20.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(473, 325, 16, 9, 5, 9, 5, 1, 1, 372, 47, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 5.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(474, 326, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(475, 326, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(476, 327, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(477, 327, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(478, 328, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(479, 328, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL);
INSERT INTO `mec_met` (`id_mec_met`, `id_mecanismos`, `id_metodos`, `id_tareas`, `id_frecuencias`, `id_aplicacion`, `minutos_ejecucion`, `puntos`, `id_unidad_cant`, `id_simbologia`, `cod_lubricante`, `observaciones`, `ultima_fecha_ejec`, `proxima_fecha_ejec`, `horas_acum_ult_prog`, `horas_acum_prox_prog`, `indnivel`, `indnivel_Diametro`, `indnivel_Longitud`, `tuboventeo`, `valvuladrenaje`, `rotulolubaceite`, `indtemp`, `valvulatomamuestra`, `valvulafiltracionaceite`, `grasera`, `tipograsera`, `protectorplastico`, `rotulolubgrasa`, `tapondrenaje`, `cantidad`, `fecha_registro`, `id_usuario`, `id_migracion`, `dias_ult`, `dias_prox`, `id_simbologia2`, `rotulo`, `id_tareas_alto_riesgo`, `ejecutar_en_parada`, `id_procedimiento`) VALUES
(480, 329, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(481, 329, 23, 8, 11, 26, 4, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(482, 330, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1000.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(483, 331, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(484, 332, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(485, 333, 16, 9, 7, 9, 15, 1, 3, 377, 46, 'Instalar visor de nivel', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 20.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(486, 334, 16, 9, 5, 9, 5, 1, 1, 372, 47, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 5.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(487, 335, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(488, 335, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(489, 336, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(490, 336, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(491, 337, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(492, 337, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(493, 338, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(494, 338, 23, 8, 11, 26, 4, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(495, 339, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1000.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(496, 340, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(497, 341, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(498, 342, 16, 9, 7, 9, 15, 1, 3, 377, 46, 'Instalar visor de nivel', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 20.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(499, 343, 16, 9, 5, 9, 5, 1, 1, 372, 47, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 5.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(500, 344, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(501, 344, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(502, 345, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(503, 345, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(504, 346, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(505, 346, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(506, 347, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(507, 347, 23, 8, 11, 26, 4, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 25.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(508, 348, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1000.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(509, 349, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(510, 350, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(511, 351, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(512, 352, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 800.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(513, 352, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 12.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(514, 353, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 800.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(515, 353, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 12.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(516, 354, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1000.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(517, 355, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(518, 356, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(519, 357, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(520, 358, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 800.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(521, 358, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 12.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(522, 359, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 800.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(523, 359, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 12.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(524, 360, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1000.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(525, 361, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(526, 362, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(527, 363, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(528, 364, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 800.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(529, 364, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 12.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(530, 365, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 800.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(531, 365, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 12.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(532, 366, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1000.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(533, 367, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(534, 368, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(535, 369, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(536, 370, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 800.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(537, 370, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 12.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(538, 371, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 800.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(539, 371, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 12.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(540, 372, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1000.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(541, 373, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(542, 374, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(543, 375, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(544, 376, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 800.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(545, 376, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 12.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(546, 377, 22, 12, 8, 26, 60, 1, 2, 383, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 800.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(547, 377, 23, 8, 11, 26, 5, 1, 2, 385, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 12.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(548, 378, 22, 12, 8, 26, 60, 1, 2, 384, 54, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1000.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(549, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(550, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(551, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(552, 379, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(553, 380, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(554, 381, 24, 9, 5, 28, 5, 1, 4, 375, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 125.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(555, 382, 24, 9, 5, 28, 5, 1, 4, 375, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 125.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(556, 383, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(557, 384, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(558, 385, 24, 9, 5, 28, 5, 1, 4, 375, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 125.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(559, 386, 24, 9, 5, 28, 5, 1, 4, 375, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 125.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(560, 387, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(561, 388, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(562, 389, 24, 9, 5, 28, 5, 1, 4, 375, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 125.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(563, 390, 24, 9, 5, 28, 5, 1, 4, 375, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 125.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(564, 391, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(565, 392, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(566, 393, 24, 9, 5, 28, 5, 1, 4, 375, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 125.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(567, 394, 24, 9, 5, 28, 5, 1, 4, 375, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 125.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(568, 395, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(569, 396, 23, 8, 11, 28, 5, 1, 2, 387, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(570, 397, 24, 9, 5, 28, 5, 1, 4, 375, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 125.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(571, 398, 24, 9, 5, 28, 5, 1, 4, 375, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 125.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(572, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(573, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(574, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(575, 0, 0, 0, 0, 28, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(576, 0, 0, 0, 0, 26, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(577, 0, 0, 0, 0, 27, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(578, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(579, 0, 0, 0, 0, 27, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(580, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(581, 3, 16, 10, 7, 9, 15, 1, 4, 377, 46, '', NULL, '2021-01-01', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(582, 187, 16, 10, 7, 9, 15, 1, 4, 377, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(583, 190, 16, 10, 7, 9, 15, 1, 4, 377, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(584, 30, 17, 10, 7, 6, 15, 1, 4, 376, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(585, 247, 17, 10, 7, 6, 15, 1, 4, 376, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(586, 50, 16, 10, 7, 9, 15, 1, 4, 378, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(587, 252, 16, 10, 7, 9, 15, 1, 4, 378, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(588, 288, 16, 10, 7, 9, 15, 1, 4, 378, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(589, 68, 16, 10, 7, 9, 15, 1, 4, 378, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(590, 84, 16, 10, 7, 9, 15, 1, 4, 378, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(591, 94, 16, 10, 7, 9, 15, 1, 4, 378, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(592, 117, 16, 10, 7, 9, 15, 1, 4, 378, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(593, 127, 16, 10, 7, 9, 15, 1, 4, 378, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(594, 143, 16, 9, 7, 9, 15, 1, 4, 377, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(595, 153, 16, 9, 7, 9, 15, 1, 4, 377, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(596, 154, 16, 10, 7, 9, 15, 1, 4, 378, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(597, 306, 16, 10, 7, 9, 15, 1, 4, 377, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(598, 307, 16, 10, 7, 9, 15, 1, 4, 378, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(599, 315, 16, 10, 7, 9, 15, 1, 4, 377, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(600, 316, 16, 10, 7, 9, 15, 1, 4, 378, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(601, 324, 16, 10, 7, 9, 15, 1, 4, 377, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(602, 325, 16, 10, 7, 9, 15, 1, 4, 378, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(603, 333, 16, 10, 7, 9, 15, 1, 4, 377, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(604, 334, 16, 10, 7, 9, 15, 1, 4, 378, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(605, 342, 16, 10, 7, 9, 15, 1, 4, 377, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(606, 343, 16, 10, 7, 9, 15, 1, 4, 378, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(607, 270, 16, 10, 7, 9, 15, 1, 4, 378, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(608, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(609, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(610, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL);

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

--
-- Volcado de datos para la tabla `ot_detalle`
--

INSERT INTO `ot_detalle` (`id_detalle`, `id_ot`, `id_mecanismos`, `id_metodos`, `id_tareas`, `id_lubricante`, `id_frecuencias`, `codunidad_frec`, `puntos`, `cantidad`, `codunidad_cant`, `cantidad_real`, `codunidad_cant_real`, `fecha_prog`, `fecha_real`, `ejecutado`, `observaciones_prog`, `observaciones_ejec`, `minutos_ejec_prog`, `minutos_ejec_real`, `editado`) VALUES
(1, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0),
(2, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0);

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
(1, 'BIOENERGY', 'cartas_bioenergy', 0, 1, 0);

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
(1, 'SAN PEDRO BIOENERGY', 'SPBE', 1, 1, '2021-10-05 18:04:40', 2, 'San Pedro de Macoris');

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
(1, 1, 'ENFRIAMIENTO', 'ENF', 1, 1, '2021-10-05 18:11:53', 2),
(2, 1, 'CALDERA SIST AIRE', 'CSA', 2, 1, '2021-10-05 18:12:30', 2),
(3, 1, 'CALDERA SIST GASES', 'CSG', 3, 1, '2021-10-05 18:12:49', 2),
(4, 1, 'CALDERA AGUA ALIMENTACIÃ“N', 'CAA', 4, 1, '2021-10-05 18:13:26', 2),
(5, 1, 'CALDERA SIST CONDENSADO', 'CSC', 5, 1, '2021-10-05 18:13:53', 2),
(6, 1, 'CALDERA PARRILLA', 'CPA', 6, 1, '2021-10-05 18:14:37', 2),
(7, 1, 'CALDERA AGUA CRUDA', 'CAC', 7, 1, '2021-10-05 18:14:57', 2),
(8, 1, 'CALDERA AGUA TRATADA', 'CAT', 8, 1, '2021-10-05 18:15:18', 2),
(9, 1, 'CENIZA', 'CEN', 9, 1, '2021-10-05 18:15:33', 2),
(10, 1, 'BAGAZO', 'BAG', 9, 1, '2021-10-05 18:15:48', 2),
(11, 1, 'TURBINA', 'TUR', 10, 1, '2021-10-05 18:16:07', 2);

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
(365, 3, 6, 42, 'Semanal_Amarillo_VERDE CLARO_Circulo_AZUL CLARO_ISO 46.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:08', 2, 1),
(366, 3, 6, 45, 'Semanal_Amarillo_VERDE CLARO_Circulo_ROJO_ISO 68.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:08', 2, 1),
(367, 3, 9, 46, 'Semanal_Amarillo_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:08', 2, 1),
(368, 3, 9, 47, 'Semanal_Amarillo_ROJO_Circulo_GRIS OSCURO_ISO 320.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:08', 2, 1),
(369, 4, 7, 53, 'Quincenal_Azul_NEGRO_Circulo_GRIS OSCURO_ISO 320.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:08', 2, 1),
(370, 5, 6, 42, 'Mensual_Amarillo_VERDE CLARO_Circulo_AZUL CLARO_ISO 46.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:08', 2, 1),
(371, 5, 7, 53, 'Mensual_Azul_NEGRO_Circulo_GRIS OSCURO_ISO 320.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:08', 2, 1),
(372, 5, 9, 47, 'Mensual_Amarillo_ROJO_Circulo_GRIS OSCURO_ISO 320.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:08', 2, 1),
(373, 5, 12, 49, 'Mensual_Amarillo_AMARILLO_Circulo_AZUL CLARO_ISO 46.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:08', 2, 1),
(374, 5, 26, 43, 'Mensual_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:08', 2, 1),
(375, 5, 28, 50, 'Mensual_Amarillo_GRIS CLARO_Circulo_BLANCO_NLGI 2.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:08', 2, 1),
(376, 7, 6, 42, 'Trimestral_Amarillo_VERDE CLARO_Circulo_AZUL CLARO_ISO 46.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:08', 2, 1),
(377, 7, 9, 46, 'Trimestral_Amarillo_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:08', 2, 1),
(378, 7, 9, 47, 'Trimestral_Amarillo_ROJO_Circulo_GRIS OSCURO_ISO 320.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:08', 2, 1),
(379, 7, 12, 49, 'Trimestral_Amarillo_AMARILLO_Circulo_AZUL CLARO_ISO 46.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:08', 2, 1),
(380, 7, 26, 43, 'Trimestral_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:08', 2, 1),
(381, 8, 6, 42, 'Semestral_Amarillo_VERDE CLARO_Circulo_AZUL CLARO_ISO 46.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:08', 2, 1),
(382, 8, 7, 53, 'Semestral_Azul_NEGRO_Circulo_GRIS OSCURO_ISO 320.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:09', 2, 1),
(383, 8, 26, 43, 'Semestral_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:09', 2, 1),
(384, 8, 26, 54, 'Semestral_Amarillo_MORADO CLARO_Circulo_ROJO_NLGI 1.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:09', 2, 1),
(385, 11, 26, 43, 'Predictiva_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:09', 2, 1),
(386, 11, 28, 43, 'Predictiva_Amarillo_GRIS CLARO_Circulo_BLANCO_NLGI 2.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:09', 2, 1),
(387, 11, 28, 52, 'Predictiva_Amarillo_GRIS CLARO_Circulo_BLANCO_NLGI 2.png', 'BIOENERGY/imagenes/rotulos/', '', '', '2021-10-22 02:26:09', 2, 1);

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
  MODIFY `id_clasificaciones` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT de la tabla `colores`
--
ALTER TABLE `colores`
  MODIFY `id_colores` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `componentes`
--
ALTER TABLE `componentes`
  MODIFY `id_componentes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=259;

--
-- AUTO_INCREMENT de la tabla `empresas`
--
ALTER TABLE `empresas`
  MODIFY `id_empresa` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `equipos`
--
ALTER TABLE `equipos`
  MODIFY `id_equipos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT de la tabla `equipos_imagen`
--
ALTER TABLE `equipos_imagen`
  MODIFY `id_equipo_imagen` int NOT NULL AUTO_INCREMENT COMMENT 'codigo imagen', AUTO_INCREMENT=308;

--
-- AUTO_INCREMENT de la tabla `frecuencias`
--
ALTER TABLE `frecuencias`
  MODIFY `id_frecuencias` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `lubricantes`
--
ALTER TABLE `lubricantes`
  MODIFY `id_lubricantes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT de la tabla `mecanismos`
--
ALTER TABLE `mecanismos`
  MODIFY `id_mecanismos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=399;

--
-- AUTO_INCREMENT de la tabla `mec_met`
--
ALTER TABLE `mec_met`
  MODIFY `id_mec_met` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=611;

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
  MODIFY `id_detalle` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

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
  MODIFY `id_secciones` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `simbologia`
--
ALTER TABLE `simbologia`
  MODIFY `id_simbologia` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=388;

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
