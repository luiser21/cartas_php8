-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 03-02-2025 a las 21:52:08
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
-- Base de datos: `ingenlub_cartas_familia`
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
(1, 'Aceite', 'ACEITE DE AVIACION', 11, '2017-07-28 13:36:02', 2, 1),
(2, 'Aceite', 'ACEITE DE CORTE, MAQUINARIA Y HERRAMIENTAS', 9, '2017-07-28 13:36:02', 2, 1),
(3, 'Aceite', 'ACEITE DE REFRIGERACION', 14, '2017-07-28 13:36:02', 2, 1),
(4, 'Aceite', 'ACEITE DE TRANSFERENCIA DE CALOR', 4, '2017-07-28 13:36:02', 2, 1),
(5, 'Aceite', 'ACEITE DIELECTRICOS', 5, '2017-07-28 13:36:02', 2, 1),
(6, 'Aceite', 'ACEITE HIDRAULICOS', 10, '2017-07-28 13:36:02', 2, 1),
(7, 'Aceite', 'ACEITE PARA CADENAS Y RODAMIENTOS', 8, '2017-07-28 13:36:02', 2, 1),
(8, 'Aceite', 'ACEITE PARA COMPRESORES', 7, '2017-07-28 13:36:02', 2, 1),
(9, 'Aceite', 'ACEITE PARA ENGRANAJES', 6, '2017-07-28 13:36:02', 2, 1),
(10, 'Aceite', 'ACEITE PARA SISTEMAS NEUMATICOS', 16, '2017-07-28 13:36:02', 2, 1),
(11, 'Aceite', 'ACEITE PARA TURBINAS DE GAS', 18, '2017-07-28 13:36:02', 2, 1),
(12, 'Aceite', 'ACEITE PARA TURBINAS DE VAPOR', 3, '2017-07-28 13:36:02', 2, 1),
(13, 'Aceite', 'ACEITE PARA TURBINAS HIDRAULICAS', 13, '2017-07-28 13:36:02', 2, 1),
(14, 'Aceite', 'ACEITE PARA MAQUINAS TEXTILES', 17, '2017-07-28 13:36:02', 2, 1),
(15, 'Aceite', 'ACEITES PARA MOTORES A GAS', 19, '2017-07-28 13:36:02', 2, 1),
(16, 'Aceite', 'BOMBAS DE VACIO', 12, '2017-07-28 13:36:02', 2, 1),
(17, 'Grasa', 'ARCILLA', 20, '2017-07-28 13:36:02', 2, 1),
(18, 'Grasa', 'BARIO', 10, '2017-07-28 13:36:02', 2, 1),
(19, 'Grasa', 'BENTONITA', 3, '2017-07-28 13:36:02', 2, 1),
(20, 'Grasa', 'CALCIO', 4, '2017-07-28 13:36:02', 2, 1),
(21, 'Grasa', 'SULFANATO DE CALCIO', 6, '2017-07-28 13:36:02', 2, 1),
(22, 'Grasa', 'CALCIO/LITIO', 9, '2017-07-28 13:36:02', 2, 1),
(23, 'Grasa', 'COMPLEJO DE ALUMINIO', 17, '2017-07-28 13:36:02', 2, 1),
(24, 'Grasa', 'COMPLEJO DE CALCIO', 11, '2017-07-28 13:36:02', 2, 1),
(25, 'Grasa', 'COMPLEJO DE LITIO', 14, '2017-07-28 13:36:02', 2, 1),
(26, 'Grasa', 'LITIO', 5, '2017-07-28 13:36:02', 2, 1),
(27, 'Grasa', 'LITIO - 12 HIDROXIESTEARICO', 18, '2017-07-28 13:36:02', 2, 1),
(28, 'Grasa', 'POLIUREA', 13, '2017-07-28 13:36:02', 2, 1),
(29, 'Grasa', 'OLEATO DE CALCIO', 8, '2017-07-28 13:36:02', 2, 1),
(30, 'Aceite', 'ACEITE PARA MOTORES COMBUSTION INTERNA', 18, '2017-08-24 05:00:00', 2, 1),
(31, 'Aceite', 'ACEITE DE ENGRANAJES AUTOMOTRICES', 6, '2017-08-24 05:00:00', 2, 1);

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
(3, 'ISO 100', 'ISO 100', 11, 1, '2017-07-27 20:05:41', 2),
(4, 'ISO 100AW', 'ISO 100AW', 11, 1, '2018-04-14 18:05:11', 2),
(5, 'ISO 15', 'ISO 15', 18, 1, '2017-07-28 14:02:46', 2),
(6, 'ISO 150', 'ISO 150', 8, 1, '2017-07-27 20:06:54', 2),
(7, 'ISO 320', 'ISO 320', 19, 1, '2017-07-28 14:03:34', 2),
(8, 'SAE 40', 'SAE 40', 11, 1, '2017-07-28 14:03:49', 2),
(9, 'ISO 46', 'ISO 46', 14, 1, '2017-07-27 20:09:15', 2),
(10, 'ISO 68', 'ISO 68', 6, 1, '2017-07-28 14:05:31', 2),
(11, 'NLGI 2', 'NLGI 2', 11, 1, '2017-07-27 20:10:33', 2),
(12, 'SAE 15W40', 'SAE 15W40', 4, 1, '2017-07-27 20:11:04', 2),
(13, 'N/A', 'N/A', 15, 1, '2017-07-27 05:00:00', 2),
(14, 'NLGI 00', 'NLGI 00', 10, 1, '2018-04-14 05:00:00', 2),
(15, 'ISO 10', 'ISO 10', 20, 1, '2018-04-14 05:00:00', 2),
(16, 'ISO 220', 'ISO 220', 18, 1, '2018-04-14 05:00:00', 2),
(17, 'ISO 32', 'ISO 32', 4, 1, '2018-04-14 05:00:00', 2),
(18, 'ISO 460', 'ISO 460', 17, 1, '2018-04-14 05:00:00', 2),
(19, 'sdsdfsd', 'dff', 5, 1, '2018-05-20 13:54:29', 2),
(20, 'ISO 680 EP1', 'ISO 680', 5, 1, '2018-05-20 13:54:29', 2),
(21, 'NLGI 1 EP1', 'NLGI 1', 6, 1, '0000-00-00 00:00:00', 2);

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
(3, 'AMARILLO', '#ffff00', 1, '2018-02-08 16:55:05', 2),
(4, 'LILA', '#e082ee', 1, '2018-04-13 17:59:02', 2),
(5, 'MORADO CLARO', '#e100e1', 1, '2018-04-13 17:59:20', 2),
(6, 'ROJO', '#ff0000', 1, '2017-07-27 20:01:57', 2),
(7, 'AZUL REY', '#0000ff', 1, '2017-07-28 13:06:15', 2),
(8, 'NEGRO', '#000000', 1, '2017-07-27 20:02:10', 2),
(9, 'NARANJA', '#ff8000', 1, '2017-07-28 13:08:13', 2),
(10, 'VERDE CLARO', '#00ff80', 1, '2017-07-28 13:06:33', 2),
(11, 'BLANCO', '#ffffff', 1, '2018-04-13 17:59:33', 2),
(12, 'ROSADO', '#ff80c0', 1, '2017-07-28 13:11:13', 2),
(13, 'GRIS CLARO', '#c0c0c0', 1, '2017-07-28 13:07:28', 2),
(14, 'AZUL CLARO', '#b3b3ff', 1, '2018-04-13 18:01:58', 2),
(15, 'SIN COLOR', '', 1, '2017-07-27 20:09:43', 2),
(16, 'MORADO OSCURO', '#800080', 1, '0000-00-00 00:00:00', 2),
(17, 'VERDE OSCURO', '#008000', 1, '0000-00-00 00:00:00', 2),
(18, 'AZUL OSCURO', '#0054a8', 1, '2018-04-13 18:02:15', 2),
(19, 'GRIS OSCURO', '#808080', 1, '2018-04-13 18:02:26', 2),
(20, 'MARRON', '#804000', 1, '2018-04-13 18:02:37', 2),
(21, 'PIEL', '#ffd7ae', 1, '2018-06-11 22:05:12', 2);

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
(1, 1, 'Motor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(2, 1, 'Eje polea conducida', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(3, 2, 'Motor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(4, 2, 'Rodillos alimentadores', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(5, 2, 'Rotor', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(6, 3, 'Bomba', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(7, 4, 'Motor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(8, 4, 'Eje transmision', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(9, 5, 'Motor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(10, 6, 'Motor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(11, 6, 'Eje transmision', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(12, 7, 'Motor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(13, 7, 'Eje transmision', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(14, 8, 'Motor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(15, 9, 'Motor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(16, 10, 'Motor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(17, 10, 'Eje transmision', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(18, 11, 'Motor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(19, 11, 'Eje transmision', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(20, 12, 'Motor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(21, 13, 'Motorreductor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(22, 13, 'Eje tambor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(23, 14, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(24, 14, 'Reductor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(25, 14, 'Eje portabobina', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(26, 15, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(27, 15, 'Reductor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(28, 15, 'Eje portabobina', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(29, 16, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(30, 16, 'Poleas dentadas', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(31, 17, 'Eje poleas entrada transmision', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(32, 17, 'Eje polea conducida primera etapa transmision', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(33, 17, 'Cardan', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(34, 17, 'Caja angular', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(35, 17, 'Eje polea conductora segunda etapa transmision', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(36, 17, 'Eje polea conducida segunda etapa transmision', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(37, 17, 'Eje polea conducida terera etapa transmision', 'NN', 7, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(38, 18, 'Motor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(39, 18, 'Cardan', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(40, 19, 'Motor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(41, 19, 'Cardan', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(42, 20, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(43, 20, 'Reductor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(44, 20, 'Rodillo conductor', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(45, 20, 'Rodillo tensor', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(46, 20, 'Rodillo conducido', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(47, 21, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(48, 21, 'Juego de poleas', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(49, 21, 'Cardan', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(50, 21, 'Rodillo superior', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(51, 21, 'Rodillo inferior', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(52, 21, 'Rodillos de entrada', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(53, 22, 'Cardan', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(54, 22, 'Servomotor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(55, 22, 'Rodillo conductor', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(56, 22, 'Rodillo conducido', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(57, 23, 'Cardan de entrada a caja angular', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(58, 23, 'Caja angular', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(59, 23, 'Eje de transmision salida caja angular', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(60, 23, 'Cardan de salida', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(61, 23, 'Rodillo superior', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(62, 23, 'Rodillo inferior', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(63, 24, 'Motor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(64, 24, 'Impulsor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(65, 25, 'Motor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(66, 25, 'Impulsor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(67, 26, 'Cardan entrada', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(68, 26, 'Caja angular', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(69, 26, 'Cardan pequeno', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(70, 26, 'Motorreductor posicionamiento', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(71, 26, 'Rodillo superior', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(72, 26, 'Rodillo inferior', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(73, 27, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(74, 27, 'Reductor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(75, 27, 'Sistema de poleas', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(76, 27, 'Cardan inferior', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(77, 27, 'Rodillo Inferior', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(78, 27, 'Cardan superior', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(79, 27, 'Rodillo superior', 'NN', 7, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(80, 28, 'Caja angular', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(81, 28, 'Cardan', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(82, 28, 'Motorreductor posicionamiento', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(83, 28, 'Rodillo superior', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(84, 28, 'Rodillo inferior', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(85, 28, 'Rodillos guias', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(86, 29, 'Eje entrada', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(87, 29, 'Caja angular', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(88, 29, 'Motorreductor posicionamiento', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(89, 30, 'Poleas transmision a cardan', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(90, 30, 'Cardan', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(91, 30, 'Poleas tensoras transmision a tambores', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(92, 30, 'Tambor', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(93, 30, 'Portacuchillas', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(94, 31, 'Cardan entrada', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(95, 31, 'Caja angular', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(96, 31, 'Eje salida a cardan', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(97, 31, 'Cardan', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(98, 31, 'Rodillo superior', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(99, 31, 'Rodillo intermedio', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(100, 31, 'Rodillo inferior', 'NN', 7, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(101, 32, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(102, 32, 'Eje salida a cardan', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(103, 32, 'Cardan', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(104, 32, 'Rodillo conductor banda', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(105, 32, 'Rodillo conducido banda', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(106, 33, 'Cardan entrada', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(107, 33, 'Caja angular', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(108, 33, 'Motorreductor posicionamiento', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(109, 33, 'Eje poleas superiores', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(110, 33, 'Eje polea tensora', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(111, 33, 'Eje polea inferior y engranaje superior', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(112, 33, 'Eje engranaje inferior', 'NN', 7, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(113, 33, 'Cardan superior', 'NN', 8, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(114, 33, 'Cardan inferior', 'NN', 9, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(115, 33, 'Rodillo superior', 'NN', 10, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(116, 33, 'Rodillo inferior', 'NN', 11, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(117, 34, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(118, 34, 'Eje salida a cardan', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(119, 34, 'Cardan', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(120, 34, 'Rodillo conductor banda', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(121, 34, 'Rodillo conducido banda', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(122, 35, 'Caja angular', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(123, 35, 'Motorreductor posicionamiento', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(124, 35, 'Cardan', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(125, 35, 'Sistema de poleas', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(126, 35, 'Tambor', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(127, 35, 'Portacuchillas', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(128, 35, 'Limpiador', 'NN', 7, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(129, 35, 'Rodillos Alimentadores', 'NN', 8, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(130, 36, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(131, 36, 'Reductor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(132, 36, 'Cardan', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(133, 36, 'Rodillo ultrasonido', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(134, 36, 'Rodillos guias', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(135, 37, 'Motor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(136, 37, 'Impulsor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(137, 38, 'Caja angular', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(138, 38, 'Motorreductor posicionamiento', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(139, 38, 'Cardan superior', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(140, 38, 'Eje cardan inferior', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(141, 38, 'Cardan inferior', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(142, 38, 'Rodillo superior', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(143, 38, 'Rodillo inferior', 'NN', 7, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(144, 39, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(145, 39, 'Juego de poleas', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(146, 39, 'Cardan Troquel Corte', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(147, 39, 'Cardan Doblador alas', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(148, 39, 'Rodillo conductor banda superior', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(149, 39, 'Rodillo conducido banda superior', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(150, 39, 'Rodillo conductor banda inferior (B6)', 'NN', 7, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(152, 40, 'Cardan entrada', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(153, 40, 'Caja angular', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(154, 40, 'Motorreductor posicionamiento', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(155, 40, 'Poleas salida caja angular', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(156, 40, 'Cardan salida', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(157, 40, 'Juego de poleas', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(158, 40, 'Tambor', 'NN', 7, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(159, 40, 'Portacuchillas', 'NN', 8, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(160, 41, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(161, 41, 'Reductor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(162, 41, 'Cardan', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(163, 41, 'Rodillos', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(164, 42, 'Motor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(165, 42, 'Impulsor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(166, 43, 'Eje entre cardanes superiores', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(167, 43, 'Eje polea final transm ppal', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(168, 43, 'Eje poleas intermedias', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(169, 43, 'Polea tensora entrada a caja angular', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(170, 43, 'Caja angular', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(171, 43, 'Motorreductor posicionamiento', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(172, 43, 'Cardan inferior vertical', 'NN', 7, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(173, 43, 'Sistema de centrado', 'NN', 8, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(174, 44, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(175, 44, 'Eje polea conducida', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(176, 44, 'Carda transmision a primer y segundo tramo', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(177, 44, 'Caja angular', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(178, 44, 'Eje polea transmision primer tramo', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(179, 44, 'Rodillos primer tramo', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(180, 44, 'Cardan transmision primer tramo', 'NN', 7, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(181, 44, 'Juego de poleas primer tramo', 'NN', 8, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(182, 44, 'Cardan transmision segundo tramo', 'NN', 9, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(183, 44, 'Rodillo conductor Segundo Tramo', 'NN', 10, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(184, 44, 'Eje polea conducida tercer tramo', 'NN', 11, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(185, 44, 'Cardan tercer tramo', 'NN', 12, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(186, 44, 'Rodillos tercer tramo', 'NN', 13, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(187, 45, 'Motor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(188, 45, 'Impulsor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(189, 46, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(190, 46, 'Caja angular', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(191, 46, 'Juego de poleas primer y segundo tramo', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(192, 46, 'Cardan primer tramo', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(193, 46, 'Cardan segundo tramo', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(194, 46, 'Cardan tercer tramo', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(195, 46, 'Juego de poleas transmision a banda de transferencia a dedos de arrastre', 'NN', 7, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(196, 47, 'Eje de poleas transmision desde primer girador', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(197, 47, 'Caja angular', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(198, 47, 'Cardan', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(199, 47, 'Motorreductor posicionamiento', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(201, 49, 'Cardan', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(202, 49, 'Eje polea inferior conductora', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(203, 49, 'Caja angular', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(204, 49, 'Motorreductor posicionamiento', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(205, 49, 'Juego de poleas transmision dedos', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(206, 49, 'Eje polea conducida transmision hacia selle-corte', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(207, 49, 'Eje poleas encoder empacadora', 'NN', 7, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(208, 49, 'Rodillos conductores', 'NN', 8, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(209, 49, 'Rodillos conducidos', 'NN', 9, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(210, 50, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(211, 50, 'Eje polea conducida primera etapa', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(212, 50, 'Eje polea conducida segunda etapa', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(213, 50, 'Cardan', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(214, 50, 'Juego de poleas', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(215, 50, 'Rodillo conductor banda', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(216, 50, 'Rodillos superiores banda', 'NN', 7, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(217, 51, 'Primer eje poleas transmision desde mesa de anclaje', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(218, 51, 'Segundo eje poleas transmision desde mesa de anclaje', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(219, 51, 'Juego de poleas transmision a cardanes', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(220, 51, 'Cardan', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(221, 51, 'Rodillo compresion', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(222, 52, 'Cardan', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(223, 52, 'Rodillo conductor banda', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(224, 52, 'Rodillo conducido banda', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(225, 53, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(226, 53, 'Reductor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(227, 53, 'Cardan', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:09', 2),
(228, 53, 'Rodillo conductor', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(229, 53, 'Rodillos conducidos', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(230, 54, 'Cardan entrada', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(231, 54, 'Caja angular', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(232, 54, 'Motorreductor posicionamiento', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(233, 54, 'Juego poleas', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(234, 54, 'Cardan rodillo superior', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(235, 54, 'Cardan rodillo inferior', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(236, 54, 'Rodillo superior', 'NN', 7, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(237, 54, 'Rodillo inferior', 'NN', 8, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(238, 55, 'Cardan entrada', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(239, 55, 'Caja angular', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(240, 55, 'Eje poleas conducidas', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(241, 55, 'Eje poleas encoder', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(242, 55, 'Cardan salida', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(243, 55, 'Eje levas', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(244, 56, 'Eje de poleas transmision desde mesa antes de Troquel de Selle-Corte', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(245, 56, 'Juego de poleas de entrada', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(246, 56, 'Cardan', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(247, 56, 'Eje inferior juego de poleas de salida', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(248, 56, 'Eje superior juego de poleas de salida', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(249, 56, 'Rodillo conductor', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(250, 56, 'Rodillo conducido', 'NN', 7, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(251, 56, 'Rodillos guias', 'NN', 8, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(252, 57, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(253, 57, 'Rodillos guias', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(254, 57, 'Guias', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(255, 58, 'Servomotor entrada', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(256, 58, 'Reductor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(257, 58, 'Servomotor descarga', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(258, 58, 'Paletas', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(259, 58, 'Sistema lubricacion cilindros', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(260, 58, 'Guias', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(261, 59, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(262, 59, 'Reductor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(263, 59, 'Empujadores', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(264, 60, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(265, 60, 'Reductor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(266, 60, 'Varillas', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(267, 61, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(268, 61, 'Guias', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(269, 62, 'Servomotor carro', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(270, 62, 'Reductor carro', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(271, 62, 'Guias carro', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(272, 62, 'Servomotor brazos de succion', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(273, 62, 'Reductor brazos de succion', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(274, 62, 'Guias brazos de succion', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(275, 62, 'Sistema elevacion brazos', 'NN', 7, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(276, 62, 'Tornillo ajuste abertura carro', 'NN', 8, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(277, 62, 'Cabezas articuladas', 'NN', 9, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(278, 63, 'Motorreductor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(279, 63, 'Transmision', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(280, 64, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(281, 64, 'Cabeza articulada', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(282, 65, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(283, 65, 'Reductor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(284, 65, 'Brazos', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(285, 66, 'Guias', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(286, 67, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(287, 67, 'Reductor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(288, 67, 'Barras de selle', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(289, 68, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(290, 68, 'Reductor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(291, 68, 'Guias', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(292, 69, 'Servomotor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(293, 69, 'Reductor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(294, 69, 'Rodillo conductor', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(295, 69, 'Rodillo conducido', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(296, 69, 'Barras guias', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(297, 70, 'Motor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(298, 71, 'Motorreductor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(299, 71, 'Rodillo conductor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(300, 71, 'Rodillo conducido', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(301, 72, 'Motorreductor', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(302, 72, 'Rodillo conductor', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(303, 72, 'Rodillo conducido', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(304, 73, 'Empacadora', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(305, 73, 'Selle-corte', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(306, 74, 'Alimentador', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(307, 74, 'Mandril derecho', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(308, 74, 'Mandril izquierdo', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(309, 74, 'Rodillos guias', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(310, 74, 'Platina guia', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(311, 75, 'Alimentador', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(312, 75, 'Mandril derecho', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(313, 75, 'Mandril izquierdo', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(314, 75, 'Rodillos guias', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(315, 75, 'Platina guia', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(316, 76, 'Alimentador', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(317, 76, 'Mandril superior derecho', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(318, 76, 'Mandril superior izquierdo', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(319, 76, 'Mandril inferior derecho', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(320, 76, 'Mandril inferior izquierdo', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(321, 76, 'Rodillos guias', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(322, 76, 'Platina guia', 'NN', 7, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(323, 77, 'Alimentador', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(324, 77, 'Mandril derecho', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(325, 77, 'Mandril izquierdo', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(326, 77, 'Rodillos guias', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(327, 77, 'Platina guia', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(328, 78, 'Alimentador', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(329, 78, 'Mandril derecho', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(330, 78, 'Mandril izquierdo', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(331, 78, 'Rodillos guias', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(332, 78, 'Platina guia', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(333, 79, 'Alimentador', 'NN', 1, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(334, 79, 'Mandril superior derecho', 'NN', 2, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(335, 79, 'Mandril superior izquierdo', 'NN', 3, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(336, 79, 'Mandril inferior derecho', 'NN', 4, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(337, 79, 'Mandril inferior izquierdo', 'NN', 5, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(338, 79, 'Rodillos guias', 'NN', 6, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(339, 79, 'Platina guia', 'NN', 7, 'NN', 0, 1, '2018-04-15 19:39:10', 2),
(341, 46, 'Rodillo conductor banda', '0', 8, '0', 60, 1, '2018-06-14 12:46:56', 12),
(342, 46, 'Rodillo conducido banda', '0', 9, '0', 60, 1, '2018-06-14 12:53:19', 12),
(343, 39, 'Rodillo conducido banda inferior (B6)', '0', 151, '0', 60, 1, '2018-06-14 14:55:16', 12);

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
(1, 'FAMILIA', 'MEDELLIN', 'COMERCIAL', 'FAMILIA/imagenes/LOGOS_SOFTWARE_01.jpg', 'FAMILIA/imagenes/LOGOS_SOFTWARE_02.jpg', 1, 1);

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
(1, 1, NULL, 'Transmision Principal', '1', 1, '1', 1, 0, '2018-04-15 19:21:59', 2, 0),
(2, 1, NULL, 'Molino - Rotor', '2', 2, '2', 1, 0, '2018-04-15 19:21:59', 2, 0),
(3, 1, NULL, 'Molino - Sistema humidificador', '3', 3, '3', 1, 0, '2018-04-15 19:21:59', 2, 0),
(4, 1, NULL, 'Molino - Ventilador Alimentacion de Pulpa', '4', 4, '4', 1, 0, '2018-04-15 19:21:59', 2, 0),
(5, 1, NULL, 'Ventilador Trim empacadora', '5', 5, '5', 1, 0, '2018-04-15 19:21:59', 2, 0),
(6, 1, NULL, 'Ventilador vacio Matt-Former', '6', 6, '6', 1, 0, '2018-04-15 19:21:59', 2, 0),
(7, 1, NULL, 'Ventilador vacio Maquina', '7', 7, '7', 1, 0, '2018-04-15 19:21:59', 2, 0),
(8, 1, NULL, 'Ventilador Trim Sublayer', '8', 8, '8', 1, 0, '2018-04-15 19:21:59', 2, 0),
(9, 1, NULL, 'Ventilador Trim Corte Final', '9', 9, '9', 1, 0, '2018-04-15 19:21:59', 2, 0),
(10, 1, NULL, 'Ventilador Vacio Area Matt-Former', '10', 10, '10', 1, 0, '2018-04-15 19:21:59', 2, 0),
(11, 1, NULL, 'Ventilador Vacio Dobladora', '11', 11, '11', 1, 0, '2018-04-15 19:21:59', 2, 0),
(12, 1, NULL, 'Osprey - Ventilador', '12', 12, '12', 1, 0, '2018-04-15 19:21:59', 2, 0),
(13, 1, NULL, 'Osprey - Tambor', '13', 13, '13', 1, 0, '2018-04-15 19:21:59', 2, 0),
(14, 1, NULL, 'Desbobinador de Airlaid - Mandril Inferior', '14', 14, '14', 1, 0, '2018-04-15 19:21:59', 2, 0),
(15, 1, NULL, 'Desbobinador de Airlaid - Mandril Superior', '15', 15, '15', 1, 0, '2018-04-15 19:21:59', 2, 0),
(16, 1, NULL, 'Desbobinador de Airlaid - Rodillos guias', '16', 16, '16', 1, 0, '2018-04-15 19:21:59', 2, 0),
(17, 1, NULL, 'Matt Former - Transmision', '17', 17, '17', 1, 0, '2018-04-15 19:21:59', 2, 0),
(18, 1, NULL, 'Matt Former - Peine', '18', 18, '18', 1, 0, '2018-04-15 19:21:59', 2, 0),
(19, 1, NULL, 'Matt Former - Cepillo', '19', 19, '19', 1, 0, '2018-04-15 19:21:59', 2, 0),
(20, 1, NULL, 'Mesa descarga Nucleo (B1)', '20', 20, '20', 1, 0, '2018-04-15 19:21:59', 2, 0),
(21, 1, NULL, 'Primera Compresion', '21', 21, '21', 1, 0, '2018-04-15 19:21:59', 2, 0),
(22, 1, NULL, 'Mesa entre 1a Compresion y Embossing (B2)', '22', 22, '22', 1, 0, '2018-04-15 19:21:59', 2, 0),
(23, 1, NULL, 'Embossing', '23', 23, '23', 1, 0, '2018-04-15 19:21:59', 2, 0),
(24, 1, NULL, 'Turbina vacio mesas Compresion', '24', 24, '24', 1, 0, '2018-04-15 19:21:59', 2, 0),
(25, 1, NULL, 'Turbina vacio Corte Airlaid', '25', 25, '25', 1, 0, '2018-04-15 19:21:59', 2, 0),
(26, 1, NULL, 'Sistema DOT', '26', 26, '26', 1, 0, '2018-04-15 19:21:59', 2, 0),
(27, 1, NULL, 'Bandas Entrada Byte (B3)', '27', 27, '27', 1, 0, '2018-04-15 19:21:59', 2, 0),
(28, 1, NULL, 'Corte Airlaid', '28', 28, '28', 1, 0, '2018-04-15 19:21:59', 2, 0),
(29, 1, NULL, 'IRTA Sublayer - Alimentacion', '29', 29, '29', 1, 0, '2018-04-15 19:21:59', 2, 0),
(30, 1, NULL, 'IRTA Sublayer - Corte', '30', 30, '30', 1, 0, '2018-04-15 19:21:59', 2, 0),
(31, 1, NULL, 'Byte', '31', 31, '31', 1, 0, '2018-04-15 19:21:59', 2, 0),
(32, 1, NULL, 'Mesa Salida Byte B4', '32', 32, '32', 1, 0, '2018-04-15 19:21:59', 2, 0),
(33, 1, NULL, 'Unidad Laminacion', '33', 33, '33', 1, 0, '2018-04-15 19:21:59', 2, 0),
(34, 1, NULL, 'Mesa Salida Laminacion B5', '34', 34, '34', 1, 0, '2018-04-15 19:21:59', 2, 0),
(35, 1, NULL, 'IRTA Siliconado Central', '35', 35, '35', 1, 0, '2018-04-15 19:21:59', 2, 0),
(36, 1, NULL, 'Ultrasonido', '36', 36, '36', 1, 0, '2018-04-15 19:21:59', 2, 0),
(37, 1, NULL, 'Turbina vacio IRTA Siliconado Central', '37', 37, '37', 1, 0, '2018-04-15 19:21:59', 2, 0),
(38, 1, NULL, 'Sistema Corte Final', '38', 38, '38', 1, 0, '2018-04-15 19:21:59', 2, 0),
(39, 1, NULL, 'Mesa Salida Troquel Corte (B6) y Doblador de Alas', '39', 39, '39', 1, 0, '2018-04-15 19:21:59', 2, 0),
(40, 1, NULL, 'IRTA Siliconado Alas', '40', 40, '40', 1, 0, '2018-04-15 19:21:59', 2, 0),
(41, 1, NULL, 'Yunque Precorte Siliconado Alas', '41', 41, '41', 1, 0, '2018-04-15 19:21:59', 2, 0),
(42, 1, NULL, 'Turbina vacio Corte Siliconado Alas', '42', 42, '42', 1, 0, '2018-04-15 19:21:59', 2, 0),
(43, 1, NULL, 'Primer Girador Toallas', '43', 43, '43', 1, 0, '2018-04-15 19:21:59', 2, 0),
(44, 1, NULL, 'Bandas Mellizas Salida Doblador de Alas B8', '44', 44, '44', 1, 0, '2018-04-15 19:21:59', 2, 0),
(45, 1, NULL, 'Turbina vacio Primer y Segundo Girador', '45', 45, '45', 1, 0, '2018-04-15 19:21:59', 2, 0),
(46, 1, NULL, 'Bandas Segundo Girador B9', '46', 46, '46', 1, 0, '2018-04-15 19:21:59', 2, 0),
(47, 1, NULL, 'Segundo Girador', '47', 47, '47', 1, 0, '2018-04-15 19:21:59', 2, 0),
(49, 1, NULL, 'Dedos de Arrastre Antes de Anclaje', '49', 49, '49', 1, 0, '2018-04-15 19:21:59', 2, 0),
(50, 1, NULL, 'Mesa de Anclaje', '50', 50, '50', 1, 0, '2018-04-15 19:21:59', 2, 0),
(51, 1, NULL, 'Compresion', '51', 51, '51', 1, 0, '2018-04-15 19:21:59', 2, 0),
(52, 1, NULL, 'Mesa Antes de Troquel de Selle-Corte B10', '52', 52, '52', 1, 0, '2018-04-15 19:21:59', 2, 0),
(53, 1, NULL, 'Doblador de Toalla', '53', 53, '53', 1, 0, '2018-04-15 19:21:59', 2, 0),
(54, 1, NULL, 'Troquel Selle Corte', '54', 54, '54', 1, 0, '2018-04-15 19:21:59', 2, 0),
(55, 1, NULL, 'Levas de Sincronismo de Maquina', '55', 55, '55', 1, 0, '2018-04-15 19:21:59', 2, 0),
(56, 1, NULL, 'Bandas Salida Selle Corte', '56', 56, '56', 1, 0, '2018-04-15 19:21:59', 2, 0),
(57, 1, NULL, 'Stacker - Bandas Inversoras', '57', 57, '57', 1, 0, '2018-04-15 19:21:59', 2, 0),
(58, 1, NULL, 'Stacker - Cadena de Paletas', '58', 58, '58', 1, 0, '2018-04-15 19:21:59', 2, 0),
(59, 1, NULL, 'Stacker - Cadena Empujadores', '59', 59, '59', 1, 0, '2018-04-15 19:21:59', 2, 0),
(60, 1, NULL, 'Empacadora - Conveyor de Varillas', '60', 60, '60', 1, 0, '2018-04-15 19:21:59', 2, 0),
(61, 1, NULL, 'Empacadora - Compresion', '61', 61, '61', 1, 0, '2018-04-15 19:21:59', 2, 0),
(62, 1, NULL, 'Empacadora - Carro Abridor Bolsa', '62', 62, '62', 1, 0, '2018-04-15 19:21:59', 2, 0),
(63, 1, NULL, 'Empacadora - Conveyor Alimentacion Bolsa', '63', 63, '63', 1, 0, '2018-04-15 19:21:59', 2, 0),
(64, 1, NULL, 'Empacadora - Sistema Elevacion Bolsa', '64', 64, '64', 1, 0, '2018-04-15 19:21:59', 2, 0),
(65, 1, NULL, 'Empacadora - Brazos Empujadores', '65', 65, '65', 1, 0, '2018-04-15 19:21:59', 2, 0),
(66, 1, NULL, 'Empacadora - Peine Sostenedor de Bolsa', '66', 66, '66', 1, 0, '2018-04-15 19:21:59', 2, 0),
(67, 1, NULL, 'Empacadora - Barras de Selle', '67', 67, '67', 1, 0, '2018-04-15 19:21:59', 2, 0),
(68, 1, NULL, 'Empacadora - Plegadores (Formadores de Fuelle)', '68', 68, '68', 1, 0, '2018-04-15 19:21:59', 2, 0),
(69, 1, NULL, 'Empacadora - Guiadores de Producto', '69', 69, '69', 1, 0, '2018-04-15 19:21:59', 2, 0),
(70, 1, NULL, 'Empacadora - Aspiracion Restos Empacadora', '70', 70, '70', 1, 0, '2018-04-15 19:21:59', 2, 0),
(71, 1, NULL, 'Conveyor Salida Empacadora - Primer Tramo', '71', 71, '71', 1, 0, '2018-04-15 19:21:59', 2, 0),
(72, 1, NULL, 'Conveyor Salida Empacadora - Segundo Tramo', '72', 72, '72', 1, 0, '2018-04-15 19:21:59', 2, 0),
(73, 1, NULL, 'Sistema neumatico', '73', 73, '73', 1, 0, '2018-04-15 19:21:59', 2, 0),
(74, 1, NULL, 'Desbobinador Siliconado Central', '74', 74, '74', 1, 0, '2018-04-15 19:21:59', 2, 0),
(75, 1, NULL, 'Desbobinador Polietileno', '75', 75, '75', 1, 0, '2018-04-15 19:21:59', 2, 0),
(76, 1, NULL, 'Desbobinador Sublayer', '76', 76, '76', 1, 0, '2018-04-15 19:21:59', 2, 0),
(77, 1, NULL, 'Desbobinador Tela no Tejida', '77', 77, '77', 1, 0, '2018-04-15 19:21:59', 2, 0),
(78, 1, NULL, 'Desbobinador Polietileno Perforado', '78', 78, '78', 1, 0, '2018-04-15 19:21:59', 2, 0),
(79, 1, NULL, 'Desbobinador SoloWrap', '79', 79, '79', 1, 0, '2018-04-15 19:21:59', 2, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `equipos_imagen`
--

CREATE TABLE `equipos_imagen` (
  `id_equipo_imagen` int NOT NULL COMMENT 'codigo imagen',
  `description` varchar(100) NOT NULL DEFAULT '' COMMENT 'descripcion',
  `file` varchar(100) NOT NULL DEFAULT '' COMMENT 'ruta archivo',
  `id_equipos` int NOT NULL,
  `orden` smallint NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `equipos_imagen`
--

INSERT INTO `equipos_imagen` (`id_equipo_imagen`, `description`, `file`, `id_equipos`, `orden`) VALUES
(6, 'FAMILIA/', 'maquina03ventiladorvaciodobladora.jpg', 11, 0),
(8, 'FAMILIA/', 'maquina04ospreyventilador.jpg', 12, 0),
(10, 'FAMILIA/', 'maquina05ospreytambor.jpg', 13, 0),
(12, 'FAMILIA/', 'maquina06desbobinadordeairlaidmandrilinferior.jpg', 14, 0),
(14, 'FAMILIA/', 'maquina07desbobinadordeairlaidmandrilsuperior.jpg', 15, 0),
(16, 'FAMILIA/', 'maquina08desbobinadordeairlaidrodillosguÃ­as.jpg', 16, 0),
(23, 'FAMILIA/', 'maquina10mattformepeine.jpg', 18, 0),
(25, 'FAMILIA/', 'maquina11mattformercepillo.jpg', 19, 0),
(27, 'FAMILIA/', 'maquina13mesadescarganucleo(b1).jpg', 20, 0),
(29, 'FAMILIA/', 'maquina15mesaentre1acompresionyembossing(b2).jpg', 22, 0),
(31, 'FAMILIA/', 'maquina14primeracompresion.jpg', 21, 0),
(37, 'FAMILIA/', 'maquina18turbinavaciocorteairlaid.jpg', 25, 0),
(42, 'FAMILIA/', 'maquina17turbinavaciomesascompresion.jpg', 24, 0),
(47, 'FAMILIA/', 'maquina18turbinavaciocorteairlaid.jpg', 28, 0),
(49, 'FAMILIA/', 'maquina24irtasublayercorte.jpg', 30, 0),
(51, 'FAMILIA/', 'maquina23molinosistemahumidificador.jpg', 3, 0),
(61, 'FAMILIA/', 'maquina34molinoventiladoralimentaciondepulpa.jpg', 4, 0),
(63, 'FAMILIA/', 'maquina37turbinavaciocortesiliconadoalas.jpg', 42, 0),
(66, 'FAMILIA/', 'maquina40turbinavacioprimerysegundogirador.jpg', 45, 0),
(68, 'FAMILIA/', 'maquina31turbinavacioirtasiliconadocentral.jpg', 37, 0),
(99, 'FAMILIA/', 'maquina43primergiradortoallas2.jpg', 43, 0),
(101, 'FAMILIA/', 'maquina45ventiladortrimempacadora.jpg', 5, 0),
(103, 'FAMILIA/', 'maquina47compresion.jpg', 51, 0),
(111, 'FAMILIA/', 'maquina53stackerbandasinversoras.jpg', 57, 0),
(117, 'FAMILIA/', 'maquina58empacadoracompresion.jpg', 61, 0),
(124, 'FAMILIA/', 'maquina63empacadorapeinesostenedordebolsa.jpg', 66, 0),
(129, 'FAMILIA/', 'maquina65empacadoraplegadores(formadoresdefuelle).jpg', 68, 0),
(131, 'FAMILIA/', 'maquina67ventiladorvaciomaquina.jpg', 7, 0),
(133, 'FAMILIA/', 'maquina68empacadoraaspiracionrestosempacadora.jpg', 70, 0),
(135, 'FAMILIA/', 'maquina70conveyorsalidaempacadorasegundotramo.jpg', 72, 0),
(137, 'FAMILIA/', 'maquina71sistemaneumatico.jpg', 73, 0),
(139, 'FAMILIA/', 'maquina78ventiladortrimsublayer.jpg', 8, 0),
(141, 'FAMILIA/', 'maquina79ventiladortrimcortefinal.jpg', 9, 0),
(143, 'FAMILIA/', 'maquina02ventiladorvacioÃreamattformer.jpg', 10, 0),
(145, 'FAMILIA/', 'maquina56ventiladorvaciomattformer(1).jpg', 6, 0),
(182, 'FAMILIA/', 'maquina61empacadorasistemaelevacionbolsa(1).jpg', 64, 0),
(254, 'FAMILIA/', 'diapositiva1.jpg', 79, 0),
(255, 'FAMILIA/', 'diapositiva2.jpg', 79, 0),
(256, 'FAMILIA/', 'diapositiva3.jpg', 79, 0),
(257, 'FAMILIA/', 'diapositiva4.jpg', 79, 0),
(258, 'FAMILIA/', 'diapositiva5.jpg', 79, 0),
(259, 'FAMILIA/', 'diapositiva6.jpg', 79, 0),
(260, 'FAMILIA/', 'diapositiva7.jpg', 79, 0),
(262, 'FAMILIA/', 'transmisionprincipal.jpg', 1, 0),
(267, 'FAMILIA/', 'molinorotor(1).jpg', 2, 0),
(268, 'FAMILIA/', 'molinorotor(2).jpg', 2, 0),
(270, 'FAMILIA/', 'mattformertransmision(1).jpg', 17, 0),
(271, 'FAMILIA/', 'mattformertransmision(2).jpg', 17, 0),
(272, 'FAMILIA/', 'mattformertransmision(3).jpg', 17, 0),
(273, 'FAMILIA/', 'mattformertransmision(4).jpg', 17, 0),
(275, 'FAMILIA/', 'embossing(1).jpg', 23, 0),
(276, 'FAMILIA/', 'embossing(2).jpg', 23, 0),
(277, 'FAMILIA/', 'embossing(3).jpg', 23, 0),
(279, 'FAMILIA/', 'sistemadot(1).jpg', 26, 0),
(280, 'FAMILIA/', 'sistemadot(2).jpg', 26, 0),
(281, 'FAMILIA/', 'sistemadot(3).jpg', 26, 0),
(283, 'FAMILIA/', 'bandasentradabyte(b3)(1).jpg', 27, 0),
(284, 'FAMILIA/', 'bandasentradabyte(b3)(2).jpg', 27, 0),
(285, 'FAMILIA/', 'bandasentradabyte(b3)(3).jpg', 27, 0),
(287, 'FAMILIA/', 'corteairlaid(1).jpg', 28, 0),
(288, 'FAMILIA/', 'corteairlaid(2).jpg', 28, 0),
(289, 'FAMILIA/', 'corteairlaid(3).jpg', 28, 0),
(291, 'FAMILIA/', 'irtasublayeralimentacion(1).jpg', 29, 0),
(292, 'FAMILIA/', 'irtasublayeralimentacion(2).jpg', 29, 0),
(294, 'FAMILIA/', 'byte(1).jpg', 31, 0),
(295, 'FAMILIA/', 'byte(2).jpg', 31, 0),
(296, 'FAMILIA/', 'byte(3).jpg', 31, 0),
(297, 'FAMILIA/', 'byte(4).jpg', 31, 0),
(299, 'FAMILIA/', 'mesasalidabyteb4(1).jpg', 32, 0),
(300, 'FAMILIA/', 'mesasalidabyteb4(2).jpg', 32, 0),
(301, 'FAMILIA/', 'mesasalidabyteb4(3).jpg', 32, 0),
(303, 'FAMILIA/', 'unidadlaminacion(1).jpg', 33, 0),
(304, 'FAMILIA/', 'unidadlaminacion(2).jpg', 33, 0),
(305, 'FAMILIA/', 'unidadlaminacion(3).jpg', 33, 0),
(306, 'FAMILIA/', 'unidadlaminacion(4).jpg', 33, 0),
(307, 'FAMILIA/', 'unidadlaminacion(5).jpg', 33, 0),
(309, 'FAMILIA/', 'mesasalidalaminacionb5(1).jpg', 34, 0),
(310, 'FAMILIA/', 'mesasalidalaminacionb5(2).jpg', 34, 0),
(311, 'FAMILIA/', 'mesasalidalaminacionb5(3).jpg', 34, 0),
(313, 'FAMILIA/', 'ultrasonido(1).jpg', 36, 0),
(314, 'FAMILIA/', 'ultrasonido(2).jpg', 36, 0),
(316, 'FAMILIA/', 'sistemacortefinal(1).jpg', 38, 0),
(317, 'FAMILIA/', 'sistemacortefinal(2).jpg', 38, 0),
(318, 'FAMILIA/', 'sistemacortefinal(3).jpg', 38, 0),
(319, 'FAMILIA/', 'sistemacortefinal(4).jpg', 38, 0),
(321, 'FAMILIA/', 'mesasalidatroquelcorteb6ydobladordealas(1).jpg', 39, 0),
(322, 'FAMILIA/', 'mesasalidatroquelcorteb6ydobladordealas(2).jpg', 39, 0),
(323, 'FAMILIA/', 'mesasalidatroquelcorteb6ydobladordealas(3).jpg', 39, 0),
(324, 'FAMILIA/', 'mesasalidatroquelcorteb6ydobladordealas(4).jpg', 39, 0),
(326, 'FAMILIA/', 'irtasiliconadoalas(1).jpg', 40, 0),
(327, 'FAMILIA/', 'irtasiliconadoalas(2).jpg', 40, 0),
(328, 'FAMILIA/', 'irtasiliconadoalas(3).jpg', 40, 0),
(330, 'FAMILIA/', 'yunqueprecortesiliconadoalas(1).jpg', 41, 0),
(331, 'FAMILIA/', 'yunqueprecortesiliconadoalas(2).jpg', 41, 0),
(333, 'FAMILIA/', 'bandasmellizassalidadobladordealasb8(1).jpg', 44, 0),
(334, 'FAMILIA/', 'bandasmellizassalidadobladordealasb8(2).jpg', 44, 0),
(335, 'FAMILIA/', 'bandasmellizassalidadobladordealasb8(3).jpg', 44, 0),
(336, 'FAMILIA/', 'bandasmellizassalidadobladordealasb8(4).jpg', 44, 0),
(337, 'FAMILIA/', 'bandasmellizassalidadobladordealasb8(5).jpg', 44, 0),
(338, 'FAMILIA/', 'bandasmellizassalidadobladordealasb8(6).jpg', 44, 0),
(340, 'FAMILIA/', 'bandassegundogiradorb9(1).jpg', 46, 0),
(341, 'FAMILIA/', 'bandassegundogiradorb9(2).jpg', 46, 0),
(342, 'FAMILIA/', 'bandassegundogiradorb9(3).jpg', 46, 0),
(343, 'FAMILIA/', 'bandassegundogiradorb9(4).jpg', 46, 0),
(345, 'FAMILIA/', 'segundogirador(1).jpg', 47, 0),
(346, 'FAMILIA/', 'segundogirador(2).jpg', 47, 0),
(348, 'FAMILIA/', 'dedosdearrastreantesdeanclaje(1).jpg', 49, 0),
(349, 'FAMILIA/', 'dedosdearrastreantesdeanclaje(2).jpg', 49, 0),
(350, 'FAMILIA/', 'dedosdearrastreantesdeanclaje(3).jpg', 49, 0),
(351, 'FAMILIA/', 'dedosdearrastreantesdeanclaje(4).jpg', 49, 0),
(353, 'FAMILIA/', 'mesadeanclaje(1).jpg', 50, 0),
(354, 'FAMILIA/', 'mesadeanclaje(2).jpg', 50, 0),
(355, 'FAMILIA/', 'mesadeanclaje(3).jpg', 50, 0),
(357, 'FAMILIA/', 'mesaantesdetroqueldesellecorteb10(1).jpg', 52, 0),
(358, 'FAMILIA/', 'mesaantesdetroqueldesellecorteb10(2).jpg', 52, 0),
(360, 'FAMILIA/', 'dobladordetoalla(1).jpg', 53, 0),
(361, 'FAMILIA/', 'dobladordetoalla(2).jpg', 53, 0),
(363, 'FAMILIA/', 'troquelsellecorte(1).jpg', 54, 0),
(364, 'FAMILIA/', 'troquelsellecorte(2).jpg', 54, 0),
(365, 'FAMILIA/', 'troquelsellecorte(3).jpg', 54, 0),
(366, 'FAMILIA/', 'troquelsellecorte(4).jpg', 54, 0),
(368, 'FAMILIA/', 'levasdesincronsmo(2).jpg', 55, 0),
(369, 'FAMILIA/', 'levasdesincronsmodemaquina(1).jpg', 55, 0),
(371, 'FAMILIA/', 'bandassalidasellecorte(1).jpg', 56, 0),
(372, 'FAMILIA/', 'bandassalidasellecorte(2).jpg', 56, 0),
(373, 'FAMILIA/', 'bandassalidasellecorte(3).jpg', 56, 0),
(375, 'FAMILIA/', 'stackercadenadepaletas(1).jpg', 58, 0),
(376, 'FAMILIA/', 'stackercadenadepaletas(2).jpg', 58, 0),
(377, 'FAMILIA/', 'stackercadenadepaletas(3).jpg', 58, 0),
(385, 'FAMILIA/', 'carroabridorbolsa(1).jpg', 62, 0),
(386, 'FAMILIA/', 'carroabridorbolsa(2).jpg', 62, 0),
(387, 'FAMILIA/', 'carroabridorbolsa(3).jpg', 62, 0),
(392, 'FAMILIA/', 'empacadorabarrasdeselle(1).jpg', 67, 0),
(393, 'FAMILIA/', 'empacadorabarrasdeselle(2).jpg', 67, 0),
(395, 'FAMILIA/', 'empacadoraguiadoresdeproducto(1).jpg', 69, 0),
(396, 'FAMILIA/', 'empacadoraguiadoresdeproducto(2).jpg', 69, 0),
(397, 'FAMILIA/', 'empacadoraguiadoresdeproducto(3).jpg', 69, 0),
(399, 'FAMILIA/', 'conveyorsalidaempacadoraprimertramo(1).jpg', 71, 0),
(400, 'FAMILIA/', 'conveyorsalidaempacadoraprimertramo(2).jpg', 71, 0),
(401, 'FAMILIA/', 'conveyorsalidaempacadoraprimertramo(3).jpg', 71, 0),
(403, 'FAMILIA/', 'desbobinadorsiliconadocentral(4).jpg', 74, 0),
(404, 'FAMILIA/', 'desbobinadorsiliconadocentral(5).jpg', 74, 0),
(405, 'FAMILIA/', 'desbobinadorsiliconadocentral(6).jpg', 74, 0),
(406, 'FAMILIA/', 'desbobinadorsiliconadocentral(7).jpg', 74, 0),
(407, 'FAMILIA/', 'desbobinadorsiliconadocentral(8).jpg', 74, 0),
(409, 'FAMILIA/', 'desbobinadorpolietileno(1).jpg', 75, 0),
(410, 'FAMILIA/', 'desbobinadorpolietileno(2).jpg', 75, 0),
(411, 'FAMILIA/', 'desbobinadorpolietileno(3).jpg', 75, 0),
(412, 'FAMILIA/', 'desbobinadorpolietileno(4).jpg', 75, 0),
(413, 'FAMILIA/', 'desbobinadorpolietileno(5).jpg', 75, 0),
(415, 'FAMILIA/', 'desbobinadorsublayer(1).jpg', 76, 0),
(416, 'FAMILIA/', 'desbobinadorsublayer(2).jpg', 76, 0),
(417, 'FAMILIA/', 'desbobinadorsublayer(3).jpg', 76, 0),
(418, 'FAMILIA/', 'desbobinadorsublayer(4).jpg', 76, 0),
(419, 'FAMILIA/', 'desbobinadorsublayer(5).jpg', 76, 0),
(420, 'FAMILIA/', 'desbobinadorsublayer(6).jpg', 76, 0),
(421, 'FAMILIA/', 'desbobinadorsublayer(7).jpg', 76, 0),
(423, 'FAMILIA/', 'desbobinadortelanotejida(1).jpg', 77, 0),
(424, 'FAMILIA/', 'desbobinadortelanotejida(2).jpg', 77, 0),
(425, 'FAMILIA/', 'desbobinadortelanotejida(3).jpg', 77, 0),
(426, 'FAMILIA/', 'desbobinadortelanotejida(4).jpg', 77, 0),
(427, 'FAMILIA/', 'desbobinadortelanotejida(5).jpg', 77, 0),
(429, 'FAMILIA/', 'desbobinadorpolietilenoperforado(1).jpg', 78, 0),
(430, 'FAMILIA/', 'desbobinadorpolietilenoperforado(2).jpg', 78, 0),
(431, 'FAMILIA/', 'desbobinadorpolietilenoperforado(3).jpg', 78, 0),
(432, 'FAMILIA/', 'desbobinadorpolietilenoperforado(4).jpg', 78, 0),
(433, 'FAMILIA/', 'desbobinadorpolietilenoperforado(5).jpg', 78, 0),
(435, 'FAMILIA/', 'stackercadenaempujadores1.jpg', 59, 0),
(436, 'FAMILIA/', 'stackercadenaempujadores2.jpg', 59, 0),
(438, 'FAMILIA/', 'empacadoraconveyorvarillas1.jpg', 60, 0),
(439, 'FAMILIA/', 'empacadoraconveyorvarillas2.jpg', 60, 0),
(441, 'FAMILIA/', 'empacadoraconveyoralimentacionbolsa1.jpg', 63, 0),
(443, 'FAMILIA/', 'brazosempujadores1.jpg', 65, 0),
(444, 'FAMILIA/', 'brazosempujadores2.jpg', 65, 0);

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
(3, 'Semanal', 5, 'Sem', 'Dias', 7, 1, '2017-10-02 19:04:05', 2),
(4, 'Quincenal', 5, 'Qui', 'Dias', 15, 1, '2017-10-02 19:04:05', 2),
(5, 'Mensual', 5, 'Men', 'Dias', 30, 1, '2017-10-02 19:04:05', 2),
(6, 'Bimestral', 5, 'Bim', 'Dias', 60, 1, '2017-10-02 19:04:05', 2),
(7, 'Trimestral', 5, 'Trim', 'Dias', 90, 1, '2017-10-02 19:04:05', 2),
(8, 'Semestral', 5, 'Semes', 'Dias', 180, 1, '2017-10-02 19:04:05', 2),
(9, 'Anual', 5, 'Anual', 'Dias', 365, 1, '2017-10-02 19:04:05', 2),
(10, 'Bi-anual', 5, 'Bian', 'Dias', 730, 1, '2017-10-02 19:04:05', 2),
(11, 'Predictiva', 7, 'Predic', 'Dias', 0, 1, '2017-10-02 19:04:05', 2),
(12, 'Diario', 5, 'Diario', 'Dias', 1, 1, '2017-10-02 19:04:05', 3),
(13, 'Anual-Predic', 5, 'Anual-Pred', 'Dias', 365, 1, '2017-11-26 14:15:55', 3),
(14, 'Tri-anual', 5, 'Trianual', 'Dias', 1095, 1, '2018-06-11 22:26:58', 2);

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
(2, 'CHAINGUARD HI-LOAD SPRAY', '', 'Mineral', 'Aceite', 'H2', 'ROCOL', 7, 1, '2017-08-05 12:08:36', 2, NULL, NULL),
(3, 'OMALA S2 G', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 9, 1, '2017-08-05 12:08:36', 2, NULL, NULL),
(4, 'OMALA S4 GX', '', 'Sintetico', 'Aceite', 'H2', 'SHELL', 9, 1, '2017-08-08 18:49:49', 2, NULL, NULL),
(5, 'TELLUS OIL', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 10, 1, '2017-08-05 12:08:36', 2, NULL, NULL),
(6, 'ULTRA COOLANT', '', 'Sintetico', 'Aceite', 'H2', 'INGERSOLL RAND', 8, 1, '2017-08-08 18:49:58', 2, NULL, NULL),
(7, 'GADUS S2 V220', '', 'Mineral', 'Grasa', 'H2', 'SHELL', 11, 1, '2017-08-08 18:48:15', 2, NULL, NULL),
(8, 'MOBILUX EP', '', 'Mineral', 'Grasa', 'H2', 'MOBIL', 11, 1, '2017-08-08 18:48:47', 2, NULL, NULL),
(9, 'SAPPHIRE PREMIER', '', 'Sintetico', 'Grasa', 'H2', 'RADCO', 11, 1, '2017-08-08 18:48:51', 2, NULL, NULL),
(10, 'WIRE ROPE DRESSING', '', 'Mineral', 'Grasa', 'H2', 'ROCOL', 14, 1, '2017-08-08 18:49:00', 2, NULL, NULL),
(11, 'LUBRICANTE GRAFITO MOLIBDENO', '', 'Mineral', 'Pelicula solida', 'H2', 'ABG', 9, 1, '2017-08-08 18:59:25', 2, NULL, NULL),
(12, 'Aero HF', '', 'Sintetico', 'Aceite', 'H2', 'Mobil', 5, 1, '2017-08-14 18:57:08', 2, NULL, NULL),
(13, 'Delvac MX', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 12, 1, '2017-08-14 18:57:08', 2, NULL, NULL),
(14, 'DTE 25', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 9, 1, '2017-08-14 18:57:08', 2, NULL, NULL),
(15, 'GRAFITO', '', 'Mineral', 'Pelicula Solida', 'H2', 'Mobil', 17, 1, '2017-08-14 18:57:08', 2, NULL, NULL),
(16, 'DTE Heavy medium', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 10, 1, '2017-08-29 16:26:14', 2, NULL, NULL),
(17, 'Mobilith SHC 220', '', 'Sintetico', 'Grasa', 'H2', 'Mobil', 11, 1, '2017-08-14 18:57:08', 2, NULL, NULL),
(18, 'NanoLub EP PLUS 2', '', 'Mineral', 'Grasa', 'H2', 'Nanotech', 11, 1, '2017-08-29 17:44:45', 2, NULL, NULL),
(19, 'NanoLub Synthetic HT 2', '', 'Mineral', 'Grasa', 'H2', 'Nanotech', 11, 1, '2017-08-29 17:45:24', 2, NULL, NULL),
(20, 'RARUS 427', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 3, 1, '2017-09-06 12:49:27', 2, NULL, NULL),
(21, 'RARUS 428', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 3, 0, '2017-09-06 13:14:58', 2, NULL, NULL),
(22, 'RARUS 429', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 3, 0, '2017-09-06 13:15:11', 2, NULL, NULL),
(23, 'RARUS 430', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 3, 0, '2017-09-06 13:15:18', 2, NULL, NULL),
(24, 'SAE 40', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 8, 1, '2017-08-14 18:57:08', 2, NULL, NULL),
(25, 'SHC 629', '', 'Sintetico', 'Aceite', 'H2', 'Mobil', 6, 1, '2017-08-14 18:57:08', 2, NULL, NULL),
(26, 'SHC 632', '', 'Sintetico', 'Aceite', 'H2', 'Mobil', 7, 1, '2017-08-14 18:57:08', 2, NULL, NULL),
(27, 'SHC Rarus 1025', '', 'Sintetico', 'Aceite', 'H2', 'Mobil', 9, 1, '2017-08-14 18:57:08', 2, NULL, NULL),
(28, 'SHC Rarus 1025', 'Cod', 'Mineral', 'Aceite', 'H2', 'Mobil', 3, 0, '2017-09-06 13:16:01', 2, NULL, NULL),
(29, 'lub prueba', '', 'Mineral', 'Aceite', 'H2', 'mobil', 7, 0, '2017-08-29 01:06:15', 2, NULL, NULL),
(30, 'Lubricante de Pruebas', '', 'Mineral', 'Aceite', 'H2', 'XXX', 6, 1, '2017-08-29 13:16:33', 3, NULL, NULL),
(31, 'Mobilgrease XHP 222', '', 'Mineral', 'Grasa', 'H2', 'Mobil', 11, 1, '2017-08-30 14:56:19', 3, NULL, NULL),
(32, 'Gulf Bio Cables', '', 'Vegetal', 'Grasa', 'H2', 'Gulf', 11, 1, '2017-08-30 14:57:18', 3, NULL, NULL),
(33, 'DTE Medium', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 9, 1, '2017-09-01 12:41:19', 3, NULL, NULL),
(34, 'DTE Heavy', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 3, 1, '2017-09-01 18:25:47', 3, NULL, NULL),
(35, 'DTE 15 EXCEL', '', 'Sintetico', 'Aceite', 'H2', 'Mobil', 5, 1, '2017-12-14 13:34:16', 3, NULL, NULL),
(36, 'GRAFITO MOLIBDENO', '', 'Mineral', 'Pelicula Solida', 'H2', 'CRC', 15, 1, '2018-04-15 16:03:57', 2, NULL, NULL),
(37, 'LUBRICANTE DE CADENAS', '', 'Sintetico', 'Aceite', 'H2', 'CRC', 15, 1, '2018-04-15 16:04:41', 2, NULL, NULL),
(38, 'DTE 24', '', 'Mineral', 'Aceite', 'H2', 'MOBIL', 17, 1, '2018-04-15 16:05:17', 2, NULL, NULL),
(39, 'SHC 630', '', 'Sintetico', 'Aceite', 'H2', 'MOBIL', 16, 1, '2018-04-15 16:06:01', 2, NULL, NULL),
(40, 'GRAFITO MOLIBDENO', '', 'Mineral', 'Pelicula solida', 'H2', 'CRC', 15, 1, '2018-04-15 23:02:49', 2, NULL, NULL),
(41, 'LUBRICANTE DE CADENAS', '', 'Sintetico', 'Aceite', 'H2', 'CRC', 15, 1, '2018-04-15 23:03:20', 2, NULL, NULL),
(42, 'DTE 24', '', 'Mineral', 'Aceite', 'H2', 'MOBIL', 17, 1, '2018-04-15 23:03:43', 2, NULL, NULL),
(43, 'SHC 630', '', 'Sintetico', 'Aceite', 'H2', 'MOBIL', 16, 1, '2018-04-15 23:04:28', 2, NULL, NULL),
(44, 'MOBILITH SHC 100', '', 'Sintetico', 'Grasa', 'H2', 'MOBIL', 11, 1, '2018-04-15 23:07:21', 2, NULL, NULL);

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
  `id_usuario` int NOT NULL,
  `qr` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `mecanismos`
--

INSERT INTO `mecanismos` (`id_mecanismos`, `codigoempresa`, `id_componente`, `descripcion`, `tipos_lub`, `consecutivo`, `tempoperacion`, `activo`, `fecha_registro`, `id_usuario`, `qr`) VALUES
(1, 'NN', 17, 'Chumacera lado ventilador', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(2, 'NN', 17, 'Chumacera lado polea', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(3, 'NN', 16, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(4, 'NN', 19, 'Chumacera lado ventilador', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(5, 'NN', 19, 'Chumacera lado polea', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(6, 'NN', 18, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(7, 'NN', 20, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(8, 'NN', 22, 'Chumacera', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(9, 'NN', 21, 'Deposito de aceite', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(10, 'NN', 25, 'Rodamiento', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(11, 'NN', 24, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(12, 'NN', 23, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(13, 'NN', 28, 'Rodamiento', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(14, 'NN', 27, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(15, 'NN', 26, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(16, 'NN', 30, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(17, 'NN', 29, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(18, 'NN', 34, 'Deposito de aceite', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(19, 'NN', 33, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(20, 'NN', 32, 'Rodamiento lado polea', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(21, 'NN', 32, 'Rodamiento lado cardan', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(22, 'NN', 36, 'Chumacera lado polea conductora', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(23, 'NN', 36, 'Chumacera lado polea conducida', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(24, 'NN', 37, 'Chumacera lado polea', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(25, 'NN', 37, 'Chumacera salida Matt Former', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(26, 'NN', 35, 'Chumacera lado polea', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(27, 'NN', 35, 'Chumacera lado libre', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(28, 'NN', 31, 'Chumacera lado polea', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(29, 'NN', 31, 'Chumacera lado libre', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(30, 'NN', 39, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(31, 'NN', 38, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(32, 'NN', 41, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(33, 'NN', 40, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(34, 'NN', 2, 'Chumacera 1', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(35, 'NN', 2, 'Chumacera 2', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(36, 'NN', 1, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(37, 'NN', 43, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(38, 'NN', 46, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(39, 'NN', 44, 'Chumaceras', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(40, 'NN', 45, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(41, 'NN', 42, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(42, 'NN', 49, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(43, 'NN', 48, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(44, 'NN', 51, 'Chumacera lado operacion', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(45, 'NN', 50, 'Chumacera lado operacion', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(46, 'NN', 52, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(47, 'NN', 47, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(48, 'NN', 53, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(49, 'NN', 56, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(50, 'NN', 55, 'Chumaceras', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(51, 'NN', 54, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(52, 'NN', 58, 'Deposito de aceite', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(53, 'NN', 57, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(54, 'NN', 60, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(55, 'NN', 59, 'Chumacera lado cardan', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(56, 'NN', 59, 'Chumacera lado libre', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(57, 'NN', 62, 'Rodamiento Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(58, 'NN', 62, 'Rodamiento Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(59, 'NN', 61, 'Rodamiento Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(60, 'NN', 61, 'Rodamiento Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(61, 'NN', 64, 'Rodamiento', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(62, 'NN', 63, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(63, 'NN', 66, 'Rodamiento', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(64, 'NN', 65, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(65, 'NN', 68, 'Deposito de aceite', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(66, 'NN', 67, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(67, 'NN', 69, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(68, 'NN', 70, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(69, 'NN', 72, 'Rodamiento Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(70, 'NN', 72, 'Rodamiento Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(71, 'NN', 71, 'Rodamiento Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(72, 'NN', 71, 'Rodamiento Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(73, 'NN', 76, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(74, 'NN', 78, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(75, 'NN', 74, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(76, 'NN', 77, 'Rodamiento Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(77, 'NN', 77, 'Rodamiento Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(78, 'NN', 79, 'Rodamiento Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(79, 'NN', 79, 'Rodamiento Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(80, 'NN', 73, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(81, 'NN', 75, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(82, 'NN', 80, 'Deposito de aceite', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(83, 'NN', 81, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(84, 'NN', 82, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(85, 'NN', 84, 'Rodamiento Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(86, 'NN', 84, 'Rodamiento Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(87, 'NN', 83, 'Rodamiento Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(88, 'NN', 83, 'Rodamiento Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(89, 'NN', 85, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(90, 'NN', 87, 'Deposito de aceite', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(91, 'NN', 86, 'Chumacera Lado Libre', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(92, 'NN', 86, 'Chumacera Lado Poleas', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(93, 'NN', 88, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(94, 'NN', 3, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(95, 'NN', 4, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(96, 'NN', 4, 'Engranajes', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(97, 'NN', 5, 'Chumacera lado transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(98, 'NN', 5, 'Chumacera lado libre', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(99, 'NN', 90, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(100, 'NN', 91, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(101, 'NN', 89, 'Chumaceras', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(102, 'NN', 93, 'Rodamiento Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(103, 'NN', 93, 'Rodamiento Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(104, 'NN', 92, 'Rodamiento Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(105, 'NN', 92, 'Rodamiento Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(106, 'NN', 95, 'Deposito de aceite', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(107, 'NN', 97, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(108, 'NN', 94, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(109, 'NN', 96, 'Chumacera lado libre', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(110, 'NN', 96, 'Chumacera lado polea', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(111, 'NN', 100, 'Rodamiento Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(112, 'NN', 100, 'Rodamiento Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(113, 'NN', 99, 'Rodamiento Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(114, 'NN', 99, 'Rodamiento Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(115, 'NN', 98, 'Rodamiento Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(116, 'NN', 98, 'Rodamiento Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(117, 'NN', 103, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(118, 'NN', 102, 'Chumacera Lado Libre', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(119, 'NN', 102, 'Chumacera Lado Polea', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(120, 'NN', 105, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(121, 'NN', 104, 'Rodamiento Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(122, 'NN', 104, 'Rodamiento Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(123, 'NN', 101, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(124, 'NN', 107, 'Deposito de aceite', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(125, 'NN', 106, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(126, 'NN', 114, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(127, 'NN', 113, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(128, 'NN', 112, 'Rodamiento', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(129, 'NN', 112, 'Engranaje conducido', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(130, 'NN', 111, 'Rodamiento', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(131, 'NN', 111, 'Engranaje conductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(132, 'NN', 110, 'Rodamiento', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(133, 'NN', 109, 'Rodamiento', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(134, 'NN', 108, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(135, 'NN', 116, 'Rodamiento Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(136, 'NN', 116, 'Rodamiento Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(137, 'NN', 115, 'Rodamiento Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(138, 'NN', 115, 'Rodamiento Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(139, 'NN', 119, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(140, 'NN', 118, 'Chumacera Lado Libre', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(141, 'NN', 118, 'Chumacera Lado Polea', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(142, 'NN', 121, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(143, 'NN', 120, 'Chumacera Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(144, 'NN', 120, 'Chumacera Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(145, 'NN', 117, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(146, 'NN', 122, 'Deposito de aceite', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(147, 'NN', 124, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(148, 'NN', 128, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(149, 'NN', 123, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(150, 'NN', 127, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(151, 'NN', 129, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(152, 'NN', 125, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(153, 'NN', 126, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(154, 'NN', 132, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(155, 'NN', 131, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(156, 'NN', 133, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(157, 'NN', 134, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(158, 'NN', 130, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(159, 'NN', 136, 'Rodamiento', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(160, 'NN', 135, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(161, 'NN', 137, 'Deposito de aceite', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(162, 'NN', 141, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(163, 'NN', 139, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(164, 'NN', 140, 'Chumacera Lado Libre', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(165, 'NN', 140, 'Chumacera Lado Polea', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(166, 'NN', 138, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(167, 'NN', 143, 'Rodamiento Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(168, 'NN', 143, 'Rodamiento Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(169, 'NN', 142, 'Rodamiento Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(170, 'NN', 142, 'Rodamiento Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(171, 'NN', 147, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(172, 'NN', 146, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(173, 'NN', 145, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(176, 'NN', 149, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(177, 'NN', 150, 'Chumacera Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(178, 'NN', 150, 'Chumacera Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(179, 'NN', 148, 'Chumacera Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(180, 'NN', 148, 'Chumacera Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(181, 'NN', 144, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(182, 'NN', 6, 'Deposito de aceite', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(183, 'NN', 153, 'Deposito de aceite', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(184, 'NN', 152, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(185, 'NN', 156, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(186, 'NN', 157, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(187, 'NN', 154, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(188, 'NN', 155, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(189, 'NN', 159, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(190, 'NN', 158, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(191, 'NN', 162, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(192, 'NN', 161, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(193, 'NN', 163, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(194, 'NN', 160, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(195, 'NN', 165, 'Rodamiento', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(196, 'NN', 164, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(197, 'NN', 170, 'Deposito de aceite', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(198, 'NN', 172, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(199, 'NN', 166, 'Chumaceras', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(200, 'NN', 167, 'Chumaceras', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(201, 'NN', 168, 'Chumaceras', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(202, 'NN', 171, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(203, 'NN', 169, 'Rodamiento', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(204, 'NN', 173, 'Husillo', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(205, 'NN', 177, 'Deposito de aceite', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(206, 'NN', 176, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(207, 'NN', 185, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(208, 'NN', 180, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(209, 'NN', 182, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(210, 'NN', 175, 'Chumacera Lado Libre', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(211, 'NN', 175, 'Chumacera Lado Polea', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(212, 'NN', 184, 'Rodamiento', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(213, 'NN', 178, 'Chumacera Lado Libre', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(214, 'NN', 178, 'Chumacera Lado Polea', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(215, 'NN', 181, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(216, 'NN', 183, 'Chumacera Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(217, 'NN', 183, 'Chumacera Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(218, 'NN', 179, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(219, 'NN', 186, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(220, 'NN', 174, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(221, 'NN', 188, 'Rodamiento', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(222, 'NN', 187, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(223, 'NN', 190, 'Deposito de aceite', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(224, 'NN', 192, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(225, 'NN', 193, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(226, 'NN', 194, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(227, 'NN', 191, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(228, 'NN', 195, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(229, 'NN', 189, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(230, 'NN', 197, 'Deposito de aceite', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(231, 'NN', 198, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(232, 'NN', 196, 'Chumacera Polea Conducida', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(233, 'NN', 196, 'Chumacera Polea Conductora', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(234, 'NN', 199, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(236, 'NN', 203, 'Deposito de aceite', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(237, 'NN', 201, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(238, 'NN', 206, 'Rodamientos ', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(239, 'NN', 202, 'Chumacera lado polea', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(240, 'NN', 202, 'Chumacera lado libre', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(241, 'NN', 207, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(242, 'NN', 205, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(243, 'NN', 204, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(244, 'NN', 209, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(245, 'NN', 208, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(246, 'NN', 8, 'Chumacera lado polea', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(247, 'NN', 8, 'Chumacera lado ventilador', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(248, 'NN', 7, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(249, 'NN', 213, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(250, 'NN', 211, 'Chumacera lado motor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(251, 'NN', 211, 'Chumacera lado polea', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(252, 'NN', 212, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(253, 'NN', 214, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(254, 'NN', 215, 'Chumacera Lado Transmision', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(255, 'NN', 215, 'Chumacera Lado Operacion', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(256, 'NN', 216, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(257, 'NN', 210, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(258, 'NN', 220, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(259, 'NN', 219, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(260, 'NN', 217, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(261, 'NN', 221, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(262, 'NN', 218, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(263, 'NN', 222, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(264, 'NN', 224, 'Rodamiento Lado Operacion', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(265, 'NN', 224, 'Rodamiento Lado Transmision', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(266, 'NN', 223, 'Chumacera Lado Operacion', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(267, 'NN', 223, 'Chumacera Lado Transmision', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(268, 'NN', 227, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(269, 'NN', 226, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(270, 'NN', 228, 'Chumacera Lado Operacion', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(271, 'NN', 228, 'Chumacera Lado Transmision', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(272, 'NN', 229, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(273, 'NN', 225, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(274, 'NN', 231, 'Deposito de aceite', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(275, 'NN', 230, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(276, 'NN', 235, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(277, 'NN', 234, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(278, 'NN', 233, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(279, 'NN', 232, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(280, 'NN', 237, 'Rodamiento Lado Operacion', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(281, 'NN', 237, 'Rodamiento Lado Transmision', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(282, 'NN', 236, 'Rodamiento Lado Operacion', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(283, 'NN', 236, 'Rodamiento Lado Transmision', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(284, 'NN', 239, 'Deposito de aceite', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(285, 'NN', 238, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(286, 'NN', 242, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(287, 'NN', 243, 'Chumacera', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(288, 'NN', 240, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(289, 'NN', 241, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(290, 'NN', 246, 'Crucetas', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(291, 'NN', 244, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(292, 'NN', 247, 'Chumacera', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(293, 'NN', 248, 'Chumacera', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(294, 'NN', 245, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(295, 'NN', 250, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(296, 'NN', 249, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(297, 'NN', 251, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(298, 'NN', 254, 'Rodamiento lineal', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(299, 'NN', 253, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(300, 'NN', 252, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(301, 'NN', 260, 'Rodamiento lineal', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(302, 'NN', 258, 'Cadena', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(303, 'NN', 256, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(304, 'NN', 257, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(305, 'NN', 255, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(306, 'NN', 259, 'Deposito de aceite', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(307, 'NN', 263, 'Cadena', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(308, 'NN', 263, 'Rodamientos sprokets', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(309, 'NN', 263, 'Rodamientos guias', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(310, 'NN', 262, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(311, 'NN', 261, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(312, 'NN', 9, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(313, 'NN', 265, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(314, 'NN', 264, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(315, 'NN', 266, 'Rodamientos eje sprocket', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(316, 'NN', 266, 'Cadena', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(317, 'NN', 266, 'Tornillos sinfin ajuste altura', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(318, 'NN', 268, 'Rodamiento lineal', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(319, 'NN', 267, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(321, 'NN', 274, 'Rodamiento lineal', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(322, 'NN', 271, 'Rodamiento lineal', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(323, 'NN', 273, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(324, 'NN', 270, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(325, 'NN', 272, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(326, 'NN', 269, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(327, 'NN', 275, 'Pinon-cremallera', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(328, 'NN', 276, 'tornillo sinfin', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(329, 'NN', 278, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(330, 'NN', 278, 'Rodamientos', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(331, 'NN', 279, 'Cadena', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(332, 'NN', 281, 'Rotula', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(333, 'NN', 280, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(334, 'NN', 284, 'Cadena', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(335, 'NN', 284, 'Rodamientos sprokets', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(336, 'NN', 283, 'Deposito de aceite', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(337, 'NN', 282, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(338, 'NN', 285, 'Rodamiento lineal', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(339, 'NN', 288, 'Rotulas barras de nivelacion', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(340, 'NN', 288, 'Rodamiento lineal', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(341, 'NN', 287, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(342, 'NN', 286, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(343, 'NN', 291, 'Rodamiento lineal', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(344, 'NN', 290, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(345, 'NN', 289, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(346, 'NN', 296, 'Buje', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(347, 'NN', 296, 'Rotula', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(348, 'NN', 296, 'Rodamientos', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(349, 'NN', 293, 'Engranajes', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(350, 'NN', 295, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(351, 'NN', 294, 'Chumacera', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(352, 'NN', 294, 'Rodamiento', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(353, 'NN', 292, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(354, 'NN', 11, 'Chumacera lado ventilador', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(355, 'NN', 11, 'Chumacera lado polea', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(356, 'NN', 10, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(357, 'NN', 297, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(358, 'NN', 298, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(359, 'NN', 300, 'Chumacera Lado Operacion', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(360, 'NN', 300, 'Chumacera Lado Transmision', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(361, 'NN', 299, 'Chumacera Lado Operacion', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(362, 'NN', 299, 'Chumacera Lado Transmision', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(363, 'NN', 301, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(364, 'NN', 303, 'Chumacera Lado Operacion', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(365, 'NN', 302, 'Chumacera Lado Operacion', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(366, 'NN', 304, 'Unidad de mantenimiento', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(367, 'NN', 305, 'Unidad de mantenimiento', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(368, 'NN', 306, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(369, 'NN', 306, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(370, 'NN', 306, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(371, 'NN', 306, 'Rodamientos rodillos guias', NULL, 4, 0, 1, '2018-04-15 22:36:00', 2, 0),
(372, 'NN', 307, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(373, 'NN', 307, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(374, 'NN', 307, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(375, 'NN', 308, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(376, 'NN', 308, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(377, 'NN', 308, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(378, 'NN', 310, 'Rodamiento lineal', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(379, 'NN', 309, 'Rodamientos rodillos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(380, 'NN', 309, 'Rotula', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(381, 'NN', 311, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(382, 'NN', 311, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(383, 'NN', 311, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(384, 'NN', 311, 'Rodamientos rodillos guias', NULL, 4, 0, 1, '2018-04-15 22:36:00', 2, 0),
(385, 'NN', 312, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(386, 'NN', 312, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(387, 'NN', 312, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(388, 'NN', 313, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(389, 'NN', 313, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(390, 'NN', 313, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(391, 'NN', 315, 'Rodamiento lineal', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(392, 'NN', 314, 'Rodamientos rodillos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(393, 'NN', 314, 'Rotula', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(394, 'NN', 316, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(395, 'NN', 316, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(396, 'NN', 316, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(397, 'NN', 316, 'Rodamientos rodillos guias', NULL, 4, 0, 1, '2018-04-15 22:36:00', 2, 0),
(398, 'NN', 319, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(399, 'NN', 319, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(400, 'NN', 319, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(401, 'NN', 320, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(402, 'NN', 320, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(403, 'NN', 320, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(404, 'NN', 317, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(405, 'NN', 317, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(406, 'NN', 317, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(407, 'NN', 318, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(408, 'NN', 318, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(409, 'NN', 318, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(410, 'NN', 322, 'Rodamiento lineal', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(411, 'NN', 321, 'Rodamientos rodillos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(412, 'NN', 321, 'Rotula', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(413, 'NN', 323, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(414, 'NN', 323, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(415, 'NN', 323, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(416, 'NN', 323, 'Rodamientos rodillos guias', NULL, 4, 0, 1, '2018-04-15 22:36:00', 2, 0),
(417, 'NN', 324, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(418, 'NN', 324, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(419, 'NN', 324, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(420, 'NN', 325, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(421, 'NN', 325, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(422, 'NN', 325, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(423, 'NN', 327, 'Rodamiento lineal', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(424, 'NN', 326, 'Rodamientos rodillos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(425, 'NN', 326, 'Rotula', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(426, 'NN', 328, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(427, 'NN', 328, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(428, 'NN', 328, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(429, 'NN', 328, 'Rodamientos rodillos guias', NULL, 4, 0, 1, '2018-04-15 22:36:00', 2, 0),
(430, 'NN', 329, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(431, 'NN', 329, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(432, 'NN', 329, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(433, 'NN', 330, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(434, 'NN', 330, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(435, 'NN', 330, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(436, 'NN', 332, 'Rodamiento lineal', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(437, 'NN', 331, 'Rodamientos rodillos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(438, 'NN', 331, 'Rotula', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(439, 'NN', 333, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(440, 'NN', 333, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(441, 'NN', 333, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(442, 'NN', 333, 'Rodamientos rodillos guias', NULL, 4, 0, 1, '2018-04-15 22:36:00', 2, 0),
(443, 'NN', 336, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(444, 'NN', 336, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(445, 'NN', 336, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(446, 'NN', 337, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(447, 'NN', 337, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(448, 'NN', 337, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(449, 'NN', 334, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(450, 'NN', 334, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(451, 'NN', 334, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(452, 'NN', 335, 'Servomotor', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(453, 'NN', 335, 'Reductor', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(454, 'NN', 335, 'Rodamiento eje portabobina', NULL, 3, 0, 1, '2018-04-15 22:36:00', 2, 0),
(455, 'NN', 339, 'Rodamiento lineal', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(456, 'NN', 338, 'Rodamientos rodillos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(457, 'NN', 338, 'Rotula', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(458, 'NN', 13, 'Chumacera lado ventilador', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(459, 'NN', 13, 'Chumacera lado polea', NULL, 2, 0, 1, '2018-04-15 22:36:00', 2, 0),
(460, 'NN', 12, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(461, 'NN', 14, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(462, 'NN', 15, 'Rodamientos', NULL, 1, 0, 1, '2018-04-15 22:36:00', 2, 0),
(463, NULL, 341, 'Chumacera Lado TransmisiÃ³n', NULL, 0, 0, 1, '2018-06-14 12:47:40', 12, 0),
(464, NULL, 341, 'Chumacera Lado OperaciÃ³n', NULL, 0, 0, 1, '2018-06-14 12:49:42', 12, 0),
(465, NULL, 342, 'Rodamientos', NULL, 0, 0, 1, '2018-06-14 12:53:45', 12, 0),
(466, NULL, 0, '', NULL, 0, 0, 1, '2018-06-14 14:52:34', 12, 0),
(467, NULL, 343, 'Rodamientos', NULL, 0, 0, 1, '2018-06-14 14:55:56', 12, 0),
(468, NULL, 0, '', NULL, 0, 0, 1, '2018-06-18 23:30:59', 12, 0),
(469, NULL, 277, 'Rotula', NULL, 0, 0, 1, '2018-06-18 23:33:29', 12, 0),
(470, '1234', 21, 'prueba', NULL, 1234, 0, 1, '2019-05-12 07:59:49', 2, 0);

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
  `horas_acum_ult_prog` int NOT NULL,
  `horas_acum_prox_prog` int NOT NULL,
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
  `rotulo` varchar(200) DEFAULT NULL,
  `id_tareas_alto_riesgo` int DEFAULT NULL,
  `ejecutar_en_parada` varchar(10) DEFAULT 'NO',
  `id_procedimiento` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `mec_met`
--

INSERT INTO `mec_met` (`id_mec_met`, `id_mecanismos`, `id_metodos`, `id_tareas`, `id_frecuencias`, `id_aplicacion`, `minutos_ejecucion`, `puntos`, `id_unidad_cant`, `id_simbologia`, `cod_lubricante`, `observaciones`, `ultima_fecha_ejec`, `proxima_fecha_ejec`, `horas_acum_ult_prog`, `horas_acum_prox_prog`, `indnivel`, `indnivel_Diametro`, `indnivel_Longitud`, `tuboventeo`, `valvuladrenaje`, `rotulolubaceite`, `indtemp`, `valvulatomamuestra`, `valvulafiltracionaceite`, `grasera`, `tipograsera`, `protectorplastico`, `rotulolubgrasa`, `tapondrenaje`, `cantidad`, `fecha_registro`, `id_usuario`, `id_migracion`, `dias_ult`, `dias_prox`, `rotulo`, `id_tareas_alto_riesgo`, `ejecutar_en_parada`, `id_procedimiento`) VALUES
(1, 112, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(2, 111, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(3, 123, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(4, 118, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(5, 119, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(6, 117, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(7, 122, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(8, 121, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(9, 120, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(10, 125, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(11, 124, 16, 9, 5, 9, 8, 1, 1, 142, 43, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(12, 134, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(13, 133, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(14, 356, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(15, 132, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(16, 131, 21, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(17, 130, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(18, 129, 21, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(19, 128, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(20, 127, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(21, 126, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(22, 138, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(23, 137, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(24, 136, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(25, 135, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(26, 145, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(27, 140, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(28, 141, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(29, 139, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(30, 355, 23, 8, 4, 25, 5, 1, 2, 139, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.5, '2018-04-15 18:37:21', 12, 0, 0, 0, NULL, NULL, 'NO', NULL),
(31, 354, 23, 8, 4, 25, 5, 1, 2, 139, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.5, '2018-04-15 18:37:21', 12, 0, 0, 0, NULL, NULL, 'NO', NULL),
(32, 144, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(33, 143, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(34, 142, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(35, 146, 16, 9, 5, 9, 8, 1, 1, 142, 43, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(36, 149, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(37, 147, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(38, 152, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(39, 153, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(40, 150, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(41, 148, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(42, 151, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(43, 460, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(44, 158, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(45, 155, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(46, 154, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(47, 156, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(48, 157, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(49, 160, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(50, 159, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(51, 161, 16, 9, 5, 9, 8, 1, 1, 142, 43, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(52, 166, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(53, 163, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(54, 459, 23, 8, 4, 25, 5, 1, 2, 139, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(55, 458, 23, 8, 4, 25, 5, 1, 2, 139, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(56, 164, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(57, 165, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(58, 162, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(59, 170, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(60, 169, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(61, 168, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(62, 167, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(63, 181, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(64, 173, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(65, 172, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(66, 171, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(67, 180, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(68, 179, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(69, 176, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(70, 461, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(71, 178, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(72, 177, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(75, 184, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(76, 183, 16, 9, 5, 9, 8, 1, 1, 142, 43, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(77, 187, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(78, 188, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(79, 185, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(80, 186, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(81, 190, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(82, 189, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(83, 462, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(84, 194, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(85, 192, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(86, 191, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(87, 193, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(88, 196, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(89, 195, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(90, 199, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(91, 200, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(92, 201, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(93, 203, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(94, 3, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(95, 197, 16, 9, 5, 9, 8, 1, 1, 142, 43, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(96, 202, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(97, 198, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(98, 204, 21, 8, 5, 25, 5, 2, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(99, 220, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(100, 210, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(101, 211, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(102, 206, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(103, 205, 16, 9, 5, 9, 8, 1, 1, 142, 43, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(104, 213, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(105, 214, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(106, 218, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(107, 2, 23, 8, 4, 25, 5, 1, 2, 139, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(108, 1, 23, 8, 4, 25, 5, 1, 2, 139, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(109, 208, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(110, 215, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(111, 209, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(112, 217, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(113, 216, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(114, 212, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(115, 207, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(116, 219, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(117, 222, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(118, 221, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(119, 229, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(120, 6, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(121, 223, 16, 9, 5, 9, 8, 1, 1, 142, 43, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(122, 227, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(123, 224, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(124, 225, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(125, 226, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(126, 228, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(127, 232, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(128, 233, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(129, 230, 16, 9, 5, 9, 8, 1, 1, 142, 43, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(130, 231, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(131, 234, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(132, 5, 23, 8, 4, 25, 5, 1, 2, 139, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(133, 4, 23, 8, 4, 25, 5, 1, 2, 139, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(134, 36, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(136, 237, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(137, 240, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(138, 239, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(139, 236, 16, 9, 5, 9, 8, 1, 1, 142, 43, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(140, 243, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(141, 242, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(142, 238, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(143, 241, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(144, 245, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(145, 244, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(146, 7, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(147, 257, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(148, 250, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(149, 251, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(150, 252, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(151, 249, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(152, 253, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(153, 255, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(154, 254, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(155, 256, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(156, 260, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(157, 262, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(158, 259, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(159, 9, 16, 9, 5, 9, 8, 1, 1, 142, 43, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(160, 258, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(161, 261, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(162, 263, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(163, 266, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(164, 267, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(165, 264, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(166, 265, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(167, 273, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(168, 269, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(169, 268, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(170, 270, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(171, 271, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(172, 272, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(173, 8, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(174, 275, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(175, 274, 16, 9, 5, 9, 8, 1, 1, 142, 43, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(176, 279, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(177, 278, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(178, 277, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(179, 276, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(180, 282, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(181, 283, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(182, 280, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(183, 281, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(184, 285, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(185, 284, 16, 9, 5, 9, 8, 1, 1, 142, 43, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(186, 12, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(187, 288, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(188, 289, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(189, 286, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(190, 286, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(191, 287, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(192, 291, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(193, 294, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(194, 290, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(195, 292, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(196, 293, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(197, 296, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(198, 11, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(199, 295, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(200, 297, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(201, 300, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(202, 299, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(203, 298, 23, 8, 7, 25, 5, 4, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(204, 305, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(205, 303, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(206, 303, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(207, 304, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(208, 302, 21, 11, 5, 7, 8, 1, 4, 140, 41, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, '2018-04-15 18:37:21', 12, 0, 0, 0, NULL, NULL, 'NO', NULL),
(209, 306, 21, 9, 5, 10, 5, 1, 4, 143, 42, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(210, 10, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(211, 301, 21, 13, 5, 25, 5, 2, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(212, 311, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(213, 310, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(214, 307, 21, 11, 5, 7, 8, 1, 4, 140, 41, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(215, 309, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(216, 308, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(217, 314, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(218, 313, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(219, 316, 21, 11, 5, 7, 8, 1, 4, 140, 41, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(220, 315, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(221, 317, 21, 13, 5, 25, 5, 1, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(222, 319, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(223, 318, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(224, 326, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(225, 15, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(226, 324, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(227, 322, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(228, 325, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(229, 323, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(230, 321, 23, 8, 7, 25, 5, 4, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(231, 327, 21, 13, 5, 25, 5, 1, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(232, 328, 21, 13, 5, 25, 5, 1, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(234, 329, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(235, 330, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(236, 331, 21, 11, 5, 7, 8, 1, 4, 140, 41, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(237, 14, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(238, 333, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(239, 332, 21, 13, 5, 25, 5, 1, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(240, 337, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(241, 336, 16, 9, 5, 9, 8, 1, 1, 142, 43, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(242, 334, 21, 11, 5, 7, 8, 1, 4, 140, 41, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(243, 335, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL);
INSERT INTO `mec_met` (`id_mec_met`, `id_mecanismos`, `id_metodos`, `id_tareas`, `id_frecuencias`, `id_aplicacion`, `minutos_ejecucion`, `puntos`, `id_unidad_cant`, `id_simbologia`, `cod_lubricante`, `observaciones`, `ultima_fecha_ejec`, `proxima_fecha_ejec`, `horas_acum_ult_prog`, `horas_acum_prox_prog`, `indnivel`, `indnivel_Diametro`, `indnivel_Longitud`, `tuboventeo`, `valvuladrenaje`, `rotulolubaceite`, `indtemp`, `valvulatomamuestra`, `valvulafiltracionaceite`, `grasera`, `tipograsera`, `protectorplastico`, `rotulolubgrasa`, `tapondrenaje`, `cantidad`, `fecha_registro`, `id_usuario`, `id_migracion`, `dias_ult`, `dias_prox`, `rotulo`, `id_tareas_alto_riesgo`, `ejecutar_en_parada`, `id_procedimiento`) VALUES
(244, 338, 23, 8, 5, 25, 5, 1, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(245, 342, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(246, 341, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(247, 340, 23, 8, 5, 25, 5, 2, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(248, 339, 21, 13, 5, 25, 5, 4, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(249, 345, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(250, 13, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(251, 344, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(252, 343, 23, 8, 5, 25, 5, 2, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(253, 353, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(254, 349, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(255, 351, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(256, 352, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(257, 350, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(258, 346, 21, 13, 5, 25, 5, 2, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(259, 348, 23, 8, 7, 25, 5, 4, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(260, 347, 21, 13, 5, 25, 5, 8, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(261, 357, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(262, 358, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(263, 361, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(264, 362, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(265, 362, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(266, 17, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(267, 34, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(268, 35, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(269, 359, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(270, 360, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(271, 360, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(272, 363, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(273, 365, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(274, 364, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(275, 366, 21, 9, 5, 10, 5, 1, 4, 143, 42, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(276, 367, 21, 9, 5, 10, 5, 1, 4, 143, 42, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(277, 369, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(278, 370, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(279, 371, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(280, 368, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(281, 373, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(282, 374, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(283, 372, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(284, 376, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(285, 377, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(286, 375, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(287, 379, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(288, 380, 21, 13, 5, 25, 5, 1, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(289, 16, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(290, 378, 23, 8, 5, 25, 5, 1, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(291, 382, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(292, 383, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(293, 384, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(294, 381, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(295, 386, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(296, 387, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(297, 385, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(298, 389, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(299, 390, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(300, 388, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(301, 392, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(302, 393, 21, 13, 5, 25, 5, 1, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(303, 391, 23, 8, 5, 25, 5, 1, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(304, 395, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(305, 396, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(306, 397, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(307, 394, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(308, 405, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(309, 406, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(310, 404, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(311, 408, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(312, 409, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(313, 407, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(314, 399, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(315, 400, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(316, 398, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(317, 29, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(318, 28, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(319, 402, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(320, 403, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(321, 401, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(322, 411, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(323, 412, 21, 13, 5, 25, 5, 1, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(324, 410, 23, 8, 5, 25, 5, 1, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(325, 414, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(326, 415, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(327, 416, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(328, 413, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(329, 418, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(330, 419, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(331, 417, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(332, 421, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(333, 422, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(334, 420, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(335, 424, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(336, 425, 21, 13, 5, 25, 5, 1, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(337, 423, 21, 13, 5, 25, 5, 1, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(338, 427, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(339, 428, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(340, 429, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(341, 426, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(342, 431, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(343, 432, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(344, 430, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(345, 21, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(346, 20, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(347, 434, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(348, 435, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(349, 433, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(350, 437, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(351, 438, 21, 13, 5, 25, 5, 1, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(352, 436, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(353, 440, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(354, 441, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(355, 442, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(356, 439, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(357, 450, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(358, 451, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(359, 449, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(360, 453, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(361, 454, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(362, 452, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(363, 444, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(364, 445, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(365, 443, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(366, 447, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(367, 448, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(368, 446, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(369, 456, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(370, 457, 21, 13, 5, 25, 5, 1, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(371, 455, 23, 8, 5, 25, 5, 1, 2, 144, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(372, 19, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(373, 18, 16, 9, 5, 9, 8, 1, 1, 142, 43, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(374, 27, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(375, 26, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(376, 23, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(377, 22, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(378, 24, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(379, 25, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(380, 31, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(381, 30, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:21', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(382, 94, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(383, 33, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(384, 32, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(385, 41, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(386, 37, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(387, 39, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(388, 40, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(389, 38, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(390, 47, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(391, 43, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(392, 42, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(393, 96, 21, 11, 5, 9, 15, 1, 4, 141, 40, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(394, 95, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(395, 45, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(396, 44, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(397, 46, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(398, 48, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(399, 51, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(400, 50, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(401, 49, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(402, 53, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(403, 52, 16, 9, 5, 9, 8, 1, 1, 142, 43, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(404, 55, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(405, 56, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(406, 98, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(407, 97, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(408, 54, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(409, 60, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(410, 59, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(411, 58, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(412, 57, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(413, 62, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(414, 61, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(415, 64, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(416, 63, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(417, 66, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(418, 65, 16, 9, 5, 9, 8, 1, 1, 142, 43, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(419, 67, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(420, 182, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(421, 68, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(422, 72, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(423, 71, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(424, 70, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(425, 69, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(426, 80, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(427, 75, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(428, 81, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(429, 73, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(430, 77, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(431, 76, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(432, 74, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(433, 79, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(434, 78, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(435, 248, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(436, 82, 16, 9, 5, 9, 8, 1, 1, 142, 43, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(437, 83, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(438, 84, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(439, 88, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(440, 87, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(441, 86, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(442, 85, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(443, 89, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(444, 91, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(445, 92, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(446, 90, 16, 9, 5, 9, 8, 1, 1, 142, 43, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(447, 93, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(448, 101, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(449, 246, 23, 8, 4, 25, 5, 1, 2, 139, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(450, 247, 23, 8, 4, 25, 5, 1, 2, 139, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(451, 99, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(452, 100, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(453, 105, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(454, 104, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(455, 103, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(456, 102, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(457, 108, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(458, 106, 16, 9, 5, 9, 8, 1, 1, 142, 43, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(459, 109, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(460, 110, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(461, 107, 23, 8, 7, 25, 5, 2, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(462, 116, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(463, 115, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(464, 114, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(465, 113, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(466, 312, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-04-15 18:37:22', 2, 0, 0, 0, NULL, NULL, 'NO', NULL),
(467, 463, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-06-14 07:48:43', 12, 0, 0, 0, NULL, NULL, 'NO', NULL),
(468, 464, 23, 8, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, '2018-06-14 07:50:12', 12, 0, 0, 0, NULL, NULL, 'NO', NULL),
(469, 465, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-06-14 07:53:50', 12, 0, 0, 0, NULL, NULL, 'NO', NULL),
(470, 467, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, '2018-06-14 09:56:01', 12, 0, 0, 0, NULL, NULL, 'NO', NULL),
(471, 469, 21, 13, 7, 25, 5, 1, 2, 146, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 12, 0, 0, 0, NULL, NULL, 'NO', NULL),
(472, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(473, 302, 15, 16, 7, 7, 60, 1, 2, 145, 15, 'Ver Procedimiento Tratamiento con Aceite Caliente', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 165.0, NULL, 12, 0, 0, 0, NULL, NULL, 'NO', NULL),
(474, 316, 15, 16, 7, 7, 60, 1, 2, 145, 15, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 165.0, NULL, 12, 0, 0, 0, NULL, NULL, 'NO', NULL),
(475, 307, 15, 16, 7, 7, 60, 1, 2, 145, 15, 'Ver Procedimiento Tratamiento con Aceite Caliente', NULL, '2018-11-01', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 165.0, NULL, 12, 0, 0, 0, NULL, NULL, 'NO', NULL),
(476, 331, 15, 16, 7, 7, 60, 1, 2, 145, 15, 'Ver Procedimiento Tratamiento con Aceite Caliente', NULL, '2018-11-01', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 165.0, NULL, 12, 0, 0, 0, NULL, NULL, 'NO', NULL),
(477, 334, 15, 16, 7, 7, 60, 1, 2, 145, 15, 'Ver Procedimiento Tratamiento con Aceite TÃ©rmico', NULL, '2018-11-01', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 165.0, NULL, 12, 0, 0, 0, NULL, NULL, 'NO', NULL),
(478, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(479, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(480, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(481, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, NULL, NULL, 'NO', NULL);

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
(12, 'Preventivo', 1, 'Circulacion', 1, '2017-07-28 10:09:38', 2),
(13, 'Preventivo', 1, 'Gota a gota', 1, '2017-07-28 10:09:38', 2),
(15, 'Preventivo', 1, 'Inmersion', 1, '2017-07-28 10:09:38', 2),
(16, 'Preventivo', 1, 'Salpique', 1, '2017-07-28 10:09:38', 2),
(17, 'Preventivo', 1, 'Salpique y circulacion', 1, '2017-07-28 10:09:38', 2),
(18, 'Preventivo', 1, 'Sellado', 1, '2017-07-01 05:00:00', 2),
(20, 'Preventivo', 1, 'Spray', 1, '2017-08-04 05:00:00', 2),
(21, 'Preventivo', 1, 'A perdida', 1, '2017-08-04 05:00:00', 2),
(22, 'Preventivo', 1, 'Grasa empacada', 1, '2017-08-04 05:00:00', 2),
(23, 'Preventivo', 1, 'Grasera', 1, '2017-08-04 05:00:00', 2);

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
  `lubrimaq` tinyint NOT NULL,
  `activo` tinyint NOT NULL,
  `rutas_dependencia` tinyint DEFAULT '0'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `parametros`
--

INSERT INTO `parametros` (`id_parametro`, `empresa`, `ruta`, `lubrimaq`, `activo`, `rutas_dependencia`) VALUES
(1, 'familia', 'cartas_familia', 1, 1, 0);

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
(1, 'RIONEGRO', 'P1', 1, 1, '2018-04-15 18:44:53', 2, NULL);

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
(1, 1, 'SARA 4', 'S1', 1, 1, '2018-04-15 18:45:14', 2);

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
(139, 4, 25, 44, 'Quincenal_Azul_AZUL CLARO_Circulo_BLANCO_NLGI 2.png', 'FAMILIA/imagenes/rotulos/', '', '', '2018-11-10 01:52:15', 12, 1),
(140, 5, 7, 41, 'Mensual_Azul_NEGRO_Circulo_MARRON_ISO 10.png', 'FAMILIA/imagenes/rotulos/', '', '', '2018-11-10 01:52:15', 12, 1),
(141, 5, 9, 40, 'Mensual_Amarillo_ROJO_Circulo_MARRON_ISO 10.png', 'FAMILIA/imagenes/rotulos/', '', '', '2018-11-10 01:52:15', 12, 1),
(142, 5, 9, 43, 'Mensual_Azul_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'FAMILIA/imagenes/rotulos/', '', '', '2018-11-10 01:52:15', 12, 1),
(143, 5, 10, 42, 'Mensual_Amarillo_MORADO OSCURO_Circulo_LILA_ISO 32.png', 'FAMILIA/imagenes/rotulos/', '', '', '2018-11-10 01:52:15', 12, 1),
(144, 5, 25, 44, 'Mensual_Azul_AZUL CLARO_Circulo_BLANCO_NLGI 2.png', 'FAMILIA/imagenes/rotulos/', '', '', '2018-11-10 01:52:15', 12, 1),
(145, 7, 7, 15, 'Trimestral_Amarillo_NEGRO_Circulo_LILA_ISO 32.png', 'FAMILIA/imagenes/rotulos/', '', '', '2018-11-10 01:52:15', 12, 1),
(146, 7, 25, 44, 'Trimestral_Azul_AZUL CLARO_Circulo_BLANCO_NLGI 2.png', 'FAMILIA/imagenes/rotulos/', '', '', '2018-11-10 01:52:15', 12, 1);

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
(4, 'Aplicar aceite', 1, '2017-07-27 17:52:26', 2),
(5, 'Cambiar aceite', 1, '2017-07-27 17:52:39', 2),
(8, 'Reengrasar', 1, '2017-08-04 13:07:17', 2),
(9, 'Revisar nivel', 1, '2017-07-27 17:53:53', 2),
(10, 'Tomar muestra', 1, '2017-07-27 17:54:26', 2),
(11, 'Aplicar lubricante', 1, '2017-08-04 13:08:06', 2),
(12, 'Cambiar grasa', 1, '2017-08-14 05:00:00', 2),
(13, 'Aplicar grasa', 1, '2017-08-14 05:00:00', 2),
(14, 'Chequear Nivel (Operacion)', 1, '2017-09-01 16:33:33', 3),
(15, 'Revisar estado del aceite', 1, '2018-02-10 11:56:47', 3),
(16, 'Tratamiento con aceite a 60Â°C', 1, '2018-11-09 18:08:07', 12);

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
(0, 'Usuario Final', 1, '2018-05-18 08:31:47', 0),
(1, 'Propietario', 1, '2017-06-19 01:40:29', 0),
(2, 'Administrador', 1, '2018-05-18 08:31:31', 0),
(3, 'Consulta', 1, '2018-05-18 08:31:31', 0);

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
(1, 'Galones', 'Gal', 1, '2017-07-27 19:04:57', 2),
(2, 'Gramos', 'Gr', 1, '2017-07-27 19:05:13', 2),
(3, 'Litros', 'Lt', 1, '2017-08-05 12:19:14', 2),
(4, 'Mililitro', 'Ml', 1, '2017-08-05 05:00:00', 2),
(5, 'Dias', 'Dias', 1, '2017-08-05 05:00:00', 2),
(6, 'Horas', 'Horas', 1, '2017-08-05 05:00:00', 2),
(7, 'Predictiva', 'Predic.', 1, '2017-08-23 05:00:00', 2);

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
(2, NULL, 1, 'amartinezgomez@hotmail.com', 'Agustin', 'Martinez', NULL, NULL, NULL, '2935471bff0bbb6c9fb13f0aa91af74a', NULL, NULL, NULL, 1, 0, '2018-10-22 03:03:42', '', 1),
(12, NULL, 2, 'confiabilidad1@ingenierosdelubricacion.com', 'Alejandro', 'Garcia', NULL, '4514852', NULL, 'e10adc3949ba59abbe56e057f20f883e', NULL, NULL, NULL, 1, 0, '0000-00-00 00:00:00', '', 0);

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
-- Volcado de datos para la tabla `usuarios_parametros`
--

INSERT INTO `usuarios_parametros` (`id_parametro`, `id_usuario`, `lubrimaq`, `duenocliente`) VALUES
(1, 2, 1, 1),
(1, 15, 1, 0),
(1, 12, 1, 0),
(1, 16, 1, 0);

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
  MODIFY `id_clasificaciones` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `colores`
--
ALTER TABLE `colores`
  MODIFY `id_colores` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `componentes`
--
ALTER TABLE `componentes`
  MODIFY `id_componentes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=344;

--
-- AUTO_INCREMENT de la tabla `empresas`
--
ALTER TABLE `empresas`
  MODIFY `id_empresa` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `equipos`
--
ALTER TABLE `equipos`
  MODIFY `id_equipos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=80;

--
-- AUTO_INCREMENT de la tabla `equipos_imagen`
--
ALTER TABLE `equipos_imagen`
  MODIFY `id_equipo_imagen` int NOT NULL AUTO_INCREMENT COMMENT 'codigo imagen', AUTO_INCREMENT=445;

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
  MODIFY `id_mecanismos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=471;

--
-- AUTO_INCREMENT de la tabla `mec_met`
--
ALTER TABLE `mec_met`
  MODIFY `id_mec_met` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=482;

--
-- AUTO_INCREMENT de la tabla `metodos`
--
ALTER TABLE `metodos`
  MODIFY `id_metodos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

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
  MODIFY `id_parametro` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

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
  MODIFY `id_secciones` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `simbologia`
--
ALTER TABLE `simbologia`
  MODIFY `id_simbologia` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=147;

--
-- AUTO_INCREMENT de la tabla `tareas`
--
ALTER TABLE `tareas`
  MODIFY `id_tareas` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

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
  MODIFY `id_usuario` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
