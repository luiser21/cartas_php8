-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 03-02-2025 a las 21:53:56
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
-- Base de datos: `ingenlub_cartas_solenis`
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
(21, 'Grasa', 'SULFONATO DE CALCIO', 6, '2017-07-28 20:36:02', 2, 1),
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
(20, 'NLGI 1 EP1', 'NLGI 1', 6, 1, '2018-05-04 18:03:25', 2),
(21, 'SAE 80W90', 'SAE 80W90', 17, 1, '2021-05-25 01:23:50', 3),
(22, 'SAE 20W50', 'SAE 20W50', 10, 1, '2021-05-25 01:24:27', 3),
(23, 'SAE 10W-30', 'SAE 10W-30', 3, 1, '2024-04-25 20:32:46', 2);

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
(1, 2, 'Motorreductor', '0', 1, '0', 60, 1, '2021-05-03 16:16:50', 3),
(2, 39, 'Motorreductor', '0', 1, '0', 60, 1, '2021-05-03 16:21:03', 3),
(3, 3, 'Motorreductor', '0', 1, '0', 60, 1, '2021-05-03 16:22:05', 3),
(4, 4, 'Motorreductor', '0', 1, '0', 60, 1, '2021-05-03 16:22:53', 3),
(5, 5, 'Motor', '0', 1, '0', 60, 1, '2021-05-03 16:23:45', 3),
(7, 1, 'Motor', '0', 1, '0', 60, 1, '2021-05-03 16:25:55', 3),
(8, 7, 'Motor', '0', 1, '0', 60, 1, '2021-05-03 16:26:31', 3),
(9, 8, 'Motor', '0', 1, '0', 60, 1, '2021-05-03 16:27:42', 3),
(10, 9, 'Motor', '0', 1, '0', 60, 1, '2021-05-03 16:36:40', 3),
(11, 10, 'Motor', '0', 1, '0', 60, 1, '2021-05-03 16:38:08', 3),
(12, 12, 'Motor', '0', 1, '0', 60, 1, '2021-05-03 16:39:06', 3),
(13, 13, 'Bombas centrifugas de recirculacion', '0', 1, '0', 60, 1, '2021-05-03 16:39:53', 3),
(14, 13, 'Ventilador', '0', 2, '0', 60, 1, '2021-05-03 16:40:28', 3),
(15, 13, 'Servomotor', '0', 3, '0', 60, 1, '2021-05-03 16:41:09', 3),
(16, 13, 'Bomba de piÃ±ones de llenado', '0', 4, '0', 60, 1, '2021-05-03 16:41:58', 3),
(17, 14, 'Ventilador', '0', 1, '0', 60, 1, '2021-05-03 16:47:51', 3),
(18, 14, 'Bombas de alta presion', '0', 2, '0', 60, 1, '2021-05-03 16:48:38', 3),
(19, 15, 'Unidad hidraulica (Deposito de aceite)', '0', 1, '0', 60, 1, '2021-05-03 16:50:37', 3),
(20, 16, 'Bomba', '0', 1, '0', 60, 1, '2021-05-03 16:52:51', 3),
(21, 17, 'Bombas recepcion', '0', 1, '0', 60, 1, '2021-05-03 16:53:51', 3),
(22, 17, 'Mezclado', '0', 2, '0', 60, 1, '2021-05-03 16:54:55', 3),
(23, 18, 'Bombas centrifugas', '0', 1, '0', 60, 1, '2021-05-03 16:55:49', 3),
(24, 18, 'Bomba doble diafragma', '0', 2, '0', 60, 1, '2021-05-03 16:56:38', 3),
(25, 18, 'Agitador', '0', 3, '0', 60, 1, '2021-05-03 16:57:06', 3),
(26, 19, 'Bomba salida de vertimiento', '0', 1, '0', 60, 1, '2021-05-03 17:00:50', 3),
(27, 19, 'Bomba', '0', 2, '0', 60, 1, '2021-05-03 17:01:24', 3),
(28, 20, 'Bomba', '0', 1, '0', 60, 1, '2021-05-03 17:02:40', 3),
(29, 21, 'Bombas de microburbujas y recirculacion', '0', 1, '0', 60, 1, '2021-05-03 18:05:08', 3),
(30, 21, 'Motorreductor sinfin-corona bajo', '0', 2, '0', 60, 1, '2021-05-03 18:06:46', 3),
(31, 21, 'Motorreductor mezclador', '0', 3, '0', 60, 1, '2021-05-03 18:08:12', 3),
(32, 21, 'Barredora', '0', 4, '0', 60, 1, '2021-05-03 18:08:39', 3),
(33, 22, 'Sumidero', '0', 1, '0', 60, 1, '2021-05-03 18:09:47', 3),
(34, 22, 'Motor', '0', 2, '0', 60, 1, '2021-05-03 18:10:14', 3),
(38, 24, 'Transmision', '0', 1, '0', 60, 1, '2021-05-03 18:13:34', 3),
(40, 26, 'Bombeo', '0', 1, '0', 60, 1, '2021-05-03 18:16:00', 3),
(41, 26, 'Agitador', '0', 2, '0', 60, 1, '2021-05-03 18:16:41', 3),
(42, 27, 'Motorreductor', '0', 1, '0', 60, 1, '2021-05-03 18:19:14', 3),
(43, 28, 'Agitador', '0', 1, '0', 60, 1, '2021-05-03 18:20:36', 3),
(44, 29, 'Transmision', '0', 1, '0', 60, 1, '2021-05-03 18:21:15', 3),
(45, 29, 'Elevacion', '0', 2, '0', 60, 1, '2021-05-03 18:21:43', 3),
(46, 29, 'Desplazamiento', '0', 3, '0', 60, 1, '2021-05-03 18:22:25', 3),
(47, 30, 'Bomba centrifuga', '0', 1, '0', 60, 1, '2021-05-03 18:23:51', 3),
(48, 31, 'Bomba centrifuga', '0', 1, '0', 60, 1, '2021-05-03 18:24:31', 3),
(49, 32, 'Bomba centrifuga', '0', 1, '0', 60, 1, '2021-05-03 18:25:25', 3),
(50, 33, 'Motor', '0', 1, '0', 60, 1, '2021-05-03 18:26:13', 3),
(51, 34, 'Ventilador', '0', 1, '0', 60, 1, '2021-05-03 18:26:53', 3),
(52, 34, 'Bomba de retorno', '0', 2, '0', 60, 1, '2021-05-03 18:27:29', 3),
(53, 37, 'Motor', '0', 1, '0', 60, 1, '2021-05-03 18:28:15', 3),
(54, 38, 'Motor', '0', 1, '0', 60, 1, '2021-05-03 18:31:26', 3),
(55, 36, 'Carter', '0', 1, '0', 60, 1, '2021-05-03 18:32:26', 3),
(56, 35, 'Potencia', '0', 1, '0', 60, 1, '2021-05-04 03:05:28', 3),
(57, 40, 'Transmision', '0', 1, '0', 60, 1, '2021-05-21 01:12:05', 3),
(58, 40, 'Elevacion', '0', 2, '0', 60, 1, '2021-05-21 01:26:26', 3),
(59, 41, 'Transmision', '0', 1, '0', 60, 1, '2021-05-21 04:52:12', 3),
(60, 42, 'Agitador', '0', 1, '0', 60, 1, '2022-02-09 18:18:10', 0),
(61, 43, 'Agitador', '0', 1, '0', 60, 1, '2022-02-09 18:18:16', 0),
(62, 44, 'Agitador', '0', 1, '0', 60, 1, '2022-02-09 20:51:18', 3),
(63, 29, 'Sistema hidraulico', '0', 5, '0', 60, 1, '2022-05-02 18:42:48', 3),
(66, 47, 'Bomba', '0', 1, '0', 60, 1, '2022-05-02 18:44:58', 3),
(67, 50, 'Elevacion', '0', 1, '0', 60, 1, '2023-03-15 01:14:34', 2),
(71, 29, 'PLATAFORMA', NULL, 4, NULL, 0, 1, '2024-04-26 00:54:20', 0),
(72, 52, 'MOTOR', NULL, 1, NULL, 0, 1, '2024-04-26 00:54:20', 0),
(73, 52, 'SISTEMA HIDRAULICO', NULL, 2, NULL, 0, 1, '2024-04-26 00:54:20', 0),
(74, 52, 'TRANSMISION', NULL, 3, NULL, 0, 1, '2024-04-26 01:01:17', 0),
(75, 52, 'VASTAGOS DE ACOPLAMIENTO', NULL, 4, NULL, 0, 1, '2024-04-26 01:01:17', 0),
(76, 52, 'SOPORTE DE INCLINACION', NULL, 5, NULL, 0, 1, '2024-04-26 01:01:17', 0),
(77, 52, 'PORTAHORQUILLAS', NULL, 6, NULL, 0, 1, '2024-04-26 01:01:17', 0),
(78, 53, 'SISTEMA HIDRAULICO', NULL, 1, NULL, 0, 1, '2024-04-26 01:01:17', 0),
(79, 53, 'PORTAHORQUILLAS', NULL, 2, NULL, 0, 1, '2024-04-26 01:01:17', 0);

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
(1, 'SOLENIS', 'GIRARDOTA, ANTIOQUIA', 'FAB. PROD. QUIMICOS', 'SOLENIS/imagenes/LOGOILSASJPEG.JPG', 'SOLENIS/imagenes/LOGOSOLENIS.JPG', 1, 1);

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
(1, 2, '0', 'Bomba de vacio 02-BV-01', '0', 7, '02-BV-01', 1, 0, '2021-05-02 23:28:35', 3, 0),
(2, 3, '0', 'Reactor 03-RTK-02', '0', 2, '03-RTK-02', 1, 0, '2021-05-02 23:29:27', 3, 0),
(3, 2, '0', 'Reactor 02-RTK-02', '0', 3, '02-RTK-02', 1, 0, '2021-05-02 23:30:04', 3, 0),
(4, 2, '0', 'Reactor 02-RTK-01', '0', 4, '02-RTK-01', 1, 0, '2021-05-02 23:31:11', 3, 0),
(5, 3, '0', 'Bomba de vacio 03-BV-01', '0', 5, '03-BV-01', 1, 0, '2021-05-02 23:35:51', 3, 0),
(7, 2, '0', 'Bomba de piÃ±ones 02-B-01', '0', 7, '02-B-01', 1, 0, '2021-05-02 23:45:52', 3, 0),
(8, 5, '0', 'Bomba de piÃ±ones 05-BP-01', '0', 8, '05-BP-01', 1, 0, '2021-05-02 23:47:05', 3, 0),
(9, 5, '0', 'Bomba centrifuga 05-BC-02', '0', 9, '05-BC-02', 1, 0, '2021-05-02 23:47:55', 3, 0),
(10, 5, '0', 'Bomba centrifuga 05-BC-03', '0', 10, '05-BC-03', 1, 0, '2021-05-02 23:49:18', 3, 0),
(12, 5, '0', 'Bomba centrifuga 05-BC-01', '0', 12, '05-BC-01', 1, 0, '2021-05-02 23:50:50', 3, 0),
(13, 7, '0', 'Calderin', '0', 13, '', 1, 0, '2021-05-02 23:51:22', 3, 0),
(14, 7, '0', 'Caldera', '0', 14, '', 1, 0, '2021-05-02 23:51:51', 3, 0),
(15, 1, '0', 'Filtro prensa', '0', 15, '', 1, 0, '2021-05-02 23:52:24', 3, 0),
(16, 1, '0', 'Tanque presurizador 01-TK-01', '0', 16, '01-TK-01', 1, 0, '2021-05-02 23:53:01', 3, 0),
(17, 1, '0', 'Tanque 01-TK-03', '0', 17, '01-TK-03', 1, 0, '2021-05-02 23:53:34', 3, 0),
(18, 1, '0', 'Tanque 01-TK-04', '0', 18, '01-TK-04', 1, 0, '2021-05-02 23:54:17', 3, 0),
(19, 1, '0', 'Tanque de oxidacion 01-TK-05', '0', 19, '01-TK-05', 1, 0, '2021-05-03 00:03:39', 3, 0),
(20, 1, '0', 'Tanque agua de enfriamiento 01-TK-01', '0', 20, '01-TK-01', 1, 0, '2021-05-03 00:09:34', 3, 0),
(21, 1, '0', 'Tanque de flotacion de aire disuelto 01-DAF-01', '01-DAF-01', 21, '01-DAF-01', 1, 0, '2021-05-03 00:10:29', 3, 0),
(22, 1, '0', 'Compresor de tornillo Kaeser', '0', 22, '', 1, 0, '2021-05-03 00:11:30', 3, 0),
(24, 1, '0', 'Homogeneizador', '0', 24, 'HM01', 1, 0, '2021-05-03 00:13:54', 3, 0),
(26, 4, '0', 'Reactor 04-RTK-01', '0', 26, '04-RTK-01', 1, 0, '2021-05-03 00:15:51', 3, 0),
(27, 4, '0', 'Mezclador TK-05', '0', 45, 'TK-05', 1, 0, '2021-05-03 00:17:03', 3, 0),
(28, 4, '0', 'Tanque finalizador 04-TK-01', '0', 28, '04-TK-01', 1, 0, '2021-05-03 00:17:37', 3, 0),
(29, 4, '0', 'Polipasto Hoist HST-01', 'HST-01', 29, 'HST-01', 1, 0, '2021-05-03 00:18:09', 3, 0),
(30, 6, '0', 'Bomba 06-BC-01', '0', 30, '06-BC-01', 1, 0, '2021-05-03 00:18:49', 3, 0),
(31, 6, '0', 'Bomba 06-BC-02', '0', 31, '06-BC-02', 1, 0, '2021-05-03 00:20:05', 3, 0),
(32, 3, '0', 'Bomba 03-BC-03', '0', 32, '03-BC-03', 1, 0, '2021-05-03 00:21:04', 3, 0),
(33, 9, '0', 'Extractor', '0', 33, '', 1, 0, '2021-05-03 00:22:18', 3, 0),
(34, 10, '0', 'Torre de enfriamiento', '0', 34, '', 1, 0, '2021-05-03 00:23:28', 3, 0),
(35, 10, '0', 'Ventiladores de extraccion', '0', 35, '', 1, 0, '2021-05-03 00:24:09', 3, 0),
(36, 8, '0', 'Motor diesel', '0', 36, '', 1, 0, '2021-05-03 00:24:44', 3, 0),
(37, 8, '0', 'Bomba', '0', 37, '', 1, 0, '2021-05-03 00:27:19', 3, 0),
(38, 8, '0', 'Bomba jokey de alta presion', '0', 38, '', 1, 0, '2021-05-03 00:27:50', 3, 0),
(39, 3, '0', 'Reactor 03-RTK-01', '0', 39, '03-RTK-01', 1, 0, '2021-05-03 16:20:17', 3, 0),
(40, 10, 'Caterpillar', 'Montacarga', '0', 39, '0', 1, 0, '2021-05-21 00:32:43', 3, 0),
(41, 10, '0', 'Ventilador de extraccion principal', '0', 40, '0', 1, 0, '2021-05-21 04:51:14', 3, 0),
(42, 4, '0', 'Tanque finalizador 04-TK-02', '0', 41, '04-TK-02', 1, 0, '2022-02-09 18:14:19', 3, 0),
(43, 4, '0', 'Tanque finalizador 04-TK-03', '0', 42, '04-TK-03', 1, 0, '2022-02-09 18:15:04', 3, 0),
(44, 1, '0', 'Tanque de lodos 01-TK-08', 'PT106', 106, '01-TK-08', 1, 0, '2022-02-09 18:34:06', 3, 0),
(47, 4, '0', 'Bomba 04-BE-02', '04-BE-02', 46, '04-BE-02', 1, 0, '2022-05-02 18:38:41', 3, 0),
(48, 0, 'Jungheinrich', 'Montacarga 2', '0', 46, '0', 1, 0, '2023-03-15 00:39:31', 2, 0),
(50, 10, 'Angel Mir', 'Rampa niveladora 17-RN-01', '17-RN-01', 47, '17-RN-01', 1, 0, '2023-03-15 01:12:29', 2, 0),
(52, 10, 'MITSUBISHI', 'MONTACARGA FG30S', '0', 48, '0', 1, 0, '2024-04-26 00:54:20', 0, 0),
(53, 10, 'JUNGHEINRICH', 'MONTACARGA 01-MC-04', '01-MC-04', 49, '01-MC-04', 1, 0, '2024-04-26 01:01:17', 0, 0);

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
(2, 'SOLENIS/', 'motordiesel.jpg', 36, 0, 700, 500),
(6, 'SOLENIS/', 'bombamotordiesel.jpg', 37, 0, 700, 500),
(12, 'SOLENIS/', 'filtroprensa.jpg', 15, 0, 700, 500),
(14, 'SOLENIS/', 'filtroprensa(1).jpg', 15, 0, 700, 500),
(16, 'SOLENIS/', 'tanquepresurizador01tk01.jpg', 16, 0, 700, 500),
(18, 'SOLENIS/', 'tanquepresurizador01tk01(2).jpg', 16, 0, 700, 500),
(20, 'SOLENIS/', 'tanque01tk03.jpg', 17, 0, 700, 500),
(24, 'SOLENIS/', 'tanque01tk03(3).jpg', 17, 0, 700, 500),
(26, 'SOLENIS/', 'tanque01tk03(4).jpg', 17, 0, 700, 500),
(28, 'SOLENIS/', 'tanque01tk04.jpg', 18, 0, 700, 500),
(30, 'SOLENIS/', 'tanque01tk04(2).jpg', 18, 0, 700, 500),
(38, 'SOLENIS/', 'tanquedeoxidaciÃ“n01tk05.jpg', 19, 0, 700, 500),
(40, 'SOLENIS/', 'tanquedeoxidaciÃ“n01tk05(2).jpg', 19, 0, 700, 500),
(42, 'SOLENIS/', 'tanquedeoxidaciÃ“n01tk05(3).jpg', 19, 0, 700, 500),
(44, 'SOLENIS/', 'tanqueaguaenfriamiento01tk01.jpg', 20, 0, 700, 500),
(46, 'SOLENIS/', 'tanqueaguaenfriamiento01tk01(2).jpg', 20, 0, 700, 500),
(48, 'SOLENIS/', 'tanquedeflotaciÃ“ndeairedisuelto01daf01.jpg', 21, 0, 700, 500),
(52, 'SOLENIS/', 'tanquedeflotaciÃ“ndeairedisuelto01daf01(3).jpg', 21, 0, 700, 500),
(54, 'SOLENIS/', 'tanquedeflotaciÃ“ndeairedisuelto01daf01(4).jpg', 21, 0, 700, 500),
(56, 'SOLENIS/', 'tanquedeflotaciÃ“ndeairedisuelto01daf01(5).jpg', 21, 0, 700, 500),
(60, 'SOLENIS/', 'compresordetornillokaeser.jpg', 22, 0, 700, 500),
(62, 'SOLENIS/', 'compresordetornillokaeser(2).jpg', 22, 0, 700, 500),
(64, 'SOLENIS/', 'compresordetornillokaeser(3).jpg', 22, 0, 700, 500),
(72, 'SOLENIS/', 'homogeneizadorhm01.jpg', 24, 0, 700, 500),
(78, 'SOLENIS/', 'reactor02rtk02.jpg', 3, 0, 700, 500),
(83, 'SOLENIS/', 'reactor02rtk01.jpg', 4, 0, 700, 500),
(85, 'SOLENIS/', 'reactor02rtk01(2).jpg', 4, 0, 700, 500),
(87, 'SOLENIS/', 'diapositiva38.jpg', 7, 0, 700, 500),
(89, 'SOLENIS/', 'diapositiva39.jpg', 1, 0, 700, 500),
(90, 'SOLENIS/', 'reactor03rtk02.jpg', 2, 0, 700, 500),
(95, 'SOLENIS/', 'diapositiva42.jpg', 5, 0, 700, 500),
(101, 'SOLENIS/', 'diapositiva45.jpg', 32, 0, 700, 500),
(103, 'SOLENIS/', 'reactor03rtk01.jpg', 39, 0, 700, 500),
(113, 'SOLENIS/', 'tanquefinalizador04tk01.jpg', 28, 0, 700, 500),
(119, 'SOLENIS/', 'reactor04rtk01.jpg', 26, 0, 700, 500),
(121, 'SOLENIS/', 'reactor04rtk01(2).jpg', 26, 0, 700, 500),
(123, 'SOLENIS/', 'reactor04rtk01(3).jpg', 26, 0, 700, 500),
(127, 'SOLENIS/', 'polipasto.jpg', 29, 0, 700, 500),
(129, 'SOLENIS/', 'polipasto(2).jpg', 29, 0, 700, 500),
(133, 'SOLENIS/', 'polipasto(4).jpg', 29, 0, 700, 500),
(135, 'SOLENIS/', 'diapositiva62.jpg', 8, 0, 700, 500),
(137, 'SOLENIS/', 'diapositiva63.jpg', 9, 0, 700, 500),
(139, 'SOLENIS/', 'diapositiva64.jpg', 10, 0, 700, 500),
(141, 'SOLENIS/', 'diapositiva65.jpg', 12, 0, 700, 500),
(143, 'SOLENIS/', 'diapositiva66.jpg', 30, 0, 700, 500),
(145, 'SOLENIS/', 'diapositiva67.jpg', 31, 0, 700, 500),
(147, 'SOLENIS/', 'calderin.jpg', 13, 0, 700, 500),
(157, 'SOLENIS/', 'caldera.jpg', 14, 0, 700, 500),
(159, 'SOLENIS/', 'caldera(2).jpg', 14, 0, 700, 500),
(161, 'SOLENIS/', 'caldera(3).jpg', 14, 0, 700, 500),
(163, 'SOLENIS/', 'diapositiva76.jpg', 33, 0, 700, 500),
(165, 'SOLENIS/', 'torredeenfriamiento.jpg', 34, 0, 700, 500),
(167, 'SOLENIS/', 'torredeenfriamiento(2).jpg', 34, 0, 700, 500),
(169, 'SOLENIS/', 'torredeenfriamiento(3).jpg', 34, 0, 700, 500),
(171, 'SOLENIS/', 'diapositiva80.jpg', 35, 0, 700, 500),
(173, 'SOLENIS/', 'montacargas.jpg', 40, 0, 700, 500),
(175, 'SOLENIS/', 'montacargas(2).jpg', 40, 0, 700, 500),
(177, 'SOLENIS/', 'montacargas(3).jpg', 40, 0, 700, 500),
(179, 'SOLENIS/', 'montacargas(4).jpg', 40, 0, 700, 500),
(181, 'SOLENIS/', 'montacargas(5).jpg', 40, 0, 700, 500),
(183, 'SOLENIS/', 'montacargas(6).jpg', 40, 0, 700, 500),
(185, 'SOLENIS/', 'montacargas(7).jpg', 40, 0, 700, 500),
(187, 'SOLENIS/', 'montacargas(8).jpg', 40, 0, 700, 500),
(189, 'SOLENIS/', 'montacargas(9).jpg', 40, 0, 700, 500),
(191, 'SOLENIS/', 'montacargas(10).jpg', 40, 0, 700, 500),
(193, 'SOLENIS/', 'ventiladordeextraccionprincipal.jpg', 41, 0, 700, 500),
(201, 'SOLENIS/', 'tanque01tk04(4).jpg', 18, 0, 700, 500),
(203, 'SOLENIS/', 'tanque01tk04(5).jpg', 18, 0, 700, 500),
(205, 'SOLENIS/', 'ventiladordeextraccionprincipal(2).jpg', 41, 0, 700, 500),
(207, 'SOLENIS/', 'ventiladordeextraccionprincipal(3).jpg', 41, 0, 700, 500),
(222, 'SOLENIS/', 'tanque04tk03(0).jpg', 43, 0, 700, 500),
(224, 'SOLENIS/', 'tanque04tk03(1).jpg', 43, 1, 700, 500),
(228, 'SOLENIS/', 'bombajockeydealtapresion.jpg', 38, 0, 700, 500),
(230, 'SOLENIS/', 'calderin(1).jpg', 13, 1, 700, 500),
(232, 'SOLENIS/', 'calderin(2).jpg', 13, 2, 700, 500),
(234, 'SOLENIS/', 'calderin(3).jpg', 13, 3, 700, 500),
(236, 'SOLENIS/', 'calderin(4).jpg', 13, 4, 700, 500),
(240, 'SOLENIS/', 'tanque04tk01(1).jpg', 28, 1, 700, 500),
(246, 'SOLENIS/', 'homogeneizadorhm01(2).jpg', 24, 2, 700, 500),
(250, 'SOLENIS/', 'bomba04be02.jpg', 47, 0, 700, 500),
(260, 'SOLENIS/', 'homogeneizadorhm01(3).jpg', 24, 3, 700, 500),
(262, 'SOLENIS/', 'bombamotordiesel(1).jpg', 37, 1, 700, 500),
(263, 'SOLENIS/', 'motordiesel(1).jpg', 36, 1, 700, 500),
(264, 'SOLENIS/', 'tanque01tk03(2).jpg', 17, 0, 700, 500),
(265, 'SOLENIS/', 'tanquedeflotaciÃ“ndeairedisuelto01daf01(2).jpg', 21, 0, 700, 500),
(268, 'SOLENIS/', 'reactor03rtk02(2).jpg', 2, 0, 700, 500),
(269, 'SOLENIS/', 'reactor03rtk01(2).jpg', 39, 0, 700, 500),
(270, 'SOLENIS/', 'mezcladortk05(1).jpg', 27, 0, 700, 500),
(271, 'SOLENIS/', 'reactor04rtk01(4).jpg', 26, 0, 700, 500),
(275, 'SOLENIS/', 'tanque04tk01(2).jpg', 28, 0, 700, 500),
(277, 'SOLENIS/', 'tanque04tk03(2).jpg', 43, 0, 700, 500),
(278, 'SOLENIS/', 'tanquedeflotaciÃ“ndeairedisuelto01daf01(6).jpg', 21, 0, 700, 500),
(279, 'SOLENIS/', 'tanquedeflotaciÃ“ndeairedisuelto01daf01(7).jpg', 21, 0, 700, 500),
(280, 'SOLENIS/', 'tanquedeflotaciÃ“ndeairedisuelto01daf01(8).jpg', 21, 0, 700, 500),
(281, 'SOLENIS/', 'tanquedeflotaciÃ“ndeairedisuelto01daf01(9).jpg', 21, 0, 700, 500),
(282, 'SOLENIS/', 'tanquedeflotaciÃ“ndeairedisuelto01daf01(10).jpg', 21, 0, 700, 500),
(283, 'SOLENIS/', 'tanquedeflotaciÃ“ndeairedisuelto01daf01(11).jpg', 21, 0, 700, 500),
(286, 'SOLENIS/', 'torredeenfriamiento(4).jpg', 34, 0, 700, 500),
(287, 'SOLENIS/', 'rampaniveladora17rn01.jpg', 50, 0, 700, 500),
(300, 'SOLENIS/', 'montacargafg30s(0).jpg', 52, 0, 700, 500),
(301, 'SOLENIS/', 'montacargafg30s(1).jpg', 52, 0, 700, 500),
(302, 'SOLENIS/', 'montacargafg30s(2).jpg', 52, 0, 700, 500),
(303, 'SOLENIS/', 'montacargafg30s(3).jpg', 52, 0, 700, 500),
(304, 'SOLENIS/', 'montacargafg30s(4).jpg', 52, 0, 700, 500),
(305, 'SOLENIS/', 'montacargafg30s(5).jpg', 52, 0, 700, 500),
(306, 'SOLENIS/', 'montacargafg30s(6).jpg', 52, 0, 700, 500),
(307, 'SOLENIS/', 'montacargafg30s(7).jpg', 52, 0, 700, 500),
(308, 'SOLENIS/', 'montacargafg30s(8).jpg', 52, 0, 700, 500),
(309, 'SOLENIS/', 'montacargafg30s(9).jpg', 52, 0, 700, 500),
(310, 'SOLENIS/', 'montacargafg30s(10).jpg', 52, 0, 700, 500),
(311, 'SOLENIS/', 'montacargafg30s(11).jpg', 52, 0, 700, 500),
(312, 'SOLENIS/', 'montacarga01mc04(1).jpg', 53, 0, 700, 500),
(313, 'SOLENIS/', 'montacarga01mc04(2).jpg', 53, 0, 700, 500),
(314, 'SOLENIS/', 'montacarga01mc04(3).jpg', 53, 0, 700, 500),
(315, 'SOLENIS/', 'montacarga01mc04(4).jpg', 53, 0, 700, 500),
(316, 'SOLENIS/', 'montacarga01mc04(5).jpg', 53, 0, 700, 500),
(317, 'SOLENIS/', 'montacarga01mc04(6).jpg', 53, 0, 700, 500),
(318, 'SOLENIS/', 'montacarga01mc04(7).jpg', 53, 0, 700, 500),
(320, 'SOLENIS/', 'tanque01tk04(1).jpg', 18, 0, 700, 500),
(321, 'SOLENIS/', 'reactor02rtk02(2).jpg', 3, 0, 700, 500),
(323, 'SOLENIS/', 'polipasto(3).jpg', 29, 0, 700, 500),
(324, 'SOLENIS/', 'polipasto(5).jpg', 29, 0, 700, 500),
(325, 'SOLENIS/', 'polipasto(6).jpg', 29, 0, 700, 500),
(326, 'SOLENIS/', 'tanque04tk02(1).jpg', 42, 0, 700, 500),
(327, 'SOLENIS/', 'tanque04tk02(2).jpg', 42, 0, 700, 500),
(328, 'SOLENIS/', 'tanque04tk02(3).jpg', 42, 0, 700, 500),
(329, 'SOLENIS/', 'tanque04tk02(4).jpg', 42, 0, 700, 500),
(330, 'SOLENIS/', 'polipasto(7).jpg', 29, 0, 700, 500);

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
(42, 'TELLUS S2 VX 46', '', 'Sintetico', 'Aceite', 'H2', 'SHELL', 9, 1, '2021-05-03 22:21:54', 3, NULL, NULL),
(43, 'SKF LGMT 2', '', 'Mineral', 'Grasa', 'H2', 'SKF', 11, 1, '2021-05-03 22:27:40', 3, NULL, NULL),
(44, 'OKS 451', '', 'Sintetico', 'Pelicula Solida', 'H2', 'OKS', 7, 1, '2021-05-03 22:29:31', 3, NULL, NULL),
(45, 'Mobil DTE 25 Ultra', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 9, 1, '2021-05-04 00:17:34', 3, NULL, NULL),
(46, 'Helix HX5', '', 'Sintetico', 'Aceite', 'H2', 'Shell', 22, 1, '2021-05-21 01:49:29', 3, NULL, NULL),
(47, 'Spirax S2 A 80W-90', '', 'Mineral', 'Aceite', 'H2', 'Shell', 21, 1, '2021-05-21 01:52:17', 3, NULL, NULL),
(48, 'Spirax ATF MD3', '', 'Mineral', 'Aceite', 'H2', 'Shell', 17, 1, '2021-05-21 01:55:19', 3, NULL, NULL),
(49, 'Tellus T46', '', 'Mineral', 'Aceite', 'H2', 'Shell', 9, 1, '2021-05-21 01:58:10', 3, NULL, NULL),
(50, 'Kaeser', '', 'Mineral', 'Aceite', 'H2', 'Kaeser', 9, 1, '2021-05-21 02:00:54', 3, NULL, NULL),
(51, 'Frixo F-175', '', 'Mineral', 'Grasa', 'H2', 'Frixo', 11, 1, '2021-05-21 02:43:03', 3, NULL, NULL),
(52, 'Helix HX5 15W-40', '', 'Sintetico', 'Aceite', 'H2', 'Shell', 12, 1, '2021-05-25 18:07:52', 3, NULL, NULL),
(53, 'LUBRICANTE DE CADENAS Y CABLES DE TRACCION', '', 'Mineral', 'Aceite', 'H2', 'CRC', 15, 1, '2024-04-23 21:51:11', 2, NULL, NULL),
(54, 'TELLUS S2 M 32', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 17, 1, '2024-04-23 21:54:20', 2, NULL, NULL),
(55, 'OMALA S2 GX 220', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 16, 1, '2024-04-23 22:02:40', 2, NULL, NULL),
(56, 'OMALA S2 GX 150', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 6, 1, '2024-04-23 22:04:24', 2, NULL, NULL),
(57, 'LGWA 2/1', '', 'Mineral', 'Grasa', 'H2', 'SKF', 11, 1, '2024-04-23 22:06:21', 2, NULL, NULL),
(58, 'RIMULA R5 LE', '', 'Sintetico', 'Aceite', 'H2', 'SHELL', 23, 1, '2024-04-25 20:34:44', 2, NULL, NULL),
(59, 'HEAT TRANSFER OIL S2 X', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 10, 1, '2024-05-07 19:46:31', 2, NULL, NULL);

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
(1, 'PT1', 1, 'Motorreductor', NULL, 1, 0, 1, '2021-05-03 22:09:32', 3, 0),
(3, 'PT2', 2, 'Motorreductor', NULL, 2, 0, 1, '2021-05-03 22:33:03', 3, 0),
(4, 'PT3', 3, 'Motorreductor', NULL, 3, 0, 1, '2021-05-03 22:34:31', 3, 0),
(5, 'PT4', 4, 'Motorreductor', NULL, 4, 0, 1, '2021-05-03 22:36:23', 3, 0),
(6, 'PT5', 4, 'Chumacera', NULL, 5, 0, 1, '2021-05-03 22:38:43', 3, 0),
(7, 'PT6', 5, 'Motor', NULL, 6, 0, 1, '2021-05-03 22:40:49', 3, 0),
(9, 'PT8', 7, 'Motor', NULL, 8, 0, 1, '2021-05-03 22:43:46', 3, 0),
(10, 'PT9', 8, 'Motor', NULL, 9, 0, 1, '2021-05-03 22:46:08', 3, 0),
(11, 'PT10', 9, 'Motor', NULL, 10, 0, 1, '2021-05-03 22:47:08', 3, 0),
(12, 'PT11', 10, 'Motor', NULL, 11, 0, 1, '2021-05-03 22:47:55', 3, 0),
(13, 'PT12', 11, 'Motor', NULL, 12, 0, 1, '2021-05-03 22:49:04', 3, 0),
(14, 'PT13', 12, 'Motor', NULL, 13, 0, 1, '2021-05-03 22:49:53', 3, 0),
(15, 'PT14', 13, 'Motor izquierda', NULL, 14, 0, 1, '2021-05-03 22:52:20', 3, 0),
(16, 'PT15', 13, 'Bomba izquierda', NULL, 15, 0, 1, '2021-05-03 22:53:42', 3, 0),
(17, 'PT16', 13, 'Motor derecha', NULL, 16, 0, 1, '2021-05-03 22:55:11', 3, 0),
(18, 'PT17', 13, 'Bomba derecha', NULL, 17, 0, 1, '2021-05-03 22:55:40', 3, 0),
(19, 'PT18', 14, 'Motor', NULL, 18, 0, 1, '2021-05-03 22:57:14', 3, 0),
(20, 'PT19', 15, 'Motor', NULL, 19, 0, 1, '2021-05-03 22:57:39', 3, 0),
(21, 'PT20', 16, 'Motor', NULL, 20, 0, 1, '2021-05-03 22:58:29', 3, 0),
(22, 'PT21', 17, 'Motor', NULL, 21, 0, 1, '2021-05-03 22:59:57', 3, 0),
(23, 'PT22', 18, 'Motor lado entrada', NULL, 22, 0, 1, '2021-05-03 23:02:12', 3, 0),
(24, 'PT23', 18, 'Motor lado pared', NULL, 23, 0, 1, '2021-05-03 23:02:38', 3, 0),
(25, 'PT24', 19, 'Unidad hidraulica (Deposito de aceite)', NULL, 24, 0, 1, '2021-05-03 23:18:07', 3, 0),
(27, 'PT25', 19, 'Husillo', NULL, 25, 0, 1, '2021-05-03 23:21:00', 3, 0),
(28, 'PT26', 20, 'Motor', NULL, 26, 0, 1, '2021-05-03 23:22:19', 3, 0),
(30, 'PT28', 21, 'Motor lado tanque', NULL, 28, 0, 1, '2021-05-03 23:24:32', 3, 0),
(31, 'PT29', 22, 'Motorreductor', NULL, 29, 0, 1, '2021-05-03 23:26:26', 3, 0),
(32, 'PT30', 22, 'Chumacera', NULL, 30, 0, 1, '2021-05-03 23:27:33', 3, 0),
(33, 'PT31', 23, 'Motor lado tanque', NULL, 31, 0, 1, '2021-05-03 23:32:35', 3, 0),
(34, 'PT32', 23, 'Motor lado bomba doble diafragma', NULL, 32, 0, 1, '2021-05-03 23:33:11', 3, 0),
(35, 'PT33', 24, 'Eje bomba', NULL, 33, 0, 1, '2021-05-03 23:33:56', 3, 0),
(36, 'PT34', 25, 'Motorreductor', NULL, 34, 0, 1, '2021-05-03 23:43:42', 3, 0),
(37, 'PT35', 25, 'Chumacera', NULL, 35, 0, 1, '2021-05-03 23:45:21', 3, 0),
(38, 'PT36', 26, 'Motor', NULL, 36, 0, 1, '2021-05-03 23:47:02', 3, 0),
(39, 'PT37', 27, 'Motor', NULL, 37, 0, 1, '2021-05-03 23:47:37', 3, 0),
(40, 'PT38', 28, 'Motor', NULL, 38, 0, 1, '2021-05-03 23:48:19', 3, 0),
(41, 'PT39', 29, 'Motor bomba de microburbujas', NULL, 39, 0, 1, '2021-05-03 23:49:43', 3, 0),
(43, 'PT41', 30, 'Motorreductor', NULL, 41, 0, 1, '2021-05-03 23:51:35', 3, 0),
(44, 'PT42', 31, 'Motorreductor', NULL, 42, 0, 1, '2021-05-03 23:55:48', 3, 0),
(45, 'PT43', 32, 'Motorreductor', NULL, 43, 0, 1, '2021-05-03 23:58:16', 3, 0),
(48, 'PT46', 33, 'Carter', NULL, 46, 0, 1, '2021-05-04 00:14:07', 3, 0),
(49, 'PT47', 34, 'Motor', NULL, 47, 0, 1, '2021-05-04 01:29:42', 3, 0),
(54, 'PT52', 38, 'Rodamiento lado carga', NULL, 52, 0, 1, '2021-05-04 02:23:05', 3, 0),
(55, 'PT53', 38, 'Transmision', NULL, 53, 0, 1, '2021-05-04 02:26:13', 3, 0),
(56, 'PT54', 38, 'Motor', NULL, 54, 0, 1, '2021-05-04 02:27:56', 3, 0),
(59, 'PT57', 40, 'Bomba', NULL, 57, 0, 1, '2021-05-04 02:33:37', 3, 0),
(60, 'PT58', 41, 'Motorreductor', NULL, 58, 0, 1, '2021-05-04 02:35:06', 3, 0),
(61, 'PT59', 41, 'Chumacera', NULL, 59, 0, 1, '2021-05-04 02:36:17', 3, 0),
(62, 'PT60', 42, 'Motorreductor', NULL, 60, 0, 1, '2021-05-04 02:38:38', 3, 0),
(63, 'PT61', 43, 'Motorreductor', NULL, 61, 0, 1, '2021-05-04 02:40:42', 3, 0),
(64, 'PT62', 43, 'Chumacera', NULL, 62, 0, 1, '2021-05-04 02:41:59', 3, 0),
(65, 'PT63', 44, 'Caja transmision', NULL, 63, 0, 1, '2021-05-04 02:52:54', 3, 0),
(66, 'PT64', 44, 'Motor', NULL, 64, 0, 1, '2021-05-04 02:53:49', 3, 0),
(67, 'PT65', 45, 'Cadena de elevacion', NULL, 65, 0, 1, '2021-05-04 02:54:25', 3, 0),
(68, 'PT66', 46, 'Riel trolley', NULL, 66, 0, 1, '2021-05-04 02:55:31', 3, 0),
(69, 'PT67', 47, 'Motor', NULL, 67, 0, 1, '2021-05-04 02:56:56', 3, 0),
(70, 'PT68', 48, 'Motor', NULL, 68, 0, 1, '2021-05-04 03:00:51', 3, 0),
(71, 'PT69', 49, 'Motor', NULL, 69, 0, 1, '2021-05-04 03:01:47', 3, 0),
(72, 'PT70', 50, 'Motor', NULL, 70, 0, 1, '2021-05-04 03:02:47', 3, 0),
(73, 'PT71', 51, 'Motor', NULL, 71, 0, 1, '2021-05-04 03:03:34', 3, 0),
(74, 'PT72', 52, 'Motor', NULL, 72, 0, 1, '2021-05-04 03:06:45', 3, 0),
(75, 'PT73', 56, 'Motor izquierda', NULL, 73, 0, 1, '2021-05-04 03:07:16', 3, 0),
(76, 'PT74', 56, 'Motor derecha', NULL, 74, 0, 1, '2021-05-04 03:07:37', 3, 0),
(77, 'PT75', 55, 'Carter', NULL, 75, 0, 1, '2021-05-04 03:08:54', 3, 0),
(79, 'PT76', 53, 'Rodamientos', NULL, 76, 0, 1, '2021-05-04 03:18:48', 3, 0),
(80, 'PT77', 54, 'Motor', NULL, 77, 0, 1, '2021-05-04 03:20:22', 3, 0),
(81, 'PT78', 5, 'Bomba', NULL, 78, 0, 1, '2021-05-07 17:08:31', 3, 0),
(82, '0', 49, 'Bomba', NULL, 79, 0, 1, '2021-05-07 17:12:05', 3, 0),
(85, '0', 9, 'Bomba', NULL, 82, 0, 1, '2021-05-07 17:38:46', 3, 0),
(86, '0', 10, 'Bomba', NULL, 83, 0, 1, '2021-05-07 17:43:39', 3, 0),
(87, '0', 16, 'Bomba', NULL, 84, 0, 1, '2021-05-07 17:50:09', 3, 0),
(88, '0', 18, 'Bomba lado entrada', NULL, 85, 0, 1, '2021-05-07 18:09:19', 3, 0),
(89, '0', 18, 'Bomba lado pared', NULL, 86, 0, 1, '2021-05-07 18:10:41', 3, 0),
(90, 'PT87', 57, 'Motor', NULL, 87, 0, 1, '2021-05-21 01:41:08', 3, 0),
(91, 'PT88', 57, 'Caja transmision', NULL, 88, 0, 1, '2021-05-21 02:34:36', 3, 0),
(92, 'PT89', 57, 'Pedal embrague', NULL, 89, 0, 1, '2021-05-21 02:37:38', 3, 0),
(93, 'PT90', 57, 'Diferencial', NULL, 90, 0, 1, '2021-05-21 02:47:43', 3, 0),
(94, 'PT91', 58, 'Unidad hidraulica (Deposito de aceite)', NULL, 91, 0, 1, '2021-05-21 02:52:44', 3, 0),
(95, 'PT92', 58, 'Bujes cilindros de inclinacion lado izq y der', NULL, 92, 0, 1, '2021-05-21 04:23:33', 3, 0),
(96, 'PT93', 58, 'Pasadores barra de inclinacion lado izq y der', NULL, 93, 0, 1, '2021-05-21 04:35:30', 3, 0),
(97, 'PT94', 58, 'Soporte mastil lado izq y der', NULL, 94, 0, 1, '2021-05-21 04:39:28', 3, 0),
(98, 'PT95', 58, 'Cadenas de elevacion lado izq y der', NULL, 95, 0, 1, '2021-05-21 04:43:32', 3, 0),
(99, 'PT96', 59, 'Chumaceras eje', NULL, 96, 0, 1, '2021-05-21 04:52:49', 3, 0),
(100, 'PT97', 59, 'Motor', NULL, 97, 0, 1, '2021-05-21 16:45:53', 3, 0),
(101, 'PT98', 49, 'Bomba', NULL, 98, 0, 1, '2021-05-22 01:19:23', 3, 0),
(104, 'PT82', 9, 'Bomba', NULL, 82, 0, 1, '2021-05-22 01:35:18', 3, 0),
(105, 'PT83', 10, 'Bomba', NULL, 83, 0, 1, '2021-05-22 01:37:15', 3, 0),
(106, 'PT84', 16, 'Bomba', NULL, 84, 0, 1, '2021-05-22 01:55:18', 3, 0),
(107, 'PT85', 18, 'Bomba lado entrada', NULL, 85, 0, 1, '2021-05-22 01:58:07', 3, 0),
(108, 'PT86', 18, 'Bomba lado pared', NULL, 86, 0, 1, '2021-05-22 01:58:33', 3, 0),
(109, 'PT99', 54, 'Rodamiento', NULL, 99, 0, 1, '2022-02-09 17:43:27', 3, 0),
(110, 'PT100', 60, 'Motorreductor', NULL, 100, 0, 1, '2022-02-09 18:18:10', 0, 0),
(111, 'PT101', 60, 'Chumacera', NULL, 101, 0, 1, '2022-02-09 18:18:10', 0, 0),
(112, 'PT102', 61, 'Motorreductor', NULL, 102, 0, 1, '2022-02-09 18:18:16', 0, 0),
(113, 'PT103', 61, 'Chumacera', NULL, 103, 0, 1, '2022-02-09 18:18:16', 0, 0),
(114, 'PT104', 38, 'Eje tensor lado frente', NULL, 104, 0, 1, '2022-02-09 18:27:05', 3, 0),
(115, 'PT105', 38, 'Eje tensor lado posterior', NULL, 105, 0, 1, '2022-02-09 18:29:56', 3, 0),
(116, 'PT106', 62, 'Chumacera', NULL, 106, 0, 1, '2022-02-09 20:53:46', 3, 0),
(117, 'PT112', 63, 'Unidad hidraulica', NULL, 112, 0, 1, '2022-05-02 18:53:11', 3, 0),
(120, 'PT109', 66, 'Deposito de aceite', NULL, 109, 0, 1, '2022-05-02 19:05:29', 3, 0),
(122, 'PT112', 67, 'Unidad hidraulica', NULL, 112, 0, 1, '2023-03-16 23:53:46', 2, 0),
(131, NULL, 71, 'REDUCTOR', NULL, 115, 0, 1, '2024-04-26 00:54:20', 0, 0),
(132, NULL, 71, 'CADENA DE TRANSMISION', NULL, 116, 0, 1, '2024-04-26 00:54:20', 0, 0),
(133, NULL, 51, 'REDUCTOR', NULL, 117, 0, 1, '2024-04-26 00:54:20', 0, 0),
(134, NULL, 72, 'CARTER', NULL, 118, 0, 1, '2024-04-26 00:54:20', 0, 0),
(135, NULL, 73, 'DEPOSITO', NULL, 120, 0, 1, '2024-04-26 00:54:20', 0, 0),
(138, NULL, 74, 'DIFERENCIAL', NULL, 122, 0, 1, '2024-04-26 01:01:17', 0, 0),
(139, NULL, 75, 'PASADORES IZQUIERDOS', NULL, 124, 0, 1, '2024-04-26 01:01:17', 0, 0),
(140, NULL, 75, 'PASADORES DERECHOS', NULL, 125, 0, 1, '2024-04-26 01:01:17', 0, 0),
(141, NULL, 76, 'PASADOR LADO IZQUIERDO', NULL, 126, 0, 1, '2024-04-26 01:01:17', 0, 0),
(142, NULL, 76, 'PASADOR LADO DERECHO', NULL, 127, 0, 1, '2024-04-26 01:01:17', 0, 0),
(143, NULL, 77, 'CADENAS DE ELEVACION', NULL, 128, 0, 1, '2024-04-26 01:01:17', 0, 0),
(144, NULL, 77, 'GUIA HORIZONTAL', NULL, 129, 0, 1, '2024-04-26 01:01:17', 0, 0),
(145, NULL, 77, 'GUIAS VERTICALES', NULL, 130, 0, 1, '2024-04-26 01:01:17', 0, 0),
(146, NULL, 78, 'CARTER', NULL, 131, 0, 1, '2024-04-26 01:01:17', 0, 0),
(147, NULL, 79, 'CADENAS DE ELEVACION', NULL, 132, 0, 1, '2024-04-26 01:01:17', 0, 0),
(148, NULL, 79, 'GUIAS VERTICALES', NULL, 133, 0, 1, '2024-04-26 01:01:17', 0, 0),
(149, NULL, 79, 'GUIA HORIZONTAL SUPERIOR', NULL, 134, 0, 1, '2024-04-26 01:01:17', 0, 0),
(150, NULL, 79, 'GUIA HORIZONTAL INFERIOR', NULL, 135, 0, 1, '2024-04-26 01:01:17', 0, 0),
(151, NULL, 32, 'GUIAS LADO MOTOR', NULL, 27, 0, 1, '2024-04-29 18:24:51', 0, 0),
(152, NULL, 32, 'GUIAS LADO LIBRE', NULL, 40, 0, 1, '2024-04-29 18:24:51', 0, 0),
(153, NULL, 32, 'CHUMACERA LADO MOTOR', NULL, 7, 0, 1, '2024-04-29 18:24:51', 0, 0),
(154, NULL, 32, 'CHUMACERA LADO LIBRE', NULL, 49, 0, 1, '2024-04-29 18:24:51', 0, 0),
(155, NULL, 32, 'CHUMACERA ESCUALIZABLE LADO MOTOR', NULL, 48, 0, 1, '2024-04-29 18:24:51', 0, 0),
(156, NULL, 32, 'CADENA DE TRANSMISION LADO MOTOR', NULL, 51, 0, 1, '2024-04-29 18:24:51', 0, 0),
(157, NULL, 32, 'CHUMACERA ESCUALIZABLE LADO LIBRE', NULL, 113, 0, 1, '2024-04-29 18:24:51', 0, 0),
(158, NULL, 32, 'CADENA DE TRANSMISION LADO LIBRE', NULL, 114, 0, 1, '2024-04-29 18:24:51', 0, 0);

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
(1, 1, 16, 9, 7, 9, 5, 1, 3, 497, 55, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 9, 'SI', NULL),
(2, 3, 16, 9, 7, 9, 5, 1, 3, 497, 55, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 9, 'SI', NULL),
(3, 4, 16, 9, 7, 9, 5, 1, 3, 497, 55, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, 9, 'SI', NULL),
(4, 5, 16, 9, 3, 9, 5, 1, 3, 481, 55, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(5, 6, 23, 8, 7, 21, 15, 1, 2, 498, 51, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(6, 7, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(8, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(9, 10, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(10, 11, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(11, 12, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(12, 13, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(13, 14, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(14, 15, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(15, 16, 16, 9, 3, 9, 5, 1, 4, 481, 55, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 400.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(16, 17, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(17, 18, 23, 8, 5, 26, 5, 1, 2, 492, 57, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(18, 19, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(19, 20, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(20, 21, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(21, 22, 18, 0, 0, 0, 0, 0, 0, 245, 0, '0', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(22, 23, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(23, 24, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(24, 25, 12, 9, 3, 6, 5, 1, 3, 480, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(25, 27, 21, 11, 7, 7, 5, 1, 4, 496, 53, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(26, 28, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(28, 30, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(29, 31, 18, 0, 0, 0, 0, 0, 0, 97, 0, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(30, 32, 23, 8, 7, 21, 5, 1, 2, 498, 51, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(31, 33, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(32, 34, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(33, 35, 12, 9, 3, 6, 5, 1, 4, 480, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(34, 36, 18, 0, 0, 0, 0, 0, 0, 97, 0, '0', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(35, 37, 23, 8, 7, 21, 5, 1, 2, 498, 51, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(36, 38, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(37, 39, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(38, 40, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(39, 41, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(41, 43, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(42, 44, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(43, 45, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(46, 48, 12, 9, 3, 6, 15, 1, 1, 480, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(47, 49, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(52, 54, 23, 8, 7, 21, 5, 1, 2, 498, 51, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(53, 55, 16, 9, 3, 9, 15, 1, 3, 481, 55, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(54, 56, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(57, 59, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(58, 60, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(59, 61, 23, 8, 7, 21, 15, 1, 2, 498, 51, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(61, 63, 16, 9, 5, 9, 5, 1, 3, 489, 55, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(62, 64, 23, 8, 5, 21, 15, 1, 2, 490, 51, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 13.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(63, 65, 16, 9, 7, 9, 15, 1, 3, 497, 55, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(64, 66, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(65, 67, 21, 11, 5, 7, 5, 1, 4, 488, 53, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(66, 68, 21, 11, 7, 7, 20, 1, 4, 496, 53, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(67, 69, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(68, 70, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(69, 71, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(70, 72, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(71, 73, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(72, 74, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(73, 75, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(74, 76, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(75, 77, 16, 9, 3, 30, 5, 1, 3, 483, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(76, 79, 21, 13, 7, 21, 5, 2, 2, 498, 51, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(77, 80, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(78, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(79, 81, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(80, 90, 16, 9, 3, 30, 5, 1, 3, 482, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(81, 91, 16, 9, 3, 31, 15, 1, 3, 485, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(82, 92, 23, 8, 5, 21, 15, 1, 2, 490, 51, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(83, 93, 16, 9, 3, 31, 5, 1, 3, 484, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(84, 94, 12, 9, 3, 6, 5, 1, 3, 480, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(85, 95, 23, 8, 5, 21, 10, 2, 2, 490, 51, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(86, 96, 23, 8, 5, 21, 20, 4, 2, 490, 51, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(87, 97, 23, 8, 5, 21, 10, 2, 2, 490, 51, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(88, 98, 21, 11, 4, 7, 10, 2, 4, 486, 53, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(89, 99, 23, 8, 7, 21, 30, 2, 2, 498, 51, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 2, 0, 0, 0, 0, NULL, 5, 'SI', NULL),
(90, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(91, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(92, 100, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(93, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(94, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(96, 101, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(99, 104, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(100, 105, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(101, 106, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(102, 107, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(103, 108, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(104, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(105, 0, 0, 0, 0, 30, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(106, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(107, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(108, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(109, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(110, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(111, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(112, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(113, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(116, 109, 23, 8, 6, 26, 5, 1, 2, 494, 57, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(117, 110, 16, 9, 5, 9, 5, 1, 3, 489, 55, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 4.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(118, 111, 23, 8, 5, 21, 15, 1, 2, 490, 51, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 13.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(119, 112, 16, 9, 5, 9, 5, 1, 3, 489, 55, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 4.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(120, 113, 23, 8, 5, 21, 15, 1, 2, 490, 51, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 13.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(121, 114, 23, 8, 5, 26, 5, 1, 2, 492, 57, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(122, 115, 23, 8, 5, 26, 15, 1, 2, 492, 57, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(123, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(124, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(125, 116, 23, 8, 5, 26, 20, 1, 2, 492, 57, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(126, 117, 12, 9, 5, 6, 5, 1, 1, 487, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, 9, 'SI', NULL),
(127, 117, 12, 10, 7, 6, 15, 1, 4, 495, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(130, 120, 16, 9, 5, 9, 5, 1, 4, 489, 55, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(131, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(133, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(134, 122, 12, 9, 5, 6, 5, 1, 1, 487, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(135, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(144, 131, 16, 9, 7, 9, 5, 1, 3, 497, 55, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(145, 132, 21, 11, 5, 7, 15, 1, 4, 488, 53, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, 7, 'SI', NULL),
(146, 133, 16, 9, 7, 9, 20, 1, 3, 497, 55, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(147, 134, 16, 9, 12, 30, 5, 1, 3, 504, 58, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(148, 134, 16, 5, 7, 30, 5, 1, 3, 499, 58, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(151, 135, 12, 9, 12, 6, 5, 1, 3, 503, 54, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 39.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(152, 135, 12, 5, 9, 6, 5, 1, 3, 502, 54, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 39.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(153, 138, 16, 9, 7, 31, 5, 1, 3, 500, 47, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(154, 138, 16, 5, 8, 31, 5, 1, 3, 501, 47, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(155, 139, 23, 8, 6, 25, 5, 1, 2, 493, 57, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(156, 140, 23, 8, 6, 25, 5, 1, 2, 493, 57, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(157, 141, 23, 8, 6, 25, 5, 1, 2, 493, 57, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(158, 142, 23, 8, 6, 25, 5, 1, 2, 493, 57, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(159, 143, 21, 11, 4, 7, 10, 4, 4, 486, 53, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 150.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(160, 144, 23, 8, 6, 25, 5, 2, 2, 493, 57, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(161, 145, 21, 11, 4, 7, 5, 2, 4, 486, 53, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(162, 146, 12, 9, 12, 6, 5, 1, 3, 503, 54, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 39.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(163, 147, 21, 11, 4, 7, 10, 4, 4, 486, 53, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 150.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(164, 148, 21, 11, 4, 7, 5, 2, 4, 486, 53, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(165, 149, 23, 8, 6, 25, 5, 2, 2, 493, 57, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(166, 150, 23, 8, 6, 25, 5, 2, 2, 493, 57, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(167, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(168, 62, 16, 9, 7, 9, 5, 1, 4, 497, 55, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 700.0, NULL, 2, 0, 0, 0, 0, NULL, 9, 'SI', 0),
(169, 151, 21, 11, 5, 7, 15, 2, 4, 488, 53, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(170, 152, 21, 11, 5, 7, 5, 2, 4, 488, 53, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(171, 153, 23, 8, 5, 25, 15, 1, 2, 491, 57, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(172, 154, 23, 8, 5, 25, 15, 1, 2, 491, 57, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(173, 155, 23, 8, 5, 25, 15, 1, 2, 491, 57, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(174, 156, 21, 11, 5, 7, 15, 1, 4, 488, 53, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(175, 157, 23, 8, 5, 25, 15, 1, 2, 491, 57, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(176, 158, 21, 11, 5, 7, 15, 1, 4, 488, 53, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(177, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(178, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(179, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(180, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(181, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(182, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL);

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

--
-- Volcado de datos para la tabla `ot`
--

INSERT INTO `ot` (`id_ot`, `id_planta`, `fecha_inicial`, `fecha_final`, `fecha_cierre`, `observacion_inicial`, `observacion_final`, `id_usuario_incial`, `id_usuario_final`, `fecha_registro_inical`, `fecha_registro_final`, `estado`, `tipo`) VALUES
(1, 1, '2021-08-01', '2021-08-30', '2021-11-17', 'Agosto de 2021', '100%', 2, 2, '2021-08-27', '2021-11-17', 1, ''),
(2, 2, '2021-08-01', '2021-08-01', '2021-11-17', 'Agosto 2021', '62% ejecuciÃ³n', 2, 2, '2021-08-27', '2021-11-17', 1, ''),
(3, 1, '2021-11-01', '2021-11-30', '2021-12-09', 'Noviembre de 2021', 'OK 100% ejecuciÃ³n', 2, 2, '2021-11-17', '2021-12-09', 1, ''),
(4, 2, '2021-11-01', '2021-11-30', '2021-12-09', 'Noviembre de 2021', '45% EjecuciÃ³n', 2, 2, '2021-11-17', '2021-12-09', 1, ''),
(5, 1, '2021-12-01', '2021-12-31', '2022-01-27', 'Diciembre 2021', '100% ejecucion', 2, 2, '2021-12-09', '2022-01-27', 1, ''),
(6, 2, '2021-12-01', '2021-12-31', '2022-01-27', 'Diciembre 2021', '58% Ejecucion', 2, 2, '2021-12-09', '2022-01-27', 1, ''),
(7, 1, '2022-01-01', '2022-01-31', '2022-02-09', 'B 104 Enero 2022', '100% Ejecucion', 2, 2, '2022-01-27', '2022-02-09', 1, ''),
(8, 2, '2022-01-01', '2022-01-31', '2022-02-09', 'B 106 Enero 2022', '61% Ejecucion', 2, 2, '2022-01-27', '2022-02-09', 1, ''),
(9, 1, '2022-03-01', '2022-03-31', '2022-04-27', 'B 104 Marzo de 2022', '100% ejecuciÃ³n', 2, 2, '2022-03-28', '2022-04-27', 1, ''),
(10, 2, '2022-03-01', '2022-03-31', '2022-04-27', 'B 106 Marzo de 2022', '68% EjecuciÃ³n', 2, 2, '2022-03-28', '2022-04-27', 1, ''),
(11, 2, '2022-04-01', '2022-04-30', '2022-05-05', 'Abril 2022 Bodega 106', '60% EjecuciÃ³n', 2, 2, '2022-04-27', '2022-05-05', 1, ''),
(12, 1, '2022-05-01', '2022-05-31', '2022-06-24', '', '100% ejecutado', 3, 3, '2022-05-28', '2022-06-24', 1, ''),
(13, 2, '2022-05-01', '2022-05-31', '2022-06-24', '', '73% ejecutado', 3, 3, '2022-05-28', '2022-06-24', 1, ''),
(14, 1, '2022-06-01', '2022-06-30', '2022-07-05', 'Bodega 104 - junio 2022', 'B. 104 JUNIO 2022', 3, 3, '2022-06-24', '2022-07-05', 1, ''),
(15, 2, '2022-06-01', '2022-06-30', '2022-07-05', 'Bodega 106 - junio 2022', 'B. 106 - JUNIO 2022', 3, 3, '2022-06-24', '2022-07-05', 1, ''),
(16, 1, '2022-07-01', '2022-07-31', '2022-07-25', 'B. 104 - JULIO', 'B. 104 - Julio cerrada', 3, 3, '2022-07-19', '2022-07-25', 1, ''),
(17, 2, '2022-07-01', '2022-07-31', '2022-07-25', 'B. 106 - JULIO', 'B. 106 - JUlios cerrada', 3, 3, '2022-07-19', '2022-07-25', 1, ''),
(18, 2, '2022-08-01', '2022-08-31', '2022-08-29', 'B. 106 AGO', 'B 106 2 NO EJECUTADAS', 3, 3, '2022-08-23', '2022-08-29', 1, ''),
(19, 1, '2022-09-01', '2022-09-30', '2022-09-27', 'B 104 SEPT 20', 'B 104 SEPT', 2, 2, '2022-09-20', '2022-09-27', 1, ''),
(20, 2, '2022-09-01', '2022-09-30', '2022-09-27', 'B 106 SEPT 20', 'B 106 SEPT', 2, 2, '2022-09-20', '2022-09-27', 1, ''),
(21, 1, '2022-10-01', '2022-10-31', '2022-11-16', 'Octubre 2022 Bodega 104', '100% ejecuciÃ³n', 2, 2, '2022-10-26', '2022-11-16', 1, ''),
(22, 2, '2022-10-01', '2022-10-31', '2022-11-16', 'Octubre 2022 Bodega 106', '68% EjecuciÃ³n', 2, 2, '2022-10-26', '2022-11-16', 1, ''),
(23, 1, '2022-11-01', '2022-11-30', '2022-12-20', 'B.104 Noviembre 2022', '0% Ejecucion', 2, 2, '2022-11-24', '2022-12-20', 1, ''),
(24, 2, '2022-11-01', '2022-11-30', '2022-12-20', 'B.106 Noviembre 2022', '50% EjecuciÃ³n', 2, 2, '2022-11-24', '2022-12-20', 1, ''),
(25, 1, '2022-12-01', '2022-12-31', '2022-12-28', 'Bodega 104 Diciembre 2022', '100% ejecucion', 2, 2, '2022-12-20', '2022-12-28', 1, ''),
(26, 2, '2022-12-01', '2022-12-31', '2022-12-28', 'Bodega 106 Diciembre 2022', '83% ejecucion', 2, 2, '2022-12-20', '2022-12-28', 1, ''),
(27, 1, '2023-01-01', '2023-02-28', '2023-02-21', 'B104', '100% EjecuciÃ³n', 2, 2, '2023-02-03', '2023-02-21', 1, ''),
(28, 2, '2023-01-01', '2023-02-28', '2023-02-21', 'B106', '88%', 2, 2, '2023-02-03', '2023-02-21', 1, ''),
(29, 2, '2023-03-01', '2023-03-31', '2023-03-10', 'Bodega 106 marzo', '88% EjecuciÃ³n', 2, 2, '2023-03-03', '2023-03-10', 1, ''),
(30, 1, '2023-06-01', '2023-06-30', '2023-07-26', 'Junio 2023 B-104', '100% EjecuciÃ³n', 2, 2, '2023-06-15', '2023-07-26', 1, ''),
(31, 2, '2023-06-01', '2023-06-30', '2023-07-26', 'Junio 2023 B-106', '96% EjecuciÃ³n', 2, 2, '2023-06-15', '2023-07-26', 1, ''),
(32, 1, '2023-07-01', '2023-07-31', '2023-08-02', 'Julio 2023 Bodega 104', '100% Ejecutado', 2, 2, '2023-07-26', '2023-08-02', 1, ''),
(33, 2, '2023-07-01', '2023-07-31', '2023-08-02', 'Julio 2023 Bodega 106', '68% Ejecutad', 2, 2, '2023-07-26', '2023-08-02', 1, ''),
(34, 0, '2023-08-01', '2023-08-31', '2023-09-07', 'Agosto Bodegas 104 y 106', '97% EjecuciÃ³n', 2, 2, '2023-08-24', '2023-09-07', 1, ''),
(35, 0, '2023-09-01', '2023-09-30', '2023-10-05', 'Ruta septiembre Bodegas 104 y 105', '98% Ejecucion', 2, 2, '2023-09-28', '2023-10-05', 1, ''),
(36, 0, '2023-10-01', '2023-10-31', '2023-10-31', 'Bodegas 104 y 106 octubre 2023', '92% ejecuciÃ³n', 2, 2, '2023-10-27', '2023-10-31', 1, ''),
(37, 0, '2023-11-01', '2023-11-30', '2023-12-15', 'Bodegas 104 y 106 noviembre 2023', '96% Ejecucion', 2, 2, '2023-11-22', '2023-12-15', 1, ''),
(38, 0, '2023-12-01', '2023-12-31', '2024-01-15', 'Bodegas 104 y 106 diciembre', 'Diciembre 2023', 2, 2, '2023-12-15', '2024-01-15', 1, ''),
(39, 1, '2024-01-01', '2024-01-31', '2024-02-22', 'Bodega 104 enero', '100% EjecuciÃ³n', 2, 2, '2024-01-15', '2024-02-22', 1, ''),
(40, 2, '2024-01-01', '2024-01-31', '2024-02-22', 'Bodega 106 enero 2024', '97% EjecuciÃ³n', 2, 2, '2024-01-15', '2024-02-22', 1, ''),
(41, 1, '2024-02-01', '2024-02-29', '2024-02-29', 'Bodega 104 febrero', '', 2, 2, '2024-02-22', '2024-02-29', 1, ''),
(42, 2, '2024-02-01', '2024-02-29', '2024-02-29', 'Bodega 106 febrero', '', 2, 2, '2024-02-22', '2024-02-29', 1, ''),
(43, 0, '2024-03-01', '2024-03-31', '2024-03-27', 'Marzo 2024 Bodegas 104 y 106', 'OT marzo bodega 104 y 106', 2, 2, '2024-03-22', '2024-03-27', 1, '');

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
(1, 1, 79, 21, 13, 51, 7, 5, 1, 4, 2, 4, 2, '2021-08-01', '2021-08-20', 1, '', '', 5, 5, 0),
(2, 2, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2021-08-01', '2021-08-20', 1, '', '', 5, 5, 0),
(3, 2, 27, 21, 11, 44, 7, 5, 1, 20, 4, 20, 4, '2021-08-01', '2021-08-20', 1, '', '', 5, 5, 0),
(4, 2, 32, 23, 8, 51, 7, 5, 1, 2, 2, 2, 2, '2021-08-01', '2021-08-20', 1, '', '', 5, 5, 0),
(5, 2, 35, 12, 9, 42, 3, 5, 1, 200, 4, 200, 4, '2021-08-01', '2021-08-20', 1, '', '', 5, 5, 0),
(6, 2, 37, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2021-08-01', '2021-08-20', 1, '', '', 5, 5, 0),
(7, 2, 46, 23, 8, 51, 7, 5, 6, 12, 2, 12, 2, '2021-08-01', '2021-08-20', 1, '', '', 30, 30, 0),
(8, 2, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2021-08-01', '2021-08-20', 1, '', '', 10, 10, 0),
(9, 2, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2021-08-01', '2021-08-20', 1, '', '', 15, 15, 0),
(10, 2, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2021-08-01', '2021-08-20', 1, '', '', 15, 15, 0),
(11, 2, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2021-08-01', '2021-08-20', 1, '', '', 15, 15, 0),
(12, 2, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2021-08-01', '2021-08-20', 1, '', '', 15, 15, 0),
(13, 2, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2021-08-01', '2021-08-20', 1, '', '', 5, 5, 0),
(14, 2, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2021-08-01', '2021-08-20', 1, '', '', 5, 5, 0),
(15, 2, 6, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2021-08-01', '2021-08-20', 1, '', '', 15, 15, 0),
(16, 2, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2021-08-01', '2021-08-20', 1, '', '', 5, 5, 0),
(17, 2, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2021-08-01', '2021-08-20', 1, '', '', 5, 5, 0),
(18, 2, 102, 15, 9, 42, 3, 5, 1, 500, 4, 500, 4, '2021-08-01', '2021-08-20', 1, '', '', 5, 5, 0),
(19, 2, 61, 23, 8, 51, 7, 5, 1, 4, 2, 0, 2, '2021-08-01', '0000-00-00', 2, '', '', 15, 0, 0),
(20, 2, 63, 16, 9, 42, 3, 5, 1, 4, 3, 4, 3, '2021-08-01', '2021-08-20', 1, '', '', 5, 5, 0),
(21, 2, 64, 23, 8, 51, 7, 5, 1, 13, 2, 0, 2, '2021-08-01', '0000-00-00', 2, '', '', 15, 0, 0),
(22, 2, 65, 16, 9, 42, 3, 5, 1, 4, 3, 0, 3, '2021-08-01', '0000-00-00', 2, '', '', 15, 0, 0),
(23, 2, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2021-08-01', '2021-08-20', 1, '', '', 5, 5, 0),
(24, 2, 68, 21, 11, 44, 7, 5, 1, 50, 4, 0, 4, '2021-08-01', '0000-00-00', 2, '', '', 20, 0, 0),
(25, 2, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2021-08-01', '2021-08-20', 1, '', '', 5, 5, 0),
(26, 2, 22, 23, 8, 51, 7, 5, 2, 8, 2, 8, 2, '2021-08-01', '2021-08-20', 1, '', '', 10, 10, 0),
(27, 2, 90, 16, 9, 46, 3, 5, 1, 2, 3, 0, 3, '2021-08-01', '0000-00-00', 2, '', '', 5, 0, 0),
(28, 2, 91, 16, 9, 48, 3, 5, 1, 2, 3, 0, 3, '2021-08-01', '0000-00-00', 2, '', '', 15, 0, 0),
(29, 2, 92, 23, 8, 51, 5, 5, 1, 2, 2, 0, 2, '2021-08-01', '0000-00-00', 2, '', '', 15, 0, 0),
(30, 2, 93, 16, 9, 47, 3, 5, 1, 1, 3, 0, 3, '2021-08-01', '0000-00-00', 2, '', '', 5, 0, 0),
(31, 2, 94, 12, 9, 49, 3, 5, 1, 2, 3, 0, 3, '2021-08-01', '0000-00-00', 2, '', '', 5, 0, 0),
(32, 2, 95, 23, 8, 51, 5, 5, 2, 4, 2, 0, 2, '2021-08-01', '0000-00-00', 2, '', '', 10, 0, 0),
(33, 2, 96, 23, 8, 51, 5, 5, 4, 8, 2, 0, 2, '2021-08-01', '0000-00-00', 2, '', '', 20, 0, 0),
(34, 2, 97, 23, 8, 51, 5, 5, 2, 26, 2, 0, 2, '2021-08-01', '0000-00-00', 2, '', '', 10, 0, 0),
(35, 2, 98, 21, 11, 44, 4, 5, 2, 50, 4, 0, 4, '2021-08-01', '0000-00-00', 2, '', '', 10, 0, 0),
(36, 2, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2021-08-01', '0000-00-00', 2, '', '', 30, 0, 0),
(37, 3, 79, 21, 13, 51, 7, 5, 1, 4, 2, 4, 2, '2021-11-18', '2021-11-18', 1, '', '', 5, 5, 0),
(38, 4, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2021-11-01', '2021-11-01', 1, '', '', 5, 5, 0),
(39, 4, 27, 21, 11, 44, 7, 5, 1, 20, 4, 20, 4, '2021-11-18', '2021-11-18', 1, '', '', 5, 5, 0),
(40, 4, 32, 23, 8, 51, 7, 5, 1, 2, 2, 0, 2, '2021-11-18', '0000-00-00', 2, '', '', 5, 0, 0),
(41, 4, 35, 12, 9, 42, 3, 5, 1, 200, 4, 200, 4, '2021-11-01', '2021-11-01', 1, '', '', 5, 5, 0),
(42, 4, 37, 23, 8, 51, 7, 5, 1, 4, 2, 0, 2, '2021-11-18', '0000-00-00', 2, '', '', 5, 0, 0),
(43, 4, 46, 23, 8, 51, 7, 5, 6, 12, 2, 0, 2, '2021-11-18', '0000-00-00', 2, '', '', 30, 0, 0),
(44, 4, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2021-11-01', '2021-11-01', 1, '', '', 10, 10, 0),
(45, 4, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2021-11-01', '2021-11-01', 1, '', '', 15, 15, 0),
(46, 4, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2021-11-01', '2021-11-01', 1, '', '', 15, 15, 0),
(47, 4, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2021-11-01', '2021-11-01', 1, '', '', 15, 15, 0),
(48, 4, 55, 16, 9, 42, 3, 5, 1, 10, 3, 0, 3, '2021-11-01', '0000-00-00', 2, '', '', 15, 0, 0),
(49, 4, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2021-11-01', '2021-11-01', 1, '', '', 5, 5, 0),
(50, 4, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2021-11-01', '2021-11-01', 1, '', '', 5, 5, 0),
(51, 4, 6, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2021-11-18', '2021-11-18', 1, '', '', 15, 15, 0),
(52, 4, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2021-11-01', '2021-11-01', 1, '', '', 5, 5, 0),
(53, 4, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2021-11-01', '2021-11-01', 1, '', '', 5, 5, 0),
(54, 4, 102, 15, 9, 42, 3, 5, 1, 500, 4, 500, 4, '2021-11-01', '2021-11-01', 1, '', '', 5, 5, 0),
(55, 4, 61, 23, 8, 51, 7, 5, 1, 4, 2, 0, 2, '2021-11-01', '0000-00-00', 2, '', '', 15, 0, 0),
(56, 4, 63, 16, 9, 42, 3, 5, 1, 4, 3, 0, 3, '2021-11-01', '0000-00-00', 2, '', '', 5, 0, 0),
(57, 4, 64, 23, 8, 51, 7, 5, 1, 13, 2, 0, 2, '2021-11-01', '0000-00-00', 2, '', '', 15, 0, 0),
(58, 4, 65, 16, 9, 42, 7, 5, 1, 4, 3, 0, 3, '2021-11-01', '0000-00-00', 2, '', '', 15, 0, 0),
(59, 4, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2021-11-01', '2021-11-01', 1, '', '', 5, 5, 0),
(60, 4, 68, 21, 11, 44, 7, 5, 1, 50, 4, 0, 4, '2021-11-01', '0000-00-00', 2, '', '', 20, 0, 0),
(61, 4, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2021-11-01', '2021-11-01', 1, '', '', 5, 5, 0),
(62, 4, 22, 23, 8, 51, 7, 5, 2, 8, 2, 8, 2, '2021-11-18', '2021-11-18', 1, '', NULL, 10, 10, 0),
(63, 4, 90, 16, 9, 46, 3, 5, 1, 2, 3, 0, 3, '2021-11-01', '0000-00-00', 2, '', '', 5, 0, 0),
(64, 4, 91, 16, 9, 48, 3, 5, 1, 2, 3, 0, 3, '2021-11-01', '0000-00-00', 2, '', '', 15, 0, 0),
(65, 4, 92, 23, 8, 51, 5, 5, 1, 2, 2, 0, 2, '2021-11-01', '0000-00-00', 2, '', '', 15, 0, 0),
(66, 4, 93, 16, 9, 47, 3, 5, 1, 1, 3, 0, 3, '2021-11-01', '0000-00-00', 2, '', '', 5, 0, 0),
(67, 4, 94, 12, 9, 49, 3, 5, 1, 2, 3, 0, 3, '2021-11-01', '0000-00-00', 2, '', '', 5, 0, 0),
(68, 4, 95, 23, 8, 51, 5, 5, 2, 4, 2, 0, 2, '2021-11-01', '0000-00-00', 2, '', '', 10, 0, 0),
(69, 4, 96, 23, 8, 51, 5, 5, 4, 8, 2, 0, 2, '2021-11-01', '0000-00-00', 2, '', '', 20, 0, 0),
(70, 4, 97, 23, 8, 51, 5, 5, 2, 26, 2, 0, 2, '2021-11-01', '0000-00-00', 2, '', '', 10, 0, 0),
(71, 4, 98, 21, 11, 44, 4, 5, 2, 50, 4, 0, 4, '2021-11-01', '0000-00-00', 2, '', '', 10, 0, 0),
(72, 4, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2021-11-01', '0000-00-00', 2, '', '', 30, 0, 0),
(101, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0),
(102, 5, 77, 16, 9, 52, 3, 5, 1, 3, 3, 3, 3, '2021-12-01', '2021-12-10', 1, '', '', 5, 5, 0),
(103, 6, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2021-12-01', '2021-12-10', 1, '', '', 5, 5, 0),
(104, 6, 32, 23, 8, 51, 7, 5, 1, 2, 2, 2, 2, '2021-12-01', '2021-12-10', 1, '', '', 5, 5, 0),
(105, 6, 35, 12, 9, 42, 3, 5, 1, 200, 4, 200, 4, '2021-12-01', '2021-12-10', 1, '', '', 5, 5, 0),
(106, 6, 37, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2021-12-01', '2021-12-10', 1, '', '', 5, 5, 0),
(107, 6, 46, 23, 8, 51, 7, 5, 6, 12, 2, 12, 2, '2021-12-01', '2021-12-10', 1, '', '', 30, 30, 0),
(108, 6, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2021-12-01', '2021-12-10', 1, '', '', 10, 10, 0),
(109, 6, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2021-12-01', '2021-12-10', 1, '', '', 15, 15, 0),
(110, 6, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2021-12-01', '2021-12-10', 1, '', '', 15, 15, 0),
(111, 6, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2021-12-01', '2021-12-10', 1, '', '', 15, 15, 0),
(112, 6, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2021-12-01', '2021-12-10', 1, '', '', 15, 15, 0),
(113, 6, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2021-12-01', '2021-12-10', 1, '', '', 5, 5, 0),
(114, 6, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2021-12-01', '2021-12-10', 1, '', '', 5, 5, 0),
(115, 6, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2021-12-01', '2021-12-10', 1, '', '', 5, 5, 0),
(116, 6, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2021-12-01', '2021-12-10', 1, '', '', 5, 5, 0),
(117, 6, 102, 15, 9, 42, 3, 5, 1, 500, 4, 500, 4, '2021-12-01', '2021-12-10', 1, '', '', 5, 5, 0),
(118, 6, 61, 23, 8, 51, 7, 5, 1, 4, 2, 0, 2, '2021-12-01', '0000-00-00', 2, '', '', 15, 0, 0),
(119, 6, 63, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2021-12-01', '0000-00-00', 2, '', '', 5, 0, 0),
(120, 6, 64, 23, 8, 51, 7, 5, 1, 13, 2, 0, 2, '2021-12-01', '0000-00-00', 2, '', '', 15, 0, 0),
(121, 6, 65, 16, 9, 42, 7, 5, 1, 4, 3, 4, 3, '2021-12-01', '2021-12-10', 1, '', '', 15, 15, 0),
(122, 6, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2021-12-01', '2021-12-10', 1, '', '', 5, 5, 0),
(123, 6, 68, 21, 11, 44, 7, 5, 1, 50, 4, 50, 4, '2021-12-01', '2021-12-10', 1, '', '', 20, 20, 0),
(124, 6, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2021-12-01', '2021-12-10', 1, '', '', 5, 5, 0),
(125, 6, 90, 16, 9, 46, 3, 5, 1, 2, 3, 0, 3, '2021-12-01', '0000-00-00', 2, '', '', 5, 0, 0),
(126, 6, 91, 16, 9, 48, 3, 5, 1, 2, 3, 0, 3, '2021-12-01', '0000-00-00', 2, '', '', 15, 0, 0),
(127, 6, 92, 23, 8, 51, 5, 5, 1, 2, 2, 0, 2, '2021-12-01', '0000-00-00', 2, '', '', 15, 0, 0),
(128, 6, 93, 16, 9, 47, 3, 5, 1, 1, 3, 0, 3, '2021-12-01', '0000-00-00', 2, '', '', 5, 0, 0),
(129, 6, 94, 12, 9, 49, 3, 5, 1, 2, 3, 0, 3, '2021-12-01', '0000-00-00', 2, '', '', 5, 0, 0),
(130, 6, 95, 23, 8, 51, 5, 5, 2, 4, 2, 0, 2, '2021-12-01', '0000-00-00', 2, '', '', 10, 0, 0),
(131, 6, 96, 23, 8, 51, 5, 5, 4, 8, 2, 0, 2, '2021-12-01', '0000-00-00', 2, '', '', 20, 0, 0),
(132, 6, 97, 23, 8, 51, 5, 5, 2, 26, 2, 0, 2, '2021-12-01', '0000-00-00', 2, '', '', 10, 0, 0),
(133, 6, 98, 21, 11, 44, 4, 5, 2, 50, 4, 0, 4, '2021-12-01', '0000-00-00', 2, '', '', 10, 0, 0),
(134, 6, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2021-12-01', '0000-00-00', 2, '', '', 30, 0, 0),
(166, 7, 77, 16, 9, 52, 3, 5, 1, 3, 3, 3, 3, '2022-01-01', '0000-00-00', 1, '', '', 5, 5, 0),
(167, 8, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2022-01-01', '2022-01-01', 1, '', '', 5, 5, 0),
(168, 8, 35, 12, 9, 42, 3, 5, 1, 200, 4, 200, 4, '2022-01-01', '2022-01-01', 1, '', '', 5, 5, 0),
(169, 8, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2022-01-01', '2022-01-01', 1, '', '', 10, 10, 0),
(170, 8, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2022-01-01', '2022-01-01', 1, '', '', 15, 15, 0),
(171, 8, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-01-01', '2022-01-01', 1, '', '', 15, 15, 0),
(172, 8, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-01-01', '2022-01-01', 1, '', '', 15, 15, 0),
(173, 8, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2022-01-01', '2022-01-01', 1, '', '', 15, 15, 0),
(174, 8, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-01-01', '2022-01-01', 1, '', '', 5, 5, 0),
(175, 8, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-01-01', '2022-01-01', 1, '', '', 5, 5, 0),
(176, 8, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-01-01', '2022-01-01', 1, '', '', 5, 5, 0),
(177, 8, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-01-01', '2022-01-01', 1, '', '', 5, 5, 0),
(178, 8, 102, 15, 9, 42, 3, 5, 1, 500, 4, 500, 4, '2022-01-01', '2022-01-01', 1, '', '', 5, 5, 0),
(179, 8, 61, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2022-01-01', '2022-01-01', 1, '', '', 15, 15, 0),
(180, 8, 63, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-01-01', '0000-00-00', 2, '', '', 5, 0, 0),
(181, 8, 64, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2022-01-01', '2022-01-01', 1, '', '', 15, 15, 0),
(182, 8, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2022-01-09', '2022-01-09', 1, '', '', 5, 5, 0),
(183, 8, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2022-01-01', '2022-01-01', 1, '', '', 5, 5, 0),
(184, 8, 90, 16, 9, 46, 3, 5, 1, 2, 3, 0, 3, '2022-01-01', '0000-00-00', 2, '', '', 5, 0, 0),
(185, 8, 91, 16, 9, 48, 3, 5, 1, 2, 3, 0, 3, '2022-01-01', '0000-00-00', 2, '', '', 15, 0, 0),
(186, 8, 92, 23, 8, 51, 5, 5, 1, 2, 2, 0, 2, '2022-01-01', '0000-00-00', 2, '', '', 15, 0, 0),
(187, 8, 93, 16, 9, 47, 3, 5, 1, 1, 3, 0, 3, '2022-01-01', '0000-00-00', 2, '', '', 5, 0, 0),
(188, 8, 94, 12, 9, 49, 3, 5, 1, 2, 3, 0, 3, '2022-01-01', '0000-00-00', 2, '', '', 5, 0, 0),
(189, 8, 95, 23, 8, 51, 5, 5, 2, 4, 2, 0, 2, '2022-01-01', '0000-00-00', 2, '', '', 10, 0, 0),
(190, 8, 96, 23, 8, 51, 5, 5, 4, 8, 2, 0, 2, '2022-01-01', '0000-00-00', 2, '', '', 20, 0, 0),
(191, 8, 97, 23, 8, 51, 5, 5, 2, 26, 2, 0, 2, '2022-01-01', '0000-00-00', 2, '', '', 10, 0, 0),
(192, 8, 98, 21, 11, 44, 4, 5, 2, 50, 4, 0, 4, '2022-01-01', '0000-00-00', 2, '', '', 10, 0, 0),
(193, 8, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2022-01-01', '0000-00-00', 2, '', '', 30, 0, 0),
(198, 9, 79, 21, 13, 51, 7, 5, 1, 4, 2, 4, 2, '2022-03-01', '2022-03-28', 1, '', '', 5, 5, 0),
(199, 9, 109, 23, 8, 43, 6, 5, 1, 4, 2, 4, 2, '2022-03-01', '2022-03-28', 1, '', '', 5, 5, 0),
(201, 10, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2022-03-01', '2022-03-28', 1, '', '', 5, 5, 0),
(202, 10, 27, 21, 11, 44, 7, 5, 1, 20, 4, 20, 4, '2022-03-01', '2022-03-28', 1, '', '', 5, 5, 0),
(203, 10, 32, 23, 8, 51, 7, 5, 1, 2, 2, 2, 2, '2022-03-10', '2022-03-28', 1, '', '', 5, 5, 0),
(204, 10, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2022-03-01', '2022-03-28', 1, '', '', 5, 5, 0),
(205, 10, 37, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2022-03-10', '2022-03-28', 1, '', '', 5, 5, 0),
(206, 10, 46, 23, 8, 51, 7, 5, 6, 12, 2, 12, 2, '2022-03-10', '2022-03-28', 1, '', '', 30, 30, 0),
(207, 10, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2022-03-01', '2022-03-28', 1, '', '', 10, 10, 0),
(208, 10, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2022-03-01', '2022-03-28', 1, '', '', 15, 15, 0),
(209, 10, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-03-01', '2022-03-28', 1, '', '', 15, 15, 0),
(210, 10, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-03-01', '2022-03-28', 1, '', '', 15, 15, 0),
(211, 10, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2022-03-01', '2022-03-28', 1, '', '', 15, 15, 0),
(212, 10, 114, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-03-01', '2022-03-28', 1, '', '', 5, 5, 0),
(213, 10, 115, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-03-01', '2022-03-28', 1, '', '', 15, 15, 0),
(214, 10, 116, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-03-01', '2022-03-28', 1, '', '', 20, 20, 0),
(215, 10, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-03-01', '2022-03-28', 1, '', '', 5, 5, 0),
(216, 10, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-03-01', '2022-03-28', 1, '', '', 5, 5, 0),
(217, 10, 6, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2022-03-01', '2022-03-28', 1, '', '', 15, 15, 0),
(218, 10, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-03-01', '2022-03-28', 1, '', '', 5, 5, 0),
(219, 10, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-03-01', '2022-03-28', 1, '', '', 5, 5, 0),
(220, 10, 102, 15, 9, 42, 3, 5, 1, 500, 4, 500, 4, '2022-03-01', '2022-03-28', 1, '', '', 5, 5, 0),
(221, 10, 63, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-03-01', '0000-00-00', 2, '', '', 5, 0, 0),
(222, 10, 65, 16, 9, 42, 7, 5, 1, 4, 3, 4, 3, '2022-03-10', '2022-03-28', 1, '', '', 15, 15, 0),
(223, 10, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2022-03-01', '2022-03-28', 1, '', '', 5, 5, 0),
(224, 10, 68, 21, 11, 44, 7, 5, 1, 50, 4, 50, 4, '2022-03-10', '2022-03-28', 1, '', '', 20, 20, 0),
(225, 10, 110, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-03-01', '0000-00-00', 2, '', '', 5, 0, 0),
(226, 10, 112, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-03-01', '0000-00-00', 2, '', '', 5, 0, 0),
(227, 10, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2022-03-01', '2022-03-28', 1, '', '', 5, 5, 0),
(228, 10, 18, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-03-01', '2022-03-28', 1, '', '', 5, 5, 0),
(229, 10, 90, 16, 9, 46, 3, 5, 1, 2, 3, 0, 3, '2022-03-01', '0000-00-00', 2, '', '', 5, 0, 0),
(230, 10, 91, 16, 9, 48, 3, 5, 1, 2, 3, 0, 3, '2022-03-01', '0000-00-00', 2, '', '', 15, 0, 0),
(231, 10, 92, 23, 8, 51, 5, 5, 1, 2, 2, 0, 2, '2022-03-01', '0000-00-00', 2, '', '', 15, 0, 0),
(232, 10, 93, 16, 9, 47, 3, 5, 1, 1, 3, 0, 3, '2022-03-01', '0000-00-00', 2, '', '', 5, 0, 0),
(233, 10, 94, 12, 9, 49, 3, 5, 1, 2, 3, 0, 3, '2022-03-01', '0000-00-00', 2, '', '', 5, 0, 0),
(234, 10, 95, 23, 8, 51, 5, 5, 2, 4, 2, 0, 2, '2022-03-01', '0000-00-00', 2, '', '', 10, 0, 0),
(235, 10, 96, 23, 8, 51, 5, 5, 4, 8, 2, 0, 2, '2022-03-01', '0000-00-00', 2, '', '', 20, 0, 0),
(236, 10, 97, 23, 8, 51, 5, 5, 2, 26, 2, 0, 2, '2022-03-01', '0000-00-00', 2, '', '', 10, 0, 0),
(237, 10, 98, 21, 11, 44, 4, 5, 2, 50, 4, 0, 4, '2022-03-01', '0000-00-00', 2, '', '', 10, 0, 0),
(238, 10, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2022-03-01', '0000-00-00', 2, '', '', 30, 0, 0),
(264, 11, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2022-04-04', '2022-04-29', 1, '', '', 5, 5, 0),
(265, 11, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2022-04-04', '2022-04-29', 1, '', '', 5, 5, 0),
(266, 11, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2022-04-12', '2022-04-29', 1, '', '', 10, 10, 0),
(267, 11, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2022-04-04', '2022-04-29', 1, '', '', 15, 15, 0),
(268, 11, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-04-04', '2022-04-29', 1, '', '', 15, 15, 0),
(269, 11, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-04-04', '2022-04-29', 1, '', '', 15, 15, 0),
(270, 11, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2022-04-04', '2022-04-29', 1, '', '', 15, 15, 0),
(271, 11, 114, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-04-27', '2022-04-29', 1, '', '', 5, 5, 0),
(272, 11, 115, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-04-27', '2022-04-29', 1, '', '', 15, 15, 0),
(273, 11, 116, 23, 8, 43, 5, 5, 1, 4, 2, 0, 2, '2022-04-27', '0000-00-00', 2, '', '', 20, 0, 0),
(274, 11, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-04-04', '2022-04-29', 1, '', '', 5, 5, 0),
(275, 11, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-04-04', '2022-04-29', 1, '', '', 5, 5, 0),
(276, 11, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-04-04', '2022-04-29', 1, '', '', 5, 5, 0),
(277, 11, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-04-04', '2022-04-29', 1, '', '', 5, 5, 0),
(278, 11, 102, 15, 9, 42, 3, 5, 1, 500, 4, 500, 4, '2022-04-04', '2022-04-29', 1, '', '', 5, 5, 0),
(279, 11, 61, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2022-04-01', '2022-04-29', 1, '', '', 15, 15, 0),
(280, 11, 63, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-04-01', '0000-00-00', 2, '', '', 5, 0, 0),
(281, 11, 64, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2022-04-01', '2022-04-29', 1, '', '', 15, 15, 0),
(282, 11, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2022-04-27', '2022-04-29', 1, '', '', 5, 5, 0),
(283, 11, 110, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-04-01', '0000-00-00', 2, '', '', 5, 0, 0),
(284, 11, 111, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2022-04-01', '2022-04-29', 1, '', '', 15, 15, 0),
(285, 11, 112, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-04-01', '0000-00-00', 2, '', '', 5, 0, 0),
(286, 11, 113, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2022-04-01', '2022-04-29', 1, '', '', 15, 15, 0),
(287, 11, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2022-04-04', '2022-04-29', 1, '', '', 5, 5, 0),
(288, 11, 18, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-04-27', '2022-04-29', 1, '', '', 5, 5, 0),
(289, 11, 90, 16, 9, 46, 3, 5, 1, 2, 3, 0, 3, '2022-04-01', '0000-00-00', 2, '', '', 5, 0, 0),
(290, 11, 91, 16, 9, 48, 3, 5, 1, 2, 3, 0, 3, '2022-04-01', '0000-00-00', 2, '', '', 15, 0, 0),
(291, 11, 92, 23, 8, 51, 5, 5, 1, 2, 2, 0, 2, '2022-04-01', '0000-00-00', 2, '', '', 15, 0, 0),
(292, 11, 93, 16, 9, 47, 3, 5, 1, 1, 3, 0, 3, '2022-04-01', '0000-00-00', 2, '', '', 5, 0, 0),
(293, 11, 94, 12, 9, 49, 3, 5, 1, 2, 3, 0, 3, '2022-04-01', '0000-00-00', 2, '', '', 5, 0, 0),
(294, 11, 95, 23, 8, 51, 5, 5, 2, 4, 2, 0, 2, '2022-04-01', '0000-00-00', 2, '', '', 10, 0, 0),
(295, 11, 96, 23, 8, 51, 5, 5, 4, 8, 2, 0, 2, '2022-04-01', '0000-00-00', 2, '', '', 20, 0, 0),
(296, 11, 97, 23, 8, 51, 5, 5, 2, 26, 2, 0, 2, '2022-04-01', '0000-00-00', 2, '', '', 10, 0, 0),
(297, 11, 98, 21, 11, 44, 4, 5, 2, 50, 4, 0, 4, '2022-04-01', '0000-00-00', 2, '', '', 10, 0, 0),
(298, 11, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2022-04-01', '0000-00-00', 2, '', '', 30, 0, 0),
(327, 12, 109, 23, 8, 43, 6, 5, 1, 4, 2, 4, 2, '2022-05-27', '2022-05-31', 1, '', '', 5, 5, 0),
(328, 13, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2022-05-06', '2022-05-31', 1, '', '', 5, 5, 0),
(329, 13, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2022-05-06', '2022-05-31', 1, '', '', 5, 5, 0),
(330, 13, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2022-05-14', '2022-05-31', 1, '', '', 10, 10, 0),
(331, 13, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2022-05-06', '2022-05-31', 1, '', '', 15, 15, 0),
(332, 13, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-05-06', '2022-05-31', 1, '', '', 15, 15, 0),
(333, 13, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-05-06', '2022-05-31', 1, '', '', 15, 15, 0),
(334, 13, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2022-05-06', '2022-05-31', 1, '', '', 15, 15, 0),
(335, 13, 114, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-05-29', '2022-05-31', 1, '', '', 5, 5, 0),
(336, 13, 115, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-05-29', '2022-05-31', 1, '', '', 15, 15, 0),
(337, 13, 116, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-05-01', '2022-05-31', 1, '', '', 20, 20, 0),
(338, 13, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-05-06', '2022-05-31', 1, '', '', 5, 5, 0),
(339, 13, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-05-06', '2022-05-31', 1, '', '', 5, 5, 0),
(340, 13, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-05-06', '2022-05-31', 1, '', '', 5, 5, 0),
(341, 13, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-05-06', '2022-05-31', 1, '', '', 5, 5, 0),
(342, 13, 102, 15, 9, 42, 3, 5, 1, 500, 4, 500, 4, '2022-05-06', '2022-05-31', 1, '', '', 5, 5, 0),
(343, 13, 63, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2022-05-01', '2022-05-31', 1, '', '', 5, 5, 0),
(344, 13, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2022-05-29', '2022-05-31', 1, '', '', 5, 5, 0),
(345, 13, 110, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2022-05-01', '2022-05-31', 1, '', '', 5, 5, 0),
(346, 13, 112, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2022-05-01', '2022-05-31', 1, '', '', 5, 5, 0),
(347, 13, 117, 12, 9, 49, 3, 5, 1, 4, 1, 4, 1, '2022-05-01', '2022-05-31', 1, '', '', 5, 5, 0),
(348, 13, 117, 12, 10, 49, 7, 5, 1, 200, 4, 200, 4, '2022-05-01', '2022-05-31', 1, '', '', 15, 15, 0),
(349, 13, 118, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2022-05-01', '2022-05-31', 1, '', '', 15, 15, 0),
(350, 13, 119, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2022-05-01', '2022-05-31', 1, '', '', 15, 15, 0),
(351, 13, 120, 16, 9, 42, 5, 5, 1, 500, 4, 500, 4, '2022-05-01', '2022-05-31', 1, '', '', 5, 5, 0),
(352, 13, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2022-05-06', '2022-05-31', 1, '', '', 5, 5, 0),
(353, 13, 18, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-05-29', '2022-05-31', 1, '', '', 5, 5, 0),
(354, 13, 90, 16, 9, 46, 3, 5, 1, 2, 3, 0, 3, '2022-05-01', '0000-00-00', 2, '', '', 5, 0, 0),
(355, 13, 91, 16, 9, 48, 3, 5, 1, 2, 3, 0, 3, '2022-05-01', '0000-00-00', 2, '', '', 15, 0, 0),
(356, 13, 92, 23, 8, 51, 5, 5, 1, 2, 2, 0, 2, '2022-05-01', '0000-00-00', 2, '', '', 15, 0, 0),
(357, 13, 93, 16, 9, 47, 3, 5, 1, 1, 3, 0, 3, '2022-05-01', '0000-00-00', 2, '', '', 5, 0, 0),
(358, 13, 94, 12, 9, 49, 3, 5, 1, 2, 3, 0, 3, '2022-05-01', '0000-00-00', 2, '', '', 5, 0, 0),
(359, 13, 95, 23, 8, 51, 5, 5, 2, 4, 2, 0, 2, '2022-05-01', '0000-00-00', 2, '', '', 10, 0, 0),
(360, 13, 96, 23, 8, 51, 5, 5, 4, 8, 2, 0, 2, '2022-05-01', '0000-00-00', 2, '', '', 20, 0, 0),
(361, 13, 97, 23, 8, 51, 5, 5, 2, 26, 2, 0, 2, '2022-05-01', '0000-00-00', 2, '', '', 10, 0, 0),
(362, 13, 98, 21, 11, 44, 4, 5, 2, 50, 4, 0, 4, '2022-05-01', '0000-00-00', 2, '', '', 10, 0, 0),
(363, 13, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2022-05-01', '0000-00-00', 2, '', '', 30, 0, 0),
(391, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0),
(392, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0),
(393, 14, 79, 21, 13, 51, 7, 5, 1, 4, 2, 4, 2, '2022-06-26', '2022-06-26', 1, '', '', 5, 5, 0),
(394, 15, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2022-06-07', '2022-06-29', 1, '', '', 5, 5, 0),
(395, 15, 27, 21, 11, 44, 7, 5, 1, 20, 4, 20, 4, '2022-06-26', '2022-06-29', 1, '', '', 5, 5, 0),
(396, 15, 32, 23, 8, 51, 7, 5, 1, 2, 2, 2, 2, '2022-06-26', '2022-06-29', 1, '', '', 5, 5, 0),
(397, 15, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2022-06-07', '2022-06-29', 1, '', '', 5, 5, 0),
(398, 15, 37, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2022-06-26', '2022-06-29', 1, '', '', 5, 5, 0),
(399, 15, 46, 23, 8, 51, 7, 5, 6, 12, 2, 12, 2, '2022-06-26', '2022-06-29', 1, '', '', 30, 30, 0),
(400, 15, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2022-06-15', '2022-06-29', 1, '', '', 10, 10, 0),
(401, 15, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2022-06-07', '2022-06-29', 1, '', '', 15, 15, 0),
(402, 15, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-06-07', '2022-06-29', 1, '', '', 15, 15, 0),
(403, 15, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-06-07', '2022-06-29', 1, '', '', 15, 15, 0),
(404, 15, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2022-06-07', '2022-06-29', 1, '', '', 15, 15, 0),
(405, 15, 114, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-06-30', '2022-06-29', 1, '', '', 5, 5, 0),
(406, 15, 115, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-06-30', '2022-06-29', 1, '', '', 15, 15, 0),
(407, 15, 116, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-06-30', '2022-06-29', 1, '', '', 20, 20, 0),
(408, 15, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-06-07', '2022-06-29', 1, '', '', 5, 5, 0),
(409, 15, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-06-07', '2022-06-29', 1, '', '', 5, 5, 0),
(410, 15, 6, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2022-06-26', '2022-06-29', 1, '', '', 15, 15, 0),
(411, 15, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-06-07', '2022-06-29', 1, '', '', 5, 5, 0),
(412, 15, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-06-07', '2022-06-29', 1, '', '', 5, 5, 0),
(413, 15, 102, 15, 9, 42, 3, 5, 1, 500, 4, 500, 4, '2022-06-07', '2022-06-29', 1, '', '', 5, 5, 0),
(414, 15, 63, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2022-06-30', '2022-06-29', 1, '', '', 5, 5, 0),
(415, 15, 65, 16, 9, 42, 7, 5, 1, 4, 3, 4, 3, '2022-06-26', '2022-06-29', 1, '', '', 15, 15, 0),
(416, 15, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2022-06-30', '2022-06-29', 1, '', '', 5, 5, 0),
(417, 15, 68, 21, 11, 44, 7, 5, 1, 50, 4, 50, 4, '2022-06-26', '2022-06-29', 1, '', '', 20, 20, 0),
(418, 15, 110, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-06-30', '0000-00-00', 2, '', '', 5, 0, 0),
(419, 15, 112, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-06-30', '0000-00-00', 2, '', '', 5, 0, 0),
(420, 15, 117, 12, 9, 49, 3, 5, 1, 4, 1, 4, 1, '2022-06-07', '2022-06-29', 1, '', '', 5, 5, 0),
(421, 15, 118, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2022-06-30', '2022-06-29', 1, '', '', 15, 15, 0),
(422, 15, 119, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2022-06-30', '2022-06-29', 1, '', '', 15, 15, 0),
(423, 15, 120, 16, 9, 42, 5, 5, 1, 500, 4, 500, 4, '2022-06-30', '2022-06-29', 1, '', '', 5, 5, 0),
(424, 15, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2022-06-07', '2022-06-29', 1, '', '', 5, 5, 0),
(425, 15, 18, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-06-30', '2022-06-29', 1, '', '', 5, 5, 0),
(426, 15, 90, 16, 9, 46, 3, 5, 1, 2, 3, 2, 3, '2022-06-01', '2022-06-29', 1, '', '', 5, 5, 0),
(427, 15, 91, 16, 9, 48, 3, 5, 1, 2, 3, 0, 3, '2022-06-01', '0000-00-00', 2, '', '', 15, 0, 0),
(428, 15, 92, 23, 8, 51, 5, 5, 1, 2, 2, 0, 2, '2022-06-01', '0000-00-00', 2, '', '', 15, 0, 0),
(429, 15, 93, 16, 9, 47, 3, 5, 1, 1, 3, 0, 3, '2022-06-01', '0000-00-00', 2, '', '', 5, 0, 0),
(430, 15, 94, 12, 9, 49, 3, 5, 1, 2, 3, 2, 3, '2022-06-01', '2022-06-29', 1, '', '', 5, 5, 0),
(431, 15, 95, 23, 8, 51, 5, 5, 2, 4, 2, 4, 2, '2022-06-01', '2022-06-29', 1, '', '', 10, 10, 0),
(432, 15, 96, 23, 8, 51, 5, 5, 4, 8, 2, 0, 2, '2022-06-01', '0000-00-00', 2, '', '', 20, 0, 0),
(433, 15, 97, 23, 8, 51, 5, 5, 2, 26, 2, 0, 2, '2022-06-01', '0000-00-00', 2, '', '', 10, 0, 0),
(434, 15, 98, 21, 11, 44, 4, 5, 2, 50, 4, 50, 4, '2022-06-01', '2022-06-29', 1, '', '', 10, 10, 0),
(435, 15, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2022-06-01', '0000-00-00', 2, '', '', 30, 0, 0),
(457, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0),
(458, 16, 79, 21, 13, 51, 7, 5, 2, 4, 2, 4, 2, '2022-07-01', '2022-07-22', 1, '', '', 5, 5, 0),
(459, 16, 109, 23, 8, 43, 6, 5, 1, 4, 2, 4, 2, '2022-07-01', '2022-07-22', 1, '', '', 5, 5, 0),
(461, 17, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2022-07-06', '2022-07-22', 1, '', '', 5, 5, 0),
(462, 17, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2022-07-06', '2022-07-22', 1, '', '', 5, 5, 0),
(463, 17, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2022-07-14', '2022-07-22', 1, '', '', 10, 10, 0),
(464, 17, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2022-07-06', '2022-07-22', 1, '', '', 15, 15, 0),
(465, 17, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-07-06', '2022-07-22', 1, '', '', 15, 15, 0),
(466, 17, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-07-06', '2022-07-22', 1, '', '', 15, 15, 0),
(467, 17, 54, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2022-07-01', '2022-07-22', 1, '', '', 5, 5, 0),
(468, 17, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2022-07-06', '2022-07-22', 1, '', '', 15, 15, 0),
(469, 17, 114, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-07-29', '2022-07-22', 1, '', '', 5, 5, 0),
(470, 17, 115, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-07-29', '2022-07-22', 1, '', '', 15, 15, 0),
(471, 17, 116, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-07-29', '2022-07-22', 1, '', '', 20, 20, 0),
(472, 17, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-07-06', '2022-07-22', 1, '', '', 5, 5, 0),
(473, 17, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-07-06', '2022-07-22', 1, '', '', 5, 5, 0),
(474, 17, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-07-06', '2022-07-22', 1, '', '', 5, 5, 0),
(475, 17, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-07-06', '2022-07-22', 1, '', '', 5, 5, 0),
(476, 17, 102, 15, 9, 42, 3, 5, 1, 500, 4, 0, 4, '2022-07-06', '0000-00-00', 2, '', '', 5, 0, 0),
(477, 17, 61, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2022-07-28', '2022-07-22', 1, '', '', 15, 15, 0),
(478, 17, 63, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-07-29', '0000-00-00', 2, '', '', 5, 0, 0),
(479, 17, 64, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2022-07-28', '2022-07-22', 1, '', '', 15, 15, 0),
(480, 17, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2022-07-29', '2022-07-22', 1, '', '', 5, 5, 0),
(481, 17, 110, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-07-01', '0000-00-00', 2, '', '', 5, 0, 0),
(482, 17, 111, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2022-07-28', '2022-07-22', 1, '', '', 15, 15, 0),
(483, 17, 112, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-07-01', '0000-00-00', 2, '', '', 5, 0, 0),
(484, 17, 113, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2022-07-28', '2022-07-22', 1, '', '', 15, 15, 0),
(485, 17, 117, 12, 9, 49, 3, 5, 1, 4, 1, 4, 1, '2022-07-06', '2022-07-22', 1, '', '', 5, 5, 0),
(486, 17, 118, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2022-07-29', '2022-07-22', 1, '', '', 15, 15, 0),
(487, 17, 119, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2022-07-29', '2022-07-22', 1, '', '', 15, 15, 0),
(488, 17, 120, 16, 9, 42, 5, 5, 1, 500, 4, 500, 4, '2022-07-29', '2022-07-22', 1, '', '', 5, 5, 0),
(489, 17, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2022-07-06', '2022-07-22', 1, '', '', 5, 5, 0),
(490, 17, 18, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-07-29', '2022-07-22', 1, '', '', 5, 5, 0),
(491, 17, 90, 16, 9, 46, 3, 5, 1, 2, 3, 2, 3, '2022-07-06', '2022-07-22', 1, '', '', 5, 5, 0),
(492, 17, 91, 16, 9, 48, 3, 5, 1, 2, 3, 2, 3, '2022-07-01', '2022-07-22', 1, '', '', 15, 15, 0),
(493, 17, 92, 23, 8, 51, 5, 5, 1, 2, 2, 2, 2, '2022-07-01', '2022-07-22', 1, '', '', 15, 15, 0),
(494, 17, 93, 16, 9, 47, 3, 5, 1, 1, 3, 1, 3, '2022-07-01', '2022-07-22', 1, '', '', 5, 5, 0),
(495, 17, 94, 12, 9, 49, 3, 5, 1, 2, 3, 2, 3, '2022-07-06', '2022-07-22', 1, '', '', 5, 5, 0),
(496, 17, 95, 23, 8, 51, 5, 5, 2, 4, 2, 4, 2, '2022-07-29', '2022-07-22', 1, '', '', 10, 10, 0),
(497, 17, 96, 23, 8, 51, 5, 5, 4, 8, 2, 8, 2, '2022-07-01', '2022-07-22', 1, '', '', 20, 20, 0),
(498, 17, 97, 23, 8, 51, 5, 5, 2, 26, 2, 26, 2, '2022-07-01', '2022-07-22', 1, '', '', 10, 10, 0),
(499, 17, 98, 21, 11, 44, 4, 5, 2, 50, 4, 50, 4, '2022-07-14', '2022-07-22', 1, '', '', 10, 10, 0),
(500, 17, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2022-07-01', '0000-00-00', 2, '', '', 30, 0, 0),
(524, 18, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2022-08-01', '2022-08-24', 1, '', '', 5, 5, 0),
(525, 18, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2022-08-01', '2022-08-24', 1, '', '', 5, 5, 0),
(526, 18, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2022-08-06', '2022-08-24', 1, '', '', 10, 10, 0),
(527, 18, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2022-08-01', '2022-08-24', 1, '', '', 15, 15, 0),
(528, 18, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-08-01', '2022-08-24', 1, '', '', 15, 15, 0),
(529, 18, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-08-01', '2022-08-24', 1, '', '', 15, 15, 0),
(530, 18, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2022-08-01', '2022-08-24', 1, '', '', 15, 15, 0),
(531, 18, 114, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-08-21', '2022-08-24', 1, '', '', 5, 5, 0),
(532, 18, 115, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-08-21', '2022-08-24', 1, '', '', 15, 15, 0),
(533, 18, 116, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-08-21', '2022-08-24', 1, '', '', 20, 20, 0),
(534, 18, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-08-01', '2022-08-24', 1, '', '', 5, 5, 0),
(535, 18, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-08-01', '2022-08-24', 1, '', '', 5, 5, 0),
(536, 18, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-08-01', '2022-08-24', 1, '', '', 5, 5, 0),
(537, 18, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-08-01', '2022-08-24', 1, '', '', 5, 5, 0),
(538, 18, 102, 15, 9, 42, 3, 5, 1, 500, 4, 0, 4, '2022-08-01', '0000-00-00', 2, '', '', 5, 0, 0),
(539, 18, 63, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2022-08-01', '2022-08-24', 1, '', '', 5, 5, 0),
(540, 18, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2022-08-21', '2022-08-24', 1, '', '', 5, 5, 0),
(541, 18, 110, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2022-08-01', '2022-08-24', 1, '', '', 5, 5, 0),
(542, 18, 112, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2022-08-01', '2022-08-24', 1, '', '', 5, 5, 0),
(543, 18, 117, 12, 9, 49, 3, 5, 1, 4, 1, 4, 1, '2022-08-01', '2022-08-24', 1, '', '', 5, 5, 0),
(544, 18, 118, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2022-08-21', '2022-08-24', 1, '', '', 15, 15, 0),
(545, 18, 119, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2022-08-21', '2022-08-24', 1, '', '', 15, 15, 0),
(546, 18, 120, 16, 9, 42, 5, 5, 1, 500, 4, 500, 4, '2022-08-21', '2022-08-24', 1, '', '', 5, 5, 0),
(547, 18, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2022-08-01', '2022-08-24', 1, '', '', 5, 5, 0),
(548, 18, 18, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-08-21', '2022-08-24', 1, '', '', 5, 5, 0),
(549, 18, 90, 16, 9, 46, 3, 5, 1, 2, 3, 2, 3, '2022-08-01', '2022-08-24', 1, '', '', 5, 5, 0),
(550, 18, 91, 16, 9, 48, 3, 5, 1, 2, 3, 2, 3, '2022-08-01', '2022-08-24', 1, '', '', 15, 15, 0),
(551, 18, 92, 23, 8, 51, 5, 5, 1, 2, 2, 2, 2, '2022-08-21', '2022-08-24', 1, '', '', 15, 15, 0),
(552, 18, 93, 16, 9, 47, 3, 5, 1, 1, 3, 1, 3, '2022-08-01', '2022-08-24', 1, '', '', 5, 5, 0),
(553, 18, 94, 12, 9, 49, 3, 5, 1, 2, 3, 2, 3, '2022-08-01', '2022-08-24', 1, '', '', 5, 5, 0),
(554, 18, 95, 23, 8, 51, 5, 5, 2, 4, 2, 4, 2, '2022-08-21', '2022-08-24', 1, '', '', 10, 10, 0),
(555, 18, 96, 23, 8, 51, 5, 5, 4, 8, 2, 8, 2, '2022-08-21', '2022-08-24', 1, '', '', 20, 20, 0),
(556, 18, 97, 23, 8, 51, 5, 5, 2, 26, 2, 26, 2, '2022-08-21', '2022-08-24', 1, '', '', 10, 10, 0),
(557, 18, 98, 21, 11, 44, 4, 5, 2, 50, 4, 50, 4, '2022-08-06', '2022-08-24', 1, '', '', 10, 10, 0),
(558, 18, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2022-08-01', '0000-00-00', 2, '', '', 30, 0, 0),
(587, 19, 109, 23, 8, 43, 6, 5, 1, 4, 2, 4, 2, '2022-09-20', '2022-09-21', 1, '', '', 5, 5, 0),
(588, 20, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2022-09-01', '2022-09-21', 1, '', '', 5, 5, 0),
(589, 20, 27, 21, 11, 44, 7, 5, 1, 20, 4, 20, 4, '2022-09-27', '2022-09-21', 1, '', '', 5, 5, 0),
(590, 20, 32, 23, 8, 51, 7, 5, 1, 2, 2, 2, 2, '2022-09-27', '2022-09-21', 1, '', '', 5, 5, 0),
(591, 20, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2022-09-01', '2022-09-21', 1, '', '', 5, 5, 0),
(592, 20, 37, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2022-09-27', '2022-09-21', 1, '', '', 5, 5, 0),
(593, 20, 46, 23, 8, 51, 7, 5, 6, 12, 2, 12, 2, '2022-09-27', '2022-09-21', 1, '', '', 30, 30, 0),
(594, 20, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2022-09-08', '2022-09-21', 1, '', '', 10, 10, 0),
(595, 20, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2022-09-01', '2022-09-21', 1, '', '', 15, 15, 0),
(596, 20, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-09-01', '2022-09-21', 1, '', '', 15, 15, 0),
(597, 20, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-09-01', '2022-09-21', 1, '', '', 15, 15, 0),
(598, 20, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2022-09-01', '2022-09-21', 1, '', '', 15, 15, 0),
(599, 20, 114, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-09-23', '2022-09-21', 1, '', '', 5, 5, 0),
(600, 20, 115, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-09-23', '2022-09-21', 1, '', '', 15, 15, 0),
(601, 20, 116, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-09-23', '2022-09-21', 1, '', '', 20, 20, 0),
(602, 20, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-09-01', '2022-09-21', 1, '', '', 5, 5, 0),
(603, 20, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-09-01', '2022-09-21', 1, '', '', 5, 5, 0),
(604, 20, 6, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2022-09-27', '2022-09-21', 1, '', '', 15, 15, 0),
(605, 20, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-09-01', '2022-09-21', 1, '', '', 5, 5, 0),
(606, 20, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-09-01', '2022-09-21', 1, '', '', 5, 5, 0),
(607, 20, 102, 15, 9, 42, 3, 5, 1, 500, 4, 0, 4, '2022-09-01', '0000-00-00', 2, '', '', 5, 0, 0),
(608, 20, 63, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-09-23', '0000-00-00', 2, '', '', 5, 0, 0),
(609, 20, 65, 16, 9, 42, 7, 5, 1, 4, 3, 4, 3, '2022-09-27', '2022-09-21', 1, '', '', 15, 15, 0),
(610, 20, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2022-09-23', '2022-09-21', 1, '', '', 5, 5, 0),
(611, 20, 68, 21, 11, 44, 7, 5, 1, 50, 4, 50, 4, '2022-09-27', '2022-09-21', 1, '', '', 20, 20, 0),
(612, 20, 110, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-09-23', '0000-00-00', 2, '', '', 5, 0, 0),
(613, 20, 112, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-09-23', '0000-00-00', 2, '', '', 5, 0, 0),
(614, 20, 117, 12, 9, 49, 3, 5, 1, 4, 1, 4, 1, '2022-09-01', '2022-09-21', 1, '', '', 5, 5, 0),
(615, 20, 118, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2022-09-23', '2022-09-21', 1, '', '', 15, 15, 0),
(616, 20, 119, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2022-09-23', '2022-09-21', 1, '', '', 15, 15, 0),
(617, 20, 120, 16, 9, 42, 5, 5, 1, 500, 4, 500, 4, '2022-09-23', '2022-09-21', 1, '', '', 5, 5, 0),
(618, 20, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2022-09-01', '2022-09-21', 1, '', '', 5, 5, 0),
(619, 20, 18, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-09-23', '2022-09-21', 1, '', '', 5, 5, 0),
(620, 20, 90, 16, 9, 46, 3, 5, 1, 2, 3, 0, 3, '2022-09-01', '0000-00-00', 2, '', '', 5, 0, 0),
(621, 20, 91, 16, 9, 48, 3, 5, 1, 2, 3, 0, 3, '2022-09-01', '0000-00-00', 2, '', '', 15, 0, 0),
(622, 20, 92, 23, 8, 51, 5, 5, 1, 2, 2, 0, 2, '2022-09-23', '0000-00-00', 2, '', '', 15, 0, 0),
(623, 20, 93, 16, 9, 47, 3, 5, 1, 1, 3, 0, 3, '2022-09-01', '0000-00-00', 2, '', '', 5, 0, 0),
(624, 20, 94, 12, 9, 49, 3, 5, 1, 2, 3, 0, 3, '2022-09-01', '0000-00-00', 2, '', '', 5, 0, 0),
(625, 20, 95, 23, 8, 51, 5, 5, 2, 4, 2, 0, 2, '2022-09-23', '0000-00-00', 2, '', '', 10, 0, 0),
(626, 20, 96, 23, 8, 51, 5, 5, 4, 8, 2, 0, 2, '2022-09-23', '0000-00-00', 2, '', '', 20, 0, 0),
(627, 20, 97, 23, 8, 51, 5, 5, 2, 26, 2, 0, 2, '2022-09-23', '0000-00-00', 2, '', '', 10, 0, 0),
(628, 20, 98, 21, 11, 44, 4, 5, 2, 50, 4, 0, 4, '2022-09-08', '0000-00-00', 2, '', '', 10, 0, 0),
(629, 20, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2022-09-01', '0000-00-00', 2, '', '', 30, 0, 0),
(630, 21, 79, 21, 13, 51, 7, 5, 2, 4, 2, 4, 2, '2022-10-20', '2022-10-20', 1, '', '', 5, 5, 0),
(631, 22, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2022-10-01', '2022-10-27', 1, '', '', 5, 5, 0),
(632, 22, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2022-10-01', '2022-10-27', 1, '', '', 5, 5, 0),
(633, 22, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2022-10-06', '2022-10-27', 1, '', '', 10, 10, 0),
(634, 22, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2022-10-01', '2022-10-27', 1, '', '', 15, 15, 0),
(635, 22, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-10-01', '2022-10-27', 1, '', '', 15, 15, 0),
(636, 22, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-10-01', '2022-10-27', 1, '', '', 15, 15, 0),
(637, 22, 54, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2022-10-20', '2022-10-27', 1, '', '', 5, 5, 0),
(638, 22, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2022-10-01', '2022-10-27', 1, '', '', 15, 15, 0),
(639, 22, 114, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-10-21', '2022-10-27', 1, '', '', 5, 5, 0),
(640, 22, 115, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-10-21', '2022-10-27', 1, '', '', 15, 15, 0),
(641, 22, 116, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-10-21', '2022-10-27', 1, '', '', 20, 20, 0),
(642, 22, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-10-01', '2022-10-27', 1, '', '', 5, 5, 0),
(643, 22, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-10-01', '2022-10-27', 1, '', '', 5, 5, 0),
(644, 22, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-10-01', '2022-10-27', 1, '', '', 5, 5, 0),
(645, 22, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-10-01', '2022-10-27', 1, '', '', 5, 5, 0),
(646, 22, 61, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2022-10-20', '2022-10-27', 1, '', '', 15, 15, 0),
(647, 22, 63, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-10-01', '0000-00-00', 2, '', '', 5, 0, 0),
(648, 22, 64, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2022-10-20', '2022-10-27', 1, '', '', 15, 15, 0),
(649, 22, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2022-10-21', '2022-10-27', 1, '', '', 5, 5, 0),
(650, 22, 110, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-10-01', '0000-00-00', 2, '', '', 5, 0, 0),
(651, 22, 111, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2022-10-20', '2022-10-27', 1, '', '', 15, 15, 0),
(652, 22, 112, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-10-01', '0000-00-00', 2, '', '', 5, 0, 0),
(653, 22, 113, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2022-10-20', '2022-10-27', 1, '', '', 15, 15, 0),
(654, 22, 117, 12, 9, 49, 3, 5, 1, 4, 1, 4, 1, '2022-10-01', '2022-10-27', 1, '', '', 5, 5, 0),
(655, 22, 118, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2022-10-21', '2022-10-27', 1, '', '', 15, 15, 0),
(656, 22, 121, 21, 11, 44, 5, 5, 1, 20, 4, 20, 4, '2022-10-01', '2022-10-27', 1, '', '', 5, 5, 0),
(657, 22, 119, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2022-10-21', '2022-10-27', 1, '', '', 15, 15, 0),
(658, 22, 120, 16, 9, 42, 5, 5, 1, 500, 4, 500, 4, '2022-10-21', '2022-10-27', 1, '', '', 5, 5, 0),
(659, 22, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2022-10-01', '2022-10-27', 1, '', '', 5, 5, 0),
(660, 22, 18, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-10-21', '2022-10-27', 1, '', '', 5, 5, 0),
(661, 22, 90, 16, 9, 46, 3, 5, 1, 2, 3, 0, 3, '2022-10-01', '0000-00-00', 2, '', '', 5, 0, 0),
(662, 22, 91, 16, 9, 48, 3, 5, 1, 2, 3, 0, 3, '2022-10-01', '0000-00-00', 2, '', '', 15, 0, 0),
(663, 22, 92, 23, 8, 51, 5, 5, 1, 2, 2, 0, 2, '2022-10-01', '0000-00-00', 2, '', '', 15, 0, 0),
(664, 22, 93, 16, 9, 47, 3, 5, 1, 1, 3, 0, 3, '2022-10-01', '0000-00-00', 2, '', '', 5, 0, 0),
(665, 22, 94, 12, 9, 49, 3, 5, 1, 2, 3, 0, 3, '2022-10-01', '0000-00-00', 2, '', '', 5, 0, 0),
(666, 22, 95, 23, 8, 51, 5, 5, 2, 4, 2, 0, 2, '2022-10-01', '0000-00-00', 2, '', '', 10, 0, 0),
(667, 22, 96, 23, 8, 51, 5, 5, 4, 8, 2, 0, 2, '2022-10-01', '0000-00-00', 2, '', '', 20, 0, 0),
(668, 22, 97, 23, 8, 51, 5, 5, 2, 26, 2, 0, 2, '2022-10-01', '0000-00-00', 2, '', '', 10, 0, 0),
(669, 22, 98, 21, 11, 44, 4, 5, 2, 50, 4, 0, 4, '2022-10-01', '0000-00-00', 2, '', '', 10, 0, 0),
(670, 22, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2022-10-01', '0000-00-00', 2, '', '', 30, 0, 0),
(694, 23, 109, 23, 8, 43, 6, 5, 1, 4, 2, 0, 2, '2022-11-20', '0000-00-00', 2, '', '', 5, 0, 0),
(695, 24, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2022-11-03', '2022-11-29', 1, '', '', 5, 5, 0),
(696, 24, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2022-11-03', '2022-11-29', 1, '', '', 5, 5, 0),
(697, 24, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2022-11-11', '2022-11-29', 1, '', '', 10, 10, 0),
(698, 24, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2022-11-03', '2022-11-29', 1, '', '', 15, 15, 0),
(699, 24, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-11-03', '2022-11-29', 1, '', '', 15, 15, 0),
(700, 24, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-11-03', '2022-11-29', 1, '', '', 15, 15, 0),
(701, 24, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2022-11-03', '2022-11-29', 1, '', '', 15, 15, 0),
(702, 24, 114, 23, 8, 43, 5, 5, 1, 4, 2, 0, 2, '2022-11-26', '0000-00-00', 2, '', '', 5, 0, 0),
(703, 24, 115, 23, 8, 43, 5, 5, 1, 4, 2, 0, 2, '2022-11-26', '0000-00-00', 2, '', '', 15, 0, 0),
(704, 24, 116, 23, 8, 43, 5, 5, 1, 4, 2, 0, 2, '2022-11-26', '0000-00-00', 2, '', '', 20, 0, 0),
(705, 24, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-11-03', '2022-11-29', 1, '', '', 5, 5, 0),
(706, 24, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-11-03', '2022-11-29', 1, '', '', 5, 5, 0),
(707, 24, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-11-03', '2022-11-29', 1, '', '', 5, 5, 0),
(708, 24, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-11-03', '2022-11-29', 1, '', '', 5, 5, 0),
(709, 24, 63, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-11-01', '0000-00-00', 2, '', '', 5, 0, 0),
(710, 24, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2022-11-26', '2022-11-29', 1, '', '', 5, 5, 0),
(711, 24, 110, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-11-01', '0000-00-00', 2, '', '', 5, 0, 0),
(712, 24, 112, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-11-01', '0000-00-00', 2, '', '', 5, 0, 0),
(713, 24, 117, 12, 9, 49, 3, 5, 1, 4, 1, 4, 1, '2022-11-03', '2022-11-29', 1, '', '', 5, 5, 0),
(714, 24, 118, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2022-11-26', '2022-11-29', 1, '', '', 15, 15, 0),
(715, 24, 121, 21, 11, 44, 5, 5, 1, 20, 4, 20, 4, '2022-11-26', '2022-11-29', 1, '', '', 5, 5, 0),
(716, 24, 119, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2022-11-26', '2022-11-29', 1, '', '', 15, 15, 0),
(717, 24, 120, 16, 9, 42, 5, 5, 1, 500, 4, 500, 4, '2022-11-26', '2022-11-29', 1, '', '', 5, 5, 0),
(718, 24, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2022-11-03', '2022-11-29', 1, '', '', 5, 5, 0),
(719, 24, 18, 23, 8, 43, 5, 5, 1, 4, 2, 0, 2, '2022-11-26', '0000-00-00', 2, '', '', 5, 0, 0),
(720, 24, 90, 16, 9, 46, 3, 5, 1, 2, 3, 0, 3, '2022-11-01', '0000-00-00', 2, '', '', 5, 0, 0),
(721, 24, 91, 16, 9, 48, 3, 5, 1, 2, 3, 0, 3, '2022-11-01', '0000-00-00', 2, '', '', 15, 0, 0),
(722, 24, 92, 23, 8, 51, 5, 5, 1, 2, 2, 0, 2, '2022-11-01', '0000-00-00', 2, '', '', 15, 0, 0),
(723, 24, 93, 16, 9, 47, 3, 5, 1, 1, 3, 0, 3, '2022-11-01', '0000-00-00', 2, '', '', 5, 0, 0),
(724, 24, 94, 12, 9, 49, 3, 5, 1, 2, 3, 0, 3, '2022-11-01', '0000-00-00', 2, '', '', 5, 0, 0),
(725, 24, 95, 23, 8, 51, 5, 5, 2, 4, 2, 0, 2, '2022-11-01', '0000-00-00', 2, '', '', 10, 0, 0),
(726, 24, 96, 23, 8, 51, 5, 5, 4, 8, 2, 0, 2, '2022-11-01', '0000-00-00', 2, '', '', 20, 0, 0),
(727, 24, 97, 23, 8, 51, 5, 5, 2, 26, 2, 0, 2, '2022-11-01', '0000-00-00', 2, '', '', 10, 0, 0),
(728, 24, 98, 21, 11, 44, 4, 5, 2, 50, 4, 0, 4, '2022-11-01', '0000-00-00', 2, '', '', 10, 0, 0),
(729, 24, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2022-11-01', '0000-00-00', 2, '', '', 30, 0, 0),
(758, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0),
(759, 25, 109, 23, 8, 43, 6, 5, 1, 4, 2, 4, 2, '2022-12-01', '2022-12-22', 1, '', '', 5, 5, 0),
(760, 26, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2022-12-06', '2022-12-22', 1, '', '', 5, 5, 0),
(761, 26, 27, 21, 11, 44, 7, 5, 1, 20, 4, 20, 4, '2022-12-20', '2022-12-22', 1, '', '', 5, 5, 0),
(762, 26, 32, 23, 8, 51, 7, 5, 1, 2, 2, 2, 2, '2022-12-20', '2022-12-22', 1, '', '', 5, 5, 0),
(763, 26, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2022-12-06', '2022-12-22', 1, '', '', 5, 5, 0),
(764, 26, 37, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2022-12-20', '2022-12-22', 1, '', '', 5, 5, 0),
(765, 26, 46, 23, 8, 51, 7, 5, 6, 12, 2, 12, 2, '2022-12-20', '2022-12-22', 1, '', '', 30, 30, 0),
(766, 26, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2022-12-14', '2022-12-22', 1, '', '', 10, 10, 0),
(767, 26, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2022-12-06', '2022-12-22', 1, '', '', 15, 15, 0),
(768, 26, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-12-06', '2022-12-22', 1, '', '', 15, 15, 0),
(769, 26, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2022-12-06', '2022-12-22', 1, '', '', 15, 15, 0),
(770, 26, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2022-12-06', '2022-12-22', 1, '', '', 15, 15, 0),
(771, 26, 114, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-12-01', '2022-12-22', 1, '', '', 5, 5, 0),
(772, 26, 115, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-12-01', '2022-12-22', 1, '', '', 15, 15, 0),
(773, 26, 116, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-12-01', '2022-12-22', 1, '', '', 20, 20, 0),
(774, 26, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-12-06', '2022-12-22', 1, '', '', 5, 5, 0),
(775, 26, 5, 16, 9, 42, 3, 5, 1, 2, 3, 0, 3, '2022-12-06', '0000-00-00', 2, '', '', 5, 0, 0),
(776, 26, 6, 23, 8, 51, 7, 5, 1, 4, 2, 0, 2, '2022-12-20', '0000-00-00', 2, '', '', 15, 0, 0),
(777, 26, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-12-06', '2022-12-22', 1, '', '', 5, 5, 0),
(778, 26, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2022-12-06', '2022-12-22', 1, '', '', 5, 5, 0),
(779, 26, 63, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-12-01', '0000-00-00', 2, '', '', 5, 0, 0),
(780, 26, 65, 16, 9, 42, 7, 5, 1, 4, 3, 4, 3, '2022-12-20', '2022-12-22', 1, '', '', 15, 15, 0),
(781, 26, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2022-12-29', '2022-12-22', 1, '', '', 5, 5, 0),
(782, 26, 68, 21, 11, 44, 7, 5, 1, 50, 4, 50, 4, '2022-12-20', '2022-12-22', 1, '', '', 20, 20, 0),
(783, 26, 110, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-12-01', '0000-00-00', 2, '', '', 5, 0, 0),
(784, 26, 112, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2022-12-01', '0000-00-00', 2, '', '', 5, 0, 0),
(785, 26, 117, 12, 9, 49, 3, 5, 1, 4, 1, 4, 1, '2022-12-06', '2022-12-22', 1, '', '', 5, 5, 0),
(786, 26, 118, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2022-12-29', '2022-12-22', 1, '', '', 15, 15, 0),
(787, 26, 121, 21, 11, 44, 5, 5, 1, 20, 4, 0, 4, '2022-12-29', '0000-00-00', 2, '', '', 5, 0, 0),
(788, 26, 119, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2022-12-29', '2022-12-22', 1, '', '', 15, 15, 0),
(789, 26, 120, 16, 9, 42, 5, 5, 1, 500, 4, 500, 4, '2022-12-29', '2022-12-22', 1, '', '', 5, 5, 0),
(790, 26, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2022-12-06', '2022-12-22', 1, '', '', 5, 5, 0),
(791, 26, 18, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2022-12-01', '2022-12-22', 1, '', '', 5, 5, 0),
(792, 26, 90, 16, 9, 46, 3, 5, 1, 2, 3, 2, 3, '2022-12-01', '2022-12-22', 1, '', '', 5, 5, 0);
INSERT INTO `ot_detalle` (`id_detalle`, `id_ot`, `id_mecanismos`, `id_metodos`, `id_tareas`, `id_lubricante`, `id_frecuencias`, `codunidad_frec`, `puntos`, `cantidad`, `codunidad_cant`, `cantidad_real`, `codunidad_cant_real`, `fecha_prog`, `fecha_real`, `ejecutado`, `observaciones_prog`, `observaciones_ejec`, `minutos_ejec_prog`, `minutos_ejec_real`, `editado`) VALUES
(793, 26, 91, 16, 9, 48, 3, 5, 1, 2, 3, 2, 3, '2022-12-01', '2022-12-22', 1, '', '', 15, 15, 0),
(794, 26, 92, 23, 8, 51, 5, 5, 1, 2, 2, 2, 2, '2022-12-01', '2022-12-22', 1, '', '', 15, 15, 0),
(795, 26, 93, 16, 9, 47, 3, 5, 1, 1, 3, 1, 3, '2022-12-01', '2022-12-22', 1, '', '', 5, 5, 0),
(796, 26, 94, 12, 9, 49, 3, 5, 1, 2, 3, 2, 3, '2022-12-01', '2022-12-22', 1, '', '', 5, 5, 0),
(797, 26, 95, 23, 8, 51, 5, 5, 2, 4, 2, 4, 2, '2022-12-01', '2022-12-22', 1, '', '', 10, 10, 0),
(798, 26, 96, 23, 8, 51, 5, 5, 4, 8, 2, 8, 2, '2022-12-01', '2022-12-22', 1, '', '', 20, 20, 0),
(799, 26, 97, 23, 8, 51, 5, 5, 2, 26, 2, 26, 2, '2022-12-01', '2022-12-22', 1, '', '', 10, 10, 0),
(800, 26, 98, 21, 11, 44, 4, 5, 2, 50, 4, 50, 4, '2022-12-01', '2022-12-22', 1, '', '', 10, 10, 0),
(801, 26, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2022-12-01', '0000-00-00', 2, '', '', 30, 0, 0),
(823, 27, 79, 21, 13, 51, 7, 5, 2, 4, 2, 4, 2, '2023-01-18', '2023-02-04', 1, '', '', 5, 5, 0),
(824, 27, 109, 23, 8, 43, 6, 5, 1, 4, 2, 4, 2, '2023-02-20', '2023-02-04', 1, '', '', 5, 5, 0),
(826, 28, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2023-01-01', '2023-02-04', 1, '', '', 5, 5, 0),
(827, 28, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2023-01-01', '2023-02-04', 1, '', '', 5, 5, 0),
(828, 28, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2023-01-06', '2023-02-04', 1, '', '', 10, 10, 0),
(829, 28, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2023-01-01', '2023-02-04', 1, '', '', 15, 15, 0),
(830, 28, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2023-01-01', '2023-02-04', 1, '', '', 15, 15, 0),
(831, 28, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2023-01-01', '2023-02-04', 1, '', '', 15, 15, 0),
(832, 28, 54, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2023-01-25', '2023-02-04', 1, '', '', 5, 5, 0),
(833, 28, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2023-01-01', '2023-02-04', 1, '', '', 15, 15, 0),
(834, 28, 114, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-01-21', '2023-02-04', 1, '', '', 5, 5, 0),
(835, 28, 115, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-01-21', '2023-02-04', 1, '', '', 15, 15, 0),
(836, 28, 116, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-01-21', '2023-02-04', 1, '', '', 20, 20, 0),
(837, 28, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-01-01', '2023-02-04', 1, '', '', 5, 5, 0),
(838, 28, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-01-01', '2023-02-04', 1, '', '', 5, 5, 0),
(839, 28, 6, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2023-01-01', '2023-02-04', 1, '', '', 15, 15, 0),
(840, 28, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-01-01', '2023-02-04', 1, '', '', 5, 5, 0),
(841, 28, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-01-01', '2023-02-04', 1, '', '', 5, 5, 0),
(842, 28, 61, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2023-01-25', '2023-02-04', 1, '', '', 15, 15, 0),
(843, 28, 63, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2023-01-01', '0000-00-00', 2, '', '', 5, 0, 0),
(844, 28, 64, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2023-01-25', '2023-02-04', 1, '', '', 15, 15, 0),
(845, 28, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2023-01-21', '2023-02-04', 1, '', '', 5, 5, 0),
(846, 28, 110, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2023-01-01', '0000-00-00', 2, '', '', 5, 0, 0),
(847, 28, 111, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2023-01-25', '2023-02-04', 1, '', '', 15, 15, 0),
(848, 28, 112, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2023-01-01', '0000-00-00', 2, '', '', 5, 0, 0),
(849, 28, 113, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2023-01-25', '2023-02-04', 1, '', '', 15, 15, 0),
(850, 28, 117, 12, 9, 49, 3, 5, 1, 4, 1, 4, 1, '2023-01-01', '2023-02-04', 1, '', '', 5, 5, 0),
(851, 28, 118, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2023-01-21', '2023-02-04', 1, '', '', 15, 15, 0),
(852, 28, 121, 21, 11, 44, 5, 5, 1, 20, 4, 0, 4, '2023-01-01', '0000-00-00', 2, '', '', 5, 0, 0),
(853, 28, 119, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2023-01-21', '2023-02-04', 1, '', '', 15, 15, 0),
(854, 28, 120, 16, 9, 42, 5, 5, 1, 500, 4, 500, 4, '2023-01-21', '2023-02-04', 1, '', '', 5, 5, 0),
(855, 28, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2023-01-01', '2023-02-04', 1, '', '', 5, 5, 0),
(856, 28, 18, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-01-21', '2023-02-04', 1, '', '', 5, 5, 0),
(857, 28, 90, 16, 9, 46, 3, 5, 1, 2, 3, 2, 3, '2023-01-01', '2023-02-04', 1, '', '', 5, 5, 0),
(858, 28, 91, 16, 9, 48, 3, 5, 1, 2, 3, 2, 3, '2023-01-01', '2023-02-04', 1, '', '', 15, 15, 0),
(859, 28, 92, 23, 8, 51, 5, 5, 1, 2, 2, 2, 2, '2023-01-21', '2023-02-04', 1, '', '', 15, 15, 0),
(860, 28, 93, 16, 9, 47, 3, 5, 1, 1, 3, 1, 3, '2023-01-01', '2023-02-04', 1, '', '', 5, 5, 0),
(861, 28, 94, 12, 9, 49, 3, 5, 1, 2, 3, 2, 3, '2023-01-01', '2023-02-04', 1, '', '', 5, 5, 0),
(862, 28, 95, 23, 8, 51, 5, 5, 2, 4, 2, 4, 2, '2023-01-21', '2023-02-04', 1, '', '', 10, 10, 0),
(863, 28, 96, 23, 8, 51, 5, 5, 4, 8, 2, 8, 2, '2023-01-21', '2023-02-04', 1, '', '', 20, 20, 0),
(864, 28, 97, 23, 8, 51, 5, 5, 2, 26, 2, 26, 2, '2023-01-21', '2023-02-04', 1, '', '', 10, 10, 0),
(865, 28, 98, 21, 11, 44, 4, 5, 2, 50, 4, 50, 4, '2023-01-06', '2023-02-04', 1, '', '', 10, 10, 0),
(866, 28, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2023-01-01', '0000-00-00', 2, '', '', 30, 0, 0),
(889, 29, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2023-03-01', '2023-03-04', 1, '', '', 5, 5, 0),
(890, 29, 27, 21, 11, 44, 7, 5, 1, 20, 4, 20, 4, '2023-03-22', '2023-03-04', 1, '', '', 5, 5, 0),
(891, 29, 32, 23, 8, 51, 7, 5, 1, 2, 2, 2, 2, '2023-03-22', '2023-03-04', 1, '', '', 5, 5, 0),
(892, 29, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2023-03-01', '2023-03-04', 1, '', '', 5, 5, 0),
(893, 29, 37, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2023-03-22', '2023-03-04', 1, '', '', 5, 5, 0),
(894, 29, 46, 23, 8, 51, 7, 5, 6, 12, 2, 12, 2, '2023-03-22', '2023-03-04', 1, '', '', 30, 30, 0),
(895, 29, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2023-03-01', '2023-03-04', 1, '', '', 10, 10, 0),
(896, 29, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2023-03-01', '2023-03-04', 1, '', '', 15, 15, 0),
(897, 29, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2023-03-01', '2023-03-04', 1, '', '', 15, 15, 0),
(898, 29, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2023-03-01', '2023-03-04', 1, '', '', 15, 15, 0),
(899, 29, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2023-03-01', '2023-03-04', 1, '', '', 15, 15, 0),
(900, 29, 114, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-03-06', '2023-03-04', 1, '', '', 5, 5, 0),
(901, 29, 115, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-03-06', '2023-03-04', 1, '', '', 15, 15, 0),
(902, 29, 116, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-03-06', '2023-03-04', 1, '', '', 20, 20, 0),
(903, 29, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-03-01', '2023-03-04', 1, '', '', 5, 5, 0),
(904, 29, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-03-01', '2023-03-04', 1, '', '', 5, 5, 0),
(905, 29, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-03-01', '2023-03-04', 1, '', '', 5, 5, 0),
(906, 29, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-03-01', '2023-03-04', 1, '', '', 5, 5, 0),
(907, 29, 63, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2023-03-01', '0000-00-00', 2, '', '', 5, 0, 0),
(908, 29, 65, 16, 9, 42, 7, 5, 1, 4, 3, 4, 3, '2023-03-22', '2023-03-04', 1, '', '', 15, 15, 0),
(909, 29, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2023-03-06', '2023-03-04', 1, '', '', 5, 5, 0),
(910, 29, 68, 21, 11, 44, 7, 5, 1, 50, 4, 50, 4, '2023-03-22', '2023-03-04', 1, '', '', 20, 20, 0),
(911, 29, 110, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2023-03-01', '0000-00-00', 2, '', '', 5, 0, 0),
(912, 29, 112, 16, 9, 42, 5, 5, 1, 4, 3, 0, 3, '2023-03-01', '0000-00-00', 2, '', '', 5, 0, 0),
(913, 29, 117, 12, 9, 49, 3, 5, 1, 4, 1, 4, 1, '2023-03-01', '2023-03-04', 1, '', '', 5, 5, 0),
(914, 29, 118, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2023-03-06', '2023-03-04', 1, '', '', 15, 15, 0),
(915, 29, 121, 21, 11, 44, 5, 5, 1, 20, 4, 0, 4, '2023-03-01', '0000-00-00', 2, '', '', 5, 0, 0),
(916, 29, 119, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2023-03-06', '2023-03-04', 1, '', '', 15, 15, 0),
(917, 29, 120, 16, 9, 42, 5, 5, 1, 500, 4, 500, 4, '2023-03-06', '2023-03-04', 1, '', '', 5, 5, 0),
(918, 29, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2023-03-01', '2023-03-04', 1, '', '', 5, 5, 0),
(919, 29, 18, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-03-06', '2023-03-04', 1, '', '', 5, 5, 0),
(920, 29, 90, 16, 9, 46, 3, 5, 1, 2, 3, 2, 3, '2023-03-01', '2023-03-04', 1, '', '', 5, 5, 0),
(921, 29, 91, 16, 9, 48, 3, 5, 1, 2, 3, 2, 3, '2023-03-01', '2023-03-04', 1, '', '', 15, 15, 0),
(922, 29, 92, 23, 8, 51, 5, 5, 1, 2, 2, 2, 2, '2023-03-06', '2023-03-04', 1, '', '', 15, 15, 0),
(923, 29, 93, 16, 9, 47, 3, 5, 1, 1, 3, 1, 3, '2023-03-01', '2023-03-04', 1, '', '', 5, 5, 0),
(924, 29, 94, 12, 9, 49, 3, 5, 1, 2, 3, 2, 3, '2023-03-01', '2023-03-04', 1, '', '', 5, 5, 0),
(925, 29, 95, 23, 8, 51, 5, 5, 2, 4, 2, 4, 2, '2023-03-06', '2023-03-04', 1, '', '', 10, 10, 0),
(926, 29, 96, 23, 8, 51, 5, 5, 4, 8, 2, 8, 2, '2023-03-06', '2023-03-04', 1, '', '', 20, 20, 0),
(927, 29, 97, 23, 8, 51, 5, 5, 2, 26, 2, 26, 2, '2023-03-06', '2023-03-04', 1, '', '', 10, 10, 0),
(928, 29, 98, 21, 11, 44, 4, 5, 2, 50, 4, 50, 4, '2023-03-01', '2023-03-04', 1, '', '', 10, 10, 0),
(929, 29, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2023-03-01', '0000-00-00', 2, '', '', 30, 0, 0),
(930, 30, 79, 21, 13, 51, 7, 5, 2, 4, 2, 4, 2, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(931, 30, 109, 23, 8, 43, 6, 5, 1, 4, 2, 4, 2, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(933, 31, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(934, 31, 27, 21, 11, 44, 7, 5, 1, 20, 4, 20, 4, '2023-06-02', '2023-06-23', 1, '', '', 5, 5, 0),
(935, 31, 32, 23, 8, 51, 7, 5, 1, 2, 2, 2, 2, '2023-06-02', '2023-06-23', 1, '', '', 5, 5, 0),
(936, 31, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(937, 31, 37, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2023-06-02', '2023-06-23', 1, '', '', 5, 5, 0),
(938, 31, 46, 23, 8, 51, 7, 5, 6, 12, 2, 12, 2, '2023-06-02', '2023-06-23', 1, '', '', 30, 30, 0),
(939, 31, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2023-06-01', '2023-06-23', 1, '', '', 10, 10, 0),
(940, 31, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2023-06-01', '2023-06-23', 1, '', '', 15, 15, 0),
(941, 31, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2023-06-01', '2023-06-23', 1, '', '', 15, 15, 0),
(942, 31, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2023-06-01', '2023-06-23', 1, '', '', 15, 15, 0),
(943, 31, 54, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(944, 31, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2023-06-01', '2023-06-23', 1, '', '', 15, 15, 0),
(945, 31, 114, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(946, 31, 115, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-06-01', '2023-06-23', 1, '', '', 15, 15, 0),
(947, 31, 116, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-06-01', '2023-06-23', 1, '', '', 20, 20, 0),
(948, 31, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(949, 31, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(950, 31, 6, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2023-06-01', '2023-06-23', 1, '', '', 15, 15, 0),
(951, 31, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(952, 31, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(953, 31, 61, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2023-06-01', '2023-06-23', 1, '', '', 15, 15, 0),
(954, 31, 63, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(955, 31, 64, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2023-06-01', '2023-06-23', 1, '', '', 15, 15, 0),
(956, 31, 65, 16, 9, 42, 7, 5, 1, 4, 3, 4, 3, '2023-06-02', '2023-06-23', 1, '', '', 15, 15, 0),
(957, 31, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(958, 31, 68, 21, 11, 44, 7, 5, 1, 50, 4, 50, 4, '2023-06-02', '2023-06-23', 1, '', '', 20, 20, 0),
(959, 31, 110, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(960, 31, 111, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2023-06-01', '2023-06-23', 1, '', '', 15, 15, 0),
(961, 31, 112, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(962, 31, 113, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2023-06-01', '2023-06-23', 1, '', '', 15, 15, 0),
(963, 31, 117, 12, 9, 49, 3, 5, 1, 4, 1, 4, 1, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(964, 31, 117, 12, 10, 49, 7, 5, 1, 200, 4, 200, 4, '2023-06-02', '2023-06-23', 1, '', '', 15, 15, 0),
(965, 31, 118, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2023-06-01', '2023-06-23', 1, '', '', 15, 15, 0),
(966, 31, 121, 21, 11, 44, 5, 5, 1, 20, 4, 0, 4, '2023-06-01', '0000-00-00', 2, '', '', 5, 0, 0),
(967, 31, 119, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2023-06-01', '2023-06-23', 1, '', '', 15, 15, 0),
(968, 31, 120, 16, 9, 42, 5, 5, 1, 500, 4, 500, 4, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(969, 31, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(970, 31, 18, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(971, 31, 90, 16, 9, 46, 3, 5, 1, 2, 3, 2, 3, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(972, 31, 91, 16, 9, 48, 3, 5, 1, 2, 3, 2, 3, '2023-06-01', '2023-06-23', 1, '', '', 15, 15, 0),
(973, 31, 92, 23, 8, 51, 5, 5, 1, 2, 2, 2, 2, '2023-06-01', '2023-06-23', 1, '', '', 15, 15, 0),
(974, 31, 93, 16, 9, 47, 3, 5, 1, 1, 3, 1, 3, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(975, 31, 94, 12, 9, 49, 3, 5, 1, 2, 3, 2, 3, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(976, 31, 95, 23, 8, 51, 5, 5, 2, 4, 2, 4, 2, '2023-06-01', '2023-06-23', 1, '', '', 10, 10, 0),
(977, 31, 96, 23, 8, 51, 5, 5, 4, 8, 2, 8, 2, '2023-06-01', '2023-06-23', 1, '', '', 20, 20, 0),
(978, 31, 97, 23, 8, 51, 5, 5, 2, 26, 2, 26, 2, '2023-06-01', '2023-06-23', 1, '', '', 10, 10, 0),
(979, 31, 98, 21, 11, 44, 4, 5, 2, 50, 4, 50, 4, '2023-06-01', '2023-06-23', 1, '', '', 10, 10, 0),
(980, 31, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2023-06-01', '0000-00-00', 2, '', '', 30, 0, 0),
(981, 31, 122, 12, 9, 45, 5, 5, 1, 1, 1, 1, 1, '2023-06-01', '2023-06-23', 1, '', '', 5, 5, 0),
(996, 32, 77, 16, 9, 52, 3, 5, 1, 3, 3, 3, 3, NULL, '2023-07-29', 1, '', '', 5, 5, 0),
(997, 32, 79, 21, 13, 51, 7, 5, 2, 4, 2, 4, 2, '2023-09-21', '2023-07-29', 1, '', '', 5, 5, 0),
(998, 32, 109, 23, 8, 43, 6, 5, 1, 4, 2, 4, 2, '2023-08-22', '2023-07-29', 1, '', '', 5, 5, 0),
(999, 33, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2023-07-01', '2023-07-29', 1, '', '', 5, 5, 0),
(1000, 33, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2023-07-01', '2023-07-29', 1, '', '', 5, 5, 0),
(1001, 33, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2023-07-08', '2023-07-29', 1, '', '', 10, 10, 0),
(1002, 33, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2023-07-01', '2023-07-29', 1, '', '', 15, 15, 0),
(1003, 33, 50, 12, 9, 45, 3, 5, 1, 2, 3, 0, 3, '2023-07-01', '0000-00-00', 2, '', '', 15, 0, 0),
(1004, 33, 51, 12, 9, 45, 3, 5, 1, 2, 3, 0, 3, '2023-07-01', '0000-00-00', 2, '', '', 15, 0, 0),
(1005, 33, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2023-07-01', '2023-07-29', 1, '', '', 15, 15, 0),
(1006, 33, 114, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-07-23', '2023-07-29', 1, '', '', 5, 5, 0),
(1007, 33, 115, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-07-23', '2023-07-29', 1, '', '', 15, 15, 0),
(1008, 33, 116, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-07-23', '2023-07-29', 1, '', '', 20, 20, 0),
(1009, 33, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-07-01', '2023-07-29', 1, '', '', 5, 5, 0),
(1010, 33, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-07-01', '2023-07-29', 1, '', '', 5, 5, 0),
(1011, 33, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-07-01', '2023-07-29', 1, '', '', 5, 5, 0),
(1012, 33, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-07-01', '2023-07-29', 1, '', '', 5, 5, 0),
(1013, 33, 63, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2023-07-23', '2023-07-29', 1, '', '', 5, 5, 0),
(1014, 33, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2023-07-23', '2023-07-29', 1, '', '', 5, 5, 0),
(1015, 33, 110, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2023-07-23', '2023-07-29', 1, '', '', 5, 5, 0),
(1016, 33, 112, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2023-07-23', '2023-07-29', 1, '', '', 5, 5, 0),
(1017, 33, 117, 12, 9, 49, 3, 5, 1, 4, 1, 4, 1, '2023-07-01', '2023-07-29', 1, '', '', 5, 5, 0),
(1018, 33, 118, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2023-07-23', '2023-07-29', 1, '', '', 15, 15, 0),
(1019, 33, 121, 21, 11, 44, 5, 5, 1, 20, 4, 20, 4, '2023-07-01', '2023-07-01', 1, '', NULL, 5, 5, 0),
(1020, 33, 119, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2023-07-23', '2023-07-29', 1, '', '', 15, 15, 0),
(1021, 33, 120, 16, 9, 42, 5, 5, 1, 500, 4, 500, 4, '2023-07-23', '2023-07-29', 1, '', '', 5, 5, 0),
(1022, 33, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2023-07-01', '2023-07-29', 1, '', '', 5, 5, 0),
(1023, 33, 18, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-07-23', '2023-07-29', 1, '', '', 5, 5, 0),
(1024, 33, 90, 16, 9, 46, 3, 5, 1, 2, 3, 0, 3, '2023-07-01', '0000-00-00', 2, '', '', 5, 0, 0),
(1025, 33, 91, 16, 9, 48, 3, 5, 1, 2, 3, 0, 3, '2023-07-01', '0000-00-00', 2, '', '', 15, 0, 0),
(1026, 33, 92, 23, 8, 51, 5, 5, 1, 2, 2, 0, 2, '2023-07-23', '0000-00-00', 2, '', '', 15, 0, 0),
(1027, 33, 93, 16, 9, 47, 3, 5, 1, 1, 3, 0, 3, '2023-07-01', '0000-00-00', 2, '', '', 5, 0, 0),
(1028, 33, 94, 12, 9, 49, 3, 5, 1, 2, 3, 0, 3, '2023-07-01', '0000-00-00', 2, '', '', 5, 0, 0),
(1029, 33, 95, 23, 8, 51, 5, 5, 2, 4, 2, 0, 2, '2023-07-23', '0000-00-00', 2, '', '', 10, 0, 0),
(1030, 33, 96, 23, 8, 51, 5, 5, 4, 8, 2, 0, 2, '2023-07-23', '0000-00-00', 2, '', '', 20, 0, 0),
(1031, 33, 97, 23, 8, 51, 5, 5, 2, 26, 2, 0, 2, '2023-07-23', '0000-00-00', 2, '', '', 10, 0, 0),
(1032, 33, 98, 21, 11, 44, 4, 5, 2, 50, 4, 0, 4, '2023-07-08', '0000-00-00', 2, '', '', 10, 0, 0),
(1033, 33, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2023-07-01', '0000-00-00', 2, '', '', 30, 0, 0),
(1034, 33, 122, 12, 9, 45, 5, 5, 1, 1, 1, 1, 1, '2023-07-23', '2023-07-29', 1, '', '', 5, 5, 0),
(1062, 34, 77, 16, 9, 52, 3, 5, 1, 3, 3, 3, 3, '2023-08-05', '2023-08-25', 1, '', '', 5, 5, 0),
(1063, 34, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2023-08-05', '2023-08-25', 1, '', '', 5, 5, 0),
(1064, 34, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2023-08-05', '2023-08-25', 1, '', '', 5, 5, 0),
(1065, 34, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2023-08-13', '2023-08-25', 1, '', '', 10, 10, 0),
(1066, 34, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2023-08-05', '2023-08-25', 1, '', '', 15, 15, 0),
(1067, 34, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2023-08-01', '2023-08-25', 1, '', '', 15, 15, 0),
(1068, 34, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2023-08-01', '2023-08-25', 1, '', '', 15, 15, 0),
(1069, 34, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2023-08-05', '2023-08-25', 1, '', '', 15, 15, 0),
(1070, 34, 114, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-08-28', '2023-08-25', 1, '', '', 5, 5, 0),
(1071, 34, 115, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-08-28', '2023-08-25', 1, '', '', 15, 15, 0),
(1072, 34, 116, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-08-28', '2023-08-25', 1, '', '', 20, 20, 0),
(1073, 34, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-08-05', '2023-08-25', 1, '', '', 5, 5, 0),
(1074, 34, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-08-05', '2023-08-25', 1, '', '', 5, 5, 0),
(1075, 34, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-08-05', '2023-08-25', 1, '', '', 5, 5, 0),
(1076, 34, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-08-05', '2023-08-25', 1, '', '', 5, 5, 0),
(1077, 34, 63, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2023-08-28', '2023-08-25', 1, '', '', 5, 5, 0),
(1078, 34, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2023-08-28', '2023-08-25', 1, '', '', 5, 5, 0),
(1079, 34, 110, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2023-08-28', '2023-08-25', 1, '', '', 5, 5, 0),
(1080, 34, 112, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2023-08-28', '2023-08-25', 1, '', '', 5, 5, 0),
(1081, 34, 117, 12, 9, 49, 3, 5, 1, 4, 1, 4, 1, '2023-08-05', '2023-08-25', 1, '', '', 5, 5, 0),
(1082, 34, 118, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2023-08-28', '2023-08-25', 1, '', '', 15, 15, 0),
(1083, 34, 119, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2023-08-28', '2023-08-25', 1, '', '', 15, 15, 0),
(1084, 34, 120, 16, 9, 42, 5, 5, 1, 500, 4, 500, 4, '2023-08-28', '2023-08-25', 1, '', '', 5, 5, 0),
(1085, 34, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2023-08-05', '2023-08-25', 1, '', '', 5, 5, 0),
(1086, 34, 18, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-08-28', '2023-08-25', 1, '', '', 5, 5, 0),
(1087, 34, 90, 16, 9, 46, 3, 5, 1, 2, 3, 2, 3, '2023-08-01', '2023-08-25', 1, '', '', 5, 5, 0),
(1088, 34, 91, 16, 9, 48, 3, 5, 1, 2, 3, 2, 3, '2023-08-01', '2023-08-25', 1, '', '', 15, 15, 0),
(1089, 34, 92, 23, 8, 51, 5, 5, 1, 2, 2, 2, 2, '2023-08-01', '2023-08-25', 1, '', '', 15, 15, 0),
(1090, 34, 93, 16, 9, 47, 3, 5, 1, 1, 3, 1, 3, '2023-08-01', '2023-08-25', 1, '', '', 5, 5, 0),
(1091, 34, 94, 12, 9, 49, 3, 5, 1, 2, 3, 2, 3, '2023-08-01', '2023-08-25', 1, '', '', 5, 5, 0),
(1092, 34, 95, 23, 8, 51, 5, 5, 2, 4, 2, 4, 2, '2023-08-01', '2023-08-25', 1, '', '', 10, 10, 0),
(1093, 34, 96, 23, 8, 51, 5, 5, 4, 8, 2, 8, 2, '2023-08-01', '2023-08-25', 1, '', '', 20, 20, 0),
(1094, 34, 97, 23, 8, 51, 5, 5, 2, 26, 2, 26, 2, '2023-08-01', '2023-08-25', 1, '', '', 10, 10, 0),
(1095, 34, 98, 21, 11, 44, 4, 5, 2, 50, 4, 50, 4, '2023-08-01', '2023-08-25', 1, '', '', 10, 10, 0),
(1096, 34, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2023-08-01', '0000-00-00', 2, '', '', 30, 0, 0),
(1097, 34, 122, 12, 9, 45, 5, 5, 1, 1, 1, 1, 1, '2023-08-28', '2023-08-25', 1, '', '', 5, 5, 0),
(1125, 35, 77, 16, 9, 52, 3, 5, 1, 3, 3, 3, 3, '2023-09-01', '2023-09-29', 1, '', '', 5, 5, 0),
(1126, 35, 109, 23, 8, 43, 6, 5, 1, 4, 2, 4, 2, '2023-09-27', '2023-09-29', 1, '', '', 5, 5, 0),
(1127, 35, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2023-09-01', '2023-09-29', 1, '', '', 5, 5, 0),
(1128, 35, 27, 21, 11, 44, 7, 5, 1, 20, 4, 20, 4, '2023-09-21', '2023-09-29', 1, '', '', 5, 5, 0),
(1129, 35, 32, 23, 8, 51, 7, 5, 1, 2, 2, 2, 2, '2023-09-21', '2023-09-29', 1, '', '', 5, 5, 0),
(1130, 35, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2023-09-01', '2023-09-29', 1, '', '', 5, 5, 0),
(1131, 35, 37, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2023-09-21', '2023-09-29', 1, '', '', 5, 5, 0),
(1132, 35, 46, 23, 8, 51, 7, 5, 6, 12, 2, 12, 2, '2023-09-21', '2023-09-29', 1, '', '', 30, 30, 0),
(1133, 35, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2023-09-09', '2023-09-29', 1, '', '', 10, 10, 0),
(1134, 35, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2023-09-01', '2023-09-29', 1, '', '', 15, 15, 0),
(1135, 35, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2023-09-01', '2023-09-29', 1, '', '', 15, 15, 0),
(1136, 35, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2023-09-01', '2023-09-29', 1, '', '', 15, 15, 0),
(1137, 35, 54, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2023-09-21', '2023-09-29', 1, '', '', 5, 5, 0),
(1138, 35, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2023-09-01', '2023-09-29', 1, '', '', 15, 15, 0),
(1139, 35, 114, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-09-24', '2023-09-29', 1, '', '', 5, 5, 0),
(1140, 35, 115, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-09-24', '2023-09-29', 1, '', '', 15, 15, 0),
(1141, 35, 116, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-09-24', '2023-09-29', 1, '', '', 20, 20, 0),
(1142, 35, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-09-01', '2023-09-29', 1, '', '', 5, 5, 0),
(1143, 35, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-09-01', '2023-09-29', 1, '', '', 5, 5, 0),
(1144, 35, 6, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2023-09-21', '2023-09-29', 1, '', '', 15, 15, 0),
(1145, 35, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-09-01', '2023-09-29', 1, '', '', 5, 5, 0),
(1146, 35, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-09-01', '2023-09-29', 1, '', '', 5, 5, 0),
(1147, 35, 61, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2023-09-21', '2023-09-29', 1, '', '', 15, 15, 0),
(1148, 35, 63, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2023-09-24', '2023-09-29', 1, '', '', 5, 5, 0),
(1149, 35, 64, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2023-09-21', '2023-09-29', 1, '', '', 15, 15, 0),
(1150, 35, 65, 16, 9, 42, 7, 5, 1, 4, 3, 4, 3, '2023-09-21', '2023-09-29', 1, '', '', 15, 15, 0),
(1151, 35, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2023-09-24', '2023-09-29', 1, '', '', 5, 5, 0),
(1152, 35, 68, 21, 11, 44, 7, 5, 1, 50, 4, 50, 4, '2023-09-21', '2023-09-29', 1, '', '', 20, 20, 0),
(1153, 35, 110, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2023-09-24', '2023-09-29', 1, '', '', 5, 5, 0),
(1154, 35, 111, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2023-09-21', '2023-09-29', 1, '', '', 15, 15, 0),
(1155, 35, 112, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2023-09-24', '2023-09-29', 1, '', '', 5, 5, 0),
(1156, 35, 113, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2023-09-21', '2023-09-29', 1, '', '', 15, 15, 0),
(1157, 35, 117, 12, 9, 49, 3, 5, 1, 4, 1, 4, 1, '2023-09-01', '2023-09-29', 1, '', '', 5, 5, 0),
(1158, 35, 118, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2023-09-24', '2023-09-29', 1, '', '', 15, 15, 0),
(1159, 35, 119, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2023-09-24', '2023-09-29', 1, '', '', 15, 15, 0),
(1160, 35, 120, 16, 9, 42, 5, 5, 1, 500, 4, 500, 4, '2023-09-24', '2023-09-29', 1, '', '', 5, 5, 0),
(1161, 35, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2023-09-01', '2023-09-29', 1, '', '', 5, 5, 0),
(1162, 35, 18, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-09-24', '2023-09-29', 1, '', '', 5, 5, 0),
(1163, 35, 90, 16, 9, 46, 3, 5, 1, 2, 3, 2, 3, '2023-09-01', '2023-09-29', 1, '', '', 5, 5, 0),
(1164, 35, 91, 16, 9, 48, 3, 5, 1, 2, 3, 2, 3, '2023-09-01', '2023-09-29', 1, '', '', 15, 15, 0),
(1165, 35, 92, 23, 8, 51, 5, 5, 1, 2, 2, 2, 2, '2023-09-24', '2023-09-29', 1, '', '', 15, 15, 0),
(1166, 35, 93, 16, 9, 47, 3, 5, 1, 1, 3, 1, 3, '2023-09-01', '2023-09-29', 1, '', '', 5, 5, 0),
(1167, 35, 94, 12, 9, 49, 3, 5, 1, 2, 3, 2, 3, '2023-09-01', '2023-09-29', 1, '', '', 5, 5, 0),
(1168, 35, 95, 23, 8, 51, 5, 5, 2, 4, 2, 4, 2, '2023-09-24', '2023-09-29', 1, '', '', 10, 10, 0),
(1169, 35, 96, 23, 8, 51, 5, 5, 4, 8, 2, 8, 2, '2023-09-24', '2023-09-29', 1, '', '', 20, 20, 0),
(1170, 35, 97, 23, 8, 51, 5, 5, 2, 26, 2, 26, 2, '2023-09-24', '2023-09-29', 1, '', '', 10, 10, 0),
(1171, 35, 98, 21, 11, 44, 4, 5, 2, 50, 4, 50, 4, '2023-09-09', '2023-09-29', 1, '', '', 10, 10, 0),
(1172, 35, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2023-09-01', '0000-00-00', 2, '', '', 30, 0, 0),
(1173, 35, 122, 12, 9, 45, 5, 5, 1, 1, 1, 1, 1, '2023-09-24', '2023-09-29', 1, '', '', 5, 5, 0),
(1188, 36, 77, 16, 9, 52, 3, 5, 1, 3, 3, 3, 3, '2023-10-06', '2023-10-28', 1, '', '', 5, 5, 0),
(1189, 36, 79, 21, 13, 51, 7, 5, 2, 4, 2, 4, 2, '2023-10-27', '2023-10-28', 1, '', '', 5, 5, 0),
(1190, 36, 25, 12, 9, 49, 3, 5, 1, 3, 3, 0, 3, '2023-10-06', '0000-00-00', 2, '', '', 5, 0, 0),
(1191, 36, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2023-10-06', '2023-10-28', 1, '', '', 5, 5, 0),
(1192, 36, 47, 21, 11, 44, 4, 5, 2, 100, 4, 0, 4, '2023-10-14', '0000-00-00', 2, '', '', 10, 0, 0),
(1193, 36, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2023-10-06', '2023-10-28', 1, '', '', 15, 15, 0),
(1194, 36, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2023-10-06', '2023-10-28', 1, '', '', 15, 15, 0),
(1195, 36, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2023-10-06', '2023-10-28', 1, '', '', 15, 15, 0),
(1196, 36, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2023-10-06', '2023-10-28', 1, '', '', 15, 15, 0),
(1197, 36, 114, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-10-29', '2023-10-28', 1, '', '', 5, 5, 0),
(1198, 36, 115, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-10-29', '2023-10-28', 1, '', '', 15, 15, 0),
(1199, 36, 116, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-10-29', '2023-10-28', 1, '', '', 20, 20, 0),
(1200, 36, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-10-06', '2023-10-28', 1, '', '', 5, 5, 0),
(1201, 36, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-10-06', '2023-10-28', 1, '', '', 5, 5, 0),
(1202, 36, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-10-06', '2023-10-28', 1, '', '', 5, 5, 0),
(1203, 36, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-10-06', '2023-10-28', 1, '', '', 5, 5, 0),
(1204, 36, 63, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2023-10-29', '2023-10-28', 1, '', '', 5, 5, 0),
(1205, 36, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2023-10-29', '2023-10-28', 1, '', '', 5, 5, 0),
(1206, 36, 110, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2023-10-29', '2023-10-28', 1, '', '', 5, 5, 0),
(1207, 36, 112, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2023-10-29', '2023-10-28', 1, '', '', 5, 5, 0),
(1208, 36, 117, 12, 9, 49, 3, 5, 1, 4, 1, 4, 1, '2023-10-06', '2023-10-28', 1, '', '', 5, 5, 0),
(1209, 36, 118, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2023-10-29', '2023-10-28', 1, '', '', 15, 15, 0),
(1210, 36, 119, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2023-10-29', '2023-10-28', 1, '', '', 15, 15, 0),
(1211, 36, 120, 16, 9, 42, 5, 5, 1, 500, 4, 500, 4, '2023-10-29', '2023-10-28', 1, '', '', 5, 5, 0),
(1212, 36, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2023-10-06', '2023-10-28', 1, '', '', 5, 5, 0),
(1213, 36, 18, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-10-29', '2023-10-28', 1, '', '', 5, 5, 0),
(1214, 36, 90, 16, 9, 46, 3, 5, 1, 2, 3, 2, 3, '2023-10-06', '2023-10-28', 1, '', '', 5, 5, 0),
(1215, 36, 91, 16, 9, 48, 3, 5, 1, 2, 3, 2, 3, '2023-10-06', '2023-10-28', 1, '', '', 15, 15, 0),
(1216, 36, 92, 23, 8, 51, 5, 5, 1, 2, 2, 2, 2, '2023-10-29', '2023-10-28', 1, '', '', 15, 15, 0),
(1217, 36, 93, 16, 9, 47, 3, 5, 1, 1, 3, 1, 3, '2023-10-06', '2023-10-28', 1, '', '', 5, 5, 0),
(1218, 36, 94, 12, 9, 49, 3, 5, 1, 2, 3, 2, 3, '2023-10-06', '2023-10-28', 1, '', '', 5, 5, 0),
(1219, 36, 95, 23, 8, 51, 5, 5, 2, 4, 2, 4, 2, '2023-10-29', '2023-10-28', 1, '', '', 10, 10, 0),
(1220, 36, 96, 23, 8, 51, 5, 5, 4, 8, 2, 8, 2, '2023-10-29', '2023-10-28', 1, '', '', 20, 20, 0),
(1221, 36, 97, 23, 8, 51, 5, 5, 2, 26, 2, 26, 2, '2023-10-29', '2023-10-28', 1, '', '', 10, 10, 0),
(1222, 36, 98, 21, 11, 44, 4, 5, 2, 50, 4, 50, 4, '2023-10-14', '2023-10-28', 1, '', '', 10, 10, 0),
(1223, 36, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2023-10-01', '0000-00-00', 2, '', '', 30, 0, 0),
(1224, 36, 122, 12, 9, 45, 5, 5, 1, 1, 1, 1, 1, '2023-10-29', '2023-10-28', 1, '', '', 5, 5, 0),
(1251, 37, 77, 16, 9, 52, 3, 5, 1, 3, 3, 3, 3, '2023-11-04', '2023-11-27', 1, '', '', 5, 5, 0),
(1252, 37, 109, 23, 8, 43, 6, 5, 1, 4, 2, 4, 2, '2023-11-28', '2023-11-27', 1, '', '', 5, 5, 0),
(1253, 37, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2023-11-01', '2023-11-27', 1, '', '', 5, 5, 0),
(1254, 37, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2023-11-04', '2023-11-27', 1, '', '', 5, 5, 0),
(1255, 37, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2023-11-01', '2023-11-27', 1, '', '', 10, 10, 0),
(1256, 37, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2023-11-04', '2023-11-27', 1, '', '', 15, 15, 0),
(1257, 37, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2023-11-04', '2023-11-27', 1, '', '', 15, 15, 0),
(1258, 37, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2023-11-04', '2023-11-27', 1, '', '', 15, 15, 0),
(1259, 37, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2023-11-04', '2023-11-27', 1, '', '', 15, 15, 0),
(1260, 37, 114, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-11-27', '2023-11-27', 1, '', '', 5, 5, 0),
(1261, 37, 115, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-11-27', '2023-11-27', 1, '', '', 15, 15, 0),
(1262, 37, 116, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-11-27', '2023-11-27', 1, '', '', 20, 20, 0),
(1263, 37, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-11-04', '2023-11-27', 1, '', '', 5, 5, 0),
(1264, 37, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-11-04', '2023-11-27', 1, '', '', 5, 5, 0),
(1265, 37, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-11-04', '2023-11-27', 1, '', '', 5, 5, 0),
(1266, 37, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-11-04', '2023-11-27', 1, '', '', 5, 5, 0),
(1267, 37, 63, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2023-11-27', '2023-11-27', 1, '', '', 5, 5, 0),
(1268, 37, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2023-11-27', '2023-11-27', 1, '', '', 5, 5, 0),
(1269, 37, 110, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2023-11-27', '2023-11-27', 1, '', '', 5, 5, 0),
(1270, 37, 112, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2023-11-27', '2023-11-27', 1, '', '', 5, 5, 0),
(1271, 37, 117, 12, 9, 49, 3, 5, 1, 4, 1, 4, 1, '2023-11-04', '2023-11-27', 1, '', '', 5, 5, 0),
(1272, 37, 118, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2023-11-27', '2023-11-27', 1, '', '', 15, 15, 0),
(1273, 37, 119, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2023-11-27', '2023-11-27', 1, '', '', 15, 15, 0),
(1274, 37, 120, 16, 9, 42, 5, 5, 1, 500, 4, 500, 4, '2023-11-27', '2023-11-27', 1, '', '', 5, 5, 0),
(1275, 37, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2023-11-04', '2023-11-27', 1, '', '', 5, 5, 0),
(1276, 37, 18, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-11-27', '2023-11-27', 1, '', '', 5, 5, 0),
(1277, 37, 90, 16, 9, 46, 3, 5, 1, 2, 3, 2, 3, '2023-11-04', '2023-11-27', 1, '', '', 5, 5, 0),
(1278, 37, 91, 16, 9, 48, 3, 5, 1, 2, 3, 2, 3, '2023-11-04', '2023-11-27', 1, '', '', 15, 15, 0),
(1279, 37, 92, 23, 8, 51, 5, 5, 1, 2, 2, 2, 2, '2023-11-27', '2023-11-27', 1, '', '', 15, 15, 0),
(1280, 37, 93, 16, 9, 47, 3, 5, 1, 1, 3, 1, 3, '2023-11-04', '2023-11-27', 1, '', '', 5, 5, 0),
(1281, 37, 94, 12, 9, 49, 3, 5, 1, 2, 3, 2, 3, '2023-11-04', '2023-11-27', 1, '', '', 5, 5, 0),
(1282, 37, 95, 23, 8, 51, 5, 5, 2, 4, 2, 4, 2, '2023-11-27', '2023-11-27', 1, '', '', 10, 10, 0),
(1283, 37, 96, 23, 8, 51, 5, 5, 4, 8, 2, 8, 2, '2023-11-27', '2023-11-27', 1, '', '', 20, 20, 0),
(1284, 37, 97, 23, 8, 51, 5, 5, 2, 26, 2, 26, 2, '2023-11-27', '2023-11-27', 1, '', '', 10, 10, 0),
(1285, 37, 98, 21, 11, 44, 4, 5, 2, 50, 4, 50, 4, '2023-11-12', '2023-11-27', 1, '', '', 10, 10, 0),
(1286, 37, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2023-11-01', '0000-00-00', 2, '', '', 30, 0, 0),
(1287, 37, 122, 12, 9, 45, 5, 5, 1, 1, 1, 1, 1, '2023-11-27', '2023-11-27', 1, '', '', 5, 5, 0),
(1314, 38, 77, 16, 9, 52, 3, 5, 1, 3, 3, 3, 3, '2023-12-04', '2023-12-04', 1, '', NULL, 5, 5, 0),
(1315, 38, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2023-12-04', '2023-12-04', 1, '', NULL, 5, 5, 0),
(1316, 38, 27, 21, 11, 44, 7, 5, 1, 20, 4, 20, 4, '2023-12-28', '2023-12-28', 1, '', NULL, 5, 5, 0),
(1317, 38, 32, 23, 8, 51, 7, 5, 1, 2, 2, 2, 2, '2023-12-28', '2023-12-28', 1, '', NULL, 5, 5, 0),
(1318, 38, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2023-12-04', '2023-12-04', 1, '', NULL, 5, 5, 0),
(1319, 38, 37, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2023-12-28', '2023-12-28', 1, '', NULL, 5, 5, 0),
(1320, 38, 46, 23, 8, 51, 7, 5, 6, 12, 2, 12, 2, '2023-12-28', '2023-12-28', 1, '', NULL, 30, 30, 0),
(1321, 38, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2023-12-12', '2023-12-12', 1, '', NULL, 10, 10, 0),
(1322, 38, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2023-12-04', '2023-12-04', 1, '', NULL, 15, 15, 0),
(1323, 38, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2023-12-04', '2023-12-04', 1, '', NULL, 15, 15, 0),
(1324, 38, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2023-12-04', '2023-12-04', 1, '', NULL, 15, 15, 0),
(1325, 38, 54, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2023-12-28', '2023-12-28', 1, '', NULL, 5, 5, 0),
(1326, 38, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2023-12-04', '2023-12-04', 1, '', NULL, 15, 15, 0),
(1327, 38, 114, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-12-27', '2023-12-27', 1, '', NULL, 5, 5, 0),
(1328, 38, 115, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-12-27', '2023-12-27', 1, '', NULL, 15, 15, 0),
(1329, 38, 116, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-12-27', '2023-12-27', 1, '', NULL, 20, 20, 0),
(1330, 38, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-12-04', '2023-12-04', 1, '', NULL, 5, 5, 0),
(1331, 38, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-12-04', '2023-12-04', 1, '', NULL, 5, 5, 0),
(1332, 38, 6, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2023-12-28', '2023-12-28', 1, '', NULL, 15, 15, 0),
(1333, 38, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-12-04', '2023-12-04', 1, '', NULL, 5, 5, 0),
(1334, 38, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2023-12-04', '2023-12-04', 1, '', NULL, 5, 5, 0),
(1335, 38, 61, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2023-12-28', '2023-12-28', 1, '', NULL, 15, 15, 0),
(1336, 38, 63, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2023-12-27', '2023-12-27', 1, '', NULL, 5, 5, 0),
(1337, 38, 64, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2023-12-28', '2023-12-28', 1, '', NULL, 15, 15, 0),
(1338, 38, 65, 16, 9, 42, 7, 5, 1, 4, 3, 4, 3, '2023-12-28', '2023-12-28', 1, '', NULL, 15, 15, 0),
(1339, 38, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2023-12-27', '2023-12-27', 1, '', NULL, 5, 5, 0),
(1340, 38, 68, 21, 11, 44, 7, 5, 1, 50, 4, 50, 4, '2023-12-28', '2023-12-28', 1, '', NULL, 20, 20, 0),
(1341, 38, 110, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2023-12-27', '2023-12-27', 1, '', NULL, 5, 5, 0),
(1342, 38, 111, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2023-12-28', '2023-12-28', 1, '', NULL, 15, 15, 0),
(1343, 38, 112, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2023-12-27', '2023-12-27', 1, '', NULL, 5, 5, 0),
(1344, 38, 113, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2023-12-28', '2023-12-28', 1, '', NULL, 15, 15, 0),
(1345, 38, 117, 12, 9, 49, 3, 5, 1, 4, 1, 4, 1, '2023-12-04', '2023-12-04', 1, '', NULL, 5, 5, 0),
(1346, 38, 118, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2023-12-27', '2023-12-27', 1, '', NULL, 15, 15, 0),
(1347, 38, 119, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2023-12-27', '2023-12-27', 1, '', NULL, 15, 15, 0),
(1348, 38, 120, 16, 9, 42, 5, 5, 1, 500, 4, 500, 4, '2023-12-27', '2023-12-27', 1, '', NULL, 5, 5, 0),
(1349, 38, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2023-12-04', '2023-12-04', 1, '', NULL, 5, 5, 0),
(1350, 38, 18, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2023-12-27', '2023-12-27', 1, '', NULL, 5, 5, 0),
(1351, 38, 90, 16, 9, 46, 3, 5, 1, 2, 3, 2, 3, '2023-12-04', '2023-12-04', 1, '', NULL, 5, 5, 0),
(1352, 38, 91, 16, 9, 48, 3, 5, 1, 2, 3, 2, 3, '2023-12-04', '2023-12-04', 1, '', NULL, 15, 15, 0),
(1353, 38, 92, 23, 8, 51, 5, 5, 1, 2, 2, 2, 2, '2023-12-27', '2023-12-27', 1, '', NULL, 15, 15, 0),
(1354, 38, 93, 16, 9, 47, 3, 5, 1, 1, 3, 1, 3, '2023-12-04', '2023-12-04', 1, '', NULL, 5, 5, 0),
(1355, 38, 94, 12, 9, 49, 3, 5, 1, 2, 3, 2, 3, '2023-12-04', '2023-12-04', 1, '', NULL, 5, 5, 0),
(1356, 38, 95, 23, 8, 51, 5, 5, 2, 4, 2, 4, 2, '2023-12-27', '2023-12-27', 1, '', NULL, 10, 10, 0),
(1357, 38, 96, 23, 8, 51, 5, 5, 4, 8, 2, 8, 2, '2023-12-27', '2023-12-27', 1, '', NULL, 20, 20, 0),
(1358, 38, 97, 23, 8, 51, 5, 5, 2, 26, 2, 26, 2, '2023-12-27', '2023-12-27', 1, '', NULL, 10, 10, 0),
(1359, 38, 98, 21, 11, 44, 4, 5, 2, 50, 4, 50, 4, '2023-12-12', '2023-12-12', 1, '', NULL, 10, 10, 0),
(1360, 38, 99, 23, 8, 51, 7, 5, 2, 26, 2, 26, 2, '2023-12-01', '2023-12-01', 1, '', NULL, 30, 30, 0),
(1361, 38, 122, 12, 9, 45, 5, 5, 1, 1, 1, 1, 1, '2023-12-27', '2023-12-27', 1, '', NULL, 5, 5, 0),
(1377, 39, 79, 21, 13, 51, 7, 5, 2, 4, 2, 4, 2, '2024-01-26', '2024-01-20', 1, '', '', 5, 5, 0),
(1378, 39, 109, 23, 8, 43, 6, 5, 1, 4, 2, 4, 2, '2024-01-26', '2024-01-20', 1, '', '', 5, 5, 0),
(1380, 40, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2024-01-01', '2024-01-20', 1, '', '', 5, 5, 0),
(1381, 40, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2024-01-01', '2024-01-20', 1, '', '', 5, 5, 0),
(1382, 40, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2024-01-01', '2024-01-20', 1, '', '', 10, 10, 0),
(1383, 40, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2024-01-01', '2024-01-20', 1, '', '', 15, 15, 0),
(1384, 40, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2024-01-01', '2024-01-20', 1, '', '', 15, 15, 0),
(1385, 40, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2024-01-01', '2024-01-20', 1, '', '', 15, 15, 0),
(1386, 40, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2024-01-01', '2024-01-20', 1, '', '', 15, 15, 0),
(1387, 40, 114, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2024-01-26', '2024-01-20', 1, '', '', 5, 5, 0),
(1388, 40, 115, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2024-01-26', '2024-01-20', 1, '', '', 15, 15, 0),
(1389, 40, 116, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2024-01-26', '2024-01-20', 1, '', '', 20, 20, 0),
(1390, 40, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2024-01-01', '2024-01-20', 1, '', '', 5, 5, 0),
(1391, 40, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2024-01-01', '2024-01-20', 1, '', '', 5, 5, 0),
(1392, 40, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2024-01-01', '2024-01-20', 1, '', '', 5, 5, 0),
(1393, 40, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2024-01-01', '2024-01-20', 1, '', '', 5, 5, 0),
(1394, 40, 63, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2024-01-26', '2024-01-20', 1, '', '', 5, 5, 0),
(1395, 40, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2024-01-26', '2024-01-20', 1, '', '', 5, 5, 0),
(1396, 40, 110, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2024-01-26', '2024-01-20', 1, '', '', 5, 5, 0),
(1397, 40, 112, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2024-01-26', '2024-01-20', 1, '', '', 5, 5, 0),
(1398, 40, 117, 12, 9, 49, 3, 5, 1, 4, 1, 4, 1, '2024-01-01', '2024-01-20', 1, '', '', 5, 5, 0),
(1399, 40, 118, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2024-01-26', '2024-01-20', 1, '', '', 15, 15, 0),
(1400, 40, 119, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2024-01-26', '2024-01-20', 1, '', '', 15, 15, 0),
(1401, 40, 120, 16, 9, 42, 5, 5, 1, 500, 4, 500, 4, '2024-01-26', '2024-01-20', 1, '', '', 5, 5, 0),
(1402, 40, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2024-01-01', '2024-01-20', 1, '', '', 5, 5, 0),
(1403, 40, 18, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2024-01-26', '2024-01-20', 1, '', '', 5, 5, 0),
(1404, 40, 90, 16, 9, 46, 3, 5, 1, 2, 3, 2, 3, '2024-01-01', '2024-01-20', 1, '', '', 5, 5, 0),
(1405, 40, 91, 16, 9, 48, 3, 5, 1, 2, 3, 2, 3, '2024-01-01', '2024-01-20', 1, '', '', 15, 15, 0),
(1406, 40, 92, 23, 8, 51, 5, 5, 1, 2, 2, 2, 2, '2024-01-26', '2024-01-20', 1, '', '', 15, 15, 0),
(1407, 40, 93, 16, 9, 47, 3, 5, 1, 1, 3, 1, 3, '2024-01-01', '2024-01-20', 1, '', '', 5, 5, 0),
(1408, 40, 94, 12, 9, 49, 3, 5, 1, 2, 3, 2, 3, '2024-01-01', '2024-01-20', 1, '', '', 5, 5, 0),
(1409, 40, 95, 23, 8, 51, 5, 5, 2, 4, 2, 4, 2, '2024-01-26', '2024-01-20', 1, '', '', 10, 10, 0),
(1410, 40, 96, 23, 8, 51, 5, 5, 4, 8, 2, 8, 2, '2024-01-26', '2024-01-20', 1, '', '', 20, 20, 0),
(1411, 40, 97, 23, 8, 51, 5, 5, 2, 26, 2, 26, 2, '2024-01-26', '2024-01-20', 1, '', '', 10, 10, 0),
(1412, 40, 98, 21, 11, 44, 4, 5, 2, 50, 4, 50, 4, '2024-01-01', '2024-01-20', 1, '', '', 10, 10, 0),
(1413, 40, 122, 12, 9, 45, 5, 5, 1, 1, 1, 0, 1, '2024-01-26', '0000-00-00', 2, '', '', 5, 0, 0),
(1443, 41, 77, 16, 9, 52, 3, 5, 1, 3, 3, 0, 3, '2024-02-01', '0000-00-00', 2, '', '', 5, 0, 0),
(1444, 42, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2024-02-01', '2024-02-24', 1, '', '', 5, 5, 0),
(1445, 42, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2024-02-01', '2024-02-24', 1, '', '', 5, 5, 0),
(1446, 42, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2024-02-04', '2024-02-24', 1, '', '', 10, 10, 0),
(1447, 42, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2024-02-01', '2024-02-24', 1, '', '', 15, 15, 0),
(1448, 42, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2024-02-01', '2024-02-24', 1, '', '', 15, 15, 0),
(1449, 42, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2024-02-01', '2024-02-24', 1, '', '', 15, 15, 0),
(1450, 42, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2024-02-01', '2024-02-24', 1, '', '', 15, 15, 0),
(1451, 42, 114, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2024-02-19', '2024-02-24', 1, '', '', 5, 5, 0),
(1452, 42, 115, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2024-02-19', '2024-02-24', 1, '', '', 15, 15, 0),
(1453, 42, 116, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2024-02-19', '2024-02-24', 1, '', '', 20, 20, 0),
(1454, 42, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2024-02-01', '2024-02-24', 1, '', '', 5, 5, 0),
(1455, 42, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2024-02-01', '2024-02-24', 1, '', '', 5, 5, 0),
(1456, 42, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2024-02-01', '2024-02-24', 1, '', '', 5, 5, 0),
(1457, 42, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2024-02-01', '2024-02-24', 1, '', '', 5, 5, 0),
(1458, 42, 63, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2024-02-19', '2024-02-24', 1, '', '', 5, 5, 0),
(1459, 42, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2024-02-19', '2024-02-24', 1, '', '', 5, 5, 0),
(1460, 42, 110, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2024-02-19', '2024-02-24', 1, '', '', 5, 5, 0),
(1461, 42, 112, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2024-02-19', '2024-02-24', 1, '', '', 5, 5, 0),
(1462, 42, 117, 12, 9, 49, 3, 5, 1, 4, 1, 4, 1, '2024-02-01', '2024-02-24', 1, '', '', 5, 5, 0),
(1463, 42, 118, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2024-02-19', '2024-02-24', 1, '', '', 15, 15, 0),
(1464, 42, 119, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2024-02-19', '2024-02-24', 1, '', '', 15, 15, 0),
(1465, 42, 120, 16, 9, 42, 5, 5, 1, 500, 4, 500, 4, '2024-02-19', '2024-02-24', 1, '', '', 5, 5, 0),
(1466, 42, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2024-02-01', '2024-02-24', 1, '', '', 5, 5, 0),
(1467, 42, 18, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2024-02-19', '2024-02-24', 1, '', '', 5, 5, 0),
(1468, 42, 90, 16, 9, 46, 3, 5, 1, 2, 3, 2, 3, '2024-02-01', '2024-02-24', 1, '', '', 5, 5, 0),
(1469, 42, 91, 16, 9, 48, 3, 5, 1, 2, 3, 2, 3, '2024-02-01', '2024-02-24', 1, '', '', 15, 15, 0),
(1470, 42, 92, 23, 8, 51, 5, 5, 1, 2, 2, 2, 2, '2024-02-19', '2024-02-24', 1, '', '', 15, 15, 0),
(1471, 42, 93, 16, 9, 47, 3, 5, 1, 1, 3, 1, 3, '2024-02-01', '2024-02-24', 1, '', '', 5, 5, 0),
(1472, 42, 94, 12, 9, 49, 3, 5, 1, 2, 3, 2, 3, '2024-02-01', '2024-02-24', 1, '', '', 5, 5, 0),
(1473, 42, 95, 23, 8, 51, 5, 5, 2, 4, 2, 4, 2, '2024-02-19', '2024-02-24', 1, '', '', 10, 10, 0),
(1474, 42, 96, 23, 8, 51, 5, 5, 4, 8, 2, 8, 2, '2024-02-19', '2024-02-24', 1, '', '', 20, 20, 0),
(1475, 42, 97, 23, 8, 51, 5, 5, 2, 26, 2, 26, 2, '2024-02-19', '2024-02-24', 1, '', '', 10, 10, 0),
(1476, 42, 98, 21, 11, 44, 4, 5, 2, 50, 4, 50, 4, '2024-02-04', '2024-02-24', 1, '', '', 10, 10, 0),
(1477, 42, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2024-02-29', '0000-00-00', 2, '', '', 30, 0, 0),
(1478, 42, 122, 12, 9, 45, 5, 5, 1, 1, 1, 1, 1, '2024-02-01', '2024-02-24', 1, '', '', 5, 5, 0),
(1507, 43, 77, 16, 9, 52, 3, 5, 1, 3, 3, 3, 3, '2024-03-01', '2024-03-23', 1, '', '', 5, 5, 0),
(1508, 43, 79, 21, 13, 51, 7, 5, 2, 4, 2, 4, 2, '2024-04-19', '2024-03-23', 1, '', '', 5, 5, 0),
(1509, 43, 109, 23, 8, 43, 6, 5, 1, 4, 2, 4, 2, '2024-03-20', '2024-03-23', 1, '', '', 5, 5, 0),
(1510, 43, 25, 12, 9, 49, 3, 5, 1, 3, 3, 3, 3, '2024-03-02', '2024-03-23', 1, '', '', 5, 5, 0),
(1511, 43, 27, 21, 11, 44, 7, 5, 1, 20, 4, 20, 4, '2024-03-27', '2024-03-23', 1, '', '', 5, 5, 0),
(1512, 43, 32, 23, 8, 51, 7, 5, 1, 2, 2, 2, 2, '2024-03-27', '2024-03-23', 1, '', '', 5, 5, 0),
(1513, 43, 35, 12, 9, 49, 3, 5, 1, 200, 4, 200, 4, '2024-03-02', '2024-03-23', 1, '', '', 5, 5, 0),
(1514, 43, 37, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2024-03-27', '2024-03-23', 1, '', '', 5, 5, 0),
(1515, 43, 46, 23, 8, 51, 7, 5, 6, 12, 2, 12, 2, '2024-03-27', '2024-03-23', 1, '', '', 30, 30, 0),
(1516, 43, 47, 21, 11, 44, 4, 5, 2, 100, 4, 100, 4, '2024-03-10', '2024-03-23', 1, '', '', 10, 10, 0),
(1517, 43, 48, 12, 9, 45, 3, 5, 1, 2, 1, 2, 1, '2024-03-02', '2024-03-23', 1, '', '', 15, 15, 0),
(1518, 43, 50, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2024-03-02', '2024-03-23', 1, '', '', 15, 15, 0),
(1519, 43, 51, 12, 9, 45, 3, 5, 1, 2, 3, 2, 3, '2024-03-02', '2024-03-23', 1, '', '', 15, 15, 0),
(1520, 43, 54, 23, 8, 51, 7, 5, 1, 4, 2, 0, 2, '2024-03-27', '0000-00-00', 2, '', '', 5, 0, 0),
(1521, 43, 55, 16, 9, 42, 3, 5, 1, 10, 3, 10, 3, '2024-03-02', '2024-03-23', 1, '', '', 15, 15, 0),
(1522, 43, 114, 23, 8, 43, 5, 5, 1, 4, 2, 0, 2, '2024-03-25', '0000-00-00', 2, '', '', 5, 0, 0),
(1523, 43, 115, 23, 8, 43, 5, 5, 1, 4, 2, 0, 2, '2024-03-25', '0000-00-00', 2, '', '', 15, 0, 0),
(1524, 43, 116, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2024-03-25', '2024-03-23', 1, '', '', 20, 20, 0),
(1525, 43, 4, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2024-03-02', '2024-03-23', 1, '', '', 5, 5, 0),
(1526, 43, 5, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2024-03-02', '2024-03-23', 1, '', '', 5, 5, 0),
(1527, 43, 6, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2024-03-27', '2024-03-23', 1, '', '', 15, 15, 0),
(1528, 43, 1, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2024-03-02', '2024-03-23', 1, '', '', 5, 5, 0),
(1529, 43, 3, 16, 9, 42, 3, 5, 1, 2, 3, 2, 3, '2024-03-02', '2024-03-23', 1, '', '', 5, 5, 0),
(1530, 43, 61, 23, 8, 51, 7, 5, 1, 4, 2, 4, 2, '2024-03-27', '2024-03-23', 1, '', '', 15, 15, 0),
(1531, 43, 63, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2024-03-25', '2024-03-23', 1, '', '', 5, 5, 0),
(1532, 43, 64, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2024-03-27', '2024-03-23', 1, '', '', 15, 15, 0),
(1533, 43, 65, 16, 9, 42, 7, 5, 1, 4, 3, 4, 3, '2024-03-27', '2024-03-23', 1, '', '', 15, 15, 0),
(1534, 43, 67, 21, 11, 44, 5, 5, 1, 50, 4, 50, 4, '2024-03-25', '2024-03-23', 1, '', '', 5, 5, 0),
(1535, 43, 68, 21, 11, 44, 7, 5, 1, 50, 4, 50, 4, '2024-03-27', '2024-03-23', 1, '', '', 20, 20, 0),
(1536, 43, 110, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2024-03-25', '2024-03-23', 1, '', '', 5, 5, 0),
(1537, 43, 111, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2024-03-27', '2024-03-23', 1, '', '', 15, 15, 0),
(1538, 43, 112, 16, 9, 42, 5, 5, 1, 4, 3, 4, 3, '2024-03-25', '2024-03-23', 1, '', '', 5, 5, 0),
(1539, 43, 113, 23, 8, 51, 7, 5, 1, 13, 2, 13, 2, '2024-03-27', '2024-03-23', 1, '', '', 15, 15, 0),
(1540, 43, 117, 12, 9, 49, 3, 5, 1, 4, 1, 4, 1, '2024-03-02', '2024-03-23', 1, '', '', 5, 5, 0),
(1541, 43, 117, 12, 10, 49, 7, 5, 1, 200, 4, 200, 4, '2024-05-24', '2024-03-23', 1, '', '', 15, 15, 0),
(1542, 43, 118, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2024-03-25', '2024-03-23', 1, '', '', 15, 15, 0),
(1543, 43, 119, 16, 9, 42, 5, 5, 1, 1, 3, 1, 3, '2024-03-25', '2024-03-23', 1, '', '', 15, 15, 0),
(1544, 43, 120, 16, 9, 42, 5, 5, 1, 500, 4, 500, 4, '2024-03-25', '2024-03-23', 1, '', '', 5, 5, 0),
(1545, 43, 16, 16, 9, 42, 3, 5, 1, 400, 4, 400, 4, '2024-03-02', '2024-03-23', 1, '', '', 5, 5, 0),
(1546, 43, 18, 23, 8, 43, 5, 5, 1, 4, 2, 4, 2, '2024-03-25', '2024-03-23', 1, '', '', 5, 5, 0),
(1547, 43, 90, 16, 9, 46, 3, 5, 1, 2, 3, 2, 3, '2024-03-02', '2024-03-23', 1, '', '', 5, 5, 0),
(1548, 43, 91, 16, 9, 48, 3, 5, 1, 2, 3, 2, 3, '2024-03-02', '2024-03-23', 1, '', '', 15, 15, 0),
(1549, 43, 92, 23, 8, 51, 5, 5, 1, 2, 2, 2, 2, '2024-03-25', '2024-03-23', 1, '', '', 15, 15, 0),
(1550, 43, 93, 16, 9, 47, 3, 5, 1, 1, 3, 1, 3, '2024-03-02', '2024-03-23', 1, '', '', 5, 5, 0),
(1551, 43, 94, 12, 9, 49, 3, 5, 1, 2, 3, 2, 3, '2024-03-02', '2024-03-23', 1, '', '', 5, 5, 0),
(1552, 43, 95, 23, 8, 51, 5, 5, 2, 4, 2, 4, 2, '2024-03-25', '2024-03-23', 1, '', '', 10, 10, 0),
(1553, 43, 96, 23, 8, 51, 5, 5, 4, 8, 2, 8, 2, '2024-03-25', '2024-03-23', 1, '', '', 20, 20, 0),
(1554, 43, 97, 23, 8, 51, 5, 5, 2, 26, 2, 26, 2, '2024-03-25', '2024-03-23', 1, '', '', 10, 10, 0),
(1555, 43, 98, 21, 11, 44, 4, 5, 2, 50, 4, 50, 4, '2024-03-10', '2024-03-23', 1, '', '', 10, 10, 0),
(1556, 43, 99, 23, 8, 51, 7, 5, 2, 26, 2, 0, 2, '2024-03-01', '0000-00-00', 2, '', '', 30, 0, 0),
(1557, 43, 122, 12, 9, 45, 5, 5, 1, 1, 1, 1, 1, '2024-03-25', '2024-03-23', 1, '', '', 5, 5, 0);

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
(1, 'SOLENIS', 'ingenlub_cartas_solenis', 1, 1, 0);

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
(1, 'Bodega 104', '0', 1, 1, '2021-05-02 22:54:48', 3, 'Parque empresarial del Norte'),
(2, 'Bodega 106', '0', 2, 1, '2021-05-02 22:55:08', 3, 'Parque empresarial del Norte');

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
(1, 2, 'Zona 1', '0', 1, 1, '2021-05-02 23:11:17', 3),
(2, 2, 'Zona 2', '0', 2, 1, '2021-05-02 23:12:05', 3),
(3, 2, 'Zona 3', '0', 3, 1, '2021-05-02 23:12:20', 3),
(4, 2, 'Zona 4', '0', 4, 1, '2021-05-02 23:12:40', 3),
(5, 2, 'Zona 5', '0', 5, 1, '2021-05-02 23:12:49', 3),
(6, 2, 'Zona 6', '0', 6, 1, '2021-05-02 23:12:59', 3),
(7, 2, 'Caldera y calderin', '0', 7, 1, '2021-05-02 23:13:21', 3),
(8, 1, 'Red contra incendios', '0', 8, 1, '2021-05-02 23:13:37', 3),
(9, 2, 'Laboratorio', '0', 9, 1, '2021-05-03 00:21:53', 3),
(10, 2, 'Servicios industriales', '0', 10, 1, '2021-05-03 00:22:55', 3);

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
(480, 3, 6, 42, 'Semanal_Azul_VERDE CLARO_Circulo_AZUL CLARO_ISO 46.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(481, 3, 9, 55, 'Semanal_Amarillo_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(482, 3, 30, 46, 'Semanal_Azul_AZUL OSCURO_Circulo_VERDE CLARO_SAE 20W50.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(483, 3, 30, 52, 'Semanal_Azul_AZUL OSCURO_Circulo_LILA_SAE 15W40.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(484, 3, 31, 47, 'Semanal_Amarillo_ROJO_Circulo_VERDE OSCURO_SAE 80W90.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(485, 3, 31, 48, 'Semanal_Amarillo_ROJO_Circulo_LILA_ISO 32.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(486, 4, 7, 53, 'Quincenal_Amarillo_NEGRO_Circulo_MARRON_ISO 10.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(487, 5, 6, 42, 'Mensual_Azul_VERDE CLARO_Circulo_AZUL CLARO_ISO 46.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(488, 5, 7, 53, 'Mensual_Amarillo_NEGRO_Circulo_MARRON_ISO 10.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(489, 5, 9, 55, 'Mensual_Amarillo_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(490, 5, 21, 51, 'Mensual_Amarillo_ROJO_Circulo_BLANCO_NLGI 2.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(491, 5, 25, 57, 'Mensual_Amarillo_AZUL CLARO_Circulo_BLANCO_NLGI 2.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(492, 5, 26, 57, 'Mensual_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(493, 6, 25, 57, 'Bimestral_Amarillo_AZUL CLARO_Circulo_BLANCO_NLGI 2.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(494, 6, 26, 57, 'Bimestral_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(495, 7, 6, 42, 'Trimestral_Azul_VERDE CLARO_Circulo_AZUL CLARO_ISO 46.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(496, 7, 7, 53, 'Trimestral_Amarillo_NEGRO_Circulo_MARRON_ISO 10.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(497, 7, 9, 55, 'Trimestral_Amarillo_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(498, 7, 21, 51, 'Trimestral_Amarillo_ROJO_Circulo_BLANCO_NLGI 2.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(499, 7, 30, 58, 'Trimestral_Azul_AZUL OSCURO_Circulo_AMARILLO_SAE 10W-30.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(500, 7, 31, 47, 'Trimestral_Amarillo_ROJO_Circulo_VERDE OSCURO_SAE 80W90.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(501, 8, 31, 47, 'Semestral_Amarillo_ROJO_Circulo_VERDE OSCURO_SAE 80W90.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(502, 9, 6, 54, 'Anual_Amarillo_VERDE CLARO_Circulo_LILA_ISO 32.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(503, 12, 6, 54, 'Diario_Amarillo_VERDE CLARO_Circulo_LILA_ISO 32.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1),
(504, 12, 30, 58, 'Diario_Azul_AZUL OSCURO_Circulo_AMARILLO_SAE 10W-30.png', 'SOLENIS/imagenes/rotulos/', '', '', '2024-05-07 19:22:09', 2, 1);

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

--
-- Volcado de datos para la tabla `tareas_alto_riesgo`
--

INSERT INTO `tareas_alto_riesgo` (`id_tareas_alto_riesgo`, `codigo_tarea`, `descripcion`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(5, 'EC', 'ESPACIO CONFINADO', 1, '2023-07-26 20:49:33', 2),
(6, 'TA', 'TRABAJO EN ALTURAS', 1, '2023-07-26 20:49:49', 2),
(7, 'EP', 'ENERGIAS PELIGROSAS', 1, '2023-07-26 20:50:02', 2),
(8, 'EPYTA', 'ENERGIAS PELIGROSAS Y TRABAJO EN ALTURA', 1, '2024-04-25 18:35:42', 2),
(9, 'NA', 'NA', 1, '2024-04-25 19:21:38', 2);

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
(1, 'PLANTILLA_CARGUE(1).csv', 29, NULL, 29, 0, 'A', '2024-04-26 01:01:17'),
(2, 'PLANTILLA_CARGUE(1).csv', 8, NULL, 8, 0, 'A', '2024-04-29 18:24:51');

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
(3, NULL, 2, 'practicantemecanica@ingenierosdelubricacion.com', 'Juan Pablo', 'Gallego', NULL, '1040754363', NULL, 'e10adc3949ba59abbe56e057f20f883e', NULL, NULL, NULL, 1, 0, '0000-00-00 00:00:00', '', 0);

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
(1, 3, 1, 0),
(2, 2, 1, 0);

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
  MODIFY `id_clasificaciones` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de la tabla `colores`
--
ALTER TABLE `colores`
  MODIFY `id_colores` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `componentes`
--
ALTER TABLE `componentes`
  MODIFY `id_componentes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=80;

--
-- AUTO_INCREMENT de la tabla `empresas`
--
ALTER TABLE `empresas`
  MODIFY `id_empresa` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `equipos`
--
ALTER TABLE `equipos`
  MODIFY `id_equipos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT de la tabla `equipos_imagen`
--
ALTER TABLE `equipos_imagen`
  MODIFY `id_equipo_imagen` int NOT NULL AUTO_INCREMENT COMMENT 'codigo imagen', AUTO_INCREMENT=331;

--
-- AUTO_INCREMENT de la tabla `frecuencias`
--
ALTER TABLE `frecuencias`
  MODIFY `id_frecuencias` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `lubricantes`
--
ALTER TABLE `lubricantes`
  MODIFY `id_lubricantes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT de la tabla `mecanismos`
--
ALTER TABLE `mecanismos`
  MODIFY `id_mecanismos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=159;

--
-- AUTO_INCREMENT de la tabla `mec_met`
--
ALTER TABLE `mec_met`
  MODIFY `id_mec_met` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=183;

--
-- AUTO_INCREMENT de la tabla `metodos`
--
ALTER TABLE `metodos`
  MODIFY `id_metodos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `ot`
--
ALTER TABLE `ot`
  MODIFY `id_ot` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT de la tabla `ot_detalle`
--
ALTER TABLE `ot_detalle`
  MODIFY `id_detalle` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1558;

--
-- AUTO_INCREMENT de la tabla `parametros`
--
ALTER TABLE `parametros`
  MODIFY `id_parametro` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `plantas`
--
ALTER TABLE `plantas`
  MODIFY `id_planta` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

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
  MODIFY `id_secciones` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `simbologia`
--
ALTER TABLE `simbologia`
  MODIFY `id_simbologia` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=505;

--
-- AUTO_INCREMENT de la tabla `tareas`
--
ALTER TABLE `tareas`
  MODIFY `id_tareas` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `tareas_alto_riesgo`
--
ALTER TABLE `tareas_alto_riesgo`
  MODIFY `id_tareas_alto_riesgo` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `unidades`
--
ALTER TABLE `unidades`
  MODIFY `id_unidades` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `upload_file`
--
ALTER TABLE `upload_file`
  MODIFY `id_upload_file` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
