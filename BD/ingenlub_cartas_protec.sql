-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 03-02-2025 a las 21:53:34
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
-- Base de datos: `ingenlub_cartas_protec`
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
(1, 1, 'Unidad de inyeccion', '0', 1, '0', 60, 1, '2021-05-19 16:53:29', 3),
(2, 1, 'Unidad de prensado', '0', 2, '0', 60, 1, '2021-05-19 16:54:07', 3),
(4, 2, 'Unidad de inyeccion', '0', 1, '0', 60, 1, '2021-06-01 02:15:18', 3),
(5, 2, 'Unidad de prensado', '0', 2, '0', 60, 1, '2021-06-01 02:17:38', 3),
(6, 3, 'Unidad de inyeccion', '0', 1, 'Haitian', 60, 1, '2021-06-02 21:31:10', 3),
(7, 3, 'Unidad de prensado', '0', 2, 'Haitian', 60, 1, '2021-06-02 21:32:01', 3),
(8, 3, 'Robot', '0', 3, 'Constant', 60, 1, '2021-06-02 21:33:29', 3),
(36, 4, 'Unidad de inyeccion', '0', 1, 'Haitian', 60, 1, '2021-06-08 17:34:04', 0),
(37, 4, 'Unidad de prensado', '0', 2, 'Haitian', 60, 1, '2021-06-08 17:34:04', 0),
(38, 4, 'Robot', '0', 3, 'Constant', 60, 1, '2021-06-08 17:34:04', 0),
(42, 5, 'Unidad de inyeccion', '0', 1, '0', 60, 1, '2021-06-20 01:16:12', 3),
(43, 5, 'Unidad de prensado', '0', 2, '0', 60, 1, '2021-06-20 01:16:36', 3),
(44, 6, 'Unidad de inyeccion', '0', 1, 'EURO INJ', 60, 1, '2021-06-26 03:06:24', 3),
(45, 6, 'Unidad de prensado', '0', 2, 'EURO INJ', 60, 1, '2021-06-26 03:06:57', 3),
(46, 7, 'Unidad de inyeccion', '0', 1, '0', 60, 1, '2021-08-10 00:51:03', 3),
(47, 7, 'Unidad de prensado', '0', 2, '0', 60, 1, '2021-08-10 00:51:22', 3),
(48, 8, 'Unidad de inyeccion', '0', 1, '0', 60, 1, '2021-08-10 00:51:44', 3),
(49, 8, 'Unidad de prensado', '0', 2, '0', 60, 1, '2021-08-10 00:52:09', 3),
(50, 9, 'Unidad de inyeccion', '0', 1, '0', 60, 1, '2021-08-11 17:53:09', 0),
(51, 9, 'Unidad de prensado', '0', 2, '0', 60, 1, '2021-08-11 17:53:09', 0),
(52, 10, 'Unidad de inyeccion', '0', 1, '0', 60, 1, '2021-08-11 20:52:02', 0),
(53, 10, 'Unidad de prensado', '0', 2, '0', 60, 1, '2021-08-11 20:52:02', 0),
(54, 11, 'Unidad de inyeccion', '0', 1, '0', 60, 1, '2021-08-11 22:05:45', 0),
(55, 11, 'Unidad de prensado', '0', 2, '0', 60, 1, '2021-08-11 22:05:45', 0),
(56, 12, 'Unidad de inyeccion', '0', 1, 'HAITIAN', 60, 1, '2021-08-25 22:03:41', 3),
(57, 13, 'Unidad de inyeccion', '0', 1, 'HAITIAN', 60, 1, '2021-08-25 22:04:01', 3),
(58, 12, 'Unidad de prensado', '0', 2, 'HAITIAN', 60, 1, '2021-08-25 22:04:27', 3),
(59, 13, 'Unidad de prensado', '0', 2, 'HAITIAN', 60, 1, '2021-08-25 22:04:44', 3),
(60, 0, 'Unidad de inyeccion', '0', 1, 'HAITIAN', 60, 1, '2021-08-26 19:40:32', 0),
(61, 0, 'Unidad de prensado', '0', 2, 'HAITIAN', 60, 1, '2021-08-26 19:40:32', 0);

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
(1, 'PROTEC', 'MEDELLIN, ANTIOQUIA', 'FABRICACION CASCOS Y ACCESORIOS', 'PROTEC/imagenes/LOGOILSASJPEG.JPG', 'PROTEC/imagenes/LOGOPROTEC.JPG', 1, 1);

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
(1, 1, '0', 'Inyectora 4', '0', 4, 'PIN-INY-LY04', 1, 0, '2021-05-18 23:52:54', 3, 0),
(2, 1, 'HAITIAN', 'Inyectora 11', '0', 11, 'PIN-INY-HT11', 1, 0, '2021-06-01 02:09:34', 3, 0),
(3, 1, 'HAITIAN', 'Inyectora 9', '0', 9, 'PIN-INY-HT09', 1, 0, '2021-06-02 21:30:14', 3, 0),
(4, 1, 'HAITIAN', 'Inyectora 10', '0', 10, 'PIN-INY-HT10', 1, 0, '2021-06-08 17:33:06', 3, 0),
(5, 1, 'EUROINJ', 'Inyectora 8', '0', 8, 'PIN-INY-LY08', 1, 0, '2021-06-20 01:06:23', 3, 0),
(6, 1, 'EUROINJ', 'Inyectora 1', '0', 1, 'PIN-INY-LY01', 1, 0, '2021-06-26 03:05:37', 3, 0),
(7, 1, 'EUROINJ', 'Inyectora 6', '0', 6, 'PIN-INY-LY06', 1, 0, '2021-08-10 00:43:45', 3, 0),
(8, 1, 'HAITIAN', 'Inyectora 13', '0', 13, 'PIN-INY-HT13', 1, 0, '2021-08-10 00:45:01', 3, 0),
(9, 1, 'EUROINJ', 'Inyectora 7', '0', 7, 'PIN-INY-LY07', 1, 0, '2021-08-11 02:48:17', 3, 0),
(10, 1, 'EUROINJ', 'Inyectora 5', '0', 5, 'PIN-INY-LY05', 1, 0, '2021-08-11 02:58:58', 3, 0),
(11, 1, 'HAITIAN', 'Inyectora 12', '0', 12, 'PIN-INY-HT12', 1, 0, '2021-08-11 03:00:16', 3, 0),
(12, 1, 'HAITIAN', 'Inyectora 14 Y 15', '0', 14, 'JU5500III/4630', 1, 0, '2021-08-25 22:02:35', 3, 0),
(13, 1, 'HAITIAN', 'Inyectora 16', '0', 16, 'MA3200III', 1, 0, '2021-08-25 22:03:08', 3, 0);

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
(33, 'PROTEC/', 'inyectora11.jpg', 2, 0, 700, 500),
(35, 'PROTEC/', 'inyectora11(1).jpg', 2, 0, 700, 500),
(37, 'PROTEC/', 'inyectora11(2).jpg', 2, 0, 700, 500),
(39, 'PROTEC/', 'inyectora11(3).jpg', 2, 0, 700, 500),
(41, 'PROTEC/', 'inyectora11(4).jpg', 2, 0, 700, 500),
(43, 'PROTEC/', 'inyectora11(5).jpg', 2, 0, 700, 500),
(45, 'PROTEC/', 'inyectora11(6).jpg', 2, 0, 700, 500),
(47, 'PROTEC/', 'inyectora4.jpg', 1, 0, 700, 500),
(49, 'PROTEC/', 'inyectora4(1).jpg', 1, 0, 700, 500),
(51, 'PROTEC/', 'inyectora4(2).jpg', 1, 0, 700, 500),
(53, 'PROTEC/', 'inyectora4(3).jpg', 1, 0, 700, 500),
(55, 'PROTEC/', 'inyectora9.jpg', 3, 0, 700, 500),
(57, 'PROTEC/', 'inyectora9(1).jpg', 3, 0, 700, 500),
(59, 'PROTEC/', 'inyectora9(2).jpg', 3, 0, 700, 500),
(61, 'PROTEC/', 'inyectora9(3).jpg', 3, 0, 700, 500),
(63, 'PROTEC/', 'inyectora9(4).jpg', 3, 0, 700, 500),
(65, 'PROTEC/', 'inyectora9(5).jpg', 3, 0, 700, 500),
(67, 'PROTEC/', 'inyectora9(6).jpg', 3, 0, 700, 500),
(69, 'PROTEC/', 'inyectora9(7).jpg', 3, 0, 700, 500),
(71, 'PROTEC/', 'inyectora9(8).jpg', 3, 0, 700, 500),
(73, 'PROTEC/', 'inyectora9(9).jpg', 3, 0, 700, 500),
(75, 'PROTEC/', 'inyectora10.jpg', 4, 0, 700, 500),
(77, 'PROTEC/', 'inyectora10(1).jpg', 4, 0, 700, 500),
(79, 'PROTEC/', 'inyectora10(2).jpg', 4, 0, 700, 500),
(81, 'PROTEC/', 'inyectora10(3).jpg', 4, 0, 700, 500),
(83, 'PROTEC/', 'inyectora10(4).jpg', 4, 0, 700, 500),
(85, 'PROTEC/', 'inyectora10(5).jpg', 4, 0, 700, 500),
(87, 'PROTEC/', 'inyectora10(6).jpg', 4, 0, 700, 500),
(89, 'PROTEC/', 'inyectora10(7).jpg', 4, 0, 700, 500),
(91, 'PROTEC/', 'inyectora10(8).jpg', 4, 0, 700, 500),
(95, 'PROTEC/', 'inyectora8.jpg', 5, 0, 700, 500),
(97, 'PROTEC/', 'inyectora8(1).jpg', 5, 0, 700, 500),
(99, 'PROTEC/', 'inyectora8(2).jpg', 5, 0, 700, 500),
(101, 'PROTEC/', 'inyectora8(3).jpg', 5, 0, 700, 500),
(103, 'PROTEC/', 'inyectora8(4).jpg', 5, 0, 700, 500),
(105, 'PROTEC/', 'inyectora8(5).jpg', 5, 0, 700, 500),
(107, 'PROTEC/', 'inyectora8(6).jpg', 5, 0, 700, 500),
(109, 'PROTEC/', 'inyectora8(7).jpg', 5, 0, 700, 500),
(111, 'PROTEC/', 'inyectora1.jpg', 6, 0, 700, 500),
(113, 'PROTEC/', 'inyectora1(1).jpg', 6, 0, 700, 500),
(115, 'PROTEC/', 'inyectora1(2).jpg', 6, 0, 700, 500),
(117, 'PROTEC/', 'inyectora1(3).jpg', 6, 0, 700, 500),
(119, 'PROTEC/', 'inyectora1(4).jpg', 6, 0, 700, 500),
(121, 'PROTEC/', 'inyectora1(5).jpg', 6, 0, 700, 500),
(123, 'PROTEC/', 'inyectora1(6).jpg', 6, 0, 700, 500),
(125, 'PROTEC/', 'inyectora1(7).jpg', 6, 0, 700, 500),
(127, 'PROTEC/', 'inyectora1(8).jpg', 6, 0, 700, 500),
(129, 'PROTEC/', 'inyectora1(9).jpg', 6, 0, 700, 500),
(133, 'PROTEC/', 'inyectora10(9).jpg', 4, 0, 700, 500),
(135, 'PROTEC/', 'inyectora4(4).jpg', 1, 0, 700, 500),
(137, 'PROTEC/', 'inyectora4(5).jpg', 1, 0, 700, 500),
(139, 'PROTEC/', 'inyectora4(6).jpg', 1, 0, 700, 500),
(141, 'PROTEC/', 'inyectora1(10).jpg', 6, 10, 700, 500),
(143, 'PROTEC/', 'inyecora5.jpg', 10, 0, 700, 500),
(145, 'PROTEC/', 'inyecora5(1).jpg', 10, 1, 700, 500),
(147, 'PROTEC/', 'inyecora5(2).jpg', 10, 2, 700, 500),
(149, 'PROTEC/', 'inyecora5(3).jpg', 10, 3, 700, 500),
(151, 'PROTEC/', 'inyecora5(4).jpg', 10, 4, 700, 500),
(153, 'PROTEC/', 'inyecora5(5).jpg', 10, 5, 700, 500),
(155, 'PROTEC/', 'inyecora5(6).jpg', 10, 6, 700, 500),
(157, 'PROTEC/', 'inyecora5(7).jpg', 10, 7, 700, 500),
(159, 'PROTEC/', 'inyecora5(8).jpg', 10, 8, 700, 500),
(161, 'PROTEC/', 'inyecora5(9).jpg', 10, 9, 700, 500),
(163, 'PROTEC/', 'inyecora5(10).jpg', 10, 10, 700, 500),
(165, 'PROTEC/', 'inyecora5(11).jpg', 10, 11, 700, 500),
(167, 'PROTEC/', 'inyecora5(12).jpg', 10, 12, 700, 500),
(169, 'PROTEC/', 'inyecora5(13).jpg', 10, 13, 700, 500),
(171, 'PROTEC/', 'inyectora6.jpg', 7, 0, 700, 500),
(173, 'PROTEC/', 'inyectora6(1).jpg', 7, 1, 700, 500),
(175, 'PROTEC/', 'inyectora6(2).jpg', 7, 2, 700, 500),
(177, 'PROTEC/', 'inyectora6(3).jpg', 7, 3, 700, 500),
(179, 'PROTEC/', 'inyectora6(4).jpg', 7, 4, 700, 500),
(181, 'PROTEC/', 'inyectora6(5).jpg', 7, 5, 700, 500),
(183, 'PROTEC/', 'inyectora6(6).jpg', 7, 6, 700, 500),
(185, 'PROTEC/', 'inyectora6(7).jpg', 7, 7, 700, 500),
(187, 'PROTEC/', 'inyectora6(8).jpg', 7, 8, 700, 500),
(189, 'PROTEC/', 'inyectora6(9).jpg', 7, 9, 700, 500),
(191, 'PROTEC/', 'inyectora6(10).jpg', 7, 10, 700, 500),
(193, 'PROTEC/', 'inyectora6(11).jpg', 7, 11, 700, 500),
(195, 'PROTEC/', 'inyectora6(12).jpg', 7, 12, 700, 500),
(197, 'PROTEC/', 'inyectora7(0).jpg', 9, 0, 700, 500),
(199, 'PROTEC/', 'inyectora7(1).jpg', 9, 1, 700, 500),
(201, 'PROTEC/', 'inyectora7(2).jpg', 9, 2, 700, 500),
(203, 'PROTEC/', 'inyectora7(3).jpg', 9, 3, 700, 500),
(205, 'PROTEC/', 'inyectora7(4).jpg', 9, 4, 700, 500),
(207, 'PROTEC/', 'inyectora7(5).jpg', 9, 5, 700, 500),
(209, 'PROTEC/', 'inyectora7(6).jpg', 9, 6, 700, 500),
(211, 'PROTEC/', 'inyectora7(7).jpg', 9, 7, 700, 500),
(213, 'PROTEC/', 'inyectora7(8).jpg', 9, 8, 700, 500),
(215, 'PROTEC/', 'inyectora7(9).jpg', 9, 9, 700, 500),
(217, 'PROTEC/', 'inyectora7(10).jpg', 9, 10, 700, 500),
(219, 'PROTEC/', 'inyectora7(11).jpg', 9, 11, 700, 500),
(221, 'PROTEC/', 'inyectora7(12).jpg', 9, 12, 700, 500),
(223, 'PROTEC/', 'inyectora7(13).jpg', 9, 13, 700, 500),
(225, 'PROTEC/', 'inyectora12(0).jpg', 11, 0, 700, 500),
(227, 'PROTEC/', 'inyectora12(1).jpg', 11, 1, 700, 500),
(229, 'PROTEC/', 'inyectora12(2).jpg', 11, 2, 700, 500),
(231, 'PROTEC/', 'inyectora12(3).jpg', 11, 3, 700, 500),
(233, 'PROTEC/', 'inyectora12(4).jpg', 11, 4, 700, 500),
(235, 'PROTEC/', 'inyectora12(5).jpg', 11, 5, 700, 500),
(237, 'PROTEC/', 'inyectora12(6).jpg', 11, 6, 700, 500),
(239, 'PROTEC/', 'inyectora12(7).jpg', 11, 7, 700, 500),
(241, 'PROTEC/', 'inyectora12(8).jpg', 11, 8, 700, 500),
(243, 'PROTEC/', 'inyectora12(9).jpg', 11, 9, 700, 500),
(245, 'PROTEC/', 'inyectora12(10).jpg', 11, 10, 700, 500),
(247, 'PROTEC/', 'inyectora13(0).jpg', 8, 0, 700, 500),
(249, 'PROTEC/', 'inyectora13(1).jpg', 8, 1, 700, 500),
(251, 'PROTEC/', 'inyectora13(2).jpg', 8, 2, 700, 500),
(253, 'PROTEC/', 'inyectora13(3).jpg', 8, 3, 700, 500),
(255, 'PROTEC/', 'inyectora13(4).jpg', 8, 4, 700, 500),
(257, 'PROTEC/', 'inyectora13(5).jpg', 8, 5, 700, 500),
(259, 'PROTEC/', 'inyectora13(6).jpg', 8, 6, 700, 500),
(261, 'PROTEC/', 'inyectora13(7).jpg', 8, 7, 700, 500),
(263, 'PROTEC/', 'inyectora13(8).jpg', 8, 8, 700, 500),
(265, 'PROTEC/', 'inyectora13(9).jpg', 8, 9, 700, 500),
(267, 'PROTEC/', 'inyectora13(10).jpg', 8, 10, 700, 500),
(269, 'PROTEC/', 'inyectora14y15(0).jpg', 12, 0, 700, 500),
(271, 'PROTEC/', 'inyectora14y15(1).jpg', 12, 1, 700, 500),
(273, 'PROTEC/', 'inyectora14y15(2).jpg', 12, 2, 700, 500),
(275, 'PROTEC/', 'inyectora14y15(3).jpg', 12, 3, 700, 500),
(277, 'PROTEC/', 'inyectora14y15(4).jpg', 12, 4, 700, 500),
(279, 'PROTEC/', 'inyectora14y15(5).jpg', 12, 5, 700, 500),
(281, 'PROTEC/', 'inyectora14y15(6).jpg', 12, 6, 700, 500),
(283, 'PROTEC/', 'inyectora14y15(7).jpg', 12, 7, 700, 500),
(285, 'PROTEC/', 'inyectora14y15(8).jpg', 12, 8, 700, 500),
(287, 'PROTEC/', 'inyectora14y15(9).jpg', 12, 9, 700, 500),
(289, 'PROTEC/', 'inyectora16(0).jpg', 13, 0, 700, 500),
(291, 'PROTEC/', 'inyectora16(1).jpg', 13, 1, 700, 500),
(293, 'PROTEC/', 'inyectora16(2).jpg', 13, 2, 700, 500),
(295, 'PROTEC/', 'inyectora16(3).jpg', 13, 3, 700, 500),
(297, 'PROTEC/', 'inyectora16(4).jpg', 13, 4, 700, 500),
(299, 'PROTEC/', 'inyectora16(5).jpg', 13, 5, 700, 500),
(301, 'PROTEC/', 'inyectora16(6).jpg', 13, 6, 700, 500),
(303, 'PROTEC/', 'inyectora16(7).jpg', 13, 7, 700, 500),
(305, 'PROTEC/', 'inyectora16(8).jpg', 13, 8, 700, 500),
(307, 'PROTEC/', 'inyectora16(9).jpg', 13, 9, 700, 500);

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
(42, 'Drosera MS 68', '', 'Mineral', 'Aceite', 'H2', 'Total', 10, 1, '2021-05-19 16:58:47', 3, NULL, NULL),
(43, 'Meropa 220', '', 'Mineral', 'Aceite', 'H2', 'Chevron', 16, 1, '2021-05-19 17:03:28', 3, NULL, NULL),
(44, 'Azolla ZS 68', '', 'Mineral', 'Aceite', 'H2', 'Total', 10, 1, '2021-05-19 17:05:54', 3, NULL, NULL),
(45, 'Multifak EP 2', '', 'Mineral', 'Grasa', 'H2', 'Chevron', 11, 1, '2021-05-19 17:12:17', 3, NULL, NULL),
(46, 'Techsind EP', '', 'Mineral', 'Grasa', 'H2', 'Techsind', 14, 1, '2021-05-19 17:16:19', 3, NULL, NULL),
(47, 'Equivis ZS 46', '', 'Sintetico', 'Aceite', 'H2', 'Total', 9, 1, '2021-08-26 17:29:50', 3, NULL, NULL);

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
(1, 'PT1', 1, 'Barras guia', NULL, 1, 0, 1, '2021-05-20 16:39:22', 3, 0),
(2, 'PT2', 1, 'Rodamientos hidromotor', NULL, 2, 0, 1, '2021-05-20 16:42:42', 3, 0),
(3, 'PT3', 1, 'Unidad hidraulica (Deposito de aceite) bloque distribuidor', NULL, 4, 0, 1, '2021-05-20 16:45:08', 3, 0),
(5, 'PT5', 2, 'Guias prensa lado izq y der', NULL, 6, 0, 1, '2021-05-20 16:50:56', 3, 0),
(6, 'PT6', 2, 'Engranajes abiertos', NULL, 7, 0, 1, '2021-05-20 16:53:32', 3, 0),
(7, 'PT7', 2, 'Sistema centralizado de lubricacion', NULL, 9, 0, 1, '2021-05-20 17:03:54', 3, 0),
(9, 'PT9', 4, 'Rodamientos hidromotor', NULL, 10, 0, 1, '2021-06-01 02:18:27', 3, 0),
(10, 'PT10', 4, 'Barras guia', NULL, 11, 0, 1, '2021-06-01 02:21:20', 3, 0),
(11, 'PT11', 4, 'Unidad hidraulica (Deposito de aceite)', NULL, 13, 0, 1, '2021-06-01 02:24:07', 3, 0),
(12, 'PT12', 5, 'Engranajes abiertos', NULL, 14, 0, 1, '2021-06-01 02:28:07', 3, 0),
(13, 'PT13', 5, 'Bujes engranajes abiertos', NULL, 15, 0, 1, '2021-06-01 02:30:43', 3, 0),
(14, 'PT14', 5, 'Sistema centralizado de lubricacion', NULL, 17, 0, 1, '2021-06-01 02:37:04', 3, 0),
(15, 'PT15', 6, 'Rodamientos hidromotor', NULL, 18, 0, 1, '2021-06-02 21:35:43', 3, 0),
(16, 'PT16', 6, 'Barras guia', NULL, 19, 0, 1, '2021-06-02 21:37:12', 3, 0),
(17, 'PT17', 6, 'Unidad hidraulica (Deposito de aceite)', NULL, 21, 0, 1, '2021-06-02 21:39:41', 3, 0),
(18, 'PT18', 7, 'Unidad centralizada de lubricacion', NULL, 23, 0, 1, '2021-06-02 21:42:40', 3, 0),
(19, 'PT19', 7, 'Engranajes abiertos', NULL, 24, 0, 1, '2021-06-02 21:53:37', 3, 0),
(20, 'PT20', 7, 'Bujes engranajes abiertos', NULL, 25, 0, 1, '2021-06-02 21:55:35', 3, 0),
(21, 'PT21', 8, 'Rodamientos lineales desplazamiento longitudinal', NULL, 26, 0, 1, '2021-06-02 21:58:31', 3, 0),
(22, 'PT22', 8, 'Rodamientos lineales desplazamiento lateral', NULL, 27, 0, 1, '2021-06-02 22:03:53', 3, 0),
(23, 'PT23', 8, 'Rodamientos lineales desplazamiento elevacion', NULL, 28, 0, 1, '2021-06-02 22:05:36', 3, 0),
(105, 'PT24', 36, 'Rodamientos hidromotor', NULL, 29, 0, 1, '2021-06-08 17:34:04', 0, 0),
(106, 'PT25', 36, 'Barras guia', NULL, 30, 0, 1, '2021-06-08 17:34:04', 0, 0),
(107, 'PT26', 36, 'Unidad hidraulica (Deposito de aceite)', NULL, 32, 0, 1, '2021-06-08 17:34:04', 0, 0),
(108, 'PT27', 37, 'Unidad centralizada de lubricacion', NULL, 34, 0, 1, '2021-06-08 17:34:04', 0, 0),
(109, 'PT28', 37, 'Engranajes abiertos', NULL, 35, 0, 1, '2021-06-08 17:34:04', 0, 0),
(110, 'PT29', 37, 'Bujes engranajes abiertos', NULL, 36, 0, 1, '2021-06-08 17:34:04', 0, 0),
(111, 'PT30', 38, 'Rodamientos lineales desplazamiento longitudinal', NULL, 37, 0, 1, '2021-06-08 17:34:04', 0, 0),
(112, 'PT31', 38, 'Rodamientos lineales desplazamiento lateral', NULL, 38, 0, 1, '2021-06-08 17:34:04', 0, 0),
(113, 'PT60', 38, 'Rodamientos lineales desplazamiento elevacion', NULL, 60, 0, 1, '2021-06-08 17:34:04', 0, 0),
(123, 'PT32', 42, 'Bujes barras guia lado izq y der', NULL, 40, 0, 1, '2021-06-20 01:17:30', 3, 0),
(124, 'PT33', 42, 'Rodamiento hidromotor', NULL, 41, 0, 1, '2021-06-20 01:33:20', 3, 0),
(125, 'PT34', 42, 'Rodamientos motor bomba', NULL, 42, 0, 1, '2021-06-20 01:38:35', 3, 0),
(126, 'PT35', 43, 'Bujes barras guia lado izq y der', NULL, 45, 0, 1, '2021-06-20 01:40:48', 3, 0),
(127, 'PT36', 43, 'Husillos altura molde', NULL, 46, 0, 1, '2021-06-20 01:44:44', 3, 0),
(128, 'PT37', 43, 'Engranajes abiertos altura molde', NULL, 47, 0, 1, '2021-06-20 01:47:03', 3, 0),
(129, 'PT38', 43, 'Unidad centralizada de lubricacion', NULL, 49, 0, 1, '2021-06-20 01:58:31', 3, 0),
(130, 'PT39', 42, 'Unidad hidraulica (Deposito de aceite)', NULL, 44, 0, 1, '2021-06-20 02:02:31', 3, 0),
(131, 'PT40', 44, 'Rodamiento hidromotor', NULL, 50, 0, 1, '2021-06-26 19:38:19', 3, 0),
(132, 'PT41', 44, 'Bujes barras guia lado izq y der', NULL, 51, 0, 1, '2021-06-26 20:02:03', 3, 0),
(133, 'PT42', 44, 'Unidad hidraulica (Deposito de aceite)', NULL, 53, 0, 1, '2021-06-26 20:03:43', 3, 0),
(134, 'PT43', 45, 'Bujes barras guia lado izq y der', NULL, 54, 0, 1, '2021-06-26 20:06:20', 3, 0),
(135, 'PT44', 45, 'Bujes husillos', NULL, 55, 0, 1, '2021-06-26 20:08:42', 3, 0),
(136, 'PT45', 45, 'Husillos', NULL, 56, 0, 1, '2021-06-26 21:08:05', 3, 0),
(137, 'PT46', 45, 'Engranajes abiertos', NULL, 57, 0, 1, '2021-06-26 21:09:23', 3, 0),
(138, 'PT47', 45, 'Unidad centralizada de lubricacion', NULL, 59, 0, 1, '2021-06-26 21:11:41', 3, 0),
(139, 'PT60', 46, 'Rodamiento hidromotor', NULL, 60, 0, 1, '2021-08-10 00:57:34', 3, 0),
(140, 'PT61', 46, 'Guias lado izq y der', NULL, 61, 0, 1, '2021-08-10 01:08:32', 3, 0),
(141, 'PT62', 46, 'Unidad hidraulica', NULL, 62, 0, 1, '2021-08-10 01:10:59', 3, 0),
(142, 'PT63', 47, 'Guias lado izq y der', NULL, 63, 0, 1, '2021-08-10 01:18:33', 3, 0),
(143, 'PT64', 47, 'Buje corona', NULL, 64, 0, 1, '2021-08-10 01:22:04', 3, 0),
(144, 'PT65', 47, 'Guias trasera lado izq y der', NULL, 65, 0, 1, '2021-08-10 01:24:05', 3, 0),
(145, 'PT66', 47, 'Engranajes abiertos', NULL, 66, 0, 1, '2021-08-10 01:28:23', 3, 0),
(146, 'PT67', 47, 'Corona', NULL, 67, 0, 1, '2021-08-10 01:29:33', 3, 0),
(147, 'PT68', 47, 'Husillos', NULL, 68, 0, 1, '2021-08-10 01:30:45', 3, 0),
(148, 'PT69', 47, 'Unidad centralizada de lubricacion', NULL, 69, 0, 1, '2021-08-10 01:32:21', 3, 0),
(149, 'PT70', 48, 'Rodamientos hidromotor', NULL, 70, 0, 1, '2021-08-10 01:48:45', 3, 0),
(150, 'PT71', 48, 'Unidad hidraulica', NULL, 71, 0, 1, '2021-08-10 01:50:53', 3, 0),
(151, 'PT72', 48, 'Guias lado izq y der', NULL, 72, 0, 1, '2021-08-10 01:53:35', 3, 0),
(152, 'PT73', 49, 'Unidad centralizada de lubricacion', NULL, 73, 0, 1, '2021-08-10 01:59:24', 3, 0),
(153, 'PT74', 49, 'Engranajes abiertos', NULL, 74, 0, 1, '2021-08-10 02:04:36', 3, 0),
(154, 'PT75', 49, 'Corona', NULL, 75, 0, 1, '2021-08-10 02:05:54', 3, 0),
(155, 'PT76', 49, 'Bujes', NULL, 76, 0, 1, '2021-08-10 02:09:21', 3, 0),
(156, 'PT77', 49, 'Husillos', NULL, 77, 0, 1, '2021-08-10 02:10:55', 3, 0),
(157, 'PT78', 49, 'Guias trasera lado izq y der', NULL, 78, 0, 1, '2021-08-10 02:12:52', 3, 0),
(158, 'PT79', 49, 'Rodamientos', NULL, 79, 0, 1, '2021-08-10 02:14:26', 3, 0),
(159, 'PT80', 50, 'Rodamiento hidromotor', NULL, 80, 0, 1, '2021-08-11 17:53:09', 0, 0),
(160, 'PT81', 50, 'Guias lado izq y der', NULL, 81, 0, 1, '2021-08-11 17:53:09', 0, 0),
(161, 'PT82', 50, 'Unidad hidraulica', NULL, 82, 0, 1, '2021-08-11 17:53:09', 0, 0),
(162, 'PT83', 51, 'Guias lado izq y der', NULL, 83, 0, 1, '2021-08-11 17:53:09', 0, 0),
(163, 'PT84', 51, 'Buje corona', NULL, 84, 0, 1, '2021-08-11 17:53:09', 0, 0),
(164, 'PT85', 51, 'Guias trasera lado izq y der', NULL, 85, 0, 1, '2021-08-11 17:53:09', 0, 0),
(165, 'PT86', 51, 'Engranajes abiertos', NULL, 86, 0, 1, '2021-08-11 17:53:09', 0, 0),
(166, 'PT87', 51, 'Corona', NULL, 87, 0, 1, '2021-08-11 17:53:09', 0, 0),
(167, 'PT88', 51, 'Husillos', NULL, 88, 0, 1, '2021-08-11 17:53:09', 0, 0),
(168, 'PT89', 51, 'Unidad centralizada de lubricacion', NULL, 89, 0, 1, '2021-08-11 17:53:09', 0, 0),
(169, 'PT90', 50, 'Rodamientos bomba', NULL, 90, 0, 1, '2021-08-11 18:00:00', 3, 0),
(170, 'PT91', 52, 'Rodamiento hidromotor', NULL, 91, 0, 1, '2021-08-11 20:52:02', 0, 0),
(171, 'PT92', 52, 'Guias lado izq y der', NULL, 92, 0, 1, '2021-08-11 20:52:02', 0, 0),
(172, 'PT93', 52, 'Unidad hidraulica', NULL, 93, 0, 1, '2021-08-11 20:52:02', 0, 0),
(173, 'PT94', 52, 'Rodamientos bomba', NULL, 94, 0, 1, '2021-08-11 20:52:02', 0, 0),
(174, 'PT95', 53, 'Guias lado izq y der', NULL, 95, 0, 1, '2021-08-11 20:52:02', 0, 0),
(175, 'PT96', 53, 'Buje corona', NULL, 96, 0, 1, '2021-08-11 20:52:02', 0, 0),
(176, 'PT97', 53, 'Guias trasera lado izq y der', NULL, 97, 0, 1, '2021-08-11 20:52:02', 0, 0),
(177, 'PT98', 53, 'Engranajes abiertos', NULL, 98, 0, 1, '2021-08-11 20:52:02', 0, 0),
(178, 'PT99', 53, 'Corona', NULL, 99, 0, 1, '2021-08-11 20:52:02', 0, 0),
(179, 'PT100', 53, 'Husillos', NULL, 100, 0, 1, '2021-08-11 20:52:02', 0, 0),
(180, 'PT101', 53, 'Unidad centralizada de lubricacion', NULL, 101, 0, 1, '2021-08-11 20:52:02', 0, 0),
(181, 'PT102', 54, 'Rodamientos hidromotor', NULL, 102, 0, 1, '2021-08-11 22:05:45', 0, 0),
(182, 'PT103', 54, 'Unidad hidraulica', NULL, 103, 0, 1, '2021-08-11 22:05:45', 0, 0),
(183, 'PT104', 54, 'Guias lado izq y der', NULL, 104, 0, 1, '2021-08-11 22:05:45', 0, 0),
(184, 'PT105', 55, 'Unidad centralizada de lubricacion', NULL, 105, 0, 1, '2021-08-11 22:05:45', 0, 0),
(185, 'PT106', 55, 'Engranajes abiertos', NULL, 106, 0, 1, '2021-08-11 22:05:45', 0, 0),
(186, 'PT107', 55, 'Corona', NULL, 107, 0, 1, '2021-08-11 22:05:45', 0, 0),
(187, 'PT108', 55, 'Bujes', NULL, 108, 0, 1, '2021-08-11 22:05:45', 0, 0),
(188, 'PT109', 55, 'Husillos', NULL, 109, 0, 1, '2021-08-11 22:05:45', 0, 0),
(189, 'PT110', 55, 'Guias trasera lado izq y der', NULL, 110, 0, 1, '2021-08-11 22:05:45', 0, 0),
(190, 'PT111', 55, 'Rodamientos', NULL, 111, 0, 1, '2021-08-11 22:05:45', 0, 0),
(191, 'PT112', 56, 'Rodamientos hidromotor', NULL, 112, 0, 1, '2021-08-26 17:37:30', 3, 0),
(192, 'PT113', 56, 'Rodamientos lineales hidromotor', NULL, 113, 0, 1, '2021-08-26 17:41:09', 3, 0),
(193, 'PT114', 56, 'Rodamientos lineales unidad de inyeccion', NULL, 114, 0, 1, '2021-08-26 17:47:11', 3, 0),
(194, 'PT115', 56, 'Unidad hidraulica', NULL, 115, 0, 1, '2021-08-26 17:48:32', 3, 0),
(195, 'PT116', 58, 'Guias prensa sup e inf lado izq y der', NULL, 116, 0, 1, '2021-08-26 18:57:11', 3, 0),
(196, 'PT117', 58, 'Rotula superior e inferior', NULL, 117, 0, 1, '2021-08-26 19:07:18', 3, 0),
(197, 'PT118', 58, 'Rotulas altura lado izq y der', NULL, 118, 0, 1, '2021-08-26 19:14:22', 3, 0),
(198, 'PT119', 58, 'Unidad centralizada de lubricacion', NULL, 119, 0, 1, '2021-08-26 19:33:35', 3, 0),
(199, '', 60, 'Rodamientos hidromotor', NULL, 112, 0, 1, '2021-08-26 19:40:32', 0, 0),
(200, '', 60, 'Rodamientos lineales hidromotor', NULL, 113, 0, 1, '2021-08-26 19:40:32', 0, 0),
(201, '', 60, 'Rodamientos lineales unidad de inyeccion', NULL, 114, 0, 1, '2021-08-26 19:40:32', 0, 0),
(202, '', 60, 'Unidad hidraulica', NULL, 115, 0, 1, '2021-08-26 19:40:32', 0, 0),
(203, '', 61, 'Guias prensa sup e inf lado izq y der', NULL, 116, 0, 1, '2021-08-26 19:40:32', 0, 0),
(204, '', 61, 'Rotula superior e inferior', NULL, 117, 0, 1, '2021-08-26 19:40:32', 0, 0),
(205, '', 61, 'Rotulas altura lado izq y der', NULL, 118, 0, 1, '2021-08-26 19:40:32', 0, 0),
(206, '', 61, 'Unidad centralizada de lubricacion', NULL, 119, 0, 1, '2021-08-26 19:40:32', 0, 0),
(207, 'PT120', 57, 'Unidad hidraulica', NULL, 120, 0, 1, '2021-08-26 20:00:33', 3, 0),
(208, 'PT121', 57, 'Rodamientos lineales unidad de inyeccion lado izq y der', NULL, 121, 0, 1, '2021-08-26 20:03:45', 3, 0),
(209, 'PT122', 57, 'Rodamientos hidromotor', NULL, 122, 0, 1, '2021-08-26 20:06:47', 3, 0),
(210, 'PT123', 57, 'Rodamientos lineales hidromotor lado izq y der', NULL, 123, 0, 1, '2021-08-26 20:07:59', 3, 0),
(211, 'PT124', 59, 'Guia cilindrica  lado izq y der', NULL, 124, 0, 1, '2021-08-26 20:34:39', 3, 0),
(212, 'PT125', 59, 'Guia inferior lado izq y der', NULL, 125, 0, 1, '2021-08-26 20:37:20', 3, 0),
(213, 'PT126', 59, 'Engranajes abiertos', NULL, 126, 0, 1, '2021-08-26 20:38:46', 3, 0),
(214, 'PT127', 59, 'Corona', NULL, 127, 0, 1, '2021-08-26 20:41:08', 3, 0),
(215, 'PT128', 59, 'Husillos', NULL, 128, 0, 1, '2021-08-26 20:43:07', 3, 0),
(216, 'PT129', 59, 'Unidad centralizada de lubricacion', NULL, 129, 0, 1, '2021-08-26 20:45:07', 3, 0),
(217, 'PT130', 58, 'Barras soporte freno', NULL, 130, 0, 1, '2021-09-09 17:57:46', 3, 0);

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
(1, 1, 23, 8, 5, 26, 30, 6, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 42.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(2, 2, 23, 8, 5, 26, 10, 2, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 13.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(3, 3, 12, 9, 3, 6, 5, 1, 3, 144, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 160.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(4, 3, 12, 10, 7, 6, 5, 1, 4, 153, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(6, 5, 23, 8, 5, 26, 10, 2, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(7, 6, 21, 13, 5, 26, 25, 5, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 65.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(12, 9, 23, 8, 5, 26, 20, 2, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(13, 10, 23, 8, 5, 26, 40, 8, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(14, 11, 12, 9, 3, 6, 5, 1, 3, 144, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 300.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(15, 11, 12, 10, 7, 6, 5, 1, 4, 153, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(16, 12, 21, 12, 5, 26, 35, 5, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 60.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(17, 13, 23, 8, 5, 26, 30, 4, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 52.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(18, 14, 12, 9, 3, 2, 5, 1, 3, 142, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(20, 15, 23, 8, 5, 26, 20, 2, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(21, 16, 23, 8, 5, 26, 40, 8, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 104.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(22, 17, 12, 9, 3, 6, 5, 1, 3, 144, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 350.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(23, 17, 12, 10, 7, 6, 15, 1, 4, 153, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(24, 18, 21, 9, 3, 2, 5, 1, 3, 142, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(25, 18, 21, 16, 5, 2, 15, 26, 0, 148, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(26, 19, 21, 13, 5, 26, 25, 5, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 65.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(27, 20, 23, 8, 5, 26, 20, 4, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 52.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(28, 21, 23, 8, 5, 26, 55, 8, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(29, 22, 23, 8, 5, 26, 35, 4, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(30, 23, 23, 8, 5, 26, 25, 2, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(32, 14, 21, 16, 5, 2, 15, 0, 0, 148, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(34, 7, 21, 9, 3, 26, 5, 1, 3, 147, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(35, 7, 21, 16, 5, 26, 15, 1, 0, 151, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(36, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(136, 105, 23, 8, 5, 26, 20, 2, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 26.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(137, 106, 23, 8, 5, 26, 40, 8, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 104.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(138, 107, 12, 9, 3, 6, 5, 1, 3, 144, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 350.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(139, 107, 12, 10, 7, 6, 15, 1, 4, 153, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(140, 108, 21, 9, 3, 2, 5, 1, 3, 142, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 4.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(141, 108, 21, 16, 5, 2, 15, 26, 0, 148, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(142, 109, 21, 13, 5, 26, 25, 5, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 65.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(143, 110, 23, 8, 5, 26, 20, 4, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 52.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(144, 111, 23, 8, 5, 26, 55, 8, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 16.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(145, 112, 23, 8, 5, 26, 35, 4, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(146, 113, 23, 8, 5, 26, 25, 2, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 4.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(158, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(159, 123, 23, 8, 5, 26, 20, 4, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 52.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(160, 124, 23, 8, 5, 26, 15, 1, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 23.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(161, 125, 23, 8, 5, 26, 20, 2, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(162, 126, 23, 8, 5, 26, 90, 14, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 140.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(163, 127, 23, 8, 5, 26, 40, 4, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(164, 128, 21, 11, 5, 26, 55, 7, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 70.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(165, 129, 12, 9, 3, 9, 5, 16, 3, 146, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(166, 129, 12, 16, 5, 9, 5, 16, 3, 149, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(167, 130, 12, 9, 3, 6, 5, 1, 3, 144, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 300.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(168, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(169, 130, 12, 10, 7, 6, 5, 1, 4, 153, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(170, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(171, 131, 23, 8, 5, 26, 5, 1, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 13.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(172, 132, 23, 8, 5, 26, 20, 4, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 38.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(173, 133, 12, 9, 3, 6, 5, 1, 3, 144, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 300.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(174, 133, 12, 10, 7, 6, 5, 1, 4, 153, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(175, 134, 23, 8, 5, 26, 50, 10, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 56.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(176, 135, 23, 8, 5, 26, 30, 4, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 52.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(177, 136, 21, 13, 5, 26, 30, 4, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 52.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(178, 137, 21, 13, 5, 26, 40, 6, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 150.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(179, 138, 21, 9, 3, 9, 5, 22, 3, 146, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(180, 138, 21, 16, 5, 9, 15, 22, 3, 149, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(181, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(182, 139, 23, 8, 5, 26, 15, 1, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 23.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(183, 140, 23, 8, 5, 26, 30, 4, 2, 150, 45, '23 gr c/p', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 92.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(184, 141, 12, 9, 3, 6, 5, 1, 3, 144, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1000.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(185, 141, 12, 10, 7, 6, 5, 1, 4, 153, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(186, 142, 23, 8, 5, 26, 90, 18, 2, 150, 45, '23 gr c/p', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 414.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(187, 143, 23, 8, 5, 26, 10, 2, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(188, 144, 21, 13, 5, 26, 10, 2, 2, 150, 45, '4 gr c/p', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(189, 145, 21, 13, 5, 26, 20, 4, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 80.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(190, 146, 21, 13, 5, 26, 5, 1, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(191, 147, 21, 13, 5, 26, 20, 4, 2, 150, 45, '20 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 80.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(192, 148, 21, 9, 3, 9, 5, 16, 3, 146, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(193, 148, 21, 16, 5, 9, 15, 16, 0, 149, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(194, 149, 23, 8, 5, 26, 20, 2, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(195, 150, 12, 9, 3, 6, 5, 1, 3, 144, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 940.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(196, 151, 23, 8, 5, 26, 40, 8, 2, 150, 45, '13 gr c/p', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 104.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(197, 150, 12, 10, 7, 6, 15, 1, 4, 153, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(198, 151, 23, 16, 5, 26, 40, 8, 0, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(199, 152, 21, 9, 3, 2, 5, 38, 3, 142, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(200, 153, 21, 13, 5, 26, 20, 4, 2, 150, 45, '20 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 80.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(201, 154, 21, 13, 5, 26, 5, 1, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(202, 152, 21, 16, 5, 2, 190, 38, 0, 148, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(203, 155, 23, 8, 5, 26, 20, 4, 2, 150, 45, '23 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 92.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(204, 156, 21, 13, 5, 26, 20, 4, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 92.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(205, 157, 23, 8, 5, 26, 10, 2, 2, 150, 45, '4 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(206, 158, 22, 12, 5, 26, 20, 4, 2, 150, 45, '2 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(207, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(208, 159, 23, 8, 5, 26, 15, 1, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 23.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(209, 160, 23, 8, 5, 26, 30, 4, 2, 150, 45, '23 gr c/p', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 92.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(210, 161, 12, 9, 3, 6, 5, 1, 3, 144, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1000.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(211, 161, 12, 10, 7, 6, 5, 1, 4, 153, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(212, 162, 23, 8, 5, 26, 90, 22, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 506.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(213, 163, 23, 8, 5, 26, 10, 2, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(214, 164, 23, 8, 5, 26, 10, 2, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(215, 165, 21, 13, 5, 26, 20, 4, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 80.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(216, 166, 21, 13, 5, 26, 5, 1, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(217, 167, 21, 13, 5, 26, 20, 4, 2, 150, 45, '20 gr c/u', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 80.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(218, 168, 21, 9, 3, 9, 5, 16, 3, 146, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 4.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(219, 168, 21, 16, 5, 9, 15, 16, 0, 149, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(220, 169, 23, 8, 5, 26, 10, 2, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 46.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(221, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(222, 170, 23, 8, 5, 26, 15, 1, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 23.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(223, 171, 23, 8, 5, 26, 30, 4, 2, 150, 45, '23 gr c/p', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 92.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(224, 172, 12, 9, 3, 6, 5, 1, 3, 144, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1000.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(225, 172, 12, 10, 7, 6, 5, 1, 4, 153, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(226, 173, 23, 8, 5, 26, 10, 2, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 46.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(227, 174, 23, 8, 5, 26, 90, 18, 2, 150, 45, '23 gr c/p', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 414.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(228, 175, 23, 8, 5, 26, 10, 2, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(229, 176, 21, 13, 5, 26, 10, 2, 2, 150, 45, '4 gr c/p', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(230, 177, 21, 13, 5, 26, 20, 4, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 80.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(231, 178, 21, 13, 5, 26, 5, 1, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(232, 179, 21, 13, 5, 26, 20, 4, 2, 150, 45, '20 gr c/u', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 80.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(233, 180, 21, 9, 3, 9, 5, 16, 3, 146, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 3.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(234, 180, 21, 16, 5, 9, 15, 16, 0, 149, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(235, 181, 23, 8, 5, 26, 20, 2, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 26.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(236, 182, 12, 9, 3, 6, 5, 1, 3, 144, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 940.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(237, 182, 12, 10, 7, 6, 15, 1, 4, 153, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(238, 183, 23, 8, 5, 26, 40, 8, 2, 150, 45, '13 gr c/p', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 104.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(239, 183, 23, 16, 5, 26, 40, 8, 0, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(240, 184, 21, 9, 3, 2, 5, 38, 3, 142, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 6.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(241, 184, 21, 16, 5, 2, 190, 38, 0, 148, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(242, 185, 21, 13, 5, 26, 20, 4, 2, 150, 45, '20 gr c/u', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 80.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(243, 186, 21, 13, 5, 26, 5, 1, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(244, 187, 23, 8, 5, 26, 20, 4, 2, 150, 45, '23 gr c/u', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 92.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(245, 188, 21, 13, 5, 26, 20, 4, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 92.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(246, 189, 23, 8, 5, 26, 10, 2, 2, 150, 45, '4 gr c/u', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(247, 190, 22, 12, 5, 26, 20, 4, 2, 150, 45, '2 gr c/u', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(248, 191, 23, 8, 5, 26, 20, 2, 2, 150, 45, '13 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(249, 192, 23, 8, 5, 26, 20, 4, 2, 150, 45, '4 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(250, 193, 23, 8, 5, 26, 20, 4, 2, 150, 45, '4 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(251, 194, 12, 9, 3, 6, 5, 1, 3, 145, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 600.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(252, 194, 12, 10, 7, 6, 15, 1, 4, 154, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(253, 195, 23, 8, 5, 26, 40, 8, 2, 150, 45, '23 gr c/p', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 184.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(254, 196, 23, 8, 5, 26, 10, 2, 2, 150, 45, '13 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(255, 197, 23, 8, 5, 26, 20, 2, 2, 150, 45, '2 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(256, 198, 21, 9, 3, 6, 5, 4, 3, 143, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(257, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(258, 199, 23, 8, 5, 26, 20, 2, 2, 150, 45, '13 gr c/u', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 26.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(259, 200, 23, 8, 5, 26, 20, 4, 2, 150, 45, '4 gr c/u', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 16.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(260, 201, 23, 8, 5, 26, 20, 4, 2, 150, 45, '4 gr c/u', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 16.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(261, 202, 12, 9, 3, 6, 5, 1, 3, 145, 47, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 600.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(262, 202, 12, 10, 7, 6, 15, 1, 4, 154, 47, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(263, 203, 23, 8, 5, 26, 40, 8, 2, 150, 45, '23 gr c/p', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 184.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(264, 204, 23, 8, 5, 26, 10, 2, 2, 150, 45, '13 gr c/u', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 26.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(265, 205, 23, 8, 5, 26, 20, 2, 2, 150, 45, '2 gr c/u', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 4.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(266, 206, 21, 9, 3, 6, 5, 4, 3, 143, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 3.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(267, 207, 12, 9, 3, 6, 5, 1, 3, 145, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(268, 208, 23, 8, 5, 26, 20, 4, 2, 150, 45, '2 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(269, 209, 23, 8, 5, 26, 20, 2, 2, 150, 45, '13 gr c/p', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(270, 210, 23, 8, 5, 26, 30, 4, 2, 150, 45, '2 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(271, 207, 12, 10, 7, 6, 15, 1, 4, 154, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(272, 198, 21, 16, 7, 6, 15, 4, 0, 152, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(273, 195, 23, 16, 7, 26, 15, 8, 0, 155, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(274, 211, 23, 8, 5, 26, 30, 2, 2, 150, 45, '23 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 46.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(275, 212, 23, 8, 5, 26, 30, 2, 2, 150, 45, '4 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(276, 213, 21, 13, 5, 26, 20, 4, 2, 150, 45, '23 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 92.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(277, 214, 21, 13, 5, 26, 15, 1, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 42.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(278, 215, 23, 8, 5, 26, 35, 4, 2, 150, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 92.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(279, 216, 21, 9, 3, 6, 5, 1, 3, 143, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(280, 216, 21, 16, 7, 6, 15, 38, 0, 152, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(281, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(282, 217, 21, 13, 5, 26, 40, 8, 2, 150, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(283, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL);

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
(1, 'PROTEC', 'cartas_protec', 0, 1, 0);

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
(1, 'Aguacatala', '0', 1, 1, '2021-05-18 23:50:36', 3, 'Aguacatala');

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
(1, 1, 'Inyeccion', '0', 1, 1, '2021-05-18 23:51:16', 3);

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
(142, 3, 2, 42, 'Semanal_Amarillo_NARANJA_Circulo_ROJO_ISO 68.png', 'PROTEC/imagenes/rotulos/', '', '', '2021-09-20 22:07:36', 3, 1),
(143, 3, 6, 42, 'Semanal_Amarillo_VERDE CLARO_Circulo_ROJO_ISO 68.png', 'PROTEC/imagenes/rotulos/', '', '', '2021-09-20 22:07:36', 3, 1),
(144, 3, 6, 44, 'Semanal_Amarillo_VERDE CLARO_Circulo_ROJO_ISO 68.png', 'PROTEC/imagenes/rotulos/', '', '', '2021-09-20 22:07:36', 3, 1),
(145, 3, 6, 47, 'Semanal_Azul_VERDE CLARO_Circulo_AZUL CLARO_ISO 46.png', 'PROTEC/imagenes/rotulos/', '', '', '2021-09-20 22:07:36', 3, 1),
(146, 3, 9, 43, 'Semanal_Amarillo_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'PROTEC/imagenes/rotulos/', '', '', '2021-09-20 22:07:36', 3, 1),
(147, 3, 26, 46, 'Semanal_Amarillo_MORADO CLARO_Circulo_VERDE CLARO_NLGI 00.png', 'PROTEC/imagenes/rotulos/', '', '', '2021-09-20 22:07:36', 3, 1),
(148, 5, 2, 42, 'Mensual_Amarillo_NARANJA_Circulo_ROJO_ISO 68.png', 'PROTEC/imagenes/rotulos/', '', '', '2021-09-20 22:07:36', 3, 1),
(149, 5, 9, 43, 'Mensual_Amarillo_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'PROTEC/imagenes/rotulos/', '', '', '2021-09-20 22:07:36', 3, 1),
(150, 5, 26, 45, 'Mensual_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'PROTEC/imagenes/rotulos/', '', '', '2021-09-20 22:07:36', 3, 1),
(151, 5, 26, 46, 'Mensual_Amarillo_MORADO CLARO_Circulo_VERDE CLARO_NLGI 00.png', 'PROTEC/imagenes/rotulos/', '', '', '2021-09-20 22:07:36', 3, 1),
(152, 7, 6, 42, 'Trimestral_Amarillo_VERDE CLARO_Circulo_ROJO_ISO 68.png', 'PROTEC/imagenes/rotulos/', '', '', '2021-09-20 22:07:36', 3, 1),
(153, 7, 6, 44, 'Trimestral_Amarillo_VERDE CLARO_Circulo_ROJO_ISO 68.png', 'PROTEC/imagenes/rotulos/', '', '', '2021-09-20 22:07:36', 3, 1),
(154, 7, 6, 47, 'Trimestral_Azul_VERDE CLARO_Circulo_AZUL CLARO_ISO 46.png', 'PROTEC/imagenes/rotulos/', '', '', '2021-09-20 22:07:36', 3, 1),
(155, 7, 26, 45, 'Trimestral_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'PROTEC/imagenes/rotulos/', '', '', '2021-09-20 22:07:36', 3, 1);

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
(16, 'Revisar lineas de centralizado', 1, '2021-06-02 21:46:38', 3);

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
(2, NULL, 2, 'confiabilidad1@ingenierosdelubricacion.com', 'Nueva', 'Empresa', 1, '0', '0', 'e10adc3949ba59abbe56e057f20f883e', '0000-00-00', 0, 0, 1, 0, '0000-00-00 00:00:00', '', 1),
(3, NULL, 2, 'practicantemecanica@ingenierosdelubricacion.com', 'Juan Pablo', 'Gallego', NULL, '1040754363', NULL, 'e10adc3949ba59abbe56e057f20f883e', NULL, NULL, NULL, 1, 0, '2021-08-31 20:16:04', 'vo8ygfz6', 0);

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
(1, 3, 1, 0);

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
  MODIFY `id_componentes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- AUTO_INCREMENT de la tabla `empresas`
--
ALTER TABLE `empresas`
  MODIFY `id_empresa` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `equipos`
--
ALTER TABLE `equipos`
  MODIFY `id_equipos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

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
  MODIFY `id_lubricantes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT de la tabla `mecanismos`
--
ALTER TABLE `mecanismos`
  MODIFY `id_mecanismos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=218;

--
-- AUTO_INCREMENT de la tabla `mec_met`
--
ALTER TABLE `mec_met`
  MODIFY `id_mec_met` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=284;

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
  MODIFY `id_secciones` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `simbologia`
--
ALTER TABLE `simbologia`
  MODIFY `id_simbologia` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=156;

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
  MODIFY `id_usuario` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
