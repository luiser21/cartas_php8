-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 03-02-2025 a las 21:52:41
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
-- Base de datos: `ingenlub_cartas_lajoya`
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
(1, 1, 'MESA DE ACUMULADORA', '2', 1, '0', 60, 1, '2019-06-20 23:53:40', 2),
(2, 1, 'BANDA  TRANSPORTADORA', '2', 2, '0', 60, 1, '2019-06-20 23:54:14', 2),
(3, 1, 'SISTEMA DE ETIQUETADO', '2', 3, '0', 60, 1, '2019-06-20 23:54:41', 2),
(4, 1, 'TAPADORA DE MESE TA', '2', 4, '0', 60, 1, '2019-06-20 23:55:10', 2),
(5, 1, 'TAPADORA MANUAL', '2', 5, '0', 60, 1, '2019-06-20 23:55:48', 2),
(6, 1, 'SISTEMA   NEUMATICO', '2', 6, '0', 60, 1, '2019-06-20 23:56:29', 2),
(7, 1, 'ENVASADORA DE LIQUIDO', '2', 7, '0', 60, 1, '2019-06-20 23:57:17', 2),
(8, 1, 'ENVASADORA DE SUAVIZANTE', '2', 8, '0', 8, 1, '2019-06-20 23:58:10', 2),
(9, 2, 'MESA DE ACUMULADORA', '2', 9, '0', 60, 1, '2019-06-21 00:05:37', 2),
(10, 2, 'BANDA  TRANSPORTADORA', '2', 10, '0', 60, 1, '2019-06-21 00:14:50', 2),
(11, 2, 'SISTEMA DE ETIQUETADO', '2', 11, '0', 60, 1, '2019-06-21 00:15:21', 2),
(12, 2, 'TAPADORA DE MESETA', '2', 12, '0', 60, 1, '2019-06-21 00:15:54', 2),
(14, 2, 'TAPADORA MANUAL', '2', 13, '0', 60, 1, '2019-06-21 00:17:44', 2),
(15, 2, 'SISTEMA   NEUMATICO', '2', 14, '0', 60, 1, '2019-06-21 00:18:18', 2),
(16, 2, 'ENVASADORA DE LIQUIDO', '2', 15, '0', 60, 1, '2019-06-21 00:19:21', 2),
(17, 3, 'SISTEMA DE TRANSMISION', '2', 16, '0', 60, 1, '2019-06-21 00:29:09', 2),
(18, 4, 'SISTEMA DE TRANSMISION', '2', 17, '0', 60, 1, '2019-06-21 00:30:30', 2),
(19, 5, 'SISTEMA DE TRANSMISION', '2', 18, '0', 60, 1, '2019-06-21 00:31:07', 2),
(20, 5, 'SISTEMA DE SALIDA DE PRODUCTO', '2', 19, '0', 60, 1, '2019-06-21 00:31:37', 2),
(21, 6, 'SISTEMA DE TRANSMISION', '2', 20, '0', 60, 1, '2019-06-21 00:32:16', 2),
(22, 7, 'AGITADOR', '2', 21, '0', 60, 1, '2019-06-21 00:32:46', 2),
(23, 7, 'BOMBA', '2', 22, '0', 60, 1, '2019-06-21 00:33:15', 2),
(24, 8, 'AGITADOR', '2', 23, '0', 60, 1, '2019-06-21 00:33:44', 2),
(25, 8, 'BOMBA', '2', 24, '0', 60, 1, '2019-06-21 00:34:09', 2),
(26, 9, 'SISTEMA DE TRANSMISION', '2', 25, '0', 60, 1, '2019-06-21 00:34:54', 2),
(27, 10, 'SISTEMA DE TRANSMISION', '2', 26, '0', 60, 1, '2019-06-21 00:35:37', 2),
(28, 11, 'AGITADOR', '2', 27, '0', 60, 1, '2019-06-21 00:36:20', 2),
(29, 20, 'AGITADOR', '2', 28, '0', 60, 1, '2019-06-21 00:37:46', 2),
(30, 13, 'AGITADOR', '2', 29, '0', 60, 1, '2019-06-21 00:39:52', 2),
(31, 14, 'AGITADOR', '2', 30, '0', 60, 1, '2019-06-21 00:40:22', 2),
(32, 15, 'AGITADOR', '2', 31, '0', 60, 1, '2019-06-21 00:40:49', 2),
(33, 16, 'SISTEMA NEUMATICO', '2', 32, '0', 60, 1, '2019-06-21 00:41:37', 2),
(35, 18, 'BOMBA 1', '2', 34, '0', 60, 1, '2019-06-21 00:42:44', 2),
(36, 18, 'BOMBA 2', '2', 35, '0', 60, 1, '2019-06-21 00:43:14', 2),
(37, 18, 'BOMBA 3', '2', 36, '0', 60, 1, '2019-06-21 00:43:43', 2),
(38, 19, 'TRANSMISION', '2', 37, '0', 60, 1, '2019-06-21 00:44:18', 2),
(39, 17, 'RIEL', '2', 33, '0', 60, 1, '2019-06-21 03:10:16', 2);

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
(1, 'LA JOYA', 'BogotÃ¡', 'FabricaciÃ³n de productos para el aseo', 'LAJOYA/imagenes/LOGOS_SOFTWARE_01.JPG', 'LAJOYA/imagenes/LOGOS_SOFTWARE_02.JPG', 1, 1);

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
(1, 1, '0', 'LINEA 2', '2', 1, '1', 1, 0, '2019-06-20 23:38:51', 2, 0),
(2, 1, '0', 'LINEA 3', '2', 2, '2', 1, 0, '2019-06-20 23:39:28', 2, 0),
(3, 2, '0', 'FLOUPAK', '2', 3, '3', 1, 0, '2019-06-20 23:40:35', 2, 0),
(4, 2, '0', 'MEZCLADOR BINACCH', '2', 4, '4', 1, 0, '2019-06-20 23:41:19', 2, 0),
(5, 2, '0', 'BINACCH', '2', 5, '5', 1, 0, '2019-06-20 23:41:53', 2, 0),
(6, 2, '0', 'FACICREMA', '2', 6, '6', 1, 0, '2019-06-20 23:42:30', 2, 0),
(7, 2, '0', 'TANQUE BTQ 12', '2', 7, '7', 1, 0, '2019-06-20 23:43:31', 2, 0),
(8, 2, '0', 'TANQUE BTQ 13', '2', 8, '8', 1, 0, '2019-06-20 23:44:03', 2, 0),
(9, 2, '0', 'TUNEL DE TERMOENCOJIDO', '2', 9, '9', 1, 0, '2019-06-20 23:44:59', 2, 0),
(10, 2, '0', 'BANDA TRASPORTADORA PORTATIL', '2', 10, '10', 1, 0, '2019-06-20 23:45:34', 2, 0),
(11, 3, '0', 'TANQUE  1', '2', 11, '11', 1, 0, '2019-06-20 23:46:13', 2, 0),
(13, 3, '0', 'TANQUE  3', '2', 13, '13', 1, 0, '2019-06-20 23:47:11', 2, 0),
(14, 3, '0', 'TANQUE  4', '2', 14, '14', 1, 0, '2019-06-20 23:47:40', 2, 0),
(15, 3, '0', 'TANQUE  5', '2', 15, '15', 1, 0, '2019-06-20 23:48:09', 2, 0),
(16, 2, '0', 'PETAR', '2', 16, '16', 1, 0, '2019-06-20 23:48:32', 2, 0),
(17, 2, '0', 'BATERIAS', '2', 17, '17', 1, 0, '2019-06-20 23:48:58', 2, 0),
(18, 2, '0', 'BOMBAS DE DESCARGA DE MATERIA PRIMA', '2', 18, '18', 1, 0, '2019-06-20 23:49:31', 2, 0),
(19, 2, '0', 'EXTRACTOR', '2', 19, '19', 1, 0, '2019-06-20 23:50:08', 2, 0),
(20, 3, '0', 'TANQUE 2', '2', 12, '12', 1, 0, '2019-06-21 00:37:24', 2, 0);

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
(42, 'OMALA 220', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 16, 1, '2019-06-21 00:50:56', 2, NULL, NULL),
(43, 'CASSIDA EP 2', '', 'Sintetico', 'Grasa', 'H1', 'SHELL', 11, 1, '2019-06-21 00:55:34', 2, NULL, NULL),
(44, 'MORLINA 10', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 15, 1, '2019-06-21 00:57:39', 2, NULL, NULL),
(45, 'ALVANIA EP2', '', 'Mineral', 'Grasa', 'H2', 'SHELL', 11, 1, '2019-06-21 17:30:29', 2, NULL, NULL),
(46, 'OKS 451', '', 'Sintetico', 'Aceite', 'H2', 'OKS', 7, 1, '2019-06-21 17:32:28', 2, NULL, NULL);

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
(2, '2', 1, 'MOTOREDUCTOR', NULL, 1, 0, 1, '2019-06-21 01:01:01', 2, 0),
(3, '2', 2, 'MOTOREDUCTOR', NULL, 2, 0, 1, '2019-06-21 01:02:48', 2, 0),
(4, '2', 2, 'CHUMACERAS', NULL, 3, 0, 1, '2019-06-21 01:06:22', 2, 0),
(5, '2', 3, 'CADENAS   SISTEMA DE ARRASTRE DE POTES', NULL, 4, 0, 1, '2019-06-21 01:07:57', 2, 0),
(6, '2', 4, 'MOTOREDUCTOR', NULL, 5, 0, 1, '2019-06-21 01:08:58', 2, 0),
(7, '2', 4, 'TRANSMISION PIÃ‘ON CADENA', NULL, 6, 0, 1, '2019-06-21 01:10:32', 2, 0),
(8, '2', 4, 'CHUMACERAS', NULL, 7, 0, 1, '2019-06-21 01:11:18', 2, 0),
(9, '2', 4, 'TRANSMISION PIÃ‘ON', NULL, 8, 0, 1, '2019-06-21 01:12:53', 2, 0),
(10, '2', 5, 'CARTER', NULL, 9, 0, 1, '2019-06-21 01:13:43', 2, 0),
(11, '2', 5, 'BUJES', NULL, 10, 0, 1, '2019-06-21 01:15:25', 2, 0),
(12, '2', 5, 'TRANSMISION PIÃ‘ON CADENA', NULL, 11, 0, 1, '2019-06-21 01:17:51', 2, 0),
(13, '2', 6, 'UNIDAD DE MANTENIMIENTO', NULL, 12, 0, 1, '2019-06-21 01:20:51', 2, 0),
(14, '2', 7, 'BUJES', NULL, 13, 0, 1, '2019-06-21 01:22:36', 2, 0),
(15, '2', 7, 'UNIDAD DE MANTENIMIENTO', NULL, 14, 0, 1, '2019-06-21 01:23:47', 2, 0),
(16, '2', 7, 'HUSILLO', NULL, 15, 0, 1, '2019-06-21 01:25:20', 2, 0),
(17, '2', 8, 'BUJES', NULL, 16, 0, 1, '2019-06-21 01:26:29', 2, 0),
(18, '2', 8, 'UNIDAD DE MANTENIMIENTO', NULL, 17, 0, 1, '2019-06-21 01:27:30', 2, 0),
(19, '2', 8, 'HUSILLO', NULL, 18, 0, 1, '2019-06-21 01:28:33', 2, 0),
(20, '2', 9, 'MOTOREDUCTOR', NULL, 19, 0, 1, '2019-06-21 01:33:39', 2, 0),
(21, '2', 10, 'MOTOREDUCTOR', NULL, 20, 0, 1, '2019-06-21 01:37:38', 2, 0),
(22, '2', 10, 'CHUMACERAS', NULL, 21, 0, 1, '2019-06-21 01:39:10', 2, 0),
(23, '2', 11, 'CADENAS   SISTEMA DE ARRASTRE DE POTES', NULL, 22, 0, 1, '2019-06-21 01:40:40', 2, 0),
(24, '2', 12, 'MOTOREDUCTOR', NULL, 23, 0, 1, '2019-06-21 01:43:23', 2, 0),
(25, '2', 12, 'TRANSMISION PIÃ‘ON CADENA', NULL, 24, 0, 1, '2019-06-21 01:45:05', 2, 0),
(26, '2', 12, 'CHUMACERAS', NULL, 25, 0, 1, '2019-06-21 01:46:11', 2, 0),
(27, '2', 12, 'TRANSMISION PIÃ‘ON', NULL, 26, 0, 1, '2019-06-21 01:47:21', 2, 0),
(28, '2', 14, 'CARTER', NULL, 27, 0, 1, '2019-06-21 01:48:30', 2, 0),
(29, '2', 14, 'BUJES', NULL, 28, 0, 1, '2019-06-21 01:49:49', 2, 0),
(30, '2', 14, 'TRANSMISION PIÃ‘ON CADENA', NULL, 29, 0, 1, '2019-06-21 01:50:50', 2, 0),
(31, '2', 15, 'UNIDAD DE MANTENIMIENTO', NULL, 30, 0, 1, '2019-06-21 01:56:35', 2, 0),
(32, '2', 16, 'BUJES', NULL, 31, 0, 1, '2019-06-21 01:58:02', 2, 0),
(33, '2', 16, 'UNIDAD DE MANTENIMIENTO', NULL, 32, 0, 1, '2019-06-21 01:59:01', 2, 0),
(34, '2', 16, 'HUSILLO', NULL, 33, 0, 1, '2019-06-21 02:01:51', 2, 0),
(35, '2', 17, 'MOTOREDUCTOR', NULL, 34, 0, 1, '2019-06-21 02:03:16', 2, 0),
(37, '2', 17, 'CADENA', NULL, 36, 0, 1, '2019-06-21 02:05:21', 2, 0),
(38, '2', 17, 'BUJES', NULL, 36, 0, 1, '2019-06-21 02:05:52', 2, 0),
(39, '2', 17, 'CHUMACERAS', NULL, 37, 0, 1, '2019-06-21 02:06:49', 2, 0),
(40, '2', 17, 'UNIDAD DE MANTENIMIENTO', NULL, 38, 0, 1, '2019-06-21 02:07:50', 2, 0),
(41, '2', 18, 'MOTOREDUCTOR', NULL, 39, 0, 1, '2019-06-21 02:09:37', 2, 0),
(42, '2', 18, 'TRANSMISION PIÃ‘ON CADENA', NULL, 40, 0, 1, '2019-06-21 02:10:58', 2, 0),
(43, '2', 18, 'BUJES', NULL, 41, 0, 1, '2019-06-21 02:12:00', 2, 0),
(44, '2', 18, 'CHUMACERAS  DE PEDESTAL', NULL, 42, 0, 1, '2019-06-21 02:12:57', 2, 0),
(45, '2', 19, 'CARTER 1', NULL, 43, 0, 1, '2019-06-21 02:14:59', 2, 0),
(46, '2', 19, 'CARTER 2', NULL, 44, 0, 1, '2019-06-21 02:16:47', 2, 0),
(47, '2', 20, 'CARTER  SALIDA DE PRODUCTO', NULL, 45, 0, 1, '2019-06-21 02:18:07', 2, 0),
(48, '2', 21, 'MOTOREDUCTOR  PRINCIPAL', NULL, 46, 0, 1, '2019-06-21 02:27:52', 2, 0),
(49, '2', 21, 'CADENA DE TRANSMISION', NULL, 47, 0, 1, '2019-06-21 02:29:13', 2, 0),
(50, '2', 21, 'CHUMACERAS', NULL, 48, 0, 1, '2019-06-21 02:29:56', 2, 0),
(51, '2', 21, 'BUJES', NULL, 49, 0, 1, '2019-06-21 02:30:51', 2, 0),
(52, '2', 21, 'TRANSMISION POR PIÃ‘ON', NULL, 50, 0, 1, '2019-06-21 02:31:58', 2, 0),
(53, '2', 22, 'MOTOREDUCTOR  AGITADOR', NULL, 51, 0, 1, '2019-06-21 02:40:46', 2, 0),
(54, '2', 23, 'MOTOREDUCTOR  BOMBA', NULL, 52, 0, 1, '2019-06-21 02:42:04', 2, 0),
(55, '2', 23, 'RODAMIENTOS   BOMBA', NULL, 53, 0, 1, '2019-06-21 02:43:18', 2, 0),
(56, '2', 24, 'MOTOREDUCTOR  AGITADOR', NULL, 54, 0, 1, '2019-06-21 02:44:24', 2, 0),
(57, '2', 25, 'MOTOREDUCTOR  BOMBA', NULL, 55, 0, 1, '2019-06-21 02:45:31', 2, 0),
(58, '2', 25, 'RODAMIENTOS   BOMBA', NULL, 56, 0, 1, '2019-06-21 02:46:46', 2, 0),
(59, '2', 26, 'MOTOREDUCTOR  PRINCIPAL', NULL, 57, 0, 1, '2019-06-21 02:47:55', 2, 0),
(60, '2', 26, 'CADENA DE TRANSMISION', NULL, 58, 0, 1, '2019-06-21 02:49:18', 2, 0),
(61, '2', 26, 'CHUMACERAS', NULL, 59, 0, 1, '2019-06-21 02:50:01', 2, 0),
(62, '2', 27, 'MOTOREDUCTOR  PRINCIPAL', NULL, 60, 0, 1, '2019-06-21 02:51:23', 2, 0),
(63, '2', 27, 'CHUMACERAS', NULL, 61, 0, 1, '2019-06-21 02:52:41', 2, 0),
(64, '2', 28, 'MOTOREDUCTOR  AGITADOR', NULL, 62, 0, 1, '2019-06-21 02:54:09', 2, 0),
(65, '2', 28, 'CHUMACERA DEL AGITADOR', NULL, 63, 0, 1, '2019-06-21 02:54:48', 2, 0),
(66, '2', 29, 'MOTOREDUCTOR  AGITADOR', NULL, 64, 0, 1, '2019-06-21 02:55:41', 2, 0),
(67, '2', 29, 'CHUMACERA DEL AGITADOR', NULL, 65, 0, 1, '2019-06-21 02:56:13', 2, 0),
(68, '2', 30, 'MOTOREDUCTOR  AGITADOR', NULL, 66, 0, 1, '2019-06-21 02:57:14', 2, 0),
(69, '2', 30, 'CHUMACERA DEL AGITADOR', NULL, 67, 0, 1, '2019-06-21 02:57:52', 2, 0),
(70, '2', 31, 'MOTOREDUCTOR  AGITADOR', NULL, 68, 0, 1, '2019-06-21 02:58:51', 2, 0),
(71, '2', 31, 'CHUMACERA DEL AGITADOR', NULL, 69, 0, 1, '2019-06-21 02:59:54', 2, 0),
(72, '2', 32, 'MOTOREDUCTOR  AGITADOR', NULL, 70, 0, 1, '2019-06-21 03:05:34', 2, 0),
(73, '2', 33, 'UNIDAD DE MANTENIMIENTO', NULL, 71, 0, 1, '2019-06-21 03:07:14', 2, 0),
(74, '2', 39, 'RIEL', NULL, 72, 0, 1, '2019-06-21 03:10:39', 2, 0),
(75, '2', 35, 'MOTOREDUCTOR  BOMBA', NULL, 73, 0, 1, '2019-06-21 03:11:47', 2, 0),
(76, '2', 35, 'RODAMIENTOS  BOMBA', NULL, 74, 0, 1, '2019-06-21 03:13:10', 2, 0),
(77, '2', 36, 'MOTOREDUCTOR  BOMBA', NULL, 75, 0, 1, '2019-06-21 03:14:08', 2, 0),
(78, '2', 36, 'RODAMIENTOS   BOMBA', NULL, 76, 0, 1, '2019-06-21 03:15:20', 2, 0),
(79, '2', 37, 'MOTOREDUCTOR  BOMBA', NULL, 77, 0, 1, '2019-06-21 03:16:15', 2, 0),
(80, '2', 37, 'RODAMIENTOS   BOMBA', NULL, 78, 0, 1, '2019-06-21 03:17:24', 2, 0),
(81, '2', 38, 'CHUMACERAS  DE PEDESTAL', NULL, 79, 0, 1, '2019-06-21 03:18:22', 2, 0);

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
(1, 2, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(2, 2, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(3, 3, 16, 9, 5, 9, 50, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(4, 3, 16, 5, 9, 9, 70, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(5, 4, 23, 13, 5, 25, 10, 2, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(6, 6, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(7, 6, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(8, 8, 23, 13, 5, 25, 10, 3, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(9, 10, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(10, 10, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(11, 11, 23, 13, 5, 25, 10, 3, 3, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(12, 13, 13, 4, 4, 10, 10, 1, 4, 73, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(13, 14, 23, 13, 5, 25, 10, 4, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(14, 15, 13, 4, 4, 10, 10, 1, 4, 73, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(15, 16, 23, 13, 5, 25, 10, 4, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(16, 17, 23, 13, 5, 25, 10, 4, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(17, 18, 13, 4, 4, 10, 10, 1, 4, 73, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(18, 19, 23, 13, 5, 25, 10, 4, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(19, 20, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(20, 20, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(21, 21, 16, 9, 5, 9, 50, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(22, 21, 16, 5, 9, 9, 70, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(23, 22, 23, 13, 5, 25, 10, 2, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(24, 24, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(25, 24, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(26, 26, 23, 13, 5, 25, 10, 3, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(27, 28, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(28, 28, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(29, 29, 23, 13, 5, 25, 10, 3, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(30, 31, 13, 4, 4, 10, 10, 1, 4, 73, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(31, 32, 23, 13, 5, 25, 10, 1, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(32, 33, 13, 4, 4, 10, 10, 1, 4, 73, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(33, 34, 23, 13, 5, 25, 10, 4, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(34, 35, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(35, 35, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(36, 38, 23, 13, 5, 25, 10, 6, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(37, 39, 23, 13, 5, 25, 10, 8, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(38, 40, 13, 4, 4, 10, 10, 1, 4, 73, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(39, 41, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(40, 41, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(41, 43, 23, 13, 5, 25, 10, 2, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(42, 44, 23, 13, 5, 25, 10, 2, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(43, 45, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(44, 45, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(45, 46, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(46, 46, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(47, 47, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(48, 47, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(49, 48, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(50, 48, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(51, 50, 23, 13, 5, 25, 10, 8, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(52, 51, 23, 13, 5, 25, 10, 6, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(53, 52, 23, 13, 5, 25, 10, 3, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(54, 53, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(55, 53, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(56, 54, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(57, 54, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(58, 55, 23, 13, 5, 25, 10, 6, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(59, 56, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(60, 56, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(61, 57, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(62, 57, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(63, 58, 23, 13, 5, 25, 10, 6, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(64, 59, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(65, 59, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(66, 61, 23, 13, 5, 25, 10, 7, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(67, 62, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(68, 62, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(69, 63, 23, 13, 5, 25, 10, 7, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(70, 64, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(71, 65, 23, 13, 5, 25, 10, 1, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(72, 66, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(73, 67, 23, 13, 5, 25, 10, 1, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(74, 68, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(75, 69, 23, 13, 5, 25, 10, 1, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(76, 70, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(77, 71, 23, 13, 5, 25, 10, 1, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(78, 72, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(79, 72, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(80, 73, 13, 4, 4, 10, 10, 1, 4, 73, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(81, 74, 23, 13, 5, 25, 10, 4, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(82, 75, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(83, 75, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(84, 76, 23, 13, 5, 25, 10, 6, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(85, 77, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(86, 77, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(87, 78, 23, 13, 5, 25, 10, 6, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(88, 79, 16, 9, 5, 9, 10, 1, 3, 75, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(89, 79, 16, 5, 9, 9, 30, 1, 3, 77, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(90, 80, 23, 13, 5, 25, 10, 6, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(91, 81, 23, 13, 5, 25, 10, 2, 2, 76, 45, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(92, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(93, 5, 13, 4, 4, 7, 5, 2, 4, 72, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(94, 23, 13, 4, 4, 7, 5, 2, 4, 72, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(95, 37, 13, 4, 4, 7, 5, 3, 4, 72, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(96, 49, 13, 4, 4, 7, 5, 5, 4, 72, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(97, 60, 13, 4, 4, 7, 5, 1, 4, 72, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(98, 7, 13, 4, 5, 7, 5, 2, 4, 74, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(99, 12, 13, 4, 5, 7, 5, 2, 4, 74, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(100, 25, 13, 4, 5, 7, 5, 2, 4, 74, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(101, 30, 13, 4, 5, 7, 5, 2, 4, 74, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(102, 42, 13, 4, 5, 7, 5, 1, 4, 74, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(103, 9, 13, 4, 5, 7, 5, 1, 4, 74, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(104, 27, 13, 4, 5, 7, 5, 1, 4, 74, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(105, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(106, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(107, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(108, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL);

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
(1, 'LAJOYA', 'cartas_lajoya', 0, 1, 0);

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
(1, 'LA JOYA', '2', 2, 1, '2019-06-20 23:36:32', 2, 'BOGOTA');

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
(1, 1, 'LLENADO', '2', 1, 1, '2019-06-20 23:37:01', 2),
(2, 1, 'EMPACADO', '1', 2, 1, '2019-06-20 23:37:17', 2),
(3, 1, 'PREPARACION', '2', 3, 1, '2019-06-20 23:37:38', 2);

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
(72, 4, 7, 46, 'Quincenal_Azul_NEGRO_Circulo_GRIS OSCURO_ISO 320.png', 'LAJOYA/imagenes/rotulos/', '', '', '2019-06-21 19:44:49', 2, 1),
(73, 4, 10, 44, 'Quincenal_Amarillo_MORADO OSCURO_Circulo_MARRON_ISO 10.png', 'LAJOYA/imagenes/rotulos/', '', '', '2019-06-21 19:44:49', 2, 1),
(74, 5, 7, 46, 'Mensual_Azul_NEGRO_Circulo_GRIS OSCURO_ISO 320.png', 'LAJOYA/imagenes/rotulos/', '', '', '2019-06-21 19:44:49', 2, 1),
(75, 5, 9, 42, 'Mensual_Amarillo_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'LAJOYA/imagenes/rotulos/', '', '', '2019-06-21 19:44:49', 2, 1),
(76, 5, 25, 45, 'Mensual_Amarillo_AZUL CLARO_Circulo_BLANCO_NLGI 2.png', 'LAJOYA/imagenes/rotulos/', '', '', '2019-06-21 19:44:49', 2, 1),
(77, 9, 9, 42, 'Anual_Amarillo_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'LAJOYA/imagenes/rotulos/', '', '', '2019-06-21 19:44:49', 2, 1);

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
(2, NULL, 2, 'confiabilidad1@ingenierosdelubricacion.com', 'Nueva', 'Empresa', 1, '0', '0', 'e10adc3949ba59abbe56e057f20f883e', '0000-00-00', 0, 0, 1, 0, '0000-00-00 00:00:00', '', 1),
(3, NULL, 3, 'crubiano@casaluker.com.co', 'Carlos', 'Rubiano', NULL, '1033759815', NULL, 'e10adc3949ba59abbe56e057f20f883e', NULL, NULL, NULL, 1, 0, '0000-00-00 00:00:00', '', 0);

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
  MODIFY `id_componentes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT de la tabla `empresas`
--
ALTER TABLE `empresas`
  MODIFY `id_empresa` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `equipos`
--
ALTER TABLE `equipos`
  MODIFY `id_equipos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `equipos_imagen`
--
ALTER TABLE `equipos_imagen`
  MODIFY `id_equipo_imagen` int NOT NULL AUTO_INCREMENT COMMENT 'codigo imagen';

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
  MODIFY `id_mecanismos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=82;

--
-- AUTO_INCREMENT de la tabla `mec_met`
--
ALTER TABLE `mec_met`
  MODIFY `id_mec_met` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=109;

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
  MODIFY `id_secciones` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `simbologia`
--
ALTER TABLE `simbologia`
  MODIFY `id_simbologia` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=78;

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
  MODIFY `id_usuario` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
