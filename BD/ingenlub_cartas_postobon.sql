-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 03-02-2025 a las 21:53:16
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
-- Base de datos: `ingenlub_cartas_postobon`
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
(19, 'ISO 680', 'ISO 680', 5, 1, '2018-04-22 18:57:49', 2),
(20, 'NLGI 1 EP1', 'NLGI 1', 6, 1, '2018-05-04 18:03:25', 2),
(21, 'ISO 22', 'ISO 22', 20, 1, '2021-06-23 20:22:35', 3),
(22, 'SAE 10W', 'SAE 10W', 3, 1, '2021-08-19 21:47:30', 2),
(23, 'SAE 30', 'SAE 30', 8, 1, '2022-03-02 22:41:39', 3);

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
(1, 1, 'Transporte de palet', '0', 1, '0', 60, 1, '2021-06-23 18:30:16', 3),
(2, 1, 'Almacenamiento de estibas', '0', 2, '0', 60, 1, '2021-06-23 18:31:02', 3),
(3, 1, 'Cabezal', '0', 3, '0', 60, 1, '2021-06-23 18:32:16', 3),
(4, 1, 'Transportadora', '0', 4, '0', 60, 1, '2021-06-24 19:16:54', 3),
(5, 2, 'Transmision', '0', 1, '0', 60, 1, '2021-06-24 19:25:08', 3),
(7, 3, 'Transmision', '0', 1, '0', 60, 1, '2021-06-24 20:30:58', 3),
(8, 3, 'Elevacion', '0', 2, '0', 60, 1, '2021-06-24 20:32:50', 3),
(9, 4, 'Transmision', '0', 1, '0', 60, 1, '2021-06-24 21:05:54', 3),
(10, 5, 'Mesa de rechazo', '0', 1, '0', 60, 1, '2021-06-24 21:12:47', 3),
(11, 6, 'Banda transportadora', '0', 1, '0', 60, 1, '2021-06-24 21:15:49', 3),
(12, 6, 'Ventilador de extraccion', '0', 2, '0', 60, 1, '2021-06-24 21:16:24', 3),
(13, 7, 'Transmision', '0', 1, '0', 60, 1, '2021-06-24 21:33:30', 3),
(14, 8, 'Transmision', '0', 1, '0', 60, 1, '2021-06-24 22:52:53', 3),
(15, 8, 'Coronadores', '0', 2, '0', 60, 1, '2021-06-24 22:53:36', 3),
(16, 9, 'Transportadora', '0', 1, '0', 60, 1, '2021-06-24 23:25:25', 3),
(17, 9, 'Palpadores', '0', 2, '0', 60, 1, '2021-06-24 23:25:49', 3),
(18, 9, 'Altura', '0', 3, '0', 60, 1, '2021-06-24 23:26:05', 3),
(19, 10, 'TransmisiÃ³n', '0', 1, '0', 60, 1, '2021-06-25 00:11:57', 3),
(20, 11, 'Embrague', '0', 1, '0', 60, 1, '2021-06-25 00:21:38', 3),
(21, 11, 'Transmision', '0', 2, '0', 60, 1, '2021-06-25 00:22:12', 3),
(22, 11, 'Coronadores', '0', 3, '0', 60, 1, '2021-06-25 00:22:42', 3),
(23, 11, 'Elevador de tapas', '0', 4, '0', 60, 1, '2021-06-25 00:31:10', 3),
(24, 12, 'Transmision', '0', 1, '0', 60, 1, '2021-07-21 23:55:00', 3),
(25, 12, 'Seguidores de leva', '0', 2, '0', 60, 1, '2021-07-21 23:55:31', 3),
(26, 12, 'Coronador', '0', 3, '0', 60, 1, '2021-07-21 23:55:53', 3),
(27, 12, 'Tolva giratoria', '0', 4, '0', 60, 1, '2021-07-21 23:56:24', 3),
(28, 12, 'Sin fin estrella de entrada', '0', 5, '0', 60, 1, '2021-07-21 23:57:38', 3),
(29, 12, 'Panel electrovalvulas', '0', 6, '0', 60, 1, '2021-07-21 23:58:10', 3),
(30, 12, 'Elevacion', '0', 7, '0', 60, 1, '2021-07-22 00:59:17', 3),
(31, 13, 'Capsuladores', '0', 1, '0', 60, 1, '2021-07-22 01:16:29', 3),
(32, 13, 'Transmision', '0', 2, '0', 60, 1, '2021-07-22 01:17:04', 3),
(33, 13, 'Sin fin', '0', 3, '0', 60, 1, '2021-07-22 01:17:30', 3),
(34, 16, 'Transmision', '0', 1, '0', 60, 1, '2021-07-22 02:14:53', 3),
(35, 16, 'Agitador', '0', 2, '0', 60, 1, '2021-07-22 02:16:18', 3),
(36, 16, 'Mesa', '0', 3, '0', 60, 1, '2021-07-22 02:16:49', 3),
(37, 16, 'Valvulas de vapor', '0', 4, '0', 60, 1, '2021-07-22 02:17:38', 3),
(38, 32, 'UMA 1 y 2', '0', 1, '0', 60, 1, '2021-07-22 16:46:20', 3),
(39, 32, 'Extractor descarga lavadora de botellas', '0', 2, '0', 60, 1, '2021-07-22 16:49:35', 3),
(40, 32, 'Extractor amoniaco del cargo', '0', 3, '0', 60, 1, '2021-07-22 16:49:57', 3),
(41, 32, 'Extractor llenadora', '0', 4, '0', 60, 1, '2021-07-22 16:50:23', 3),
(42, 28, 'Transmision', '0', 1, '0', 60, 1, '2021-07-22 16:51:47', 3),
(43, 29, 'Transmision', '0', 1, '0', 60, 1, '2021-07-22 16:53:55', 3),
(44, 30, 'Transmision', '0', 2, '0', 60, 1, '2021-07-22 16:54:14', 3),
(45, 19, 'Transmision', '0', 1, '0', 60, 1, '2021-07-22 16:54:52', 3),
(46, 20, 'Transmision', '0', 1, '0', 60, 1, '2021-07-22 16:55:47', 3),
(47, 33, 'Transmision', '0', 1, '0', 60, 1, '2021-07-22 16:56:57', 3),
(48, 21, 'Transmision', '0', 1, '0', 60, 1, '2021-07-22 16:57:44', 3),
(49, 21, 'Descarga botellon', '0', 2, '0', 60, 1, '2021-07-22 16:58:20', 3),
(50, 21, 'Empaque guacal', '0', 3, '0', 60, 1, '2021-07-22 16:58:46', 3),
(51, 21, 'Electrovalvulas', '0', 4, '0', 60, 1, '2021-07-22 16:59:26', 3),
(52, 22, 'Transmision', '0', 1, '0', 60, 1, '2021-07-22 17:01:09', 3),
(53, 23, 'Transportadora', '0', 1, '0', 60, 1, '2021-07-22 17:01:38', 3),
(54, 24, 'Transmision', '0', 1, '0', 60, 1, '2021-07-22 17:02:43', 3),
(55, 24, 'Electrovalvulas', '0', 2, '0', 60, 1, '2021-07-22 17:04:57', 3),
(56, 25, 'Transmision', '0', 1, '0', 60, 1, '2021-07-22 17:05:45', 3),
(57, 25, 'Plato giratorio', '0', 2, '0', 60, 1, '2021-07-22 17:06:09', 3),
(58, 27, 'Transmision', '0', 1, '0', 60, 1, '2021-07-22 17:10:37', 3),
(59, 27, 'Electrovalvulas', '0', 2, '0', 60, 1, '2021-07-22 17:11:07', 3),
(60, 27, 'Transportadora', '0', 3, '0', 60, 1, '2021-07-22 17:11:33', 3),
(61, 17, 'Elevador', '0', 1, '0', 60, 1, '2021-07-22 17:52:01', 3),
(62, 17, 'Transportadora superior', '0', 2, '0', 60, 1, '2021-07-22 17:52:24', 3),
(63, 17, 'Transportadora intermedia', '0', 3, '0', 60, 1, '2021-07-22 17:52:47', 3),
(64, 17, 'Transportadora inferior', '0', 4, '0', 60, 1, '2021-07-22 17:53:25', 3),
(65, 15, 'Transmision', '0', 1, '0', 60, 1, '2021-07-24 18:52:30', 3),
(66, 15, 'Encoder', '0', 2, '0', 60, 1, '2021-07-24 18:53:36', 3),
(67, 15, 'Mesa', '0', 3, '0', 60, 1, '2021-07-24 18:54:07', 3),
(68, 15, 'Pantografos', '0', 4, '0', 60, 1, '2021-07-24 18:55:15', 3),
(69, 15, 'Balancin', '0', 5, '0', 60, 1, '2021-07-24 18:56:00', 3),
(70, 14, 'Transmision', '0', 1, '0', 60, 1, '2021-07-24 20:04:30', 3),
(71, 14, 'Encoder', '0', 2, '0', 60, 1, '2021-07-24 20:04:57', 3),
(72, 14, 'Mesa', '0', 3, '0', 60, 1, '2021-07-24 20:05:32', 3),
(73, 14, 'Pantografos', '0', 4, '0', 60, 1, '2021-07-24 20:06:09', 3),
(74, 14, 'Balancin', '0', 5, '0', 60, 1, '2021-07-24 20:06:46', 3),
(75, 14, 'Agitador', '0', 6, '0', 60, 1, '2021-07-24 20:07:32', 3),
(76, 26, 'Transmision', '0', 1, '0', 60, 1, '2021-07-24 21:38:37', 0),
(77, 26, 'Electrovalvulas', '0', 2, '0', 60, 1, '2021-07-24 21:38:37', 0),
(78, 34, 'Transmision', '0', 1, '0', 60, 1, '2021-07-24 21:40:29', 0),
(79, 34, 'Plato giratorio', '0', 2, '0', 60, 1, '2021-07-24 21:40:29', 0),
(80, 18, 'Transmision', '0', 1, '0', 60, 1, '2021-07-24 22:11:25', 3),
(81, 31, 'Compresor', '0', 1, 'Atlas COPCO', 60, 1, '2021-07-29 00:32:03', 3),
(82, 36, 'Transmision', '0', 1, '0', 60, 1, '2021-07-29 19:33:58', 3),
(83, 37, 'Transmision', '0', 1, '0', 60, 1, '2021-07-29 19:34:28', 3),
(84, 37, 'Evaporadores', '0', 2, '0', 60, 1, '2021-07-29 19:34:50', 3),
(85, 38, 'Transmision', '0', 1, '0', 60, 1, '2021-07-29 19:35:22', 3),
(86, 39, 'Transmision', '0', 1, '0', 60, 1, '2021-07-29 19:37:22', 3),
(87, 39, 'Carrusel', '0', 2, '0', 60, 1, '2021-07-29 19:37:41', 3),
(88, 39, 'Cilindro adhesivo', '0', 3, '0', 60, 1, '2021-07-29 19:38:12', 3),
(89, 39, 'Garantomat', '0', 4, '0', 60, 1, '2021-07-29 19:38:38', 3),
(90, 39, 'Tambor de transferencia', '0', 5, '0', 60, 1, '2021-07-29 19:38:57', 3),
(91, 39, 'Cilindro encolador', '0', 6, '0', 60, 1, '2021-07-29 19:39:25', 3),
(92, 39, 'Porta bobinas', '0', 7, '0', 60, 1, '2021-07-29 19:39:53', 3),
(93, 40, 'Transmision', '0', 1, '0', 60, 1, '2021-07-29 19:40:35', 3),
(94, 41, 'Transmision', '0', 1, '0', 60, 1, '2021-07-29 19:41:03', 3),
(95, 42, 'Transmision', '0', 1, '0', 60, 1, '2021-07-29 19:41:33', 3),
(96, 48, 'Transmision', '0', 1, '0', 60, 1, '2021-07-29 19:45:06', 3),
(97, 43, 'Transportadora', '0', 1, '0', 60, 1, '2021-07-29 19:45:51', 3),
(98, 43, 'PantÃ³grafos', '0', 2, '0', 60, 1, '2021-07-29 19:46:44', 3),
(99, 43, 'Transmision', '0', 3, '0', 60, 1, '2021-07-29 19:47:15', 3),
(100, 43, 'Mesa', '0', 4, '0', 60, 1, '2021-07-29 19:47:58', 3),
(101, 43, 'Basculante', '0', 5, '0', 60, 1, '2021-07-29 19:48:23', 3),
(102, 44, 'Transmision', '0', 1, '0', 60, 1, '2021-07-29 19:48:48', 3),
(103, 45, 'Transmision', '0', 1, '0', 60, 1, '2021-07-29 19:49:09', 3),
(104, 46, 'Transmision', '0', 1, '0', 60, 1, '2021-07-29 19:50:03', 3),
(105, 47, 'Transmision', '0', 1, '0', 60, 1, '2021-07-29 19:50:24', 3),
(106, 47, 'Sensor de tiempo', '0', 2, '0', 60, 1, '2021-07-29 19:51:24', 3),
(107, 47, 'Mesa', '0', 3, '0', 60, 1, '2021-07-29 19:51:40', 3),
(108, 47, 'Pantografos', '0', 4, '0', 60, 1, '2021-07-29 19:52:21', 3),
(109, 47, 'Basculante', '0', 5, '0', 60, 1, '2021-07-29 19:52:46', 3),
(110, 58, 'TransmisiÃ³n primer tramo', '0', 1, '0', 60, 1, '2021-07-30 02:37:45', 2),
(111, 58, 'TransmisiÃ³n segundo tramo', '0', 2, '0', 60, 1, '2021-07-30 02:38:06', 2),
(112, 58, 'TransmisiÃ³n tercer tramo', '0', 3, '0', 60, 1, '2021-07-30 02:38:26', 2),
(113, 50, 'Banda de entrada', '0', 1, '0', 60, 1, '2021-07-30 02:50:17', 2),
(114, 50, 'Banda del tope', '0', 2, '0', 60, 1, '2021-07-30 02:50:44', 2),
(115, 50, 'Brazo izquierdo', '0', 3, '0', 60, 1, '2021-07-30 02:51:06', 2),
(116, 50, 'Brazo Derecho', '0', 4, '0', 60, 1, '2021-07-30 02:51:25', 2),
(117, 50, 'TransmisiÃ³n Principal', '0', 5, '0', 60, 1, '2021-07-30 02:51:53', 2),
(118, 50, 'Banda sistema de cargue', '0', 6, '0', 60, 1, '2021-07-30 02:52:22', 2),
(119, 51, 'TransmisiÃ³n primer tramo', '0', 1, '0', 60, 1, '2021-07-30 02:56:23', 2),
(120, 51, 'TransmisiÃ³n segundo tramo', '0', 2, '0', 60, 1, '2021-07-30 02:56:39', 2),
(121, 51, 'TransmisiÃ³n tercer tramo', '0', 3, '0', 60, 1, '2021-07-30 02:56:58', 2),
(122, 51, 'Despitilladora', '0', 4, '0', 60, 1, '2021-07-30 02:57:32', 2),
(123, 52, 'Sistema de entrada de botellas', '0', 1, '0', 60, 1, '2021-07-30 03:14:56', 2),
(124, 52, 'TransmisiÃ³n principal lado izquierdo', '0', 2, '0', 60, 1, '2021-07-30 03:15:26', 2),
(125, 52, 'TransmisiÃ³n lado derecho', '0', 3, '0', 60, 1, '2021-07-30 03:16:02', 2),
(126, 53, 'TransmisiÃ³n primer tramo', '0', 1, '0', 60, 1, '2021-07-30 03:48:14', 2),
(127, 53, 'TransmisiÃ³n segundo tramo', '0', 2, '0', 60, 1, '2021-07-30 03:48:29', 2),
(128, 53, 'TransmisiÃ³n tercer tramo', '0', 3, '0', 60, 1, '2021-07-30 03:48:45', 2),
(129, 53, 'TransmisiÃ³n cuarto tramo', '0', 4, '0', 60, 1, '2021-07-30 03:49:00', 2),
(130, 53, 'TransmisiÃ³n quinto tramo', '0', 5, '0', 60, 1, '2021-07-30 03:49:19', 2),
(131, 54, 'TransmisiÃ³n', '0', 1, '0', 60, 1, '2021-07-30 03:50:20', 2),
(132, 55, 'TransmisiÃ³n', '0', 1, '0', 60, 1, '2021-07-30 03:53:11', 2),
(133, 55, 'Caja angular', '0', 2, '0', 60, 1, '2021-07-30 03:57:17', 2),
(134, 56, 'TransmisiÃ³n Principal', '0', 1, '0', 60, 1, '2021-07-30 03:59:09', 2),
(135, 56, 'Tornillo Sinfin de entrada', '0', 2, '0', 60, 1, '2021-07-30 03:59:36', 2),
(136, 56, 'Sistema centralizado de grasa', '0', 3, '0', 60, 1, '2021-07-30 03:59:59', 2),
(137, 56, 'Coronador', '0', 4, '0', 60, 1, '2021-07-30 04:00:49', 2),
(138, 56, 'Camones', '0', 5, '0', 60, 1, '2021-07-30 04:01:16', 2),
(139, 56, 'Sistema neumÃ¡tico', '0', 6, '0', 60, 1, '2021-07-30 04:01:50', 2),
(140, 57, 'TransmisiÃ³n primer tramo', '0', 1, '0', 60, 1, '2021-08-03 00:57:15', 2),
(141, 57, 'TransmisiÃ³n segundo tramo', '0', 2, '0', 60, 1, '2021-08-03 00:57:36', 2),
(142, 57, 'TransmisiÃ³n tercer tramo', '0', 3, '0', 60, 1, '2021-08-03 00:58:06', 2),
(143, 57, 'TransmisiÃ³n cuarto tramo', '0', 4, '0', 60, 1, '2021-08-03 00:58:44', 2),
(144, 57, 'TransmisiÃ³n quinto tramo', '0', 5, '0', 60, 1, '2021-08-03 01:00:10', 2),
(145, 59, 'Banda entrada de botellas', '0', 1, '0', 60, 1, '2021-08-03 01:01:16', 2),
(146, 59, 'Banda entrada de cajas', '0', 2, '0', 60, 1, '2021-08-03 01:01:39', 2),
(147, 59, 'Banda sistema de descargue', '0', 3, '0', 60, 1, '2021-08-03 01:02:09', 2),
(148, 59, 'Banda tope', '0', 4, '0', 60, 1, '2021-08-03 01:02:44', 2),
(149, 59, 'Brazo derecho', '0', 5, '0', 60, 1, '2021-08-03 01:03:04', 2),
(150, 59, 'Brazo izquierdo', '0', 6, '0', 60, 1, '2021-08-03 01:03:24', 2),
(151, 59, 'Diferencial', '0', 7, '0', 60, 1, '2021-08-03 01:03:48', 2),
(152, 59, 'TransmisiÃ³n Principal', '0', 8, '0', 60, 1, '2021-08-03 01:04:07', 2),
(153, 60, 'TransmisiÃ³n', '0', 1, '0', 60, 1, '2021-08-03 01:04:39', 2),
(154, 61, 'TransmisiÃ³n', '0', 1, '0', 60, 1, '2021-08-03 01:05:06', 2),
(155, 62, 'Banda principal', '0', 1, '0', 60, 1, '2021-08-03 01:05:50', 2),
(156, 62, 'Bandas de limpieza', '0', 2, '0', 60, 1, '2021-08-03 01:06:23', 2),
(157, 63, 'TransmisiÃ³n primer tramo', '0', 1, '0', 60, 1, '2021-08-03 01:06:56', 2),
(158, 63, 'TransmisiÃ³n segundo tramo', '0', 2, '0', 60, 1, '2021-08-03 01:07:11', 2),
(159, 63, 'TransmisiÃ³n tercer tramo', '0', 3, '0', 60, 1, '2021-08-03 01:07:24', 2),
(160, 63, 'TransmisiÃ³n cuarto tramo', '0', 4, '0', 60, 1, '2021-08-03 01:07:41', 2),
(161, 63, 'TransmisiÃ³n quinto tramo', '0', 5, '0', 60, 1, '2021-08-03 01:07:59', 2),
(162, 63, 'TransmisiÃ³n sexto tramo', '0', 6, '0', 60, 1, '2021-08-03 01:08:18', 2),
(163, 64, 'TransmisiÃ³n primer tramo', '0', 1, '0', 60, 1, '2021-08-03 01:08:51', 2),
(164, 64, 'TransmisiÃ³n segundo tramo', '0', 2, '0', 60, 1, '2021-08-03 01:09:06', 2),
(165, 65, 'Sistema de lubricaciÃ³n', '0', 1, '0', 60, 1, '2021-08-03 01:10:32', 2),
(166, 66, 'Sistema de lubricaciÃ³n', '0', 1, '0', 60, 1, '2021-08-03 01:10:51', 2),
(167, 67, 'Descargue', '0', 1, '0', 60, 1, '2021-08-03 01:20:10', 2),
(168, 67, 'Sistema neumÃ¡tico', '0', 2, '0', 60, 1, '2021-08-03 01:20:28', 2),
(169, 67, 'TransmisiÃ³n principal', '0', 3, '0', 60, 1, '2021-08-03 01:21:00', 2),
(170, 68, 'TransmisiÃ³n', '0', 1, '0', 60, 1, '2021-08-03 01:21:29', 2),
(171, 69, 'Sistema neumÃ¡tico', '0', 1, '0', 60, 1, '2021-08-03 01:21:49', 2),
(172, 70, 'TransmisiÃ³n', '0', 1, '0', 60, 1, '2021-08-03 01:22:24', 2),
(173, 71, 'Primer tramo izquierdo', '0', 1, '0', 60, 1, '2021-08-03 01:23:00', 2),
(174, 71, 'Primer tramo derecho', '0', 2, '0', 60, 1, '2021-08-03 01:23:23', 2),
(175, 71, 'Segundo tramo izquierdo', '0', 3, '0', 60, 1, '2021-08-03 01:23:44', 2),
(176, 71, 'Segundo tramo derecho', '0', 4, '0', 60, 1, '2021-08-03 01:24:04', 2),
(177, 72, 'TransmisiÃ³n Cabezote Maestro', '0', 1, '0', 60, 1, '2021-08-03 01:25:57', 2),
(178, 72, 'TransmisiÃ³n Cabezote Esclavo', '0', 2, '0', 60, 1, '2021-08-03 01:26:14', 2),
(179, 72, 'Sistema neumÃ¡tico', '0', 3, '0', 60, 1, '2021-08-03 01:26:43', 2),
(180, 73, 'Desembobinador', '0', 1, '0', 60, 1, '2021-08-03 01:28:24', 2),
(181, 73, 'Sistema neumÃ¡tico', '0', 2, '0', 60, 1, '2021-08-03 01:28:42', 2),
(182, 73, 'TransmisiÃ³n principal', '0', 3, '0', 60, 1, '2021-08-03 01:29:05', 2),
(183, 74, 'TransmisiÃ³n primer tramo', '0', 1, '0', 60, 1, '2021-08-03 01:30:10', 2),
(184, 74, 'TransmisiÃ³n segundo tramo', '0', 2, '0', 60, 1, '2021-08-03 01:30:24', 2),
(185, 75, 'Bomba 1', '0', 1, '0', 60, 1, '2021-08-03 01:30:59', 2),
(186, 75, 'Bomba 2', '0', 2, '0', 60, 1, '2021-08-03 01:31:11', 2),
(187, 75, 'Bomba 3', '0', 3, '0', 60, 1, '2021-08-03 01:31:21', 2),
(188, 75, 'Bomba 4', '0', 4, '0', 60, 1, '2021-08-03 01:31:39', 2),
(189, 75, 'Bomba 5', '0', 5, '0', 60, 1, '2021-08-03 01:31:50', 2),
(190, 76, 'Eje ventilador frontal', '0', 1, '0', 60, 1, '2021-08-03 01:32:31', 2),
(191, 76, 'Eje ventilador posterior', '0', 2, '0', 60, 1, '2021-08-03 01:32:45', 2),
(192, 77, 'Transmision', '0', 1, 'Maper', 60, 1, '2021-08-03 20:50:55', 3),
(193, 77, 'Agitador', '0', 2, 'Maper', 60, 1, '2021-08-03 20:51:20', 3),
(194, 77, 'Cortina', '0', 3, 'Maper', 60, 1, '2021-08-03 20:52:08', 3),
(195, 77, 'Mesa', '0', 4, 'Maper', 60, 1, '2021-08-03 20:52:29', 3),
(196, 77, 'Cargue', '0', 5, 'Maper', 60, 1, '2021-08-03 20:53:34', 3),
(197, 77, 'Descargue', '0', 6, 'Maper', 60, 1, '2021-08-03 20:54:04', 3),
(198, 78, 'Transmision', '0', 1, '0', 60, 1, '2021-08-03 20:54:44', 3),
(199, 79, 'Transmision', '0', 1, '0', 60, 1, '2021-08-03 20:55:11', 3),
(200, 80, 'Transmision', '0', 1, 'Maper', 60, 1, '2021-08-03 20:55:30', 3),
(201, 81, 'Transmision', '0', 1, '0', 60, 1, '2021-08-03 20:55:49', 3),
(202, 82, 'Elevador', '0', 1, '0', 60, 1, '2021-08-04 01:00:22', 3),
(203, 82, 'Raspador', '0', 2, '0', 60, 1, '2021-08-04 01:00:52', 3),
(204, 83, 'Transmision', '0', 1, '0', 60, 1, '2021-08-04 01:01:19', 3),
(205, 84, 'Transmision', '0', 1, '0', 60, 1, '2021-08-04 01:01:55', 3),
(206, 88, 'Transmision', '0', 1, '0', 60, 1, '2021-08-04 01:02:29', 3),
(207, 85, 'Transmision', '0', 1, '0', 60, 1, '2021-08-04 01:03:04', 3),
(208, 86, 'Transmision', '0', 1, '0', 60, 1, '2021-08-04 01:03:22', 3),
(209, 87, 'Transmision', '0', 1, '0', 60, 1, '2021-08-04 01:03:55', 3),
(210, 89, 'Transmision', '0', 1, '0', 60, 1, '2021-08-04 01:04:45', 3),
(211, 90, 'Transmision', '0', 1, '0', 60, 1, '2021-08-04 01:06:34', 3),
(212, 91, 'Transmision', '0', 1, '0', 60, 1, '2021-08-04 01:08:08', 3),
(213, 92, 'Transmision', '0', 1, '0', 60, 1, '2021-08-04 01:08:25', 3),
(214, 93, 'Plegadora', '0', 1, 'Tetra pak', 60, 1, '2021-08-04 18:48:08', 3),
(215, 93, 'Transmision', '0', 2, 'Tetra pak', 60, 1, '2021-08-04 18:48:38', 3),
(216, 94, 'Transmision', '0', 1, 'Tetra pak', 60, 1, '2021-08-04 18:51:02', 3),
(217, 95, 'Transmision', '0', 1, 'Tetra pak', 60, 1, '2021-08-04 18:51:57', 3),
(218, 96, 'Transmision', '0', 1, 'Tetra pak', 60, 1, '2021-08-04 18:52:53', 3),
(219, 101, 'Transmision', '0', 1, 'Tetra pak', 60, 1, '2021-08-04 18:54:34', 3),
(220, 100, 'Transmision', '0', 1, 'Tetra pak', 60, 1, '2021-08-04 18:55:01', 3),
(221, 99, 'Transmision', '0', 1, 'Tetra pak', 60, 1, '2021-08-04 18:55:46', 3),
(222, 98, 'Transmision', '0', 1, '0', 60, 1, '2021-08-04 18:56:30', 3),
(223, 97, 'Transmision', '0', 1, '0', 60, 1, '2021-08-04 18:57:22', 3),
(224, 97, 'Plegadora', '0', 2, '0', 60, 1, '2021-08-04 18:57:57', 3),
(225, 102, 'Transmision', '0', 1, '0', 60, 1, '2021-08-04 20:20:07', 3),
(226, 103, 'Transmision', '0', 1, '0', 60, 1, '2021-08-04 20:20:34', 3),
(227, 104, 'Bomba ACPM', '0', 1, '0', 60, 1, '2021-08-04 20:21:45', 3),
(228, 106, 'Transmision', '0', 1, '0', 60, 1, '2021-08-04 20:22:57', 3),
(229, 104, 'Quemador', '0', 2, 'Gordon-Piatt', 60, 1, '2021-08-04 20:26:47', 3),
(230, 105, 'Ventilador', '0', 1, 'CleaverBrooks', 60, 1, '2021-08-04 20:27:33', 3),
(231, 107, 'Transmision', '0', 1, '0', 60, 1, '2021-08-04 20:28:55', 3),
(267, 118, 'TRANSMISION PRINCIPAL', '0', 1, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(268, 118, 'TORNILLO SIN FIN', '0', 2, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(269, 118, 'ROSCADORES', '0', 3, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(270, 118, 'BRAZOS ROSCADORES', '0', 4, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(271, 118, 'ALTURA', '0', 5, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(272, 118, 'ARBOL', '0', 6, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(273, 119, 'COMPRESOR 1', '0', 1, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(274, 119, 'COMPRESOR 2', '0', 2, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(275, 120, 'BANDA', '0', 1, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(276, 120, 'SISTEMA NEUMATICO', '0', 2, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(277, 120, 'TRANSMISION BRAZOS', '0', 3, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(278, 120, 'MESA', '0', 5, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(279, 121, 'TRANSMISION BRAZOS', '0', 1, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(280, 121, 'MESA', '0', 3, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(281, 121, 'BANDA', '0', 4, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(282, 122, 'BOMBA DE VACIO', '0', 5, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(283, 123, 'TRANSMISIÃ“N PRINCIPAL', '0', 1, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(284, 123, 'MESA ENTRADA', '0', 2, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(285, 123, 'CORTINAS DE EMPUJE ENTRADA', '0', 3, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(286, 123, 'CONTADOR', '0', 4, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(287, 123, 'TANQUE 1', '0', 5, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(288, 123, 'TANQUE 2', '0', 6, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(289, 123, 'TANQUE 3', '0', 7, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(290, 123, 'TANQUE 4', '0', 8, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(291, 123, 'SALIDA', '0', 9, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(292, 124, 'TRANSMISION', '0', 1, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(293, 125, 'TRANSMISION', '0', 1, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(294, 125, 'ARBOL', '0', 2, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(295, 125, 'CILINDROS', '0', 3, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(296, 125, 'LEVA', '0', 4, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(297, 125, 'CORONADORES', '0', 5, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(298, 125, 'ALTURA LLENADORA', '0', 6, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(299, 125, 'BANDA', '0', 7, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(300, 126, 'TRANSMISION', '0', 1, NULL, 0, 1, '2023-06-01 01:13:50', 0),
(301, 127, 'TRANSMISION', '0', 1, NULL, 0, 1, '2023-06-01 01:13:50', 0);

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
(1, 'POSTOBON', 'MEDELLIN', 'REFRESCOS', 'POSTOBON/imagenes/LOGOILSASJPG.JPG', 'POSTOBON/imagenes/LOGOPOSTOBON.JPG', 1, 1);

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
(1, 1, '0', 'Despaletizadora', '0', 1, '0', 1, 0, '2021-06-23 18:14:02', 3, 0),
(2, 1, '0', 'Transportadora paletizadora a lavadora rotativa', '0', 2, '0', 1, 0, '2021-06-23 18:15:09', 3, 0),
(3, 1, '0', 'Lavadora rotativa', '0', 3, '0', 1, 0, '2021-06-23 18:15:44', 3, 0),
(4, 1, '0', 'Transportadora lavadora rotativa a filtec', '0', 4, '0', 1, 0, '2021-06-23 18:16:57', 3, 0),
(5, 2, '0', 'Filtec', '0', 5, '0', 1, 0, '2021-06-23 18:17:55', 3, 0),
(6, 2, '0', 'Tunel de calentamiento', '0', 6, '0', 1, 0, '2021-06-23 18:19:05', 3, 0),
(7, 2, '0', 'Llenadora', '0', 7, '0', 1, 0, '2021-06-23 18:19:39', 3, 0),
(8, 2, '0', 'Coronadora', '0', 8, '0', 1, 0, '2021-06-23 18:20:14', 3, 0),
(9, 2, '0', 'Whitecap', '0', 9, '0', 1, 0, '2021-06-23 18:20:53', 3, 0),
(10, 2, '0', 'Elevador de tapas', '0', 10, '0', 1, 0, '2021-06-23 18:22:22', 3, 0),
(11, 2, '0', 'Enroscadora', '0', 11, '0', 1, 0, '2021-06-23 18:22:54', 3, 0),
(12, 3, '0', 'Llenadora', '0', 1, '0', 1, 0, '2021-07-21 19:43:54', 3, 0),
(13, 3, '0', 'Capsuladora', '0', 2, '0', 1, 0, '2021-07-21 20:15:59', 3, 0),
(14, 3, '0', 'Empacadora', '0', 3, '0', 1, 0, '2021-07-21 20:16:56', 3, 0),
(15, 3, '0', 'Desempacadora', '0', 4, '0', 1, 0, '2021-07-21 20:17:23', 3, 0),
(16, 3, '0', 'Lavadora de botellas', '0', 5, '0', 1, 0, '2021-07-21 20:17:46', 3, 0),
(17, 3, '0', 'Lavadora de cajas', '0', 6, '0', 1, 0, '2021-07-21 20:18:23', 3, 0),
(18, 3, '0', 'Transportador botellas', '0', 7, '0', 1, 0, '2021-07-21 20:21:04', 3, 0),
(19, 3, '0', 'Condensador evaporativo', '0', 8, '0', 1, 0, '2021-07-21 20:22:30', 3, 0),
(20, 4, '0', 'Torre de aireacion', '0', 1, '0', 1, 0, '2021-07-21 20:22:58', 3, 0),
(21, 5, '0', 'Lavadora de botellon', '0', 1, '0', 1, 0, '2021-07-21 20:30:19', 3, 0),
(22, 5, '0', 'Transportadora', '0', 2, '0', 1, 0, '2021-07-21 20:30:50', 3, 0),
(23, 5, '0', 'Prelavadora botellon', '0', 3, '0', 1, 0, '2021-07-21 20:31:15', 3, 0),
(24, 6, '0', 'Solpak', '0', 1, '0', 1, 0, '2021-07-21 20:32:34', 3, 0),
(25, 6, '0', 'Transportadora', '0', 2, '0', 1, 0, '2021-07-21 20:33:07', 3, 0),
(26, 7, '0', 'Solpak', '0', 1, '0', 1, 0, '2021-07-21 20:33:45', 3, 0),
(27, 8, '0', 'Solpak', '0', 1, '0', 1, 0, '2021-07-21 20:34:09', 3, 0),
(28, 9, '0', 'Compresor de refrigeracion 1 a 7', '0', 1, '0', 1, 0, '2021-07-21 20:46:10', 3, 0),
(29, 9, '0', 'Compresor de aire 60 HP', '0', 2, '0', 1, 0, '2021-07-21 20:46:41', 3, 0),
(30, 9, '0', 'Compresor de aire 125 HP', '0', 3, '0', 1, 0, '2021-07-21 20:47:04', 3, 0),
(31, 9, '0', 'Atlas COPCO', '0', 4, '0', 1, 0, '2021-07-21 20:47:44', 3, 0),
(32, 9, '0', 'Aire de cabina', '0', 5, '0', 1, 0, '2021-07-21 20:48:09', 3, 0),
(33, 9, '0', 'Aire de cabina agua', '0', 6, '0', 1, 0, '2021-07-21 20:48:52', 3, 0),
(34, 7, '0', 'Transportadora', '0', 23, '0', 1, 0, '2021-07-24 21:38:21', 3, 0),
(36, 2, '0', 'Transportadora enroscadora a tunel de enfriamiento', '0', 12, '0', 1, 0, '2021-07-29 19:08:35', 3, 0),
(37, 2, '0', 'Cooler', '0', 13, '0', 1, 0, '2021-07-29 19:09:37', 3, 0),
(38, 2, '0', 'Transportadora cooler etiquetadora', '0', 14, '0', 1, 0, '2021-07-29 19:24:38', 3, 0),
(39, 10, '0', 'Etiquetadora', '0', 15, '0', 1, 0, '2021-07-29 19:25:16', 3, 0),
(40, 10, '0', 'Transportadora etiquetadora a enfardadora', '0', 16, '0', 1, 0, '2021-07-29 19:26:53', 3, 0),
(41, 10, '0', 'Enfardadora', '0', 17, '0', 1, 0, '2021-07-29 19:27:54', 3, 0),
(42, 10, '0', 'Horno de calentamiento', '0', 18, '0', 1, 0, '2021-07-29 19:28:27', 3, 0),
(43, 11, '0', 'Empacadora', '0', 19, '0', 1, 0, '2021-07-29 19:29:04', 3, 0),
(44, 11, '0', 'Transportadora final', '0', 20, '0', 1, 0, '2021-07-29 19:29:31', 3, 0),
(45, 11, '0', 'Transportadora inicial', '0', 21, '0', 1, 0, '2021-07-29 19:30:12', 3, 0),
(46, 11, '0', 'Despitillador', '0', 22, '0', 1, 0, '2021-07-29 19:30:38', 3, 0),
(47, 11, '0', 'Desempacadora', '0', 23, '0', 1, 0, '2021-07-29 19:30:59', 3, 0),
(48, 10, '0', 'Arrume', '0', 24, '0', 1, 0, '2021-07-29 19:44:13', 3, 0),
(49, 0, '', 'Bandas transportadoras de cargue', '0', 1, '0', 1, 0, '2021-07-30 01:53:20', 2, 0),
(50, 12, '', 'Desempacadora', '0', 2, '0', 1, 0, '2021-07-30 01:53:47', 2, 0),
(51, 12, '0', 'Bandas Salida de Botellas del Cargue', '0', 3, '0', 1, 0, '2021-07-30 01:58:17', 2, 0),
(52, 12, '0', 'Lavadora de Botellas', '0', 4, '0', 1, 0, '2021-07-30 02:01:22', 2, 0),
(53, 12, '0', 'Bandas de salida lavadora de botellas', '0', 5, '0', 1, 0, '2021-07-30 02:09:34', 2, 0),
(54, 12, '0', 'Banda Filtec', '0', 6, '0', 1, 0, '2021-07-30 02:11:36', 2, 0),
(55, 12, '0', 'Banda entrada Llenadora', '0', 7, '0', 1, 0, '2021-07-30 02:12:04', 2, 0),
(56, 12, '0', 'Llenadora', '0', 8, '0', 1, 0, '2021-07-30 02:26:30', 2, 0),
(57, 12, '0', 'Bandas salida llenadora', '0', 9, '0', 1, 0, '2021-07-30 02:27:08', 2, 0),
(58, 12, '0', 'Bandas transportadoras cargue', '0', 1, '0', 1, 0, '2021-07-30 02:37:10', 2, 0),
(59, 12, '0', 'Empacadora', '0', 10, '0', 1, 0, '2021-08-03 00:40:43', 2, 0),
(60, 12, '0', 'Bandas Salida de Cajas del Cargue', '0', 11, '0', 1, 0, '2021-08-03 00:41:42', 2, 0),
(61, 12, '0', 'Banda Entrada Lavadora de Cajas', '0', 12, '0', 1, 0, '2021-08-03 00:43:28', 2, 0),
(62, 12, '0', 'Lavadora de Cajas', '0', 13, '0', 1, 0, '2021-08-03 00:44:01', 2, 0),
(63, 12, '0', 'Bandas salida lavadora de cajas', '0', 14, '0', 1, 0, '2021-08-03 00:44:54', 2, 0),
(64, 12, '0', 'Bandas salida empacadora', '0', 15, '0', 1, 0, '2021-08-03 00:45:24', 2, 0),
(65, 12, '0', 'Compresor Vilter 1', '0', 16, '0', 1, 0, '2021-08-03 00:45:59', 2, 0),
(66, 12, '0', 'Compresor Vilter 2', '0', 17, '0', 1, 0, '2021-08-03 00:46:12', 2, 0),
(67, 13, '0', 'Lavadora BotellÃ³n', '0', 1, '0', 1, 0, '2021-08-03 00:48:43', 2, 0),
(68, 13, '0', 'Banda de Transporte', '0', 2, '0', 1, 0, '2021-08-03 00:48:58', 2, 0),
(69, 13, '0', 'Llenadora', '0', 3, '0', 1, 0, '2021-08-03 00:49:11', 2, 0),
(70, 14, '0', 'Rotadora', '0', 1, '0', 1, 0, '2021-08-03 00:49:32', 2, 0),
(71, 14, '0', 'Bandas de Salida', '0', 2, '0', 1, 0, '2021-08-03 00:49:49', 2, 0),
(72, 14, '0', 'Llenadora', '0', 3, '0', 1, 0, '2021-08-03 00:50:17', 2, 0),
(73, 15, '0', 'Llenadora', '0', 1, '0', 1, 0, '2021-08-03 00:50:39', 2, 0),
(74, 15, '0', 'Bandas de Salida', '0', 2, '0', 1, 0, '2021-08-03 00:50:52', 2, 0),
(75, 16, '0', 'Planta de Tratamiento de Agua', '0', 1, '0', 1, 0, '2021-08-03 00:51:17', 2, 0),
(76, 16, '0', 'Condensador Evaporativo', '0', 2, '0', 1, 0, '2021-08-03 00:51:44', 2, 0),
(77, 11, 'Maper', 'Lavadora de botellas', '0', 25, '0', 1, 0, '2021-08-03 20:38:08', 3, 0),
(78, 11, '0', 'Transportadora desempacadora a lavadora de botellas', '0', 26, '0', 1, 0, '2021-08-03 20:38:42', 3, 0),
(79, 11, '0', 'Transportadora desempacadora a lavadora de cajas', '0', 27, '0', 1, 0, '2021-08-03 20:39:07', 3, 0),
(80, 11, 'Maper', 'Lavadora de cajas', '0', 28, '0', 1, 0, '2021-08-03 20:40:11', 3, 0),
(81, 11, '0', 'Transportadora lavadora de cajas a empacadora', '0', 29, '0', 1, 0, '2021-08-03 20:45:36', 3, 0),
(82, 19, '0', 'Elevador de canecas', '0', 30, '0', 1, 0, '2021-08-04 00:29:31', 3, 0),
(83, 20, 'Tetra Pak', 'Mixer', '0', 31, '0', 1, 0, '2021-08-04 00:30:39', 3, 0),
(84, 20, '0', 'Tanques 1 y 2', '0', 32, '0', 1, 0, '2021-08-04 00:31:30', 3, 0),
(85, 22, '0', 'Mixer', '0', 33, '0', 1, 0, '2021-08-04 00:31:56', 3, 0),
(86, 22, '0', 'Tanque 1 y 2', '0', 34, '0', 1, 0, '2021-08-04 00:32:24', 3, 0),
(87, 23, '0', 'Tanque 1 y 2', '0', 35, '0', 1, 0, '2021-08-04 00:34:26', 3, 0),
(88, 21, '0', 'Bomba J-PRP1', '0', 36, '0', 1, 0, '2021-08-04 00:35:11', 3, 0),
(89, 25, '0', 'Bomba', '0', 36, '0', 1, 0, '2021-08-04 00:47:12', 3, 0),
(90, 24, '0', 'Bomba 1 y 2', '0', 37, '0', 1, 0, '2021-08-04 00:47:48', 3, 0),
(91, 27, '0', 'Marmita 1 y 2', '0', 38, '0', 1, 0, '2021-08-04 00:48:10', 3, 0),
(92, 27, '0', 'Finisher', '0', 39, '0', 1, 0, '2021-08-04 00:48:28', 3, 0),
(93, 18, 'Tetra pak', 'A3 compact flex', '0', 40, '0', 1, 0, '2021-08-04 17:21:47', 3, 0),
(94, 18, 'Tetra pak', 'Transportadora', '0', 41, '0', 1, 0, '2021-08-04 17:23:18', 3, 0),
(95, 18, 'Tetra pak', 'Acumulador', '0', 42, '0', 1, 0, '2021-08-04 17:24:29', 3, 0),
(96, 18, 'Tetra pak', 'Encartonadora', '0', 43, '0', 1, 0, '2021-08-04 17:25:13', 3, 0),
(97, 17, 'Tetra pak', 'A3 flex 600', '0', 44, '0', 1, 0, '2021-08-04 17:29:10', 3, 0),
(98, 17, 'CHP', 'Transportadora', '0', 45, '0', 1, 0, '2021-08-04 17:31:50', 3, 0),
(99, 17, 'Tetra pak', 'Acumulador', '0', 46, '0', 1, 0, '2021-08-04 17:32:37', 3, 0),
(100, 17, 'Tetra pak', 'Cap 30', '0', 47, '0', 1, 0, '2021-08-04 17:33:56', 3, 0),
(101, 17, 'Tetra pak', 'Encartonadora', '0', 48, '0', 1, 0, '2021-08-04 17:34:24', 3, 0),
(102, 28, '0', 'Bombas 1 a 3', '0', 40, '0', 1, 0, '2021-08-04 17:41:46', 3, 0),
(103, 29, '0', 'Bombas 1 y 2', '0', 41, '0', 1, 0, '2021-08-04 17:42:43', 3, 0),
(104, 30, 'Gordon Piatt', 'Caldera Gordon-Piatt', '0', 42, '0', 1, 0, '2021-08-04 17:45:56', 3, 0),
(105, 30, 'CleaverBrooks', 'Caldera CleaverBrooks', '0', 43, '0', 1, 0, '2021-08-04 17:46:40', 3, 0),
(106, 31, '0', 'Bomba', '0', 44, '0', 1, 0, '2021-08-04 17:47:17', 3, 0),
(107, 32, '0', 'Bombas 1 y 2', '0', 45, '0', 1, 0, '2021-08-04 17:47:47', 3, 0),
(118, 34, '0', 'CAPSULADORA', '0', 1, '0', 1, 0, '2023-06-01 01:13:50', 0, 0),
(119, 34, 'VILTER', 'COMPRESORES VILTER', '0', 2, '0', 1, 0, '2023-06-01 01:13:50', 0, 0),
(120, 34, '0', 'DESEMPACADORA', '0', 3, '0', 1, 0, '2023-06-01 01:13:50', 0, 0),
(121, 34, '0', 'EMPACADORA', '0', 4, '0', 1, 0, '2023-06-01 01:13:50', 0, 0),
(122, 34, 'FILTEC', 'FILTEC', '0', 5, '0', 1, 0, '2023-06-01 01:13:50', 0, 0),
(123, 34, 'AUSTRAL', 'LAVADORA DE BOTELLAS', '0', 6, '0', 1, 0, '2023-06-01 01:13:50', 0, 0),
(124, 34, '0', 'LAVADORA DE GUACALES', '0', 7, '0', 1, 0, '2023-06-01 01:13:50', 0, 0),
(125, 34, '0', 'LLENADORA', '0', 8, '0', 1, 0, '2023-06-01 01:13:50', 0, 0),
(126, 34, '0', 'SISTEMA CARGUE', '0', 9, '0', 1, 0, '2023-06-01 01:13:50', 0, 0),
(127, 34, '0', 'SISTEMA DESCARGUE', '0', 10, '0', 1, 0, '2023-06-01 01:13:50', 0, 0);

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
(2, 'POSTOBON/', 'llenadora.jpg', 12, 0, 700, 500),
(4, 'POSTOBON/', 'llenadora(1).jpg', 12, 1, 700, 500),
(6, 'POSTOBON/', 'llenadora(2).jpg', 12, 2, 700, 500),
(8, 'POSTOBON/', 'llenadora(3).jpg', 12, 3, 700, 500),
(10, 'POSTOBON/', 'llenadora(4).jpg', 12, 4, 700, 500),
(12, 'POSTOBON/', 'llenadora(5).jpg', 12, 5, 700, 500),
(14, 'POSTOBON/', 'llenadora(6).jpg', 12, 6, 700, 500),
(18, 'POSTOBON/', 'llenadora(8).jpg', 12, 8, 700, 500),
(20, 'POSTOBON/', 'llenadora(9).jpg', 12, 9, 700, 500),
(22, 'POSTOBON/', 'llenadora(10).jpg', 12, 10, 700, 500),
(24, 'POSTOBON/', 'llenadora(11).jpg', 12, 11, 700, 500),
(26, 'POSTOBON/', 'llenadora(12).jpg', 12, 12, 700, 500),
(28, 'POSTOBON/', 'llenadora(13).jpg', 12, 13, 700, 500),
(30, 'POSTOBON/', 'llenadora(14).jpg', 12, 14, 700, 500),
(32, 'POSTOBON/', 'llenadora(15).jpg', 12, 15, 700, 500),
(34, 'POSTOBON/', 'capsuladora.jpg', 13, 0, 700, 500),
(36, 'POSTOBON/', 'capsuladora(1).jpg', 13, 1, 700, 500),
(38, 'POSTOBON/', 'capsuladora(2).jpg', 13, 2, 700, 500),
(40, 'POSTOBON/', 'capsuladora(3).jpg', 13, 3, 700, 500),
(42, 'POSTOBON/', 'capsuladora(4).jpg', 13, 4, 700, 500),
(44, 'POSTOBON/', 'capsuladora(5).jpg', 13, 5, 700, 500),
(46, 'POSTOBON/', 'capsuladora(6).jpg', 13, 6, 700, 500),
(48, 'POSTOBON/', 'capsuladora(7).jpg', 13, 7, 700, 500),
(50, 'POSTOBON/', 'capsuladora(8).jpg', 13, 8, 700, 500),
(52, 'POSTOBON/', 'empacadora.jpg', 14, 0, 700, 500),
(54, 'POSTOBON/', 'empacadora(1).jpg', 14, 1, 700, 500),
(56, 'POSTOBON/', 'empacadora(2).jpg', 14, 2, 700, 500),
(58, 'POSTOBON/', 'empacadora(3).jpg', 14, 3, 700, 500),
(60, 'POSTOBON/', 'empacadora(4).jpg', 14, 4, 700, 500),
(62, 'POSTOBON/', 'empacadora(5).jpg', 14, 5, 700, 500),
(64, 'POSTOBON/', 'empacadora(6).jpg', 14, 6, 700, 500),
(66, 'POSTOBON/', 'empacadora(7).jpg', 14, 7, 700, 500),
(68, 'POSTOBON/', 'empacadora(8).jpg', 14, 8, 700, 500),
(70, 'POSTOBON/', 'desempacadora.jpg', 15, 0, 700, 500),
(72, 'POSTOBON/', 'desempacadora(1).jpg', 15, 1, 700, 500),
(74, 'POSTOBON/', 'desempacadora(2).jpg', 15, 2, 700, 500),
(76, 'POSTOBON/', 'desempacadora(3).jpg', 15, 3, 700, 500),
(78, 'POSTOBON/', 'desempacadora(4).jpg', 15, 4, 700, 500),
(80, 'POSTOBON/', 'desempacadora(5).jpg', 15, 5, 700, 500),
(82, 'POSTOBON/', 'desempacadora(6).jpg', 15, 6, 700, 500),
(84, 'POSTOBON/', 'desempacadora(7).jpg', 15, 7, 700, 500),
(86, 'POSTOBON/', 'lavadoradebotellas.jpg', 16, 0, 700, 500),
(87, 'POSTOBON/', 'lavadoradebotellas(1).jpg', 16, 1, 700, 500),
(90, 'POSTOBON/', 'lavadoradebotellas(2).jpg', 16, 2, 700, 500),
(91, 'POSTOBON/', 'lavadoradebotellas(3).jpg', 16, 3, 700, 500),
(94, 'POSTOBON/', 'lavadoradebotellas(4).jpg', 16, 4, 700, 500),
(96, 'POSTOBON/', 'lavadoradebotellas(5).jpg', 16, 5, 700, 500),
(98, 'POSTOBON/', 'lavadoradebotellas(6).jpg', 16, 6, 700, 500),
(100, 'POSTOBON/', 'lavadoradebotellas(7).jpg', 16, 7, 700, 500),
(102, 'POSTOBON/', 'lavadoradebotellas(8).jpg', 16, 8, 700, 500),
(104, 'POSTOBON/', 'lavadoradebotellas(9).jpg', 16, 9, 700, 500),
(105, 'POSTOBON/', 'lavadoradebotellas(10).jpg', 16, 10, 700, 500),
(108, 'POSTOBON/', 'lavadoradebotellas(11).jpg', 16, 11, 700, 500),
(110, 'POSTOBON/', 'lavadoradebotellas(12).jpg', 16, 12, 700, 500),
(112, 'POSTOBON/', 'lavadoradebotellas(13).jpg', 16, 13, 700, 500),
(113, 'POSTOBON/', 'lavadoradebotellas(14).jpg', 16, 14, 700, 500),
(116, 'POSTOBON/', 'lavadoradebotellas(15).jpg', 16, 15, 700, 500),
(118, 'POSTOBON/', 'lavadoradebotellas(16).jpg', 16, 16, 700, 500),
(120, 'POSTOBON/', 'lavadoradebotellas(17).jpg', 16, 17, 700, 500),
(122, 'POSTOBON/', 'lavadoradecajas.jpg', 17, 0, 700, 500),
(124, 'POSTOBON/', 'lavadoradecajas(1).jpg', 17, 1, 700, 500),
(126, 'POSTOBON/', 'lavadoradecajas(2).jpg', 17, 2, 700, 500),
(128, 'POSTOBON/', 'lavadoradecajas(3).jpg', 17, 3, 700, 500),
(130, 'POSTOBON/', 'lavadoradecajas(4).jpg', 17, 4, 700, 500),
(132, 'POSTOBON/', 'lavadoradecajas(5).jpg', 17, 5, 700, 500),
(134, 'POSTOBON/', 'lavadoradecajas(6).jpg', 17, 6, 700, 500),
(136, 'POSTOBON/', 'lavadoradecajas(7).jpg', 17, 7, 700, 500),
(138, 'POSTOBON/', 'transportadordebotellas.jpg', 18, 0, 700, 500),
(140, 'POSTOBON/', 'transportadordebotellas(1).jpg', 18, 1, 700, 500),
(142, 'POSTOBON/', 'transportadordebotellas(2).jpg', 18, 2, 700, 500),
(144, 'POSTOBON/', 'transportadordebotellas(3).jpg', 18, 3, 700, 500),
(146, 'POSTOBON/', 'transportadordebotellas(4).jpg', 18, 4, 700, 500),
(148, 'POSTOBON/', 'transportadordebotellas(5).jpg', 18, 5, 700, 500),
(150, 'POSTOBON/', 'transportadordebotellas(6).jpg', 18, 6, 700, 500),
(152, 'POSTOBON/', 'transportadordebotellas(7).jpg', 18, 7, 700, 500),
(154, 'POSTOBON/', 'transportadordebotellas(8).jpg', 18, 8, 700, 500),
(156, 'POSTOBON/', 'transportadordebotellas(9).jpg', 18, 9, 700, 500),
(158, 'POSTOBON/', 'condensadorevaporativo.jpg', 19, 0, 700, 500),
(160, 'POSTOBON/', 'torredeaireacion.jpg', 20, 0, 700, 500),
(162, 'POSTOBON/', 'lavadorabotellon.jpg', 21, 0, 700, 500),
(164, 'POSTOBON/', 'lavadorabotellon(1).jpg', 21, 1, 700, 500),
(166, 'POSTOBON/', 'lavadorabotellon(2).jpg', 21, 2, 700, 500),
(168, 'POSTOBON/', 'lavadorabotellon(3).jpg', 21, 3, 700, 500),
(170, 'POSTOBON/', 'lavadorabotellon(4).jpg', 21, 4, 700, 500),
(172, 'POSTOBON/', 'lavadorabotellon(5).jpg', 21, 5, 700, 500),
(174, 'POSTOBON/', 'lavadorabotellon(6).jpg', 21, 6, 700, 500),
(176, 'POSTOBON/', 'transportadora.jpg', 22, 0, 700, 500),
(178, 'POSTOBON/', 'transportadora(1).jpg', 22, 1, 700, 500),
(180, 'POSTOBON/', 'prelavadorabotellon.jpg', 23, 0, 700, 500),
(182, 'POSTOBON/', 'prelavadorabotellon(1).jpg', 23, 1, 700, 500),
(184, 'POSTOBON/', 'solpak.jpg', 24, 0, 700, 500),
(186, 'POSTOBON/', 'solpak(1).jpg', 24, 1, 700, 500),
(188, 'POSTOBON/', 'solpak(2).jpg', 24, 2, 700, 500),
(190, 'POSTOBON/', 'transportadoralinea4.jpg', 25, 0, 700, 500),
(192, 'POSTOBON/', 'transportadoralinea4(1).jpg', 25, 1, 700, 500),
(194, 'POSTOBON/', 'transportadoralinea4(2).jpg', 25, 2, 700, 500),
(196, 'POSTOBON/', 'solpaklinea2.jpg', 26, 0, 700, 500),
(197, 'POSTOBON/', 'solpaklinea2(1).jpg', 26, 1, 700, 500),
(200, 'POSTOBON/', 'solpaklinea2(2).jpg', 26, 2, 700, 500),
(202, 'POSTOBON/', 'transportadoralinea2.jpg', 34, 0, 700, 500),
(206, 'POSTOBON/', 'transportadoralinea2(1).jpg', 34, 1, 700, 500),
(208, 'POSTOBON/', 'transportadoralinea2(2).jpg', 34, 2, 700, 500),
(210, 'POSTOBON/', 'solpaklinea5.jpg', 27, 0, 700, 500),
(212, 'POSTOBON/', 'solpaklinea5(1).jpg', 27, 1, 700, 500),
(214, 'POSTOBON/', 'solpaklinea5(2).jpg', 27, 2, 700, 500),
(216, 'POSTOBON/', 'solpaklinea5(3).jpg', 27, 3, 700, 500),
(218, 'POSTOBON/', 'compresorderefrigeracion1a7.jpg', 28, 0, 700, 500),
(220, 'POSTOBON/', 'compresordeaire60hp.jpg', 29, 0, 700, 500),
(222, 'POSTOBON/', 'compresordeaire125hp.jpg', 30, 0, 700, 500),
(224, 'POSTOBON/', 'atlascopco.jpg', 31, 0, 700, 500),
(226, 'POSTOBON/', 'airedecabina.jpg', 32, 0, 700, 500),
(228, 'POSTOBON/', 'airedecabina(1).jpg', 32, 1, 700, 500),
(230, 'POSTOBON/', 'airedecabina(2).jpg', 32, 2, 700, 500),
(232, 'POSTOBON/', 'airedecabinaagua.jpg', 33, 0, 700, 500),
(234, 'POSTOBON/', 'desempacadora(0).jpg', 50, 0, 700, 500),
(236, 'POSTOBON/', 'desempacadora(1).jpg', 50, 1, 700, 500),
(238, 'POSTOBON/', 'desempacadora(2).jpg', 50, 2, 700, 500),
(240, 'POSTOBON/', 'desempacadora(3).jpg', 50, 3, 700, 500),
(242, 'POSTOBON/', 'desempacadora(4).jpg', 50, 4, 700, 500),
(244, 'POSTOBON/', 'desempacadora(5).jpg', 50, 5, 700, 500),
(246, 'POSTOBON/', 'desempacadora(6).jpg', 50, 6, 700, 500),
(248, 'POSTOBON/', 'desempacadora(7).jpg', 50, 7, 700, 500),
(250, 'POSTOBON/', 'desempacadora(8).jpg', 50, 8, 700, 500),
(252, 'POSTOBON/', 'desempacadora(9).jpg', 50, 9, 700, 500),
(254, 'POSTOBON/', 'desempacadora(10).jpg', 50, 10, 700, 500),
(256, 'POSTOBON/', 'desempacadora(11).jpg', 50, 11, 700, 500),
(258, 'POSTOBON/', 'desempacadora(12).jpg', 50, 12, 700, 500),
(260, 'POSTOBON/', 'desempacadora(13).jpg', 50, 13, 700, 500),
(262, 'POSTOBON/', 'desempacadora(14).jpg', 50, 14, 700, 500),
(264, 'POSTOBON/', 'desempacadora(15).jpg', 50, 15, 700, 500),
(266, 'POSTOBON/', 'desempacadora(16).jpg', 50, 16, 700, 500),
(268, 'POSTOBON/', 'desempacadora(17).jpg', 50, 17, 700, 500),
(270, 'POSTOBON/', 'desempacadora(18).jpg', 50, 18, 700, 500),
(272, 'POSTOBON/', 'desempacadora(19).jpg', 50, 19, 700, 500),
(274, 'POSTOBON/', 'desempacadora(20).jpg', 50, 20, 700, 500),
(276, 'POSTOBON/', 'desempacadora(21).jpg', 50, 21, 700, 500),
(278, 'POSTOBON/', 'desempacadora(22).jpg', 50, 22, 700, 500),
(280, 'POSTOBON/', 'desempacadora(23).jpg', 50, 23, 700, 500),
(282, 'POSTOBON/', 'desempacadora(24).jpg', 50, 24, 700, 500),
(284, 'POSTOBON/', 'bandassalidadebotellasdelcargue(0).jpg', 51, 0, 700, 500),
(286, 'POSTOBON/', 'bandassalidadebotellasdelcargue(1).jpg', 51, 1, 700, 500),
(288, 'POSTOBON/', 'bandassalidadebotellasdelcargue(2).jpg', 51, 2, 700, 500),
(290, 'POSTOBON/', 'bandassalidadebotellasdelcargue(3).jpg', 51, 3, 700, 500),
(292, 'POSTOBON/', 'bandassalidadebotellasdelcargue(4).jpg', 51, 4, 700, 500),
(294, 'POSTOBON/', 'bandassalidadebotellasdelcargue(5).jpg', 51, 5, 700, 500),
(296, 'POSTOBON/', 'bandassalidadebotellasdelcargue(6).jpg', 51, 6, 700, 500),
(298, 'POSTOBON/', 'bandassalidadebotellasdelcargue(7).jpg', 51, 7, 700, 500),
(300, 'POSTOBON/', 'bandassalidadebotellasdelcargue(8).jpg', 51, 8, 700, 500),
(302, 'POSTOBON/', 'bandassalidadebotellasdelcargue(9).jpg', 51, 9, 700, 500),
(304, 'POSTOBON/', 'bandassalidadebotellasdelcargue(10).jpg', 51, 10, 700, 500),
(306, 'POSTOBON/', 'bandassalidadebotellasdelcargue(11).jpg', 51, 11, 700, 500),
(308, 'POSTOBON/', 'lavadoradebotellas(0).jpg', 52, 0, 700, 500),
(310, 'POSTOBON/', 'lavadoradebotellas(1).jpg', 52, 1, 700, 500),
(312, 'POSTOBON/', 'lavadoradebotellas(2).jpg', 52, 2, 700, 500),
(314, 'POSTOBON/', 'lavadoradebotellas(3).jpg', 52, 3, 700, 500),
(316, 'POSTOBON/', 'lavadoradebotellas(4).jpg', 52, 4, 700, 500),
(318, 'POSTOBON/', 'lavadoradebotellas(5).jpg', 52, 5, 700, 500),
(320, 'POSTOBON/', 'lavadoradebotellas(6).jpg', 52, 6, 700, 500),
(322, 'POSTOBON/', 'lavadoradebotellas(7).jpg', 52, 7, 700, 500),
(324, 'POSTOBON/', 'lavadoradebotellas(8).jpg', 52, 8, 700, 500),
(326, 'POSTOBON/', 'lavadoradebotellas(9).jpg', 52, 9, 700, 500),
(328, 'POSTOBON/', 'lavadoradebotellas(10).jpg', 52, 10, 700, 500),
(330, 'POSTOBON/', 'lavadoradebotellas(11).jpg', 52, 11, 700, 500),
(334, 'POSTOBON/', 'lavadoradebotellas(12).jpg', 52, 12, 700, 500),
(336, 'POSTOBON/', 'lavadoradebotellas(13).jpg', 52, 13, 700, 500),
(338, 'POSTOBON/', 'lavadoradebotellas(14).jpg', 52, 14, 700, 500),
(340, 'POSTOBON/', 'lavadoradebotellas(15).jpg', 52, 15, 700, 500),
(342, 'POSTOBON/', 'lavadoradebotellas(16).jpg', 52, 16, 700, 500),
(344, 'POSTOBON/', 'lavadoradebotellas(17).jpg', 52, 17, 700, 500),
(346, 'POSTOBON/', 'lavadoradebotellas(18).jpg', 52, 18, 700, 500),
(348, 'POSTOBON/', 'lavadoradebotellas(19).jpg', 52, 19, 700, 500),
(350, 'POSTOBON/', 'lavadoradebotellas(20).jpg', 52, 20, 700, 500),
(352, 'POSTOBON/', 'lavadoradebotellas(21).jpg', 52, 21, 700, 500),
(354, 'POSTOBON/', 'lavadoradebotellas(22).jpg', 52, 22, 700, 500),
(356, 'POSTOBON/', 'lavadoradebotellas(23).jpg', 52, 23, 700, 500),
(358, 'POSTOBON/', 'lavadoradebotellas(24).jpg', 52, 24, 700, 500),
(360, 'POSTOBON/', 'lavadoradebotellas(25).jpg', 52, 25, 700, 500),
(362, 'POSTOBON/', 'lavadoradebotellas(26).jpg', 52, 26, 700, 500),
(364, 'POSTOBON/', 'bandassalidalavadorabotellas(0).jpg', 53, 0, 700, 500),
(366, 'POSTOBON/', 'bandassalidalavadorabotellas(1).jpg', 53, 1, 700, 500),
(368, 'POSTOBON/', 'bandassalidalavadorabotellas(2).jpg', 53, 2, 700, 500),
(370, 'POSTOBON/', 'bandassalidalavadorabotellas(3).jpg', 53, 3, 700, 500),
(372, 'POSTOBON/', 'bandassalidalavadorabotellas(4).jpg', 53, 4, 700, 500),
(374, 'POSTOBON/', 'bandassalidalavadorabotellas(5).jpg', 53, 5, 700, 500),
(376, 'POSTOBON/', 'bandassalidalavadorabotellas(6).jpg', 53, 6, 700, 500),
(378, 'POSTOBON/', 'bandassalidalavadorabotellas(7).jpg', 53, 7, 700, 500),
(380, 'POSTOBON/', 'bandassalidalavadorabotellas(8).jpg', 53, 8, 700, 500),
(382, 'POSTOBON/', 'bandassalidalavadorabotellas(9).jpg', 53, 9, 700, 500),
(384, 'POSTOBON/', 'bandassalidalavadorabotellas(10).jpg', 53, 10, 700, 500),
(386, 'POSTOBON/', 'bandassalidalavadorabotellas(11).jpg', 53, 11, 700, 500),
(388, 'POSTOBON/', 'bandassalidalavadorabotellas(12).jpg', 53, 12, 700, 500),
(390, 'POSTOBON/', 'bandassalidalavadorabotellas(13).jpg', 53, 13, 700, 500),
(392, 'POSTOBON/', 'bandassalidalavadorabotellas(14).jpg', 53, 14, 700, 500),
(394, 'POSTOBON/', 'bandassalidalavadorabotellas(15).jpg', 53, 15, 700, 500),
(396, 'POSTOBON/', 'bandafiltec(0).jpg', 54, 0, 700, 500),
(398, 'POSTOBON/', 'bandafiltec(1).jpg', 54, 1, 700, 500),
(400, 'POSTOBON/', 'bandafiltec(2).jpg', 54, 2, 700, 500),
(402, 'POSTOBON/', 'bandaentradallenadora(0).jpg', 55, 0, 700, 500),
(404, 'POSTOBON/', 'bandaentradallenadora(1).jpg', 55, 1, 700, 500),
(406, 'POSTOBON/', 'bandaentradallenadora(2).jpg', 55, 2, 700, 500),
(408, 'POSTOBON/', 'bandaentradallenadora(3).jpg', 55, 3, 700, 500),
(410, 'POSTOBON/', 'bandaentradallenadora(4).jpg', 55, 4, 700, 500),
(412, 'POSTOBON/', 'bandaentradallenadora(5).jpg', 55, 5, 700, 500),
(414, 'POSTOBON/', 'bandaentradallenadora(6).jpg', 55, 6, 700, 500),
(438, 'POSTOBON/', 'bandassalidallenadora(0).jpg', 57, 0, 700, 500),
(440, 'POSTOBON/', 'bandassalidallenadora(1).jpg', 57, 1, 700, 500),
(442, 'POSTOBON/', 'bandassalidallenadora(2).jpg', 57, 2, 700, 500),
(444, 'POSTOBON/', 'bandassalidallenadora(3).jpg', 57, 3, 700, 500),
(446, 'POSTOBON/', 'bandassalidallenadora(4).jpg', 57, 4, 700, 500),
(448, 'POSTOBON/', 'bandassalidallenadora(5).jpg', 57, 5, 700, 500),
(450, 'POSTOBON/', 'bandassalidallenadora(6).jpg', 57, 6, 700, 500),
(452, 'POSTOBON/', 'bandassalidallenadora(7).jpg', 57, 7, 700, 500),
(454, 'POSTOBON/', 'bandassalidallenadora(8).jpg', 57, 8, 700, 500),
(456, 'POSTOBON/', 'bandassalidallenadora(9).jpg', 57, 9, 700, 500),
(458, 'POSTOBON/', 'bandassalidallenadora(10).jpg', 57, 10, 700, 500),
(460, 'POSTOBON/', 'bandassalidallenadora(11).jpg', 57, 11, 700, 500),
(462, 'POSTOBON/', 'bandassalidallenadora(12).jpg', 57, 12, 700, 500),
(464, 'POSTOBON/', 'bandassalidallenadora(13).jpg', 57, 13, 700, 500),
(466, 'POSTOBON/', 'bandassalidallenadora(14).jpg', 57, 14, 700, 500),
(468, 'POSTOBON/', 'bandastransportadorascargue(0).jpg', 58, 0, 700, 500),
(470, 'POSTOBON/', 'bandastransportadorascargue(1).jpg', 58, 1, 700, 500),
(472, 'POSTOBON/', 'bandastransportadorascargue(2).jpg', 58, 2, 700, 500),
(474, 'POSTOBON/', 'bandastransportadorascargue(3).jpg', 58, 3, 700, 500),
(476, 'POSTOBON/', 'bandastransportadorascargue(4).jpg', 58, 4, 700, 500),
(478, 'POSTOBON/', 'bandastransportadorascargue(5).jpg', 58, 5, 700, 500),
(480, 'POSTOBON/', 'bandastransportadorascargue(6).jpg', 58, 6, 700, 500),
(482, 'POSTOBON/', 'bandastransportadorascargue(7).jpg', 58, 7, 700, 500),
(484, 'POSTOBON/', 'bandastransportadorascargue(8).jpg', 58, 8, 700, 500),
(486, 'POSTOBON/', 'empacadora(0).jpg', 59, 0, 700, 500),
(488, 'POSTOBON/', 'empacadora(1).jpg', 59, 1, 700, 500),
(490, 'POSTOBON/', 'empacadora(2).jpg', 59, 2, 700, 500),
(492, 'POSTOBON/', 'empacadora(3).jpg', 59, 3, 700, 500),
(494, 'POSTOBON/', 'empacadora(4).jpg', 59, 4, 700, 500),
(496, 'POSTOBON/', 'empacadora(5).jpg', 59, 5, 700, 500),
(498, 'POSTOBON/', 'empacadora(6).jpg', 59, 6, 700, 500),
(500, 'POSTOBON/', 'empacadora(7).jpg', 59, 7, 700, 500),
(502, 'POSTOBON/', 'empacadora(8).jpg', 59, 8, 700, 500),
(504, 'POSTOBON/', 'empacadora(9).jpg', 59, 9, 700, 500),
(506, 'POSTOBON/', 'empacadora(10).jpg', 59, 10, 700, 500),
(508, 'POSTOBON/', 'empacadora(11).jpg', 59, 11, 700, 500),
(510, 'POSTOBON/', 'empacadora(12).jpg', 59, 12, 700, 500),
(512, 'POSTOBON/', 'empacadora(13).jpg', 59, 13, 700, 500),
(514, 'POSTOBON/', 'empacadora(14).jpg', 59, 14, 700, 500),
(516, 'POSTOBON/', 'empacadora(15).jpg', 59, 15, 700, 500),
(518, 'POSTOBON/', 'empacadora(16).jpg', 59, 16, 700, 500),
(520, 'POSTOBON/', 'empacadora(17).jpg', 59, 17, 700, 500),
(522, 'POSTOBON/', 'empacadora(18).jpg', 59, 18, 700, 500),
(524, 'POSTOBON/', 'empacadora(19).jpg', 59, 19, 700, 500),
(526, 'POSTOBON/', 'empacadora(20).jpg', 59, 20, 700, 500),
(528, 'POSTOBON/', 'empacadora(21).jpg', 59, 21, 700, 500),
(530, 'POSTOBON/', 'empacadora(22).jpg', 59, 22, 700, 500),
(532, 'POSTOBON/', 'bandasalidacajasdelcargue(0).jpg', 60, 0, 700, 500),
(534, 'POSTOBON/', 'bandasalidacajasdelcargue(1).jpg', 60, 1, 700, 500),
(536, 'POSTOBON/', 'bandasalidacajasdelcargue(2).jpg', 60, 2, 700, 500),
(538, 'POSTOBON/', 'bandasalidacajasdelcargue(3).jpg', 60, 3, 700, 500),
(540, 'POSTOBON/', 'bandasalidacajasdelcargue(4).jpg', 60, 4, 700, 500),
(542, 'POSTOBON/', 'bandaentradalavadoradecajas(0).jpg', 61, 0, 700, 500),
(544, 'POSTOBON/', 'bandaentradalavadoradecajas(1).jpg', 61, 1, 700, 500),
(546, 'POSTOBON/', 'bandaentradalavadoradecajas(2).jpg', 61, 2, 700, 500),
(548, 'POSTOBON/', 'bandaentradalavadoradecajas(3).jpg', 61, 3, 700, 500),
(550, 'POSTOBON/', 'lavadoradecajas(0).jpg', 62, 0, 700, 500),
(552, 'POSTOBON/', 'lavadoradecajas(1).jpg', 62, 1, 700, 500),
(554, 'POSTOBON/', 'lavadoradecajas(2).jpg', 62, 2, 700, 500),
(556, 'POSTOBON/', 'lavadoradecajas(3).jpg', 62, 3, 700, 500),
(558, 'POSTOBON/', 'lavadoradecajas(4).jpg', 62, 4, 700, 500),
(560, 'POSTOBON/', 'lavadoradecajas(5).jpg', 62, 5, 700, 500),
(562, 'POSTOBON/', 'lavadoradecajas(6).jpg', 62, 6, 700, 500),
(564, 'POSTOBON/', 'bandassalidalavadoradecajas(0).jpg', 63, 0, 700, 500),
(566, 'POSTOBON/', 'bandassalidalavadoradecajas(1).jpg', 63, 1, 700, 500),
(568, 'POSTOBON/', 'bandassalidalavadoradecajas(2).jpg', 63, 2, 700, 500),
(570, 'POSTOBON/', 'bandassalidalavadoradecajas(3).jpg', 63, 3, 700, 500),
(572, 'POSTOBON/', 'bandassalidalavadoradecajas(4).jpg', 63, 4, 700, 500),
(574, 'POSTOBON/', 'bandassalidalavadoradecajas(5).jpg', 63, 5, 700, 500),
(576, 'POSTOBON/', 'bandassalidalavadoradecajas(6).jpg', 63, 6, 700, 500),
(578, 'POSTOBON/', 'bandassalidalavadoradecajas(7).jpg', 63, 7, 700, 500),
(580, 'POSTOBON/', 'bandassalidalavadoradecajas(8).jpg', 63, 8, 700, 500),
(582, 'POSTOBON/', 'bandassalidalavadoradecajas(9).jpg', 63, 9, 700, 500),
(584, 'POSTOBON/', 'bandassalidalavadoradecajas(10).jpg', 63, 10, 700, 500),
(586, 'POSTOBON/', 'bandassalidalavadoradecajas(11).jpg', 63, 11, 700, 500),
(588, 'POSTOBON/', 'bandassalidalavadoradecajas(12).jpg', 63, 12, 700, 500),
(590, 'POSTOBON/', 'bandassalidalavadoradecajas(13).jpg', 63, 13, 700, 500),
(592, 'POSTOBON/', 'bandassalidalavadoradecajas(14).jpg', 63, 14, 700, 500),
(594, 'POSTOBON/', 'bandassalidalavadoradecajas(15).jpg', 63, 15, 700, 500),
(596, 'POSTOBON/', 'bandassalidaempacadora(0).jpg', 64, 0, 700, 500),
(598, 'POSTOBON/', 'bandassalidaempacadora(1).jpg', 64, 1, 700, 500),
(600, 'POSTOBON/', 'bandassalidaempacadora(2).jpg', 64, 2, 700, 500),
(602, 'POSTOBON/', 'bandassalidaempacadora(3).jpg', 64, 3, 700, 500),
(604, 'POSTOBON/', 'bandassalidaempacadora(4).jpg', 64, 4, 700, 500),
(606, 'POSTOBON/', 'bandassalidaempacadora(5).jpg', 64, 5, 700, 500),
(608, 'POSTOBON/', 'bandassalidaempacadora(6).jpg', 64, 6, 700, 500),
(610, 'POSTOBON/', 'compresorvilter1(0).jpg', 65, 0, 700, 500),
(614, 'POSTOBON/', 'compresorvilter2(0).jpg', 66, 0, 700, 500),
(618, 'POSTOBON/', 'lavadorabotellon(0).jpg', 67, 0, 700, 500),
(620, 'POSTOBON/', 'lavadorabotellon(1).jpg', 67, 1, 700, 500),
(622, 'POSTOBON/', 'lavadorabotellon(2).jpg', 67, 2, 700, 500),
(624, 'POSTOBON/', 'lavadorabotellon(3).jpg', 67, 3, 700, 500),
(626, 'POSTOBON/', 'lavadorabotellon(4).jpg', 67, 4, 700, 500),
(628, 'POSTOBON/', 'lavadorabotellon(5).jpg', 67, 5, 700, 500),
(630, 'POSTOBON/', 'lavadorabotellon(6).jpg', 67, 6, 700, 500),
(632, 'POSTOBON/', 'lavadorabotellon(7).jpg', 67, 7, 700, 500),
(634, 'POSTOBON/', 'bandadetransporteaguabotellon(0).jpg', 68, 0, 700, 500),
(636, 'POSTOBON/', 'bandadetransporteaguabotellon(1).jpg', 68, 1, 700, 500),
(638, 'POSTOBON/', 'bandadetransporteaguabotellon(2).jpg', 68, 2, 700, 500),
(640, 'POSTOBON/', 'bandadetransporteaguabotellon(3).jpg', 68, 3, 700, 500),
(642, 'POSTOBON/', 'llenadoraaguabotellon(0).jpg', 69, 0, 700, 500),
(644, 'POSTOBON/', 'llenadoraaguabotellon(1).jpg', 69, 1, 700, 500),
(646, 'POSTOBON/', 'rotadora(0).jpg', 70, 0, 700, 500),
(648, 'POSTOBON/', 'rotadora(1).jpg', 70, 1, 700, 500),
(650, 'POSTOBON/', 'rotadora(2).jpg', 70, 2, 700, 500),
(652, 'POSTOBON/', 'rotadora(3).jpg', 70, 3, 700, 500),
(654, 'POSTOBON/', 'bandasdesalidaagua360ml(0).jpg', 71, 0, 700, 500),
(656, 'POSTOBON/', 'bandasdesalidaagua360ml(1).jpg', 71, 1, 700, 500),
(658, 'POSTOBON/', 'bandasdesalidaagua360ml(2).jpg', 71, 2, 700, 500),
(660, 'POSTOBON/', 'bandasdesalidaagua360ml(3).jpg', 71, 3, 700, 500),
(662, 'POSTOBON/', 'bandasdesalidaagua360ml(4).jpg', 71, 4, 700, 500),
(664, 'POSTOBON/', 'bandasdesalidaagua360ml(5).jpg', 71, 5, 700, 500),
(666, 'POSTOBON/', 'bandasdesalidaagua360ml(6).jpg', 71, 6, 700, 500),
(670, 'POSTOBON/', 'bandasdesalidaagua360ml(7).jpg', 71, 7, 700, 500),
(672, 'POSTOBON/', 'bandasdesalidaagua360ml(8).jpg', 71, 8, 700, 500),
(674, 'POSTOBON/', 'bandasdesalidaagua360ml(9).jpg', 71, 9, 700, 500),
(676, 'POSTOBON/', 'bandasdesalidaagua360ml(10).jpg', 71, 10, 700, 500),
(678, 'POSTOBON/', 'bandasdesalidaagua360ml(11).jpg', 71, 11, 700, 500),
(680, 'POSTOBON/', 'bandasdesalidaagua360ml(12).jpg', 71, 12, 700, 500),
(704, 'POSTOBON/', 'bandasdesalida(0).jpg', 74, 0, 700, 500),
(706, 'POSTOBON/', 'bandasdesalida(1).jpg', 74, 1, 700, 500),
(708, 'POSTOBON/', 'bandasdesalida(2).jpg', 74, 2, 700, 500),
(710, 'POSTOBON/', 'bandasdesalida(3).jpg', 74, 3, 700, 500),
(712, 'POSTOBON/', 'bandasdesalida(4).jpg', 74, 4, 700, 500),
(714, 'POSTOBON/', 'bandasdesalida(5).jpg', 74, 5, 700, 500),
(716, 'POSTOBON/', 'pta(0).jpg', 75, 0, 700, 500),
(718, 'POSTOBON/', 'pta(1).jpg', 75, 1, 700, 500),
(720, 'POSTOBON/', 'pta(2).jpg', 75, 2, 700, 500),
(722, 'POSTOBON/', 'pta(3).jpg', 75, 3, 700, 500),
(724, 'POSTOBON/', 'pta(4).jpg', 75, 4, 700, 500),
(726, 'POSTOBON/', 'pta(5).jpg', 75, 5, 700, 500),
(728, 'POSTOBON/', 'condevap(0).jpg', 76, 0, 700, 500),
(730, 'POSTOBON/', 'condevap(1).jpg', 76, 1, 700, 500),
(732, 'POSTOBON/', 'condevap(2).jpg', 76, 2, 700, 500),
(738, 'POSTOBON/', 'llenadoraagua6litros(0).jpg', 73, 0, 700, 500),
(752, 'POSTOBON/', 'llenadoraagua360ml(0).jpg', 72, 0, 700, 500),
(754, 'POSTOBON/', 'llenadoraagua360ml(1).jpg', 72, 1, 700, 500),
(756, 'POSTOBON/', 'llenadoraagua360ml(2).jpg', 72, 2, 700, 500),
(758, 'POSTOBON/', 'llenadoraagua360ml(3).jpg', 72, 3, 700, 500),
(760, 'POSTOBON/', 'llenadora(0).jpg', 56, 0, 700, 500),
(780, 'POSTOBON/', 'llenadoraagua6l(1).jpg', 73, 1, 700, 500),
(782, 'POSTOBON/', 'llenadoraagua6l(2).jpg', 73, 2, 700, 500),
(784, 'POSTOBON/', 'llenadoraagua6l(3).jpg', 73, 3, 700, 500),
(786, 'POSTOBON/', 'llenadoraagua6l(4).jpg', 73, 4, 700, 500),
(788, 'POSTOBON/', 'llenadoraagua6l(5).jpg', 73, 5, 700, 500),
(790, 'POSTOBON/', 'llenadoraagua6l(6).jpg', 73, 6, 700, 500),
(792, 'POSTOBON/', 'llenadora(1).jpg', 56, 1, 700, 500),
(794, 'POSTOBON/', 'llenadora(2).jpg', 56, 2, 700, 500),
(795, 'POSTOBON/', 'llenadora(3).jpg', 56, 3, 700, 500),
(798, 'POSTOBON/', 'llenadora(4).jpg', 56, 4, 700, 500),
(800, 'POSTOBON/', 'llenadora(5).jpg', 56, 5, 700, 500),
(802, 'POSTOBON/', 'llenadora(6).jpg', 56, 6, 700, 500),
(804, 'POSTOBON/', 'llenadora(7).jpg', 56, 7, 700, 500),
(806, 'POSTOBON/', 'llenadora(8).jpg', 56, 8, 700, 500),
(808, 'POSTOBON/', 'llenadora(9).jpg', 56, 9, 700, 500),
(810, 'POSTOBON/', 'compresorvilter1(1).jpg', 65, 1, 700, 500),
(812, 'POSTOBON/', 'compresorvilter1(2).jpg', 65, 2, 700, 500),
(814, 'POSTOBON/', 'compresorvilter2(1).jpg', 66, 1, 700, 500),
(816, 'POSTOBON/', 'compresorvilter2(2).jpg', 66, 2, 700, 500),
(818, 'POSTOBON/', 'despaletizadora(0).jpg', 1, 0, 700, 500),
(820, 'POSTOBON/', 'despaletizadora(1).jpg', 1, 1, 700, 500),
(822, 'POSTOBON/', 'despaletizadora(2).jpg', 1, 2, 700, 500),
(824, 'POSTOBON/', 'despaletizadora(3).jpg', 1, 3, 700, 500),
(826, 'POSTOBON/', 'despaletizadora(4).jpg', 1, 4, 700, 500),
(828, 'POSTOBON/', 'despaletizadora(5).jpg', 1, 5, 700, 500),
(830, 'POSTOBON/', 'despaletizadora(6).jpg', 1, 6, 700, 500),
(832, 'POSTOBON/', 'despaletizadora(7).jpg', 1, 7, 700, 500),
(834, 'POSTOBON/', 'despaletizadora(8).jpg', 1, 8, 700, 500),
(836, 'POSTOBON/', 'despaletizadora(9).jpg', 1, 9, 700, 500),
(838, 'POSTOBON/', 'despaletizadora(10).jpg', 1, 10, 700, 500),
(840, 'POSTOBON/', 'despaletizadora(11).jpg', 1, 11, 700, 500),
(842, 'POSTOBON/', 'despaletizadora(12).jpg', 1, 12, 700, 500),
(844, 'POSTOBON/', 'despaletizadora(13).jpg', 1, 13, 700, 500),
(846, 'POSTOBON/', 'transportadorapaletizadoraalavrot(0).jpg', 2, 0, 700, 500),
(850, 'POSTOBON/', 'transportadorapaletizadoraalavrot(1).jpg', 2, 1, 700, 500),
(854, 'POSTOBON/', 'transportadorapaletizadoraalavrot(2).jpg', 2, 2, 700, 500),
(856, 'POSTOBON/', 'lavadorarotativa(0).jpg', 3, 0, 700, 500),
(858, 'POSTOBON/', 'lavadorarotativa(1).jpg', 3, 1, 700, 500),
(862, 'POSTOBON/', 'lavadorarotativa(3).jpg', 3, 3, 700, 500),
(864, 'POSTOBON/', 'lavadorarotativa(4).jpg', 3, 4, 700, 500),
(866, 'POSTOBON/', 'lavadorarotativa(5).jpg', 3, 5, 700, 500),
(868, 'POSTOBON/', 'lavadorarotativa(6).jpg', 3, 6, 700, 500),
(870, 'POSTOBON/', 'lavadorarotativa(7).jpg', 3, 7, 700, 500),
(872, 'POSTOBON/', 'transportadoralavadorarotativaafiltec(0).jpg', 4, 0, 700, 500),
(874, 'POSTOBON/', 'transportadoralavadorarotativaafiltec(1).jpg', 4, 1, 700, 500),
(876, 'POSTOBON/', 'transportadoralavadorarotativaafiltec(2).jpg', 4, 2, 700, 500),
(878, 'POSTOBON/', 'filtec(0).jpg', 5, 0, 700, 500),
(880, 'POSTOBON/', 'tuneldecalentmiento(0).jpg', 6, 0, 700, 500),
(882, 'POSTOBON/', 'tuneldecalentmiento(1).jpg', 6, 1, 700, 500),
(884, 'POSTOBON/', 'tuneldecalentmiento(2).jpg', 6, 2, 700, 500),
(886, 'POSTOBON/', 'tuneldecalentmiento(3).jpg', 6, 3, 700, 500),
(888, 'POSTOBON/', 'llenadora(0).jpg', 7, 0, 700, 500),
(890, 'POSTOBON/', 'llenadora(1).jpg', 7, 1, 700, 500),
(892, 'POSTOBON/', 'llenadora(2).jpg', 7, 2, 700, 500),
(894, 'POSTOBON/', 'llenadora(3).jpg', 7, 3, 700, 500),
(896, 'POSTOBON/', 'llenadora(4).jpg', 7, 4, 700, 500),
(898, 'POSTOBON/', 'llenadora(5).jpg', 7, 5, 700, 500),
(900, 'POSTOBON/', 'llenadora(6).jpg', 7, 6, 700, 500),
(902, 'POSTOBON/', 'coronadora(0).jpg', 8, 0, 700, 500),
(904, 'POSTOBON/', 'coronadora(1).jpg', 8, 1, 700, 500),
(906, 'POSTOBON/', 'coronadora(2).jpg', 8, 2, 700, 500),
(908, 'POSTOBON/', 'coronadora(3).jpg', 8, 3, 700, 500),
(910, 'POSTOBON/', 'coronadora(4).jpg', 8, 4, 700, 500),
(912, 'POSTOBON/', 'coronadora(5).jpg', 8, 5, 700, 500),
(914, 'POSTOBON/', 'coronadora(6).jpg', 8, 6, 700, 500),
(916, 'POSTOBON/', 'coronadora(7).jpg', 8, 7, 700, 500),
(918, 'POSTOBON/', 'coronadora(8).jpg', 8, 8, 700, 500),
(920, 'POSTOBON/', 'coronadora(9).jpg', 8, 9, 700, 500),
(922, 'POSTOBON/', 'whitecap(0).jpg', 9, 0, 700, 500),
(924, 'POSTOBON/', 'whitecap(1).jpg', 9, 1, 700, 500),
(926, 'POSTOBON/', 'whitecap(2).jpg', 9, 2, 700, 500),
(928, 'POSTOBON/', 'whitecap(3).jpg', 9, 3, 700, 500),
(930, 'POSTOBON/', 'whitecap(4).jpg', 9, 4, 700, 500),
(932, 'POSTOBON/', 'elevadordetapas(0).jpg', 10, 0, 700, 500),
(934, 'POSTOBON/', 'elevadordetapas(1).jpg', 10, 1, 700, 500),
(936, 'POSTOBON/', 'elevadordetapas(2).jpg', 10, 2, 700, 500),
(938, 'POSTOBON/', 'elevadordetapas(3).jpg', 10, 3, 700, 500),
(940, 'POSTOBON/', 'enroscadora(0).jpg', 11, 0, 700, 500),
(942, 'POSTOBON/', 'enroscadora(1).jpg', 11, 1, 700, 500),
(944, 'POSTOBON/', 'enroscadora(2).jpg', 11, 2, 700, 500),
(946, 'POSTOBON/', 'enroscadora(3).jpg', 11, 3, 700, 500),
(948, 'POSTOBON/', 'enroscadora(4).jpg', 11, 4, 700, 500),
(950, 'POSTOBON/', 'enroscadora(5).jpg', 11, 5, 700, 500),
(952, 'POSTOBON/', 'enroscadora(6).jpg', 11, 6, 700, 500),
(954, 'POSTOBON/', 'enroscadora(7).jpg', 11, 7, 700, 500),
(956, 'POSTOBON/', 'enroscadora(8).jpg', 11, 8, 700, 500),
(958, 'POSTOBON/', 'enroscadora(9).jpg', 11, 9, 700, 500),
(960, 'POSTOBON/', 'enroscadora(10).jpg', 11, 10, 700, 500),
(962, 'POSTOBON/', 'transportadoraenroscadoraatuneldeenfriamiento(0).jpg', 36, 0, 700, 500),
(964, 'POSTOBON/', 'transportadoraenroscadoraatuneldeenfriamiento(1).jpg', 36, 1, 700, 500),
(966, 'POSTOBON/', 'transportadoraenroscadoraatuneldeenfriamiento(2).jpg', 36, 2, 700, 500),
(968, 'POSTOBON/', 'cooler(0).jpg', 37, 0, 700, 500),
(970, 'POSTOBON/', 'cooler(1).jpg', 37, 1, 700, 500),
(972, 'POSTOBON/', 'cooler(2).jpg', 37, 2, 700, 500),
(974, 'POSTOBON/', 'cooler(3).jpg', 37, 3, 700, 500),
(976, 'POSTOBON/', 'cooler(4).jpg', 37, 4, 700, 500),
(990, 'POSTOBON/', 'etiquetadora(0).jpg', 39, 0, 700, 500),
(992, 'POSTOBON/', 'etiquetadora(1).jpg', 39, 1, 700, 500),
(994, 'POSTOBON/', 'etiquetadora(2).jpg', 39, 2, 700, 500),
(996, 'POSTOBON/', 'etiquetadora(3).jpg', 39, 3, 700, 500),
(998, 'POSTOBON/', 'etiquetadora(4).jpg', 39, 4, 700, 500),
(1000, 'POSTOBON/', 'etiquetadora(5).jpg', 39, 5, 700, 500),
(1002, 'POSTOBON/', 'etiquetadora(6).jpg', 39, 6, 700, 500),
(1004, 'POSTOBON/', 'etiquetadora(7).jpg', 39, 7, 700, 500),
(1006, 'POSTOBON/', 'etiquetadora(8).jpg', 39, 8, 700, 500),
(1008, 'POSTOBON/', 'etiquetadora(9).jpg', 39, 9, 700, 500),
(1010, 'POSTOBON/', 'etiquetadora(10).jpg', 39, 10, 700, 500),
(1012, 'POSTOBON/', 'etiquetadora(11).jpg', 39, 11, 700, 500),
(1014, 'POSTOBON/', 'etiquetadora(12).jpg', 39, 12, 700, 500),
(1016, 'POSTOBON/', 'etiquetadora(13).jpg', 39, 13, 700, 500),
(1018, 'POSTOBON/', 'etiquetadora(14).jpg', 39, 14, 700, 500),
(1020, 'POSTOBON/', 'etiquetadora(15).jpg', 39, 15, 700, 500),
(1022, 'POSTOBON/', 'etiquetadora(16).jpg', 39, 16, 700, 500),
(1024, 'POSTOBON/', 'transportadoraetiquetadoraaenfardadora(0).jpg', 40, 0, 700, 500),
(1026, 'POSTOBON/', 'transportadoraetiquetadoraaenfardadora(1).jpg', 40, 1, 700, 500),
(1028, 'POSTOBON/', 'transportadoraetiquetadoraaenfardadora(2).jpg', 40, 2, 700, 500),
(1030, 'POSTOBON/', 'enfardadora(0).jpg', 41, 0, 700, 500),
(1032, 'POSTOBON/', 'enfardadora(1).jpg', 41, 1, 700, 500),
(1034, 'POSTOBON/', 'enfardadora(2).jpg', 41, 2, 700, 500),
(1036, 'POSTOBON/', 'enfardadora(3).jpg', 41, 3, 700, 500),
(1038, 'POSTOBON/', 'enfardadora(4).jpg', 41, 4, 700, 500),
(1040, 'POSTOBON/', 'enfardadora(5).jpg', 41, 5, 700, 500),
(1042, 'POSTOBON/', 'enfardadora(6).jpg', 41, 6, 700, 500),
(1044, 'POSTOBON/', 'hornodecalentamiento(0).jpg', 42, 0, 700, 500),
(1046, 'POSTOBON/', 'hornodecalentamiento(1).jpg', 42, 1, 700, 500),
(1048, 'POSTOBON/', 'hornodecalentamiento(2).jpg', 42, 2, 700, 500),
(1050, 'POSTOBON/', 'hornodecalentamiento(3).jpg', 42, 3, 700, 500),
(1052, 'POSTOBON/', 'arrume(0).jpg', 48, 0, 700, 500),
(1054, 'POSTOBON/', 'empacadora(0).jpg', 43, 0, 700, 500),
(1056, 'POSTOBON/', 'empacadora(1).jpg', 43, 1, 700, 500),
(1058, 'POSTOBON/', 'empacadora(2).jpg', 43, 2, 700, 500),
(1060, 'POSTOBON/', 'empacadora(3).jpg', 43, 3, 700, 500),
(1062, 'POSTOBON/', 'empacadora(4).jpg', 43, 4, 700, 500),
(1064, 'POSTOBON/', 'empacadora(5).jpg', 43, 5, 700, 500),
(1066, 'POSTOBON/', 'empacadora(6).jpg', 43, 6, 700, 500),
(1068, 'POSTOBON/', 'empacadora(7).jpg', 43, 7, 700, 500),
(1070, 'POSTOBON/', 'empacadora(8).jpg', 43, 8, 700, 500),
(1072, 'POSTOBON/', 'empacadora(9).jpg', 43, 9, 700, 500),
(1074, 'POSTOBON/', 'empacadora(10).jpg', 43, 10, 700, 500),
(1076, 'POSTOBON/', 'empacadora(11).jpg', 43, 11, 700, 500),
(1078, 'POSTOBON/', 'empacadora(12).jpg', 43, 12, 700, 500),
(1080, 'POSTOBON/', 'transportadorafinal(0).jpg', 44, 0, 700, 500),
(1082, 'POSTOBON/', 'transportadorainicial(0).jpg', 45, 0, 700, 500),
(1084, 'POSTOBON/', 'despitillador(0).jpg', 46, 0, 700, 500),
(1086, 'POSTOBON/', 'desempacadora(0).jpg', 47, 0, 700, 500),
(1088, 'POSTOBON/', 'desempacadora(1).jpg', 47, 1, 700, 500),
(1090, 'POSTOBON/', 'desempacadora(2).jpg', 47, 2, 700, 500),
(1092, 'POSTOBON/', 'desempacadora(3).jpg', 47, 3, 700, 500),
(1094, 'POSTOBON/', 'desempacadora(4).jpg', 47, 4, 700, 500),
(1096, 'POSTOBON/', 'desempacadora(5).jpg', 47, 5, 700, 500),
(1098, 'POSTOBON/', 'desempacadora(6).jpg', 47, 6, 700, 500),
(1100, 'POSTOBON/', 'desempacadora(7).jpg', 47, 7, 700, 500),
(1102, 'POSTOBON/', 'desempacadora(8).jpg', 47, 8, 700, 500),
(1104, 'POSTOBON/', 'lavadoradebotellas(0).jpg', 77, 0, 700, 500),
(1106, 'POSTOBON/', 'lavadoradebotellas(1).jpg', 77, 1, 700, 500),
(1108, 'POSTOBON/', 'lavadoradebotellas(2).jpg', 77, 2, 700, 500),
(1110, 'POSTOBON/', 'lavadoradebotellas(3).jpg', 77, 3, 700, 500),
(1112, 'POSTOBON/', 'lavadoradebotellas(4).jpg', 77, 4, 700, 500),
(1114, 'POSTOBON/', 'lavadoradebotellas(5).jpg', 77, 5, 700, 500),
(1116, 'POSTOBON/', 'lavadoradebotellas(6).jpg', 77, 6, 700, 500),
(1118, 'POSTOBON/', 'lavadoradebotellas(7).jpg', 77, 7, 700, 500),
(1120, 'POSTOBON/', 'lavadoradebotellas(8).jpg', 77, 8, 700, 500),
(1122, 'POSTOBON/', 'lavadoradebotellas(9).jpg', 77, 9, 700, 500),
(1124, 'POSTOBON/', 'lavadoradebotellas(10).jpg', 77, 10, 700, 500),
(1126, 'POSTOBON/', 'lavadoradebotellas(11).jpg', 77, 11, 700, 500),
(1128, 'POSTOBON/', 'lavadoradebotellas(12).jpg', 77, 12, 700, 500),
(1130, 'POSTOBON/', 'lavadoradebotellas(13).jpg', 77, 13, 700, 500),
(1132, 'POSTOBON/', 'lavadoradebotellas(14).jpg', 77, 14, 700, 500),
(1134, 'POSTOBON/', 'lavadoradebotellas(15).jpg', 77, 15, 700, 500),
(1136, 'POSTOBON/', 'lavadoradebotellas(16).jpg', 77, 16, 700, 500),
(1138, 'POSTOBON/', 'lavadoradebotellas(17).jpg', 77, 17, 700, 500),
(1140, 'POSTOBON/', 'lavadoradebotellas(18).jpg', 77, 18, 700, 500),
(1142, 'POSTOBON/', 'lavadoradebotellas(19).jpg', 77, 19, 700, 500),
(1144, 'POSTOBON/', 'lavadoradebotellas(20).jpg', 77, 20, 700, 500),
(1146, 'POSTOBON/', 'lavadoradebotellas(21).jpg', 77, 21, 700, 500),
(1148, 'POSTOBON/', 'lavadoradebotellas(22).jpg', 77, 22, 700, 500),
(1150, 'POSTOBON/', 'lavadoradebotellas(23).jpg', 77, 23, 700, 500),
(1152, 'POSTOBON/', 'lavadoradebotellas(24).jpg', 77, 24, 700, 500),
(1154, 'POSTOBON/', 'lavadoradebotellas(25).jpg', 77, 25, 700, 500),
(1156, 'POSTOBON/', 'lavadoradebotellas(26).jpg', 77, 26, 700, 500),
(1158, 'POSTOBON/', 'lavadoradebotellas(27).jpg', 77, 27, 700, 500),
(1160, 'POSTOBON/', 'transportadoradesempacadoraalavdebotellas(0).jpg', 78, 0, 700, 500),
(1162, 'POSTOBON/', 'transportadoradesempacadoraalavdebotellas(1).jpg', 78, 1, 700, 500),
(1164, 'POSTOBON/', 'transportadoradesempacadoraalavadoradecajas(0).jpg', 79, 0, 700, 500),
(1166, 'POSTOBON/', 'transportadoradesempacadoraalavadoradecajas(1).jpg', 79, 1, 700, 500),
(1168, 'POSTOBON/', 'lavadoradecajas(0).jpg', 80, 0, 700, 500),
(1170, 'POSTOBON/', 'lavadoradecajas(1).jpg', 80, 1, 700, 500),
(1172, 'POSTOBON/', 'lavadoradecajas(2).jpg', 80, 2, 700, 500),
(1174, 'POSTOBON/', 'transportadoralavadoradecajasaempacadora(0).jpg', 81, 0, 700, 500),
(1176, 'POSTOBON/', 'a3flex600(0).jpg', 97, 0, 700, 500),
(1178, 'POSTOBON/', 'a3flex600(1).jpg', 97, 1, 700, 500),
(1180, 'POSTOBON/', 'a3flex600(2).jpg', 97, 2, 700, 500),
(1182, 'POSTOBON/', 'a3flex600(3).jpg', 97, 3, 700, 500),
(1184, 'POSTOBON/', 'transportadoralinea9.jpg', 98, 0, 700, 500),
(1186, 'POSTOBON/', 'acumulador(0).jpg', 99, 0, 700, 500),
(1188, 'POSTOBON/', 'acumulador(1).jpg', 99, 1, 700, 500),
(1190, 'POSTOBON/', 'acumulador(2).jpg', 99, 2, 700, 500),
(1192, 'POSTOBON/', 'cap30(0).jpg', 100, 0, 700, 500),
(1194, 'POSTOBON/', 'cap30(1).jpg', 100, 1, 700, 500),
(1196, 'POSTOBON/', 'cap30(2).jpg', 100, 2, 700, 500),
(1198, 'POSTOBON/', 'encartonadoralinea9(0).jpg', 101, 0, 700, 500),
(1200, 'POSTOBON/', 'a3compactflex(0).jpg', 93, 0, 700, 500),
(1202, 'POSTOBON/', 'a3compactflex(1).jpg', 93, 1, 700, 500),
(1204, 'POSTOBON/', 'a3compactflex(2).jpg', 93, 2, 700, 500),
(1206, 'POSTOBON/', 'a3compactflex(3).jpg', 93, 3, 700, 500),
(1208, 'POSTOBON/', 'a3compactflex(4).jpg', 93, 4, 700, 500),
(1210, 'POSTOBON/', 'transportadoralinea7.jpg', 94, 0, 700, 500),
(1212, 'POSTOBON/', 'acumuladorlinea7(0).jpg', 95, 0, 700, 500),
(1214, 'POSTOBON/', 'encartonadoralinea7(0).jpg', 96, 0, 700, 500),
(1216, 'POSTOBON/', 'elevadordecanecas(0).jpg', 82, 0, 700, 500),
(1218, 'POSTOBON/', 'elevadordecanecas(1).jpg', 82, 1, 700, 500),
(1220, 'POSTOBON/', 'elevadordecanecas(2).jpg', 82, 2, 700, 500),
(1222, 'POSTOBON/', 'elevadordecanecas(3).jpg', 82, 3, 700, 500),
(1224, 'POSTOBON/', 'elevadordecanecas(4).jpg', 82, 4, 700, 500),
(1226, 'POSTOBON/', 'mixersistb(0).jpg', 83, 0, 700, 500),
(1228, 'POSTOBON/', 'tanques1y2sistb(0).jpg', 84, 0, 700, 500),
(1230, 'POSTOBON/', 'bombajprp1(0).jpg', 88, 0, 700, 500),
(1232, 'POSTOBON/', 'mixersistc.jpg', 85, 0, 700, 500),
(1234, 'POSTOBON/', 'tanque1y2sistc(0).jpg', 86, 0, 700, 500),
(1236, 'POSTOBON/', 'tanque1y2sistd(0).jpg', 87, 0, 700, 500),
(1238, 'POSTOBON/', 'bomba1y2tetrapak(0).jpg', 90, 0, 700, 500),
(1240, 'POSTOBON/', 'bombasiste(0).jpg', 89, 0, 700, 500),
(1242, 'POSTOBON/', 'marmitas(0).jpg', 91, 0, 700, 500),
(1244, 'POSTOBON/', 'finisher(0).jpg', 92, 0, 700, 500),
(1246, 'POSTOBON/', 'finisher(1).jpg', 92, 1, 700, 500),
(1248, 'POSTOBON/', 'finisher(2).jpg', 92, 2, 700, 500),
(1250, 'POSTOBON/', 'finisher(3).jpg', 92, 3, 700, 500),
(1252, 'POSTOBON/', 'bombas1a3residuales(0).jpg', 102, 0, 700, 500),
(1254, 'POSTOBON/', 'bombas1y2aguasdepozo(0).jpg', 103, 0, 700, 500),
(1256, 'POSTOBON/', 'calderagordonpiatt(0).jpg', 104, 0, 700, 500),
(1258, 'POSTOBON/', 'calderagordonpiatt(1).jpg', 104, 1, 700, 500),
(1260, 'POSTOBON/', 'calderagordonpiatt(2).jpg', 104, 2, 700, 500),
(1262, 'POSTOBON/', 'calderacleaverbrooks(0).jpg', 105, 0, 700, 500),
(1264, 'POSTOBON/', 'bombasoda(0).jpg', 106, 0, 700, 500),
(1266, 'POSTOBON/', 'bombasfloculador(0).jpg', 107, 0, 700, 500),
(1268, 'POSTOBON/', 'transportadoracooleraetiquetadora(0).jpg', 38, 0, 700, 500),
(1270, 'POSTOBON/', 'transportadoracooleraetiquetadora(1).jpg', 38, 1, 700, 500),
(1272, 'POSTOBON/', 'transportadoracooleraetiquetadora(2).jpg', 38, 2, 700, 500),
(1274, 'POSTOBON/', 'transportadoracooleraetiquetadora(3).jpg', 38, 3, 700, 500),
(1276, 'POSTOBON/', 'transportadoracooleraetiquetadora(4).jpg', 38, 4, 700, 500),
(1278, 'POSTOBON/', 'transportadoracooleraetiquetadora(5).jpg', 38, 5, 700, 500),
(1279, 'POSTOBON/', 'capsuladora(1).jpg', 118, 0, 700, 500),
(1280, 'POSTOBON/', 'capsuladora(2).jpg', 118, 0, 700, 500),
(1281, 'POSTOBON/', 'capsuladora(3).jpg', 118, 0, 700, 500),
(1282, 'POSTOBON/', 'capsuladora(4).jpg', 118, 0, 700, 500),
(1283, 'POSTOBON/', 'capsuladora(5).jpg', 118, 0, 700, 500),
(1284, 'POSTOBON/', 'capsuladora(6).jpg', 118, 0, 700, 500),
(1285, 'POSTOBON/', 'capsuladora(7).jpg', 118, 0, 700, 500),
(1286, 'POSTOBON/', 'capsuladora(8).jpg', 118, 0, 700, 500),
(1287, 'POSTOBON/', 'capsuladora(9).jpg', 118, 0, 700, 500),
(1288, 'POSTOBON/', 'capsuladora(10).jpg', 118, 0, 700, 500),
(1289, 'POSTOBON/', 'capsuladora(11).jpg', 118, 0, 700, 500),
(1290, 'POSTOBON/', 'capsuladora(12).jpg', 118, 0, 700, 500),
(1291, 'POSTOBON/', 'capsuladora(13).jpg', 118, 0, 700, 500),
(1292, 'POSTOBON/', 'capsuladora(14).jpg', 118, 0, 700, 500),
(1295, 'POSTOBON/', 'compresoresvilter(1).jpg', 119, 0, 700, 500),
(1296, 'POSTOBON/', 'compresoresvilter(2).jpg', 119, 0, 700, 500),
(1297, 'POSTOBON/', 'compresoresvilter(3).jpg', 119, 0, 700, 500),
(1298, 'POSTOBON/', 'compresoresvilter(4).jpg', 119, 0, 700, 500),
(1299, 'POSTOBON/', 'compresoresvilter(5).jpg', 119, 0, 700, 500),
(1300, 'POSTOBON/', 'compresoresvilter(6).jpg', 119, 0, 700, 500),
(1302, 'POSTOBON/', 'desempacadora(1).jpg', 120, 0, 700, 500),
(1303, 'POSTOBON/', 'desempacadora(2).jpg', 120, 0, 700, 500),
(1304, 'POSTOBON/', 'desempacadora(3).jpg', 120, 0, 700, 500),
(1305, 'POSTOBON/', 'desempacadora(4).jpg', 120, 0, 700, 500),
(1306, 'POSTOBON/', 'desempacadora(5).jpg', 120, 0, 700, 500),
(1307, 'POSTOBON/', 'desempacadora(6).jpg', 120, 0, 700, 500),
(1308, 'POSTOBON/', 'desempacadora(7).jpg', 120, 0, 700, 500),
(1309, 'POSTOBON/', 'desempacadora(8).jpg', 120, 0, 700, 500),
(1310, 'POSTOBON/', 'desempacadora(9).jpg', 120, 0, 700, 500),
(1311, 'POSTOBON/', 'desempacadora(10).jpg', 120, 0, 700, 500),
(1312, 'POSTOBON/', 'desempacadora(11).jpg', 120, 0, 700, 500),
(1313, 'POSTOBON/', 'desempacadora(12).jpg', 120, 0, 700, 500),
(1314, 'POSTOBON/', 'desempacadora(13).jpg', 120, 0, 700, 500),
(1315, 'POSTOBON/', 'desempacadora(14).jpg', 120, 0, 700, 500),
(1316, 'POSTOBON/', 'desempacadora(15).jpg', 120, 0, 700, 500),
(1317, 'POSTOBON/', 'desempacadora(16).jpg', 120, 0, 700, 500),
(1318, 'POSTOBON/', 'desempacadora(17).jpg', 120, 0, 700, 500),
(1319, 'POSTOBON/', 'desempacadora(18).jpg', 120, 0, 700, 500),
(1320, 'POSTOBON/', 'desempacadora(19).jpg', 120, 0, 700, 500),
(1321, 'POSTOBON/', 'desempacadora(20).jpg', 120, 0, 700, 500),
(1323, 'POSTOBON/', 'desempacadora(21).jpg', 120, 1, 700, 500),
(1324, 'POSTOBON/', 'desempacadora(22).jpg', 120, 1, 700, 500),
(1325, 'POSTOBON/', 'desempacadora(23).jpg', 120, 1, 700, 500),
(1326, 'POSTOBON/', 'desempacadora(24).jpg', 120, 1, 700, 500),
(1327, 'POSTOBON/', 'desempacadora(25).jpg', 120, 1, 700, 500),
(1328, 'POSTOBON/', 'desempacadora(26).jpg', 120, 1, 700, 500),
(1329, 'POSTOBON/', 'desempacadora(27).jpg', 120, 1, 700, 500),
(1330, 'POSTOBON/', 'desempacadora(28).jpg', 120, 1, 700, 500),
(1332, 'POSTOBON/', 'empacadora(1).jpg', 121, 0, 700, 500),
(1333, 'POSTOBON/', 'empacadora(2).jpg', 121, 0, 700, 500),
(1334, 'POSTOBON/', 'empacadora(3).jpg', 121, 0, 700, 500),
(1335, 'POSTOBON/', 'empacadora(4).jpg', 121, 0, 700, 500),
(1336, 'POSTOBON/', 'empacadora(5).jpg', 121, 0, 700, 500),
(1337, 'POSTOBON/', 'empacadora(6).jpg', 121, 0, 700, 500),
(1338, 'POSTOBON/', 'empacadora(7).jpg', 121, 0, 700, 500),
(1339, 'POSTOBON/', 'empacadora(8).jpg', 121, 0, 700, 500),
(1340, 'POSTOBON/', 'empacadora(9).jpg', 121, 0, 700, 500),
(1341, 'POSTOBON/', 'empacadora(10).jpg', 121, 0, 700, 500),
(1342, 'POSTOBON/', 'empacadora(11).jpg', 121, 0, 700, 500),
(1343, 'POSTOBON/', 'empacadora(12).jpg', 121, 0, 700, 500),
(1344, 'POSTOBON/', 'empacadora(13).jpg', 121, 0, 700, 500),
(1345, 'POSTOBON/', 'empacadora(14).jpg', 121, 0, 700, 500),
(1346, 'POSTOBON/', 'empacadora(15).jpg', 121, 0, 700, 500),
(1347, 'POSTOBON/', 'empacadora(16).jpg', 121, 0, 700, 500),
(1348, 'POSTOBON/', 'empacadora(17).jpg', 121, 0, 700, 500),
(1349, 'POSTOBON/', 'empacadora(18).jpg', 121, 0, 700, 500),
(1350, 'POSTOBON/', 'empacadora(19).jpg', 121, 0, 700, 500),
(1351, 'POSTOBON/', 'empacadora(20).jpg', 121, 0, 700, 500),
(1353, 'POSTOBON/', 'empacadora(21).jpg', 121, 1, 700, 500),
(1354, 'POSTOBON/', 'empacadora(22).jpg', 121, 1, 700, 500),
(1356, 'POSTOBON/', 'filtec(1).jpg', 122, 0, 700, 500),
(1357, 'POSTOBON/', 'filtec(2).jpg', 122, 0, 700, 500),
(1359, 'POSTOBON/', 'lavadoradebotellas(1).jpg', 123, 0, 700, 500),
(1360, 'POSTOBON/', 'lavadoradebotellas(2).jpg', 123, 0, 700, 500),
(1361, 'POSTOBON/', 'lavadoradebotellas(3).jpg', 123, 0, 700, 500),
(1362, 'POSTOBON/', 'lavadoradebotellas(4).jpg', 123, 0, 700, 500),
(1363, 'POSTOBON/', 'lavadoradebotellas(5).jpg', 123, 0, 700, 500),
(1364, 'POSTOBON/', 'lavadoradebotellas(6).jpg', 123, 0, 700, 500),
(1365, 'POSTOBON/', 'lavadoradebotellas(7).jpg', 123, 0, 700, 500),
(1366, 'POSTOBON/', 'lavadoradebotellas(8).jpg', 123, 0, 700, 500),
(1367, 'POSTOBON/', 'lavadoradebotellas(9).jpg', 123, 0, 700, 500),
(1368, 'POSTOBON/', 'lavadoradebotellas(10).jpg', 123, 0, 700, 500),
(1369, 'POSTOBON/', 'lavadoradebotellas(11).jpg', 123, 0, 700, 500),
(1370, 'POSTOBON/', 'lavadoradebotellas(12).jpg', 123, 0, 700, 500),
(1371, 'POSTOBON/', 'lavadoradebotellas(13).jpg', 123, 0, 700, 500),
(1372, 'POSTOBON/', 'lavadoradebotellas(14).jpg', 123, 0, 700, 500),
(1373, 'POSTOBON/', 'lavadoradebotellas(15).jpg', 123, 0, 700, 500),
(1374, 'POSTOBON/', 'lavadoradebotellas(16).jpg', 123, 0, 700, 500),
(1375, 'POSTOBON/', 'lavadoradebotellas(17).jpg', 123, 0, 700, 500),
(1376, 'POSTOBON/', 'lavadoradebotellas(18).jpg', 123, 0, 700, 500),
(1377, 'POSTOBON/', 'lavadoradebotellas(19).jpg', 123, 0, 700, 500),
(1378, 'POSTOBON/', 'lavadoradebotellas(20).jpg', 123, 0, 700, 500),
(1380, 'POSTOBON/', 'lavadoradebotellas(21).jpg', 123, 1, 700, 500),
(1381, 'POSTOBON/', 'lavadoradebotellas(22).jpg', 123, 1, 700, 500),
(1382, 'POSTOBON/', 'lavadoradebotellas(23).jpg', 123, 1, 700, 500),
(1383, 'POSTOBON/', 'lavadoradebotellas(24).jpg', 123, 1, 700, 500),
(1384, 'POSTOBON/', 'lavadoradebotellas(25).jpg', 123, 1, 700, 500),
(1385, 'POSTOBON/', 'lavadoradebotellas(26).jpg', 123, 1, 700, 500),
(1386, 'POSTOBON/', 'lavadoradebotellas(27).jpg', 123, 1, 700, 500),
(1387, 'POSTOBON/', 'lavadoradebotellas(28).jpg', 123, 1, 700, 500),
(1388, 'POSTOBON/', 'lavadoradebotellas(29).jpg', 123, 1, 700, 500),
(1389, 'POSTOBON/', 'lavadoradebotellas(30).jpg', 123, 1, 700, 500),
(1390, 'POSTOBON/', 'lavadoradebotellas(31).jpg', 123, 1, 700, 500),
(1391, 'POSTOBON/', 'lavadoradebotellas(32).jpg', 123, 1, 700, 500),
(1392, 'POSTOBON/', 'lavadoradebotellas(33).jpg', 123, 1, 700, 500),
(1393, 'POSTOBON/', 'lavadoradebotellas(34).jpg', 123, 1, 700, 500),
(1394, 'POSTOBON/', 'lavadoradebotellas(35).jpg', 123, 1, 700, 500),
(1395, 'POSTOBON/', 'lavadoradebotellas(36).jpg', 123, 1, 700, 500),
(1396, 'POSTOBON/', 'lavadoradebotellas(37).jpg', 123, 1, 700, 500),
(1397, 'POSTOBON/', 'lavadoradebotellas(38).jpg', 123, 1, 700, 500),
(1398, 'POSTOBON/', 'lavadoradebotellas(39).jpg', 123, 1, 700, 500),
(1399, 'POSTOBON/', 'lavadoradebotellas(40).jpg', 123, 1, 700, 500),
(1401, 'POSTOBON/', 'lavadoradebotellas(41).jpg', 123, 2, 700, 500),
(1402, 'POSTOBON/', 'lavadoradebotellas(42).jpg', 123, 2, 700, 500),
(1403, 'POSTOBON/', 'lavadoradebotellas(43).jpg', 123, 2, 700, 500),
(1404, 'POSTOBON/', 'lavadoradebotellas(44).jpg', 123, 2, 700, 500),
(1405, 'POSTOBON/', 'lavadoradebotellas(45).jpg', 123, 2, 700, 500),
(1406, 'POSTOBON/', 'lavadoradebotellas(46).jpg', 123, 2, 700, 500),
(1407, 'POSTOBON/', 'lavadoradebotellas(47).jpg', 123, 2, 700, 500),
(1408, 'POSTOBON/', 'lavadoradebotellas(48).jpg', 123, 2, 700, 500),
(1410, 'POSTOBON/', 'lavadoradeguacales(1).jpg', 124, 0, 700, 500),
(1411, 'POSTOBON/', 'lavadoradeguacales(2).jpg', 124, 0, 700, 500),
(1412, 'POSTOBON/', 'lavadoradeguacales(3).jpg', 124, 0, 700, 500),
(1413, 'POSTOBON/', 'lavadoradeguacales(4).jpg', 124, 0, 700, 500),
(1414, 'POSTOBON/', 'lavadoradeguacales(5).jpg', 124, 0, 700, 500),
(1415, 'POSTOBON/', 'lavadoradeguacales(6).jpg', 124, 0, 700, 500),
(1416, 'POSTOBON/', 'lavadoradeguacales(7).jpg', 124, 0, 700, 500),
(1418, 'POSTOBON/', 'llenadora(1).jpg', 125, 0, 700, 500),
(1419, 'POSTOBON/', 'llenadora(2).jpg', 125, 0, 700, 500),
(1420, 'POSTOBON/', 'llenadora(3).jpg', 125, 0, 700, 500),
(1421, 'POSTOBON/', 'llenadora(4).jpg', 125, 0, 700, 500),
(1422, 'POSTOBON/', 'llenadora(5).jpg', 125, 0, 700, 500),
(1423, 'POSTOBON/', 'llenadora(6).jpg', 125, 0, 700, 500),
(1424, 'POSTOBON/', 'llenadora(7).jpg', 125, 0, 700, 500),
(1425, 'POSTOBON/', 'llenadora(8).jpg', 125, 0, 700, 500),
(1426, 'POSTOBON/', 'llenadora(9).jpg', 125, 0, 700, 500),
(1427, 'POSTOBON/', 'llenadora(10).jpg', 125, 0, 700, 500),
(1428, 'POSTOBON/', 'llenadora(11).jpg', 125, 0, 700, 500),
(1429, 'POSTOBON/', 'llenadora(12).jpg', 125, 0, 700, 500),
(1430, 'POSTOBON/', 'llenadora(13).jpg', 125, 0, 700, 500),
(1431, 'POSTOBON/', 'llenadora(14).jpg', 125, 0, 700, 500),
(1432, 'POSTOBON/', 'llenadora(15).jpg', 125, 0, 700, 500),
(1433, 'POSTOBON/', 'llenadora(16).jpg', 125, 0, 700, 500),
(1434, 'POSTOBON/', 'llenadora(17).jpg', 125, 0, 700, 500),
(1435, 'POSTOBON/', 'llenadora(18).jpg', 125, 0, 700, 500),
(1436, 'POSTOBON/', 'llenadora(19).jpg', 125, 0, 700, 500),
(1437, 'POSTOBON/', 'llenadora(20).jpg', 125, 0, 700, 500),
(1439, 'POSTOBON/', 'llenadora(21).jpg', 125, 1, 700, 500),
(1440, 'POSTOBON/', 'llenadora(22).jpg', 125, 1, 700, 500),
(1441, 'POSTOBON/', 'llenadora(23).jpg', 125, 1, 700, 500),
(1443, 'POSTOBON/', 'sistemacargue(1).jpg', 126, 0, 700, 500),
(1444, 'POSTOBON/', 'sistemacargue(2).jpg', 126, 0, 700, 500),
(1445, 'POSTOBON/', 'sistemacargue(3).jpg', 126, 0, 700, 500),
(1446, 'POSTOBON/', 'sistemacargue(4).jpg', 126, 0, 700, 500),
(1447, 'POSTOBON/', 'sistemacargue(5).jpg', 126, 0, 700, 500),
(1448, 'POSTOBON/', 'sistemacargue(6).jpg', 126, 0, 700, 500),
(1449, 'POSTOBON/', 'sistemacargue(7).jpg', 126, 0, 700, 500),
(1450, 'POSTOBON/', 'sistemacargue(8).jpg', 126, 0, 700, 500),
(1451, 'POSTOBON/', 'sistemacargue(9).jpg', 126, 0, 700, 500),
(1452, 'POSTOBON/', 'sistemacargue(10).jpg', 126, 0, 700, 500),
(1453, 'POSTOBON/', 'sistemacargue(11).jpg', 126, 0, 700, 500),
(1454, 'POSTOBON/', 'sistemacargue(12).jpg', 126, 0, 700, 500),
(1455, 'POSTOBON/', 'sistemacargue(13).jpg', 126, 0, 700, 500),
(1456, 'POSTOBON/', 'sistemacargue(14).jpg', 126, 0, 700, 500),
(1457, 'POSTOBON/', 'sistemacargue(15).jpg', 126, 0, 700, 500),
(1458, 'POSTOBON/', 'sistemacargue(16).jpg', 126, 0, 700, 500),
(1459, 'POSTOBON/', 'sistemacargue(17).jpg', 126, 0, 700, 500),
(1460, 'POSTOBON/', 'sistemacargue(18).jpg', 126, 0, 700, 500),
(1461, 'POSTOBON/', 'sistemacargue(19).jpg', 126, 0, 700, 500),
(1462, 'POSTOBON/', 'sistemacargue(20).jpg', 126, 0, 700, 500),
(1464, 'POSTOBON/', 'sistemacargue(21).jpg', 126, 1, 700, 500),
(1465, 'POSTOBON/', 'sistemacargue(22).jpg', 126, 1, 700, 500),
(1466, 'POSTOBON/', 'sistemacargue(23).jpg', 126, 1, 700, 500),
(1467, 'POSTOBON/', 'sistemacargue(24).jpg', 126, 1, 700, 500),
(1468, 'POSTOBON/', 'sistemacargue(25).jpg', 126, 1, 700, 500),
(1469, 'POSTOBON/', 'sistemacargue(26).jpg', 126, 1, 700, 500),
(1470, 'POSTOBON/', 'sistemacargue(27).jpg', 126, 1, 700, 500),
(1471, 'POSTOBON/', 'sistemacargue(28).jpg', 126, 1, 700, 500),
(1472, 'POSTOBON/', 'sistemacargue(29).jpg', 126, 1, 700, 500),
(1473, 'POSTOBON/', 'sistemacargue(30).jpg', 126, 1, 700, 500),
(1474, 'POSTOBON/', 'sistemacargue(31).jpg', 126, 1, 700, 500),
(1475, 'POSTOBON/', 'sistemacargue(32).jpg', 126, 1, 700, 500),
(1477, 'POSTOBON/', 'sistemadescargue(1).jpg', 127, 0, 700, 500),
(1478, 'POSTOBON/', 'sistemadescargue(2).jpg', 127, 0, 700, 500),
(1479, 'POSTOBON/', 'sistemadescargue(3).jpg', 127, 0, 700, 500),
(1480, 'POSTOBON/', 'sistemadescargue(4).jpg', 127, 0, 700, 500),
(1481, 'POSTOBON/', 'sistemadescargue(5).jpg', 127, 0, 700, 500),
(1482, 'POSTOBON/', 'sistemadescargue(6).jpg', 127, 0, 700, 500),
(1483, 'POSTOBON/', 'sistemadescargue(7).jpg', 127, 0, 700, 500),
(1484, 'POSTOBON/', 'sistemadescargue(8).jpg', 127, 0, 700, 500),
(1485, 'POSTOBON/', 'sistemadescargue(9).jpg', 127, 0, 700, 500),
(1486, 'POSTOBON/', 'sistemadescargue(10).jpg', 127, 0, 700, 500),
(1487, 'POSTOBON/', 'sistemadescargue(11).jpg', 127, 0, 700, 500),
(1488, 'POSTOBON/', 'sistemadescargue(12).jpg', 127, 0, 700, 500),
(1489, 'POSTOBON/', 'sistemadescargue(13).jpg', 127, 0, 700, 500),
(1490, 'POSTOBON/', 'sistemadescargue(14).jpg', 127, 0, 700, 500),
(1491, 'POSTOBON/', 'sistemadescargue(15).jpg', 127, 0, 700, 500),
(1492, 'POSTOBON/', 'filtec(3).jpg', 122, 1, 700, 500);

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
(42, 'Frixo UMP 437', '', 'Sintetico', 'Aceite', 'H1', 'Frixo', 16, 1, '2021-06-23 18:54:10', 3, NULL, NULL),
(43, 'Mobilgear 600 XP 320', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 7, 0, '2021-06-23 18:55:05', 3, NULL, NULL),
(44, 'Mobilgear 600 XP 320', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 7, 1, '2021-06-23 19:17:31', 3, NULL, NULL),
(45, 'Mobilgear 600 XP 220', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 16, 1, '2021-06-23 19:17:31', 3, NULL, NULL),
(46, 'Mobilgrease FM 222', '', 'Mineral', 'Grasa', 'H1', 'Mobil', 11, 1, '2021-06-23 19:18:55', 3, NULL, NULL),
(47, 'Mobilux EP 2', '', 'Mineral', 'Grasa', 'H2', 'Mobil', 11, 1, '2021-06-23 19:28:09', 3, NULL, NULL),
(48, 'Omega 57', '', 'Mineral', 'Grasa', 'H2', 'Magna', 11, 1, '2021-06-23 20:01:45', 3, NULL, NULL),
(49, 'Meropa 150', '', 'Mineral', 'Aceite', 'H2', 'Chevron', 6, 1, '2021-06-23 20:07:28', 3, NULL, NULL),
(50, 'Chesterton 601', '', 'Mineral', 'Pelicula Solida', 'H2', 'Chesterton', 21, 1, '2021-06-23 20:14:12', 3, NULL, NULL),
(51, 'OKS 403', '', 'Mineral', 'Grasa', 'H2', 'OKS', 11, 1, '2021-06-23 20:43:35', 3, NULL, NULL),
(52, 'Chesterton 783 ACR', '', 'Sintetico', 'Grasa', 'H2', 'Chesterton', 11, 1, '2021-06-24 21:54:11', 3, NULL, NULL),
(53, 'Premalube xtreme green', '', 'Mineral', 'Grasa', 'H2', 'NCH', 11, 1, '2021-07-21 22:33:07', 3, NULL, NULL),
(54, 'CAPELLA WF 68', '', 'Mineral', 'Aceite', 'H2', 'Chevron', 10, 1, '2021-07-21 22:39:59', 3, NULL, NULL),
(55, 'Mobil vacuoline 528', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 6, 1, '2021-07-21 22:55:18', 3, NULL, NULL),
(56, 'Mobil DTE 26', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 10, 1, '2021-07-21 22:57:30', 3, NULL, NULL),
(57, 'Premalube FG', '', 'Mineral', 'Grasa', 'H1', 'NHC', 11, 1, '2021-07-21 23:08:39', 3, NULL, NULL),
(58, 'PREMALUBE RED', '', 'Mineral', 'Grasa', 'H2', 'NCH', 11, 1, '2021-07-21 23:09:45', 3, NULL, NULL),
(59, 'Paraoil S', '', 'Sintetico', 'Aceite', 'H2', 'Atlas Copco', 10, 1, '2021-07-29 00:29:56', 3, NULL, NULL),
(60, 'Polylub WH 2', '', 'Mineral', 'Grasa', 'H2', 'Kluber', 11, 1, '2021-08-03 02:34:29', 3, NULL, NULL),
(61, 'Mobiltemp SHC 100', '', 'Sintetico', 'Grasa', 'H2', 'Mobil', 11, 1, '2021-08-03 18:35:41', 3, NULL, NULL),
(62, 'perma Multipurpose grease SF01', '', 'Mineral', 'Grasa', 'H2', 'Perma', 11, 1, '2021-08-03 19:36:42', 3, NULL, NULL),
(63, 'Lubricant H1-0520', '', 'Sintetico', 'Aceite', 'H1', 'Tetra pak', 6, 1, '2021-08-04 16:48:12', 3, NULL, NULL),
(64, 'Grease H1-0520', '', 'Sintetico', 'Grasa', 'H1', 'Tetra pak', 11, 1, '2021-08-04 16:50:32', 3, NULL, NULL),
(65, 'Shell Tellus S2 V 32', '', 'Mineral', 'Aceite', 'H2', 'Shell', 17, 1, '2021-08-04 16:56:57', 3, NULL, NULL),
(66, 'DLT-333', '', 'Mineral', 'Aceite', 'H1', 'CHP', 17, 1, '2021-08-04 17:07:45', 3, NULL, NULL),
(67, 'Lubricant H1-500', '', 'Sintetico', 'Aceite', 'H1', 'Tetra pak', 7, 1, '2021-08-04 17:17:11', 3, NULL, NULL),
(68, 'Frixo 185', '', 'Sintetico', 'Grasa', 'H2', 'Frixo', 11, 1, '2021-08-18 18:39:01', 3, NULL, NULL),
(69, 'Meropa 220', '', 'Mineral', 'Aceite', 'H2', 'Chevron', 16, 1, '2021-08-19 00:11:35', 2, NULL, NULL),
(70, 'OKS 451', '', 'Sintetico', 'Aceite', 'H2', 'OKS', 7, 1, '2021-08-19 00:18:50', 2, NULL, NULL),
(71, 'Gearmaster MS220', '', 'Mineral', 'Aceite', 'H2', 'Fuchs', 16, 1, '2021-08-19 00:20:43', 2, NULL, NULL),
(72, 'OKS 476', '', 'Mineral', 'Grasa', 'H1', 'OKS', 11, 1, '2021-08-19 00:23:31', 2, NULL, NULL),
(73, 'Omega 73', '', 'Mineral', 'Grasa', 'H2', 'Omega', 11, 1, '2021-08-19 00:27:15', 2, NULL, NULL),
(74, 'F-355', '', 'Mineral', 'Aceite', 'H2', 'Frixo', 17, 1, '2021-08-19 00:29:49', 2, NULL, NULL),
(75, 'Starplex EP2', '', 'Mineral', 'Grasa', 'H2', 'Chevron', 11, 1, '2021-08-19 00:32:34', 2, NULL, NULL),
(76, 'Ursa 10W', '', 'Mineral', 'Aceite', 'H2', 'Chevron', 22, 1, '2021-08-19 21:49:54', 2, NULL, NULL),
(77, 'Lubricante de Cadenas y Cables', '', 'Sintetico', 'Pelicula Solida', 'H2', 'CRC', 15, 1, '2021-08-19 22:00:09', 2, NULL, NULL),
(78, 'Quantus 157', '', 'Mineral', 'Grasa', 'H2', 'Quantus', 11, 1, '2021-09-14 21:46:21', 3, NULL, NULL),
(79, 'Omala 680', '', 'Mineral', 'Aceite', 'H2', 'Shell', 19, 1, '2021-09-22 19:45:44', 3, NULL, NULL),
(80, 'mobiltrans hd 30', '', 'Mineral', 'Aceite', 'H2', 'mobil', 23, 1, '2022-03-02 22:42:16', 3, NULL, NULL),
(81, 'STABURAGS NBU 12', '', 'Mineral', 'Grasa', 'H2', 'KLUBER LUBRICATION', 11, 1, '2023-05-30 06:08:19', 2, NULL, NULL),
(82, 'FRIXO UMP 209 EP', '', 'Mineral', 'Grasa', 'H1', 'FRIXO', 11, 1, '2023-05-30 06:11:28', 2, NULL, NULL),
(83, 'MOBILGREASE XHP 222', '', 'Mineral', 'Grasa', 'H2', 'Mobil', 11, 1, '2023-05-30 07:14:58', 2, NULL, NULL),
(84, 'MOBIL VACUOLINE 128', '', 'Mineral', 'Aceite', 'H2', 'MOBIL', 6, 1, '2023-05-30 07:24:08', 2, NULL, NULL),
(85, 'MOBIL 600 W CYLINDER OIL', '', 'Mineral', 'Aceite', 'H2', 'MOBIL', 7, 1, '2023-05-30 07:37:27', 2, NULL, NULL),
(86, 'MOBIL HYDRAULIC OIL', '', 'Mineral', 'Aceite', 'H2', 'MOBIL', 22, 1, '2023-05-30 07:39:42', 2, NULL, NULL),
(87, 'MOBIL HYDRAULIC OIL 10W', '', 'Mineral', 'Aceite', 'H2', 'MOBIL', 17, 0, '2023-06-01 00:55:10', 2, NULL, NULL);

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
(1, 'PT1', 1, 'Chumaceras lado izq y der', NULL, 1, 0, 1, '2021-06-23 22:17:10', 3, 0),
(2, 'PT2', 1, 'Cadenas de transmision lado izq y der', NULL, 2, 0, 1, '2021-06-23 22:22:19', 3, 0),
(3, 'PT3', 2, 'Chumaceras lado izq y der', NULL, 3, 0, 1, '2021-06-23 22:24:17', 3, 0),
(4, 'PT4', 2, 'Cadenas de transmision lado izq y der', NULL, 4, 0, 1, '2021-06-23 22:27:13', 3, 0),
(5, 'PT5', 3, 'Cadena de transmision reductor', NULL, 5, 0, 1, '2021-06-23 22:32:54', 3, 0),
(6, 'PT6', 3, 'Chumaceras palpador lado izq y der', NULL, 6, 0, 1, '2021-06-23 22:35:57', 3, 0),
(7, 'PT7', 3, 'Chumaceras eje cadenas lado izq y der', NULL, 7, 0, 1, '2021-06-23 22:38:10', 3, 0),
(8, 'PT8', 3, 'Cadenas de transmision lado izq y der', NULL, 8, 0, 1, '2021-06-23 22:41:01', 3, 0),
(9, 'PT9', 3, 'Unidad de mantenimiento (sistemas neumaticos)', NULL, 9, 0, 1, '2021-06-24 18:55:22', 3, 0),
(10, 'PT10', 3, 'Reductor (Carter)', NULL, 10, 0, 1, '2021-06-24 18:58:44', 3, 0),
(11, 'PT11', 3, 'Chumaceras eje cadenas de elevacion', NULL, 11, 0, 1, '2021-06-24 19:08:32', 3, 0),
(12, 'PT12', 3, 'Cadenas de elevacion lado izq y der', NULL, 12, 0, 1, '2021-06-24 19:11:05', 3, 0),
(13, 'PT13', 3, 'Guia lado izq y der', NULL, 13, 0, 1, '2021-06-24 19:14:06', 3, 0),
(14, 'PT14', 4, 'Chumaceras lado izq y der', NULL, 14, 0, 1, '2021-06-24 19:17:40', 3, 0),
(15, 'PT15', 4, 'Reductor (Carter)', NULL, 15, 0, 1, '2021-06-24 19:22:40', 3, 0),
(16, 'PT16', 5, 'Reductor (Carter) 1 al 6', NULL, 16, 0, 1, '2021-06-24 19:33:33', 3, 0),
(17, 'PT17', 5, 'Cadenas de transmision', NULL, 17, 0, 1, '2021-06-24 19:36:28', 3, 0),
(18, 'PT18', 5, 'Chumaceras lado izq y der', NULL, 18, 0, 1, '2021-06-24 19:42:15', 3, 0),
(19, 'PT19', 7, 'Unidad centralizada de lubricacion', NULL, 19, 0, 1, '2021-06-24 20:34:38', 3, 0),
(20, 'PT20', 7, 'Unidad centralizada de lubricacion (rodamientos cremalleras)', NULL, 20, 0, 1, '2021-06-24 20:38:24', 3, 0),
(21, 'PT21', 7, 'Reductor (Carter) principal', NULL, 21, 0, 1, '2021-06-24 20:46:33', 3, 0),
(22, 'PT22', 7, 'Engranajes abiertos', NULL, 22, 0, 1, '2021-06-24 20:47:53', 3, 0),
(23, 'PT23', 7, 'Cadenas de transmision', NULL, 23, 0, 1, '2021-06-24 20:49:46', 3, 0),
(24, 'PT24', 7, 'Reductor comando sinfin', NULL, 24, 0, 1, '2021-06-24 20:51:33', 3, 0),
(25, 'PT25', 7, 'Buje', NULL, 25, 0, 1, '2021-06-24 20:53:36', 3, 0),
(26, 'PT26', 7, 'Rodamientos estrellas de entrada y salida', NULL, 26, 0, 1, '2021-06-24 20:59:11', 3, 0),
(27, 'PT27', 8, 'Reductor (Carter)', NULL, 27, 0, 1, '2021-06-24 21:00:55', 3, 0),
(28, 'PT28', 9, 'Reductor (Carter) 6 y 7', NULL, 28, 0, 1, '2021-06-24 21:06:34', 3, 0),
(29, 'PT29', 9, 'Cadenas de transmision', NULL, 29, 0, 1, '2021-06-24 21:10:02', 3, 0),
(30, 'PT30', 9, 'Chumaceras lado izq y der', NULL, 30, 0, 1, '2021-06-24 21:11:18', 3, 0),
(31, 'PT31', 10, 'Chumaceras lado izq y der', NULL, 31, 0, 1, '2021-06-24 21:13:12', 3, 0),
(32, 'PT32', 11, 'Chumaceras lado izq y der', NULL, 32, 0, 1, '2021-06-24 21:17:06', 3, 0),
(33, 'PT33', 11, 'Reductores (Carter)', NULL, 33, 0, 1, '2021-06-24 21:20:06', 3, 0),
(34, 'PT34', 11, 'Cadenas de transmision', NULL, 34, 0, 1, '2021-06-24 21:22:46', 3, 0),
(35, 'PT35', 12, 'Rodamientos', NULL, 35, 0, 1, '2021-06-24 21:24:00', 3, 0),
(36, 'PT36', 13, 'Unidad centralizada de lubricacion', NULL, 36, 0, 1, '2021-06-24 21:33:58', 3, 0),
(37, 'PT37', 13, 'Reductores (carter) entrada, salida y sinfin', NULL, 37, 0, 1, '2021-06-24 21:38:12', 3, 0),
(38, 'PT38', 13, 'Cadena de transmision', NULL, 38, 0, 1, '2021-06-24 21:42:36', 3, 0),
(39, 'PT39', 13, 'Junta rotativa', NULL, 39, 0, 1, '2021-06-24 21:46:22', 3, 0),
(40, 'PT40', 13, 'Cremallera', NULL, 40, 0, 1, '2021-06-24 21:55:01', 3, 0),
(41, 'PT41', 13, 'Rodamientos motor', NULL, 41, 0, 1, '2021-06-24 21:58:54', 3, 0),
(42, 'PT42', 14, 'Reductor (Carter)', NULL, 42, 0, 1, '2021-06-24 22:55:37', 3, 0),
(43, 'PT43', 14, 'Acople de cadena', NULL, 43, 0, 1, '2021-06-24 22:57:25', 3, 0),
(44, 'PT44', 14, 'Chumacera', NULL, 44, 0, 1, '2021-06-24 22:58:55', 3, 0),
(45, 'PT45', 14, 'Rodamientos reductor lado izq y der', NULL, 45, 0, 1, '2021-06-24 23:00:34', 3, 0),
(46, 'PT46', 14, 'Unidad centralizada de lubricacion', NULL, 46, 0, 1, '2021-06-24 23:03:16', 3, 0),
(47, 'PT47', 14, 'Caja reductora', NULL, 47, 0, 1, '2021-06-24 23:08:46', 3, 0),
(48, 'PT48', 15, 'Buje 1 al 15', NULL, 48, 0, 1, '2021-06-24 23:10:27', 3, 0),
(49, 'PT49', 15, 'Rodamiento', NULL, 49, 0, 1, '2021-06-24 23:13:36', 3, 0),
(50, 'PT50', 14, 'Reductor principal', NULL, 50, 0, 1, '2021-06-24 23:15:55', 3, 0),
(51, 'PT51', 14, 'Engranajes abiertos', NULL, 51, 0, 1, '2021-06-24 23:17:58', 3, 0),
(52, 'PT52', 14, 'Cadena de transmision elevacion', NULL, 52, 0, 1, '2021-06-24 23:19:19', 3, 0),
(53, 'PT53', 14, 'Reductor (Carter) elevacion', NULL, 53, 0, 1, '2021-06-24 23:20:32', 3, 0),
(54, 'PT54', 15, 'Chumacera distribuidor de tapas', NULL, 54, 0, 1, '2021-06-24 23:23:36', 3, 0),
(55, 'PT55', 16, 'Reductores (Carter)', NULL, 55, 0, 1, '2021-06-24 23:58:50', 3, 0),
(56, 'PT56', 16, 'Chumaceras lado izq y der', NULL, 56, 0, 1, '2021-06-25 00:00:58', 3, 0),
(57, 'PT57', 16, 'Cadena de transmision', NULL, 57, 0, 1, '2021-06-25 00:03:27', 3, 0),
(58, 'PT58', 17, 'buje', NULL, 58, 0, 1, '2021-06-25 00:04:36', 3, 0),
(59, 'PT59', 18, 'Buje', NULL, 59, 0, 1, '2021-06-25 00:05:45', 3, 0),
(60, 'PT60', 19, 'Reductor (Carter)', NULL, 60, 0, 1, '2021-06-25 00:12:31', 3, 0),
(61, 'PT61', 19, 'Cadena de transmision', NULL, 61, 0, 1, '2021-06-25 00:14:40', 3, 0),
(62, 'PT62', 19, 'Chumaceras lado izq y der', NULL, 62, 0, 1, '2021-06-25 00:15:48', 3, 0),
(63, 'PT63', 19, 'Guia tensora cadena lado izq y der', NULL, 63, 0, 1, '2021-06-25 00:18:26', 3, 0),
(64, 'PT64', 19, 'Husillo tensora cadena lado izq y der', NULL, 64, 0, 1, '2021-06-25 00:19:58', 3, 0),
(65, 'PT65', 20, 'Chumaceras', NULL, 65, 0, 1, '2021-06-25 00:31:48', 3, 0),
(66, 'PT66', 20, 'Rodamiento', NULL, 66, 0, 1, '2021-06-25 00:34:18', 3, 0),
(67, 'PT67', 20, 'Cadena de tranmision', NULL, 67, 0, 1, '2021-06-25 00:35:19', 3, 0),
(68, 'PT68', 20, 'Engranajes abiertos', NULL, 68, 0, 1, '2021-06-25 00:36:52', 3, 0),
(69, 'PT69', 21, 'Sinfin-corona tensor polea', NULL, 69, 0, 1, '2021-06-25 00:42:21', 3, 0),
(70, 'PT70', 21, 'Engranajes abiertos', NULL, 70, 0, 1, '2021-06-25 00:44:27', 3, 0),
(71, 'PT71', 21, 'Unidad centralizada de lubricacion', NULL, 71, 0, 1, '2021-06-25 00:46:02', 3, 0),
(72, 'PT72', 22, 'Engranajes abiertos', NULL, 72, 0, 1, '2021-06-25 00:54:39', 3, 0),
(73, 'PT73', 22, 'Rodamientos seguidor de levas', NULL, 73, 0, 1, '2021-06-25 00:57:11', 3, 0),
(74, 'PT74', 22, 'Bujes', NULL, 74, 0, 1, '2021-06-25 00:58:59', 3, 0),
(75, 'PT75', 22, 'Rodamientos lineales', NULL, 75, 0, 1, '2021-06-25 01:00:56', 3, 0),
(76, 'PT76', 22, 'Unidad centralizada de lubricacion', NULL, 76, 0, 1, '2021-06-25 01:02:02', 3, 0),
(77, 'PT77', 23, 'Reductor (Carter)', NULL, 77, 0, 1, '2021-06-25 01:03:24', 3, 0),
(78, 'PT78', 23, 'Chumaceras lado izq y der', NULL, 78, 0, 1, '2021-06-25 01:07:53', 3, 0),
(79, 'PT79', 23, 'Guia tensora cadena lado izq y der', NULL, 79, 0, 1, '2021-06-29 21:11:37', 3, 0),
(80, 'PT80', 23, 'Husillo tensora cadena lado izq y der', NULL, 80, 0, 1, '2021-06-29 21:13:16', 3, 0),
(81, 'NE1', 24, 'Unidad centralizada de lubricacion', NULL, 1, 0, 1, '2021-07-22 00:02:09', 3, 0),
(82, 'NE2', 24, 'Chumaceras', NULL, 2, 0, 1, '2021-07-22 00:09:15', 3, 0),
(83, 'NE3', 24, 'Engranajes abiertos', NULL, 3, 0, 1, '2021-07-22 00:13:19', 3, 0),
(84, 'NE4', 24, 'Reductor (Carter)', NULL, 4, 0, 1, '2021-07-22 00:19:06', 3, 0),
(85, 'NE5', 25, 'Rodamiento', NULL, 5, 0, 1, '2021-07-22 00:20:36', 3, 0),
(86, 'NE6', 26, 'Rodamientos superior e inferior', NULL, 6, 0, 1, '2021-07-22 00:23:25', 3, 0),
(87, 'NE7', 26, 'Rodamientos seguidores de levas', NULL, 7, 0, 1, '2021-07-22 00:25:39', 3, 0),
(88, 'NE8', 26, 'Bujes', NULL, 8, 0, 1, '2021-07-22 00:28:23', 3, 0),
(89, 'NE9', 26, 'Lubricontrol inferior y superior', NULL, 9, 0, 1, '2021-07-22 00:54:44', 3, 0),
(90, 'NE10', 30, 'Cadena de transmision', NULL, 10, 0, 1, '2021-07-22 01:00:07', 3, 0),
(91, 'NE11', 30, 'Rodamientos', NULL, 11, 0, 1, '2021-07-22 01:01:29', 3, 0),
(92, 'NE12', 30, 'Unidad de mantenimiento (Sistema neumatico)', NULL, 12, 0, 1, '2021-07-22 01:03:08', 3, 0),
(93, 'NE13', 27, 'Reductor (Carter)', NULL, 13, 0, 1, '2021-07-22 01:05:58', 3, 0),
(94, 'NE14', 28, 'Reductor (Carter)', NULL, 14, 0, 1, '2021-07-22 01:07:20', 3, 0),
(95, 'NE15', 28, 'Bujes', NULL, 15, 0, 1, '2021-07-22 01:09:19', 3, 0),
(96, 'NE16', 29, 'Unidad de mantenimiento (Sistema neumatico)', NULL, 16, 0, 1, '2021-07-22 01:11:28', 3, 0),
(97, 'NE17', 31, 'Engranajes', NULL, 17, 0, 1, '2021-07-22 01:19:01', 3, 0),
(98, 'NE18', 31, 'Rodamientos seguidores de levas', NULL, 18, 0, 1, '2021-07-22 01:20:36', 3, 0),
(99, 'NE19', 31, 'Rodamientos', NULL, 19, 0, 1, '2021-07-22 01:22:34', 3, 0),
(100, 'NE20', 31, 'Rodamiento eje principal', NULL, 20, 0, 1, '2021-07-22 01:26:27', 3, 0),
(101, 'NE21', 32, 'Unidad centralizada de lubricacion', NULL, 21, 0, 1, '2021-07-22 01:28:06', 3, 0),
(102, 'NE22', 32, 'Rodamiento polea', NULL, 22, 0, 1, '2021-07-22 01:32:19', 3, 0),
(103, 'NE23', 32, 'Sin fin-priÃ±on', NULL, 23, 0, 1, '2021-07-22 01:33:34', 3, 0),
(104, 'NE24', 32, 'Engranajes abiertos', NULL, 24, 0, 1, '2021-07-22 01:34:45', 3, 0),
(105, 'NE25', 33, 'Cadena de transmision', NULL, 25, 0, 1, '2021-07-22 01:36:35', 3, 0),
(106, 'NE26', 33, 'Chumaceras', NULL, 26, 0, 1, '2021-07-22 01:39:53', 3, 0),
(107, 'NE27', 33, 'Buje', NULL, 27, 0, 1, '2021-07-22 01:40:58', 3, 0),
(108, 'NE28', 33, 'Engranajes abiertos', NULL, 28, 0, 1, '2021-07-22 01:42:11', 3, 0),
(109, 'NE29', 34, 'Reductores principales', NULL, 29, 0, 1, '2021-07-22 02:19:21', 3, 0),
(110, 'NE30', 34, 'Cadenas de transmision principales', NULL, 30, 0, 1, '2021-07-22 02:21:49', 3, 0),
(111, 'NE31', 34, 'Chumaceras eje reductores principales', NULL, 31, 0, 1, '2021-07-22 02:24:09', 3, 0),
(112, 'NE32', 34, 'Acoples de cadena', NULL, 32, 0, 1, '2021-07-22 02:31:50', 3, 0),
(113, 'NE33', 34, 'Chumaceras ejes cadena lavadora', NULL, 33, 0, 1, '2021-07-22 02:56:14', 3, 0),
(114, 'NE34', 34, 'Reductor (Carter) cardan manual', NULL, 34, 0, 1, '2021-07-22 03:01:03', 3, 0),
(115, 'NE35', 34, 'Chumaceras entrada lado izq y der', NULL, 35, 0, 1, '2021-07-22 16:07:31', 3, 0),
(116, 'NE36', 34, 'Bujes tensor cadena', NULL, 36, 0, 1, '2021-07-22 16:09:38', 3, 0),
(117, 'NE37', 34, 'Cadenas de transmision auxiliares', NULL, 37, 0, 1, '2021-07-22 16:10:50', 3, 0),
(118, 'NE38', 34, 'Chumaceras salida lado izq y der', NULL, 38, 0, 1, '2021-07-22 16:12:36', 3, 0),
(119, 'NE39', 34, 'Engranajes abiertos entrada', NULL, 39, 0, 1, '2021-07-22 16:14:37', 3, 0),
(120, 'NE40', 34, 'Engranajes abiertos salida', NULL, 40, 0, 1, '2021-07-22 16:15:54', 3, 0),
(121, 'NE41', 34, 'Buje impulsor de botellas', NULL, 41, 0, 1, '2021-07-22 16:17:47', 3, 0),
(122, 'NE42', 34, 'Rotulas entrada y salida lado izq y der', NULL, 42, 0, 1, '2021-07-22 16:19:58', 3, 0),
(123, 'NE43', 35, 'Reductor (Carter)', NULL, 43, 0, 1, '2021-07-22 16:21:38', 3, 0),
(124, 'NE44', 35, 'Chumaceras lado izq y der', NULL, 44, 0, 1, '2021-07-22 16:22:59', 3, 0),
(125, 'NE45', 36, 'Reductor (Carter)', NULL, 45, 0, 1, '2021-07-22 16:24:37', 3, 0),
(126, 'NE46', 37, 'Unidad de mantenimiento', NULL, 46, 0, 1, '2021-07-22 16:26:03', 3, 0),
(128, 'NE48', 39, 'Chumaceras', NULL, 48, 0, 1, '2021-07-22 17:18:40', 3, 0),
(129, 'NE49', 40, 'Chumaceras', NULL, 49, 0, 1, '2021-07-22 17:19:46', 3, 0),
(130, 'NE50', 41, 'Chumaceras', NULL, 50, 0, 1, '2021-07-22 17:20:54', 3, 0),
(131, 'NE51', 42, 'Compresor', NULL, 51, 0, 1, '2021-07-22 17:22:47', 3, 0),
(132, 'NE52', 44, 'Compresor', NULL, 52, 0, 1, '2021-07-22 17:34:18', 3, 0),
(133, 'NE53', 43, 'Compresor', NULL, 53, 0, 1, '2021-07-22 17:37:59', 3, 0),
(134, 'NE54', 45, 'Chumaceras', NULL, 54, 0, 1, '2021-07-22 17:38:51', 3, 0),
(135, 'NE55', 46, 'Chumaceras', NULL, 55, 0, 1, '2021-07-22 17:40:21', 3, 0),
(136, 'NE56', 47, 'Chumaceras lado izq y der', NULL, 56, 0, 1, '2021-07-22 17:41:58', 3, 0),
(137, 'NE57', 61, 'Chumaceras lado izq y der', NULL, 57, 0, 1, '2021-07-22 17:55:03', 3, 0),
(138, 'NE58', 61, 'Reductor', NULL, 58, 0, 1, '2021-07-22 17:57:40', 3, 0),
(139, 'NE59', 61, 'Cadena de transmision', NULL, 59, 0, 1, '2021-07-22 17:58:37', 3, 0),
(140, 'NE60', 62, 'Reductor', NULL, 60, 0, 1, '2021-07-22 17:59:39', 3, 0),
(141, 'NE61', 62, 'Cadena de transmision', NULL, 61, 0, 1, '2021-07-22 18:00:28', 3, 0),
(142, 'NE62', 62, 'Chumaceras lado izq y der', NULL, 62, 0, 1, '2021-07-22 18:01:18', 3, 0),
(143, 'NE63', 63, 'Reductor', NULL, 63, 0, 1, '2021-07-22 18:02:37', 3, 0),
(144, 'NE64', 63, 'Cadena de transmision', NULL, 64, 0, 1, '2021-07-22 18:03:40', 3, 0),
(145, 'NE65', 63, 'Chumaceras lado izq y der', NULL, 65, 0, 1, '2021-07-22 18:04:28', 3, 0),
(146, 'NE66', 64, 'Reductor', NULL, 66, 0, 1, '2021-07-22 18:06:01', 3, 0),
(147, 'NE67', 64, 'Acople de cadena', NULL, 67, 0, 1, '2021-07-22 18:06:50', 3, 0),
(148, 'NE68', 64, 'Chumaceras lado izq y der', NULL, 68, 0, 1, '2021-07-22 18:08:47', 3, 0),
(149, 'NE69', 48, 'Chumaceras entrada y salida lado izq y der', NULL, 69, 0, 1, '2021-07-22 18:49:11', 3, 0),
(150, 'NE70', 49, 'Chumaceras lado izq y der', NULL, 70, 0, 1, '2021-07-22 18:50:44', 3, 0),
(151, 'NE71', 48, 'Reductor 1', NULL, 71, 0, 1, '2021-07-22 18:55:43', 3, 0),
(152, 'NE72', 48, 'Reductor 2', NULL, 72, 0, 1, '2021-07-22 18:57:12', 3, 0),
(153, 'NE73', 48, 'Cadena de transmision', NULL, 73, 0, 1, '2021-07-22 18:58:23', 3, 0),
(154, 'NE74', 50, 'Chumaceras lado izq y der', NULL, 74, 0, 1, '2021-07-22 18:59:59', 3, 0),
(155, 'NE75', 51, 'Unidad de mantenimiento', NULL, 75, 0, 1, '2021-07-22 19:01:42', 3, 0),
(156, 'NE76', 52, 'Reductor', NULL, 76, 0, 1, '2021-07-22 19:03:20', 3, 0),
(157, 'NE77', 52, 'Cadena de transmision', NULL, 77, 0, 1, '2021-07-22 19:05:26', 3, 0),
(158, 'NE78', 52, 'Chumaceras lado izq y der', NULL, 78, 0, 1, '2021-07-22 19:06:19', 3, 0),
(159, 'NE79', 53, 'Reductores', NULL, 79, 0, 1, '2021-07-22 19:07:55', 3, 0),
(160, 'NE80', 53, 'Chumaceras lado izq y der', NULL, 80, 0, 1, '2021-07-22 19:09:16', 3, 0),
(161, 'NE81', 54, 'Unidad centralizada de lubricacion', NULL, 81, 0, 1, '2021-07-22 19:15:13', 3, 0),
(162, 'NE82', 55, 'Unidad de mantenimiento', NULL, 82, 0, 1, '2021-07-22 19:16:56', 3, 0),
(163, 'NE83', 56, 'Chumaceras lado izq y der', NULL, 83, 0, 1, '2021-07-22 19:18:11', 3, 0),
(164, 'NE84', 57, 'Reductor', NULL, 84, 0, 1, '2021-07-22 19:19:24', 3, 0),
(165, 'NE85', 57, 'Chumaceras', NULL, 85, 0, 1, '2021-07-22 19:24:19', 3, 0),
(166, 'NE86', 57, 'Engranajes abiertos', NULL, 86, 0, 1, '2021-07-22 19:25:25', 3, 0),
(167, 'NE87', 58, 'Unidad centralizada de lubricacion', NULL, 87, 0, 1, '2021-07-24 18:15:07', 3, 0),
(168, 'NE88', 59, 'Unidad de mantenimiento', NULL, 88, 0, 1, '2021-07-24 18:27:40', 3, 0),
(169, 'NE89', 60, 'Reductor', NULL, 89, 0, 1, '2021-07-24 18:29:05', 3, 0),
(170, 'NE90', 60, 'Chumaceras lado izq y der', NULL, 90, 0, 1, '2021-07-24 18:36:41', 3, 0),
(171, 'NE91', 65, 'Reductor principal 1', NULL, 91, 0, 1, '2021-07-24 20:08:57', 3, 0),
(172, 'NE92', 65, 'Reductor principal 2', NULL, 92, 0, 1, '2021-07-24 20:10:28', 3, 0),
(173, 'NE93', 65, 'Unidad centralizada de lubricacion', NULL, 93, 0, 1, '2021-07-24 20:11:35', 3, 0),
(174, 'NE94', 67, 'Chumaceras  lado izq y der', NULL, 94, 0, 1, '2021-07-24 20:15:54', 3, 0),
(175, 'NE95', 66, 'Chumaceras', NULL, 95, 0, 1, '2021-07-24 20:17:27', 3, 0),
(176, 'NE96', 66, 'Cadena de transmision', NULL, 96, 0, 1, '2021-07-24 20:19:11', 3, 0),
(177, 'NE97', 67, 'Reductor', NULL, 97, 0, 1, '2021-07-24 20:20:49', 3, 0),
(178, 'NE98', 67, 'Cadena de transmision', NULL, 98, 0, 1, '2021-07-24 20:22:08', 3, 0),
(179, 'NE99', 68, 'Rodamientos lado izq y der', NULL, 99, 0, 1, '2021-07-24 20:27:59', 3, 0),
(180, 'NE100', 69, 'Reductores', NULL, 100, 0, 1, '2021-07-24 20:29:47', 3, 0),
(181, 'NE101', 69, 'Cadenas de transmision', NULL, 101, 0, 1, '2021-07-24 20:32:32', 3, 0),
(182, 'NE102', 69, 'Chumaceras lado izq y der', NULL, 102, 0, 1, '2021-07-24 20:35:27', 3, 0),
(183, 'NE103', 70, 'Reductor principal 1', NULL, 103, 0, 1, '2021-07-24 20:37:43', 3, 0),
(184, 'NE104', 70, 'Reductor principal 2', NULL, 104, 0, 1, '2021-07-24 20:44:50', 3, 0),
(185, 'NE105', 70, 'Unidad centralizada de lubricacion', NULL, 105, 0, 1, '2021-07-24 20:47:30', 3, 0),
(186, 'NE106', 71, 'Chumaceras', NULL, 106, 0, 1, '2021-07-24 20:49:19', 3, 0),
(187, 'NE107', 71, 'Cadena de transmision', NULL, 107, 0, 1, '2021-07-24 20:50:54', 3, 0),
(188, 'NE108', 72, 'Reductor', NULL, 108, 0, 1, '2021-07-24 20:52:02', 3, 0),
(189, 'NE109', 72, 'Cadena de transmision', NULL, 109, 0, 1, '2021-07-24 20:53:29', 3, 0),
(190, 'NE110', 73, 'Rodamientos lado izq y der', NULL, 110, 0, 1, '2021-07-24 20:54:58', 3, 0),
(191, 'NE111', 74, 'Reductores', NULL, 111, 0, 1, '2021-07-24 20:57:44', 3, 0),
(192, 'NE112', 74, 'Cadenas de transmision', NULL, 112, 0, 1, '2021-07-24 20:58:53', 3, 0),
(193, 'NE113', 74, 'Chumaceras lado izq y der', NULL, 113, 0, 1, '2021-07-24 21:00:01', 3, 0),
(194, 'NE114', 75, 'Unidad de mantenimiento', NULL, 114, 0, 1, '2021-07-24 21:01:14', 3, 0),
(195, 'NE115', 76, 'Unidad centralizada de lubricacion', NULL, 115, 0, 1, '2021-07-24 21:38:37', 0, 0),
(196, 'NE116', 77, 'Unidad de mantenimiento', NULL, 116, 0, 1, '2021-07-24 21:38:37', 0, 0),
(197, 'NE117', 78, 'Chumaceras lado izq y der', NULL, 117, 0, 1, '2021-07-24 21:40:29', 0, 0),
(198, 'NE118', 79, 'Reductor', NULL, 118, 0, 1, '2021-07-24 21:40:29', 0, 0),
(199, 'NE119', 79, 'Chumaceras', NULL, 119, 0, 1, '2021-07-24 21:40:29', 0, 0),
(200, 'NE120', 79, 'Engranajes abiertos', NULL, 120, 0, 1, '2021-07-24 21:40:29', 0, 0),
(201, 'NE121', 80, 'Chumaceras lado izq y der', NULL, 121, 0, 1, '2021-07-24 22:12:18', 3, 0),
(202, 'NE122', 80, 'Cadena de transmision', NULL, 122, 0, 1, '2021-07-24 22:14:20', 3, 0),
(203, 'NE123', 80, 'Reductores', NULL, 123, 0, 1, '2021-07-24 22:16:22', 3, 0),
(204, 'NE124', 80, 'Acoples de cadena', NULL, 124, 0, 1, '2021-07-24 22:17:38', 3, 0),
(205, 'NE125', 81, 'Compresor', NULL, 125, 0, 1, '2021-07-29 00:33:11', 3, 0),
(206, 'PT81', 82, 'Reductores', NULL, 81, 0, 1, '2021-07-29 20:25:34', 3, 0),
(207, 'PT82', 82, 'Cadena de transmision', NULL, 82, 0, 1, '2021-07-29 20:31:49', 3, 0),
(208, 'PT83', 82, 'Chumaceras lado izq y der', NULL, 83, 0, 1, '2021-07-29 20:32:53', 3, 0),
(209, 'PT84', 83, 'Chumaceras entrada y salida lado izq y der', NULL, 84, 0, 1, '2021-07-29 20:39:00', 3, 0),
(210, 'PT85', 84, 'Chumaceras evaporadores 1 a 3', NULL, 85, 0, 1, '2021-07-29 20:40:49', 3, 0),
(211, 'PT86', 83, 'Buje central', NULL, 86, 0, 1, '2021-07-29 20:44:35', 3, 0),
(212, 'PT87', 83, 'Reductor lado motor', NULL, 87, 0, 1, '2021-07-29 20:46:13', 3, 0),
(213, 'PT88', 83, 'Reductor lado salida', NULL, 88, 0, 1, '2021-07-29 20:47:20', 3, 0),
(214, 'PT89', 85, 'Reductores', NULL, 89, 0, 1, '2021-07-29 20:48:17', 3, 0),
(215, 'PT90', 85, 'Chumaceras lado izq y der', NULL, 90, 0, 1, '2021-07-29 20:49:59', 3, 0),
(216, 'PT91', 85, 'Cadenas de transmision', NULL, 91, 0, 1, '2021-07-29 20:51:49', 3, 0),
(217, 'PT92', 86, 'Unidad centralizada de lubricacion (rojo)', NULL, 92, 0, 1, '2021-07-29 20:59:06', 3, 0),
(218, 'PT93', 86, 'Unidad centralizada de lubricacion (amarillo)', NULL, 93, 0, 1, '2021-07-29 21:03:26', 3, 0),
(219, 'PT94', 87, 'Seguidor de levas', NULL, 94, 0, 1, '2021-07-29 21:07:25', 3, 0),
(220, 'PT95', 87, 'Rodamientos portabotellas', NULL, 95, 0, 1, '2021-07-29 21:16:39', 3, 0),
(221, 'PT96', 87, 'Rodamiento superior e inferior eje', NULL, 96, 0, 1, '2021-07-29 21:19:07', 3, 0),
(223, 'PT98', 89, 'Rodamientos lineales', NULL, 98, 0, 1, '2021-07-29 21:35:46', 3, 0),
(224, 'PT99', 89, 'Cardan superior e inferior', NULL, 99, 0, 1, '2021-07-29 21:53:36', 3, 0),
(225, 'PT100', 89, 'Caja de engranajes', NULL, 100, 0, 1, '2021-07-29 21:55:28', 3, 0),
(226, 'PT101', 90, 'Rodamiento', NULL, 101, 0, 1, '2021-07-29 22:02:42', 3, 0),
(227, 'PT102', 90, 'Cardan', NULL, 102, 0, 1, '2021-07-29 22:04:50', 3, 0),
(228, 'PT103', 86, 'Reductor principal', NULL, 103, 0, 1, '2021-07-29 22:08:20', 3, 0),
(229, 'PT104', 86, 'Reductor tensor correa portabotellas', NULL, 104, 0, 1, '2021-07-29 22:11:00', 3, 0),
(230, 'PT105', 86, 'Engranajes abiertos', NULL, 105, 0, 1, '2021-07-29 22:13:00', 3, 0),
(231, 'PT106', 86, 'Cadenas de transmision', NULL, 106, 0, 1, '2021-07-29 22:15:02', 3, 0),
(232, 'PT107', 92, 'Engranajes abiertos', NULL, 107, 0, 1, '2021-07-29 22:16:16', 3, 0),
(233, 'PT108', 93, 'Reductores', NULL, 108, 0, 1, '2021-07-29 22:17:36', 3, 0),
(234, 'PT109', 93, 'Cadenas de transmision', NULL, 109, 0, 1, '2021-07-29 22:18:56', 3, 0),
(235, 'PT110', 93, 'Chumaceras lado izq y der', NULL, 110, 0, 1, '2021-07-29 22:21:37', 3, 0),
(236, 'PT111', 94, 'Reductor', NULL, 111, 0, 1, '2021-07-29 23:53:47', 3, 0),
(237, 'PT112', 94, 'Cadenas de transmision lado izq y der', NULL, 112, 0, 1, '2021-07-29 23:56:14', 3, 0),
(238, 'PT113', 94, 'Engranajes abiertos lado izq y der', NULL, 113, 0, 1, '2021-07-30 00:00:41', 3, 0),
(239, 'PT114', 94, 'Unidad centralizada de lubricacion lado izq y der', NULL, 114, 0, 1, '2021-07-30 00:03:02', 3, 0),
(240, 'PT115', 94, 'Husillo lado izq y der', NULL, 115, 0, 1, '2021-07-30 00:07:51', 3, 0),
(241, 'PT116', 95, 'Cadena de transmision motor', NULL, 116, 0, 1, '2021-07-30 00:11:28', 3, 0),
(242, 'PT117', 95, 'Cadenas de transmision transportadora', NULL, 117, 0, 1, '2021-07-30 00:13:16', 3, 0),
(243, 'PT118', 95, 'Unidad centralizada de lubricacion', NULL, 118, 0, 1, '2021-07-30 00:18:37', 3, 0),
(244, 'PT119', 96, 'Chumaceras lado izq y der', NULL, 119, 0, 1, '2021-07-30 00:22:17', 3, 0),
(245, 'PT120', 97, 'Reductores', NULL, 120, 0, 1, '2021-07-30 00:29:35', 3, 0),
(246, 'PT121', 97, 'Cadenas de transmision', NULL, 121, 0, 1, '2021-07-30 00:30:51', 3, 0),
(247, 'PT122', 97, 'Chumaceras lado izq y der', NULL, 122, 0, 1, '2021-07-30 00:32:17', 3, 0),
(248, 'PT123', 99, 'Unidad centralizada de lubricacion', NULL, 123, 0, 1, '2021-07-30 00:33:37', 3, 0),
(249, 'PT124', 98, 'Rodamientos lado izq y der', NULL, 124, 0, 1, '2021-07-30 00:36:32', 3, 0),
(250, 'PT125', 99, 'Reductor lado motor', NULL, 125, 0, 1, '2021-07-30 00:38:54', 3, 0),
(251, 'PT126', 99, 'Reductor lado eje', NULL, 126, 0, 1, '2021-07-30 00:40:10', 3, 0),
(252, 'PT127', 99, 'Chumaceras', NULL, 127, 0, 1, '2021-07-30 00:49:09', 3, 0),
(253, 'PT128', 100, 'Reductor', NULL, 128, 0, 1, '2021-07-30 00:50:20', 3, 0),
(254, 'PT129', 100, 'Cadena de transmision', NULL, 129, 0, 1, '2021-07-30 00:53:25', 3, 0),
(255, 'PT130', 101, 'Chumaceras lado izq y der', NULL, 130, 0, 1, '2021-07-30 00:54:59', 3, 0),
(256, 'PT131', 101, 'Cadena de transmision', NULL, 131, 0, 1, '2021-07-30 00:57:41', 3, 0),
(257, 'PT132', 102, 'Reductores', NULL, 132, 0, 1, '2021-07-30 00:58:55', 3, 0),
(258, 'PT133', 102, 'Chumaceras lado izq y der', NULL, 133, 0, 1, '2021-07-30 01:04:22', 3, 0),
(259, 'PT134', 103, 'Reductores', NULL, 134, 0, 1, '2021-07-30 01:13:57', 3, 0),
(260, 'PT135', 103, 'Chumaceras lado izq y der', NULL, 135, 0, 1, '2021-07-30 01:15:23', 3, 0),
(261, 'PT136', 104, 'Chumaceras lado izq y der', NULL, 136, 0, 1, '2021-07-30 01:16:45', 3, 0),
(262, 'PT137', 105, 'Reductor lado motor', NULL, 137, 0, 1, '2021-07-30 01:18:13', 3, 0),
(263, 'PT138', 105, 'Reductor lado eje', NULL, 138, 0, 1, '2021-07-30 01:19:31', 3, 0),
(264, 'PT139', 105, 'Chumaceras', NULL, 139, 0, 1, '2021-07-30 01:21:19', 3, 0),
(265, 'PT140', 106, 'Cadena de transmision', NULL, 140, 0, 1, '2021-07-30 01:23:16', 3, 0),
(266, 'PT141', 106, 'Chumaceras', NULL, 141, 0, 1, '2021-07-30 01:24:17', 3, 0),
(267, 'PT142', 107, 'Reductor', NULL, 142, 0, 1, '2021-07-30 01:27:48', 3, 0),
(268, 'PT143', 107, 'Cadena de transmision', NULL, 143, 0, 1, '2021-07-30 01:29:00', 3, 0),
(269, 'PT144', 108, 'Rodamientos lado izq y der', NULL, 144, 0, 1, '2021-07-30 01:29:57', 3, 0),
(270, 'PT145', 109, 'Reductores', NULL, 145, 0, 1, '2021-07-30 01:31:14', 3, 0),
(271, 'PT146', 109, 'Cadenas de transmision', NULL, 146, 0, 1, '2021-07-30 01:32:40', 3, 0),
(272, 'PT147', 109, 'Chumaceras lado izq y der', NULL, 147, 0, 1, '2021-07-30 01:34:23', 3, 0),
(273, 'PT148', 88, 'Rodamiento', NULL, 148, 0, 1, '2021-08-03 18:39:17', 3, 0),
(274, 'PT149', 91, 'Cardan', NULL, 149, 0, 1, '2021-08-03 19:53:31', 3, 0),
(275, 'PT150', 192, 'Reductores principales', NULL, 150, 0, 1, '2021-08-03 21:02:18', 3, 0),
(276, 'PT151', 192, 'Cadenas de transmision reductores principales', NULL, 151, 0, 1, '2021-08-03 21:05:14', 3, 0),
(277, 'PT152', 192, 'Acople de cadena', NULL, 152, 0, 1, '2021-08-03 21:08:03', 3, 0),
(278, 'PT153', 192, 'Chumaceras eje reductores principales', NULL, 153, 0, 1, '2021-08-03 21:09:45', 3, 0),
(279, 'PT154', 192, 'Chumaceras lado izq y der', NULL, 154, 0, 1, '2021-08-03 21:16:12', 3, 0),
(280, 'PT155', 192, 'Reductor motor principal', NULL, 155, 0, 1, '2021-08-03 21:20:50', 3, 0),
(281, 'PT156', 192, 'Cadena de transmision motor principal', NULL, 156, 0, 1, '2021-08-03 21:22:19', 3, 0),
(282, 'PT157', 192, 'Tensores de cadenas', NULL, 157, 0, 1, '2021-08-03 21:23:23', 3, 0),
(283, 'PT158', 192, 'Reductor auxiliar embrague', NULL, 158, 0, 1, '2021-08-03 21:32:49', 3, 0),
(284, 'PT159', 192, 'Cadenas de sincronizacion empuja botellas', NULL, 159, 0, 1, '2021-08-03 21:35:47', 3, 0),
(285, 'PT160', 193, 'Reductor', NULL, 160, 0, 1, '2021-08-03 21:37:59', 3, 0),
(286, 'PT161', 193, 'Rotula', NULL, 161, 0, 1, '2021-08-03 21:39:34', 3, 0),
(287, 'PT162', 196, 'Unidad centralizada de lubricacion lado izq', NULL, 162, 0, 1, '2021-08-03 21:41:46', 3, 0),
(288, 'PT163', 196, 'Embrague', NULL, 163, 0, 1, '2021-08-03 21:44:26', 3, 0),
(289, 'PT164', 196, 'Chumacera eje embrague', NULL, 164, 0, 1, '2021-08-03 21:49:12', 3, 0),
(290, 'PT165', 194, 'Rodamiento', NULL, 165, 0, 1, '2021-08-03 21:50:34', 3, 0),
(291, 'PT166', 195, 'Reductor', NULL, 166, 0, 1, '2021-08-03 22:01:52', 3, 0),
(292, 'PT167', 196, 'Unidad centralizada de lubricacion lado derecho', NULL, 167, 0, 1, '2021-08-03 22:03:33', 3, 0),
(293, 'PT168', 194, 'Engranajes abiertos', NULL, 168, 0, 1, '2021-08-03 22:05:05', 3, 0),
(294, 'PT169', 194, 'Rotula', NULL, 169, 0, 1, '2021-08-03 22:09:19', 3, 0),
(295, 'PT170', 197, 'Chumaceras embrague lado izq y der', NULL, 170, 0, 1, '2021-08-03 22:16:38', 3, 0),
(296, 'PT171', 197, 'Rodamiento piÃ±on', NULL, 171, 0, 1, '2021-08-03 22:20:13', 3, 0),
(297, 'PT172', 197, 'Engranajes abiertos', NULL, 172, 0, 1, '2021-08-03 22:21:46', 3, 0),
(298, 'PT173', 197, 'Chumacera lado izq y der', NULL, 173, 0, 1, '2021-08-03 22:23:38', 3, 0),
(299, 'PT174', 197, 'Rotula', NULL, 174, 0, 1, '2021-08-03 22:25:41', 3, 0),
(300, 'PT175', 197, 'Reductor', NULL, 175, 0, 1, '2021-08-03 22:27:21', 3, 0),
(301, 'PT176', 197, 'Cadenas de transmision', NULL, 176, 0, 1, '2021-08-03 22:28:50', 3, 0),
(302, 'PT177', 197, 'Embrague', NULL, 177, 0, 1, '2021-08-03 23:30:36', 3, 0),
(303, 'PT178', 197, 'Chumaceras', NULL, 178, 0, 1, '2021-08-03 23:32:02', 3, 0),
(304, 'PT179', 192, 'Unidad de mantenimiento', NULL, 179, 0, 1, '2021-08-03 23:35:58', 3, 0),
(305, 'PT180', 198, 'Reductores', NULL, 180, 0, 1, '2021-08-03 23:37:57', 3, 0),
(306, 'PT181', 198, 'Chumaceras lado izq y der', NULL, 181, 0, 1, '2021-08-03 23:39:44', 3, 0),
(307, 'PT182', 198, 'Cadenas de transmision', NULL, 182, 0, 1, '2021-08-03 23:48:25', 3, 0),
(308, 'PT183', 98, 'Unidad de mantenimiento', NULL, 183, 0, 1, '2021-08-03 23:51:03', 3, 0),
(309, 'PT184', 108, 'Unidad de mantenimiento', NULL, 184, 0, 1, '2021-08-03 23:52:00', 3, 0),
(310, 'PT185', 199, 'Chumaceras lado izq y der', NULL, 185, 0, 1, '2021-08-03 23:59:06', 3, 0),
(311, 'PT186', 199, 'Reductores', NULL, 186, 0, 1, '2021-08-04 00:00:39', 3, 0),
(312, 'PT187', 200, 'Reductor', NULL, 187, 0, 1, '2021-08-04 00:02:14', 3, 0),
(313, 'PT188', 200, 'Cadena de transmision', NULL, 188, 0, 1, '2021-08-04 00:04:13', 3, 0),
(314, 'PT189', 200, 'Chumaceras lado izq y der', NULL, 189, 0, 1, '2021-08-04 00:06:45', 3, 0),
(315, 'PT190', 201, 'Reductor', NULL, 190, 0, 1, '2021-08-04 00:08:16', 3, 0),
(316, 'PT191', 201, 'Chumaceras lado izq y der', NULL, 191, 0, 1, '2021-08-04 00:09:28', 3, 0),
(317, 'PT192', 202, 'Chumaceras lado izq y der', NULL, 192, 0, 1, '2021-08-04 01:15:02', 3, 0),
(318, 'PT193', 203, 'Chumaceras lado izq y der', NULL, 193, 0, 1, '2021-08-04 01:19:35', 3, 0),
(319, 'PT194', 202, 'Unidad hidraulica', NULL, 194, 0, 1, '2021-08-04 01:20:41', 3, 0),
(320, 'PT195', 203, 'Reductor', NULL, 195, 0, 1, '2021-08-04 01:25:06', 3, 0),
(321, 'PT196', 204, 'Rodamiento', NULL, 196, 0, 1, '2021-08-04 01:27:15', 3, 0),
(322, 'PT197', 205, 'Chumacera', NULL, 197, 0, 1, '2021-08-04 01:28:29', 3, 0),
(323, 'PT198', 207, 'Rodamiento', NULL, 198, 0, 1, '2021-08-04 01:30:33', 3, 0),
(324, 'PT199', 208, 'Reductores', NULL, 199, 0, 1, '2021-08-04 01:31:58', 3, 0),
(325, 'PT200', 208, 'Chumaceras', NULL, 200, 0, 1, '2021-08-04 01:35:33', 3, 0),
(326, 'PT201', 209, 'Reductores', NULL, 201, 0, 1, '2021-08-04 01:37:14', 3, 0),
(327, 'PT202', 209, 'Chumaceras', NULL, 202, 0, 1, '2021-08-04 01:38:26', 3, 0),
(328, 'PT203', 206, 'Reductor', NULL, 203, 0, 1, '2021-08-04 01:39:48', 3, 0),
(329, 'PT204', 206, 'Bomba', NULL, 204, 0, 1, '2021-08-04 01:42:16', 3, 0),
(330, 'PT205', 210, 'Rodamiento', NULL, 205, 0, 1, '2021-08-04 01:44:17', 3, 0),
(331, 'PT206', 211, 'Rodamientos lado ventilador y salida', NULL, 206, 0, 1, '2021-08-04 01:46:15', 3, 0),
(332, 'PT207', 212, 'Reductores', NULL, 207, 0, 1, '2021-08-04 01:48:20', 3, 0),
(333, 'PT208', 212, 'Chumaceras', NULL, 208, 0, 1, '2021-08-04 01:49:42', 3, 0),
(334, 'PT209', 213, 'Chumacera', NULL, 209, 0, 1, '2021-08-04 01:51:03', 3, 0),
(335, 'PT210', 213, 'Cilindro actuador', NULL, 210, 0, 1, '2021-08-04 01:52:12', 3, 0),
(336, 'PT211', 213, 'Rodamiento salida motor', NULL, 211, 0, 1, '2021-08-04 01:53:12', 3, 0),
(337, 'PT212', 215, 'Rodamientos', NULL, 212, 0, 1, '2021-08-04 19:08:39', 3, 0),
(338, 'PT213', 215, 'Unidad centralizada de lubricacion', NULL, 213, 0, 1, '2021-08-04 19:19:16', 3, 0),
(339, 'PT214', 214, 'Cajas reductoras', NULL, 214, 0, 1, '2021-08-04 19:30:03', 3, 0),
(340, 'PT215', 215, 'Unidad hidraulica', NULL, 215, 0, 1, '2021-08-04 19:31:52', 3, 0),
(341, 'PT216', 214, 'Bujes', NULL, 216, 0, 1, '2021-08-04 19:35:11', 3, 0),
(342, 'PT217', 216, 'Unidad centralizada de lubricacion', NULL, 217, 0, 1, '2021-08-04 19:37:50', 3, 0),
(343, 'PT218', 217, 'Bujes', NULL, 218, 0, 1, '2021-08-04 19:41:37', 3, 0),
(344, 'PT219', 218, 'Chumaceras', NULL, 219, 0, 1, '2021-08-04 19:43:59', 3, 0),
(345, 'PT220', 220, 'Bujes', NULL, 220, 0, 1, '2021-08-04 19:47:34', 3, 0),
(346, 'PT221', 220, 'Unidad centralizada de lubricacion', NULL, 221, 0, 1, '2021-08-04 19:52:05', 3, 0),
(347, 'PT222', 221, 'Reductor', NULL, 222, 0, 1, '2021-08-04 19:53:44', 3, 0),
(348, 'PT223', 221, 'Unidad centralizada de lubricacion', NULL, 223, 0, 1, '2021-08-04 19:56:35', 3, 0),
(349, 'PT224', 222, 'Unidad centralizada de lubricacion', NULL, 224, 0, 1, '2021-08-04 19:59:07', 3, 0),
(350, 'PT225', 224, 'Cajas reductoras', NULL, 225, 0, 1, '2021-08-04 20:02:20', 3, 0),
(351, 'PT226', 223, 'Unidad centralizada de lubricacion', NULL, 226, 0, 1, '2021-08-04 20:05:03', 3, 0),
(352, 'PT227', 223, 'Rodamientos', NULL, 227, 0, 1, '2021-08-04 20:14:33', 3, 0),
(353, 'PT228', 225, 'Rodamientos', NULL, 228, 0, 1, '2021-08-04 20:44:42', 3, 0),
(354, 'PT229', 226, 'Rodamientos', NULL, 229, 0, 1, '2021-08-04 20:47:05', 3, 0),
(355, 'PT230', 227, 'Rodamientos lado ventilador y salida', NULL, 230, 0, 1, '2021-08-04 20:50:04', 3, 0),
(356, 'PT231', 229, 'Rodamientos lado libre y salida', NULL, 231, 0, 1, '2021-08-04 20:51:37', 3, 0),
(357, 'PT232', 230, 'Rodamiento', NULL, 232, 0, 1, '2021-08-04 20:53:22', 3, 0),
(358, 'PT233', 228, 'Rodamientos', NULL, 233, 0, 1, '2021-08-04 20:56:18', 3, 0),
(359, 'PT234', 231, 'Rodamientos', NULL, 234, 0, 1, '2021-08-04 20:59:29', 3, 0),
(360, 'PT235', 219, 'Chumaceras', NULL, 235, 0, 1, '2021-08-05 20:29:32', 3, 0),
(362, 'DQ001', 110, 'Chumaceras eje conductor', NULL, 1, 0, 1, '2021-08-19 00:41:12', 2, 0),
(363, 'DQ002', 110, 'Chumaceras eje conducido', NULL, 2, 0, 1, '2021-08-19 00:44:02', 2, 0),
(364, 'DQ003', 110, 'Reductor', NULL, 3, 0, 1, '2021-08-19 00:44:54', 2, 0),
(365, 'DQ004', 110, 'Cadena de transmisiÃ³n', NULL, 4, 0, 1, '2021-08-19 00:46:24', 2, 0),
(366, 'DQ005', 111, 'Chumaceras eje conductor', NULL, 5, 0, 1, '2021-08-19 00:48:24', 2, 0),
(367, 'DQ006', 111, 'Chumaceras eje conducido', NULL, 6, 0, 1, '2021-08-19 00:49:49', 2, 0),
(368, 'DQ007', 111, 'Cadena de transmisiÃ³n', NULL, 7, 0, 1, '2021-08-19 00:51:12', 2, 0),
(369, 'DQ008', 111, 'Reductor sinfÃ­n-corona', NULL, 8, 0, 1, '2021-08-19 00:52:47', 2, 0),
(370, 'DQ009', 112, 'Chumaceras eje conductor', NULL, 9, 0, 1, '2021-08-19 00:54:32', 2, 0),
(371, 'DQ010', 112, 'Chumaceras eje conducido', NULL, 10, 0, 1, '2021-08-19 00:55:45', 2, 0),
(372, 'DQ011', 112, 'Cadena de transmisiÃ³n', NULL, 11, 0, 1, '2021-08-19 00:56:44', 2, 0),
(373, 'DQ012', 112, 'Reductor sinfÃ­n-corona', NULL, 12, 0, 1, '2021-08-19 00:58:23', 2, 0),
(374, 'DQ013', 113, 'Reductor sinfÃ­n-corona', NULL, 13, 0, 1, '2021-08-19 01:00:01', 2, 0),
(375, 'DQ014', 113, 'Cadena de transmisiÃ³n', NULL, 14, 0, 1, '2021-08-19 01:01:30', 2, 0),
(376, 'DQ015', 113, 'Chumaceras eje conductor', NULL, 15, 0, 1, '2021-08-19 01:03:09', 2, 0),
(377, 'DQ016', 113, 'Chumaceras eje conducido', NULL, 16, 0, 1, '2021-08-19 01:04:16', 2, 0),
(378, 'DQ017', 114, 'Reductor sinfÃ­n-corona', NULL, 17, 0, 1, '2021-08-19 01:05:14', 2, 0),
(379, 'DQ018', 114, 'Cadena de transmisiÃ³n', NULL, 18, 0, 1, '2021-08-19 01:06:08', 2, 0),
(380, 'DQ019', 114, 'Chumaceras eje conductor', NULL, 19, 0, 1, '2021-08-19 01:07:04', 2, 0),
(381, 'DQ020', 114, 'Chumaceras eje conducido', NULL, 20, 0, 1, '2021-08-19 01:08:02', 2, 0),
(382, 'DQ021', 116, 'Bujes', NULL, 21, 0, 1, '2021-08-19 01:09:30', 2, 0),
(383, 'DQ022', 115, 'Bujes', NULL, 22, 0, 1, '2021-08-19 01:11:12', 2, 0),
(384, 'DQ23', 117, 'Reductor pequeÃ±o', NULL, 23, 0, 1, '2021-08-19 01:12:14', 2, 0),
(385, 'DQ024', 117, 'Reductor grande', NULL, 24, 0, 1, '2021-08-19 01:14:16', 2, 0),
(386, 'DQ025', 117, 'Cadena encoder', NULL, 25, 0, 1, '2021-08-19 01:19:45', 2, 0),
(387, 'DQ026', 117, 'Cardan', NULL, 26, 0, 1, '2021-08-19 01:20:54', 2, 0),
(388, 'DQ027', 117, 'Chumaceras', NULL, 27, 0, 1, '2021-08-19 01:22:18', 2, 0),
(389, 'DQ028', 118, 'Reductor sinfÃ­n-corona', NULL, 28, 0, 1, '2021-08-19 01:23:12', 2, 0),
(390, 'DQ029', 118, 'Cadena de transmisiÃ³n', NULL, 29, 0, 1, '2021-08-19 01:24:08', 2, 0),
(391, 'DQ030', 118, 'Chumaceras eje conductor', NULL, 30, 0, 1, '2021-08-19 01:25:05', 2, 0),
(392, 'DQ031', 118, 'Chumaceras eje conducido', NULL, 31, 0, 1, '2021-08-19 01:26:05', 2, 0),
(393, 'DQ032', 119, 'Reductor sinfÃ­n-corona', NULL, 32, 0, 1, '2021-08-19 01:29:18', 2, 0),
(394, 'DQ033', 119, 'Cadena de transmisiÃ³n', NULL, 33, 0, 1, '2021-08-19 01:30:14', 2, 0),
(395, 'DQ034', 119, 'Chumaceras eje conductor', NULL, 34, 0, 1, '2021-08-19 01:32:30', 2, 0),
(396, 'DQ035', 119, 'Chumaceras eje conducido', NULL, 35, 0, 1, '2021-08-19 01:33:15', 2, 0),
(397, 'DQ036', 120, 'Reductor sinfÃ­n-corona', NULL, 36, 0, 1, '2021-08-19 01:36:36', 2, 0),
(398, 'DQ037', 120, 'Cadena de transmisiÃ³n', NULL, 37, 0, 1, '2021-08-19 01:44:37', 2, 0),
(399, 'DQ038', 120, 'Chumaceras eje conductor', NULL, 38, 0, 1, '2021-08-19 01:45:49', 2, 0),
(400, 'DQ039', 120, 'Chumaceras eje conducido', NULL, 39, 0, 1, '2021-08-19 01:46:49', 2, 0),
(401, 'DQ040', 121, 'Reductor sinfÃ­n-corona', NULL, 40, 0, 1, '2021-08-19 01:48:31', 2, 0),
(402, 'DQ041', 121, 'Cadena de transmisiÃ³n', NULL, 41, 0, 1, '2021-08-19 01:49:23', 2, 0),
(403, 'DQ042', 121, 'Chumaceras eje conductor', NULL, 42, 0, 1, '2021-08-19 01:50:04', 2, 0),
(404, 'DQ043', 121, 'Chumaceras eje conducido', NULL, 43, 0, 1, '2021-08-19 01:50:43', 2, 0),
(405, 'DQ044', 122, 'Chumaceras', NULL, 44, 0, 1, '2021-08-19 01:51:25', 2, 0),
(406, 'DQ045', 123, 'Reductor banda de entrada', NULL, 45, 0, 1, '2021-08-19 01:52:18', 2, 0),
(407, 'DQ046', 123, 'Chumaceras lado derecho', NULL, 46, 0, 1, '2021-08-19 01:53:02', 2, 0),
(408, 'DQ047', 123, 'Reductor GuÃ­as superiores', NULL, 47, 0, 1, '2021-08-19 01:54:06', 2, 0),
(409, 'DQ048', 123, 'Chumaceras lado izquierdo', NULL, 48, 0, 1, '2021-08-19 01:56:20', 2, 0),
(410, 'DQ049', 123, 'Reductor rodillo de ingreso de botellas', NULL, 49, 0, 1, '2021-08-19 01:57:10', 2, 0),
(411, 'DQ050', 123, 'Cadenas de transmisiÃ³n rodillo de ingreso de botellas', NULL, 50, 0, 1, '2021-08-19 01:58:01', 2, 0),
(412, 'DQ051', 123, 'Engranajes abiertos lado derecho', NULL, 51, 0, 1, '2021-08-19 01:58:52', 2, 0),
(413, 'DQ052', 123, 'Cabezas articuladas lado derecho', NULL, 52, 0, 1, '2021-08-19 02:00:06', 2, 0),
(414, 'DQ053', 124, 'Reductores sinfÃ­n-corona', NULL, 53, 0, 1, '2021-08-19 02:01:10', 2, 0),
(415, 'DQ054', 124, 'Cadenas de transmisiÃ³n', NULL, 54, 0, 1, '2021-08-19 02:02:17', 2, 0),
(416, 'DQ055', 124, 'Chumaceras eje de transmisiÃ³n principal', NULL, 55, 0, 1, '2021-08-19 02:03:12', 2, 0),
(417, 'DQ056', 124, 'Chumaceras ejes de rodillos tramo 1', NULL, 56, 0, 1, '2021-08-19 02:04:16', 2, 0),
(418, 'DQ057', 124, 'Chumaceras ejes de rodillos tramo 2', NULL, 57, 0, 1, '2021-08-19 02:05:15', 2, 0),
(419, 'DQ058', 124, 'Chumaceras ejes de rodillos tramo 3', NULL, 58, 0, 1, '2021-08-19 02:06:21', 2, 0),
(420, 'DQ059', 124, 'Chumaceras ejes de rodillos tramo 4', NULL, 59, 0, 1, '2021-08-19 02:07:14', 2, 0),
(421, 'DQ060', 124, 'Chumaceras ejes de rodillos tramo 5', NULL, 60, 0, 1, '2021-08-19 02:07:54', 2, 0),
(422, 'DQ061', 124, 'Chumaceras ejes de rodillos tramo 6', NULL, 61, 0, 1, '2021-08-19 02:08:34', 2, 0),
(423, 'DQ062', 124, 'Chumaceras ejes de rodillos tramo 7', NULL, 62, 0, 1, '2021-08-19 02:09:51', 2, 0),
(424, 'DQ063', 125, 'Reductor sinfÃ­n-corona agitador', NULL, 63, 0, 1, '2021-08-19 02:10:53', 2, 0),
(425, 'DQ064', 125, 'Chumaceras ejes de rodillos tramo 1', NULL, 64, 0, 1, '2021-08-19 02:11:52', 2, 0),
(426, 'DQ065', 125, 'Chumaceras ejes de rodillos tramo 2', NULL, 65, 0, 1, '2021-08-19 02:12:46', 2, 0),
(427, 'DQ066', 125, 'Chumaceras ejes de rodillos tramo 3', NULL, 66, 0, 1, '2021-08-19 02:13:35', 2, 0),
(428, 'DQ067', 125, 'Chumaceras ejes de rodillos tramo 4', NULL, 67, 0, 1, '2021-08-19 02:14:26', 2, 0),
(429, 'DQ068', 125, 'Chumaceras ejes de rodillos tramo 5', NULL, 68, 0, 1, '2021-08-19 02:15:09', 2, 0),
(430, 'DQ069', 125, 'Chumaceras ejes de rodillos tramo 6', NULL, 69, 0, 1, '2021-08-19 02:16:03', 2, 0),
(431, 'DQ070', 126, 'Chumaceras eje conducido', NULL, 70, 0, 1, '2021-08-19 02:17:26', 2, 0),
(432, 'DQ071', 126, 'Chumaceras eje conductor', NULL, 71, 0, 1, '2021-08-19 02:18:27', 2, 0),
(433, 'DQ072', 126, 'Reductor sinfÃ­n-corona', NULL, 72, 0, 1, '2021-08-19 02:19:18', 2, 0),
(434, 'DQ073', 126, 'Cadena de transmisiÃ³n', NULL, 73, 0, 1, '2021-08-19 02:20:12', 2, 0),
(435, 'DQ074', 127, 'Chumaceras ejes conducidos', NULL, 74, 0, 1, '2021-08-19 02:21:12', 2, 0),
(436, 'DQ075', 127, 'Chumaceras eje conductor', NULL, 75, 0, 1, '2021-08-19 02:23:59', 2, 0),
(437, 'DQ076', 127, 'Reductor sinfÃ­n-corona', NULL, 76, 0, 1, '2021-08-19 02:24:40', 2, 0),
(438, 'DQ077', 127, 'Cadena de transmisiÃ³n', NULL, 77, 0, 1, '2021-08-19 02:25:38', 2, 0),
(439, 'DQ078', 128, 'Chumaceras ejes conducidos', NULL, 78, 0, 1, '2021-08-19 02:26:22', 2, 0),
(440, 'DQ079', 128, 'Chumaceras eje conductor', NULL, 79, 0, 1, '2021-08-19 02:27:55', 2, 0),
(441, 'DQ080', 128, 'Reductor sinfÃ­n-corona', NULL, 80, 0, 1, '2021-08-19 02:28:35', 2, 0),
(442, 'DQ081', 128, 'Cadena de transmisiÃ³n', NULL, 81, 0, 1, '2021-08-19 02:29:22', 2, 0),
(443, 'DQ082', 129, 'Chumaceras eje conducido', NULL, 82, 0, 1, '2021-08-19 02:30:09', 2, 0),
(444, 'DQ083', 129, 'Chumaceras eje conductor', NULL, 83, 0, 1, '2021-08-19 02:30:50', 2, 0),
(445, 'DQ084', 129, 'Reductor sinfÃ­n-corona', NULL, 84, 0, 1, '2021-08-19 02:31:41', 2, 0),
(446, 'DQ085', 129, 'Cadena de transmisiÃ³n', NULL, 85, 0, 1, '2021-08-19 02:32:28', 2, 0),
(447, 'DQ086', 130, 'Chumaceras eje conductor', NULL, 86, 0, 1, '2021-08-19 02:33:15', 2, 0),
(448, 'DQ087', 130, 'Reductor sinfÃ­n-corona', NULL, 87, 0, 1, '2021-08-19 02:34:02', 2, 0),
(449, 'DQ088', 130, 'Cadena de transmisiÃ³n', NULL, 88, 0, 1, '2021-08-19 02:34:59', 2, 0),
(450, 'DQ089', 131, 'Reductor', NULL, 89, 0, 1, '2021-08-19 02:36:03', 2, 0),
(451, 'DQ090', 131, 'Chumacera', NULL, 90, 0, 1, '2021-08-19 02:36:59', 2, 0),
(452, 'DQ091', 132, 'Reductor sinfÃ­n-corona', NULL, 91, 0, 1, '2021-08-19 02:37:56', 2, 0),
(453, 'DQ092', 132, 'Cadena de transmisiÃ³n', NULL, 92, 0, 1, '2021-08-19 02:38:45', 2, 0),
(454, 'DQ093', 132, 'Chumaceras eje conductor', NULL, 93, 0, 1, '2021-08-19 02:39:32', 2, 0),
(455, 'DQ094', 132, 'Chumaceras eje conducido', NULL, 94, 0, 1, '2021-08-19 02:40:23', 2, 0),
(456, 'DQ095', 133, 'Caja angular', NULL, 95, 0, 1, '2021-08-19 02:41:08', 2, 0),
(457, 'DQ096', 133, 'Cadena de transmisiÃ³n', NULL, 96, 0, 1, '2021-08-19 02:42:24', 2, 0),
(458, 'DQ097', 134, 'Reductor', NULL, 97, 0, 1, '2021-08-19 02:43:35', 2, 0),
(459, 'DQ098', 134, 'Engranajes abiertos', NULL, 98, 0, 1, '2021-08-19 02:44:38', 2, 0),
(460, 'DQ099', 135, 'Chumaceras eje transmisiÃ³n', NULL, 99, 0, 1, '2021-08-19 02:46:00', 2, 0),
(461, 'DQ100', 135, 'Caja angular', NULL, 100, 0, 1, '2021-08-19 02:47:09', 2, 0),
(462, 'DQ101', 136, 'Chumaceras', NULL, 101, 0, 1, '2021-08-19 02:48:11', 2, 0),
(463, 'DQ102', 137, 'Rodamientos', NULL, 102, 0, 1, '2021-08-19 02:49:01', 2, 0),
(464, 'DQ103', 138, 'Bujes', NULL, 103, 0, 1, '2021-08-19 02:54:26', 2, 0),
(465, 'DQ104', 138, 'Barras pistones', NULL, 104, 0, 1, '2021-08-19 02:55:52', 2, 0),
(466, 'DQ105', 139, 'Unidad de mantenimiento', NULL, 105, 0, 1, '2021-08-19 02:57:16', 2, 0),
(467, 'DQ106', 140, 'Chumaceras eje conducido', NULL, 106, 0, 1, '2021-08-19 23:44:15', 2, 0),
(468, 'DQ0107', 140, 'Chumaceras eje conductor', NULL, 107, 0, 1, '2021-08-19 23:55:01', 2, 0),
(469, 'DQ108', 140, 'Cadena de transmisiÃ³n', NULL, 108, 0, 1, '2021-08-19 23:56:01', 2, 0),
(470, 'DQ109', 140, 'Reductor sinfÃ­n-corona', NULL, 109, 0, 1, '2021-08-19 23:57:15', 2, 0),
(471, 'DQ110', 141, 'Chumaceras eje conducido', NULL, 110, 0, 1, '2021-08-19 23:58:11', 2, 0),
(472, 'DQ111', 141, 'Chumaceras eje conductor', NULL, 111, 0, 1, '2021-08-20 00:00:21', 2, 0),
(473, 'DQ112', 141, 'Reductor sinfÃ­n-corona', NULL, 112, 0, 1, '2021-08-20 00:01:02', 2, 0),
(474, 'DQ113', 142, 'Chumaceras eje conducido', NULL, 113, 0, 1, '2021-08-20 00:01:37', 2, 0),
(475, 'DQ114', 142, 'Chumaceras eje conductor', NULL, 114, 0, 1, '2021-08-20 00:02:24', 2, 0),
(476, 'DQ115', 142, 'Cadena de transmisiÃ³n', NULL, 115, 0, 1, '2021-08-20 00:03:10', 2, 0),
(477, 'DQ116', 142, 'Reductor sinfÃ­n-corona', NULL, 116, 0, 1, '2021-08-20 00:04:07', 2, 0),
(478, 'DQ117', 143, 'Chumaceras eje conducido', NULL, 117, 0, 1, '2021-08-20 00:05:00', 2, 0),
(479, 'DQ118', 143, 'Chumaceras eje conductor', NULL, 118, 0, 1, '2021-08-20 00:05:52', 2, 0),
(480, 'DQ119', 143, 'Cadena de transmisiÃ³n', NULL, 119, 0, 1, '2021-08-20 00:06:33', 2, 0),
(481, 'DQ120', 143, 'Reductor sinfÃ­n-corona', NULL, 120, 0, 1, '2021-08-20 00:07:17', 2, 0),
(482, 'DQ121', 144, 'Chumaceras eje conducido', NULL, 121, 0, 1, '2021-08-20 00:09:03', 2, 0),
(483, 'DQ122', 144, 'Chumaceras eje conductor', NULL, 122, 0, 1, '2021-08-20 00:09:52', 2, 0),
(484, 'DQ123', 144, 'Cadena de transmisiÃ³n', NULL, 123, 0, 1, '2021-08-20 00:10:38', 2, 0),
(485, 'DQ124', 144, 'Reductor sinfÃ­n-corona', NULL, 124, 0, 1, '2021-08-20 00:11:34', 2, 0),
(486, 'DQ125', 145, 'Reductor sinfÃ­n-corona', NULL, 125, 0, 1, '2021-08-20 00:12:26', 2, 0),
(487, 'DQ126', 145, 'Cadena de transmisiÃ³n', NULL, 126, 0, 1, '2021-08-20 00:13:23', 2, 0),
(488, 'DQ127', 145, 'Chumaceras eje conductor', NULL, 127, 0, 1, '2021-08-20 00:14:10', 2, 0),
(489, 'DQ128', 152, 'Reductor', NULL, 128, 0, 1, '2021-08-20 00:15:21', 2, 0),
(490, 'DQ129', 152, 'Chumaceras', NULL, 129, 0, 1, '2021-08-20 00:16:30', 2, 0),
(491, 'DQ130', 147, 'Reductor', NULL, 130, 0, 1, '2021-08-20 00:19:20', 2, 0),
(492, 'DQ131', 147, 'Cadena de transmisiÃ³n', NULL, 131, 0, 1, '2021-08-20 00:20:20', 2, 0),
(493, 'DQ132', 147, 'Chumaceras eje conductor', NULL, 132, 0, 1, '2021-08-20 00:21:43', 2, 0),
(494, 'DQ133', 149, 'Bujes', NULL, 133, 0, 1, '2021-08-20 00:23:43', 2, 0),
(495, 'DQ134', 150, 'Bujes', NULL, 134, 0, 1, '2021-08-20 00:24:59', 2, 0),
(496, 'DQ135', 146, 'Reductor', NULL, 135, 0, 1, '2021-08-20 00:25:48', 2, 0),
(497, 'DQ136', 146, 'Cadena de transmisiÃ³n', NULL, 136, 0, 1, '2021-08-20 00:26:43', 2, 0),
(498, 'DQ137', 146, 'Chumaceras eje conductor', NULL, 137, 0, 1, '2021-08-20 00:28:13', 2, 0),
(499, 'DQ138', 146, 'Chumaceras eje conducido', NULL, 138, 0, 1, '2021-08-20 00:29:15', 2, 0),
(500, 'DQ139', 148, 'Reductor', NULL, 139, 0, 1, '2021-08-20 00:29:51', 2, 0),
(501, 'DQ140', 148, 'Cadena de transmisiÃ³n', NULL, 140, 0, 1, '2021-08-20 00:31:31', 2, 0),
(502, 'DQ141', 148, 'Chumaceras eje conductor', NULL, 141, 0, 1, '2021-08-20 00:32:23', 2, 0),
(503, 'DQ142', 148, 'Chumaceras eje conducido', NULL, 142, 0, 1, '2021-08-20 00:33:35', 2, 0),
(504, 'DQ143', 151, 'Cadena de elevaciÃ³n', NULL, 143, 0, 1, '2021-08-20 00:34:23', 2, 0),
(505, 'DQ144', 153, 'Reductor', NULL, 144, 0, 1, '2021-08-20 00:36:00', 2, 0),
(506, 'DQ145', 153, 'Cadena de transmisiÃ³n', NULL, 145, 0, 1, '2021-08-20 00:42:53', 2, 0),
(507, 'DQ146', 153, 'Chumaceras eje conductor', NULL, 146, 0, 1, '2021-08-20 00:43:58', 2, 0),
(508, 'DQ147', 153, 'Chumaceras eje conducido', NULL, 147, 0, 1, '2021-08-20 00:44:48', 2, 0),
(509, 'DQ147', 153, 'Chumaceras eje conducido', NULL, 147, 0, 1, '2021-08-20 00:44:48', 2, 0),
(510, 'DQ148', 154, 'Reductor sinfÃ­n-corona', NULL, 148, 0, 1, '2021-08-20 00:45:51', 2, 0),
(511, 'DQ149', 154, 'Cadena de transmisiÃ³n', NULL, 149, 0, 1, '2021-08-20 00:46:40', 2, 0),
(512, 'DQ150', 154, 'Chumaceras eje conductor', NULL, 150, 0, 1, '2021-08-20 00:48:45', 2, 0),
(513, 'DQ151', 155, 'Reductor sinfÃ­n-corona', NULL, 151, 0, 1, '2021-08-20 00:51:18', 2, 0),
(514, 'DQ152', 155, 'Cadena de transmisiÃ³n', NULL, 152, 0, 1, '2021-08-20 00:52:19', 2, 0),
(515, 'DQ153', 155, 'Chumaceras eje conductor', NULL, 153, 0, 1, '2021-08-20 00:53:17', 2, 0),
(516, 'DQ154', 155, 'Chumaceras eje conducido', NULL, 154, 0, 1, '2021-08-20 00:54:03', 2, 0),
(517, 'DQ155', 156, 'Reductor sinfÃ­n-corona', NULL, 155, 0, 1, '2021-08-20 00:56:28', 2, 0),
(518, 'DQ156', 156, 'Cadena de transmisiÃ³n', NULL, 156, 0, 1, '2021-08-20 00:57:25', 2, 0),
(519, 'DQ157', 156, 'Chumaceras banda derecha', NULL, 157, 0, 1, '2021-08-20 01:03:08', 2, 0),
(520, 'DQ158', 156, 'Chumaceras banda izquierda', NULL, 158, 0, 1, '2021-08-20 01:04:02', 2, 0),
(521, 'DQ159', 157, 'Chumaceras eje conducido', NULL, 159, 0, 1, '2021-08-20 01:05:00', 2, 0),
(522, 'DQ160', 157, 'Chumaceras eje conductor', NULL, 160, 0, 1, '2021-08-20 01:05:55', 2, 0),
(523, 'DQ161', 157, 'Cadena de transmisiÃ³n', NULL, 161, 0, 1, '2021-08-20 01:06:35', 2, 0),
(524, 'DQ162', 157, 'Reductor sinfÃ­n-corona', NULL, 162, 0, 1, '2021-08-20 01:08:19', 2, 0),
(525, 'DQ163', 158, 'Chumaceras eje conducido', NULL, 163, 0, 1, '2021-08-20 01:14:00', 2, 0),
(526, 'DQ164', 158, 'Chumaceras eje conductor', NULL, 164, 0, 1, '2021-08-20 01:14:54', 2, 0),
(527, 'DQ165', 158, 'Reductor sinfÃ­n-corona', NULL, 165, 0, 1, '2021-08-20 01:15:49', 2, 0),
(528, 'DQ166', 158, 'Cadena de transmisiÃ³n', NULL, 166, 0, 1, '2021-08-20 01:18:42', 2, 0),
(529, 'DQ167', 159, 'Chumaceras eje conductor', NULL, 167, 0, 1, '2021-09-14 21:38:19', 3, 0),
(530, 'DQ168', 159, 'Cadena de transmision', NULL, 168, 0, 1, '2021-09-14 21:48:35', 3, 0),
(531, 'DQ169', 159, 'Reductor sifin-corona', NULL, 169, 0, 1, '2021-09-14 21:56:40', 3, 0),
(532, 'DQ170', 160, 'Chumaceras eje conductor', NULL, 170, 0, 1, '2021-09-14 21:58:50', 3, 0),
(533, 'DQ171', 160, 'Reductor sinfin-corona', NULL, 171, 0, 1, '2021-09-14 22:06:02', 3, 0),
(534, 'DQ172', 161, 'Cadenas de transmision', NULL, 172, 0, 1, '2021-09-14 22:07:25', 3, 0),
(535, 'DQ173', 161, 'Reductor sinfin-corona', NULL, 173, 0, 1, '2021-09-14 22:09:17', 3, 0),
(536, 'DQ174', 162, 'Chumaceras eje conductor', NULL, 174, 0, 1, '2021-09-14 22:13:06', 3, 0),
(537, 'DQ175', 162, 'Reducor sinfin-corona', NULL, 175, 0, 1, '2021-09-14 22:14:38', 3, 0),
(538, 'DQ176', 163, 'Chumaceras eje conducido', NULL, 176, 0, 1, '2021-09-14 22:17:32', 3, 0),
(539, 'DQ177', 163, 'Chumaceras eje conductor', NULL, 177, 0, 1, '2021-09-14 22:19:11', 3, 0),
(540, 'DQ178', 163, 'Cadena de transmisiÃ³n', NULL, 178, 0, 1, '2021-09-14 22:20:48', 3, 0),
(541, 'DQ179', 163, 'Reductor sinfÃ­n-corona', NULL, 179, 0, 1, '2021-09-14 22:23:32', 3, 0),
(542, 'DQ180', 164, 'Chumaceras eje conducido', NULL, 180, 0, 1, '2021-09-14 22:24:44', 3, 0),
(543, 'DQ181', 164, 'Chumaceras eje conductor', NULL, 181, 0, 1, '2021-09-14 22:27:47', 3, 0),
(544, 'DQ182', 164, 'Cadena de transmisiÃ³n', NULL, 182, 0, 1, '2021-09-14 22:28:47', 3, 0),
(545, 'DQ183', 164, 'Reductor', NULL, 183, 0, 1, '2021-09-14 22:29:46', 3, 0),
(546, 'DQ184', 165, 'CÃ¡rter', NULL, 184, 0, 1, '2021-09-14 22:31:11', 3, 0),
(547, 'DQ185', 165, 'Rodamientos motor', NULL, 185, 0, 1, '2021-09-14 22:31:42', 3, 0),
(548, 'DQ186', 166, 'CÃ¡rter', NULL, 186, 0, 1, '2021-09-14 22:34:05', 3, 0),
(549, 'DQ187', 166, 'Rodamientos motor', NULL, 187, 0, 1, '2021-09-14 22:37:12', 3, 0),
(550, 'DQ188', 169, 'Chumaceras', NULL, 188, 0, 1, '2021-09-14 22:38:54', 3, 0),
(551, 'DQ189', 169, 'Cadena de transmisiÃ³n', NULL, 189, 0, 1, '2021-09-14 22:40:07', 3, 0),
(552, 'DQ190', 169, 'Reductor', NULL, 190, 0, 1, '2021-09-14 22:41:18', 3, 0),
(553, 'DQ191', 167, 'Chumaceras', NULL, 191, 0, 1, '2021-09-14 22:46:28', 3, 0),
(554, 'DQ192', 168, 'Unidad de mantenimiento', NULL, 192, 0, 1, '2021-09-14 22:49:54', 3, 0),
(555, 'DQ193', 170, 'Reductor', NULL, 193, 0, 1, '2021-09-14 22:53:29', 3, 0),
(556, 'DQ194', 170, 'Cadena de transmisiÃ³n', NULL, 194, 0, 1, '2021-09-14 22:54:30', 3, 0),
(557, 'DQ195', 170, 'Chumacera', NULL, 195, 0, 1, '2021-09-14 22:55:50', 3, 0),
(558, 'DQ196', 171, 'Unidad de mantenimiento', NULL, 196, 0, 1, '2021-09-14 22:57:18', 3, 0),
(559, 'DQ197', 172, 'Chumaceras', NULL, 197, 0, 1, '2021-09-14 22:58:57', 3, 0),
(560, 'DQ198', 172, 'PiÃ±ones cÃ³nicos', NULL, 198, 0, 1, '2021-09-14 23:00:16', 3, 0),
(561, 'DQ199', 172, 'Cadena de transmisiÃ³n', NULL, 199, 0, 1, '2021-09-14 23:01:46', 3, 0),
(562, 'DQ200', 174, 'Reductor', NULL, 200, 0, 1, '2021-09-14 23:03:14', 3, 0),
(563, 'DQ201', 174, 'Chumaceras eje conductor', NULL, 201, 0, 1, '2021-09-14 23:03:53', 3, 0),
(564, 'DQ202', 174, 'Chumaceras eje conducido', NULL, 202, 0, 1, '2021-09-14 23:05:18', 3, 0),
(565, 'DQ203', 173, 'Reductor', NULL, 203, 0, 1, '2021-09-14 23:06:20', 3, 0);
INSERT INTO `mecanismos` (`id_mecanismos`, `codigoempresa`, `id_componente`, `descripcion`, `tipos_lub`, `consecutivo`, `tempoperacion`, `activo`, `fecha_registro`, `id_usuario`, `qr`) VALUES
(566, 'DQ204', 173, 'Chumaceras eje conductor', NULL, 204, 0, 1, '2021-09-14 23:06:54', 3, 0),
(567, 'DQ205', 173, 'Chumaceras eje conducido', NULL, 205, 0, 1, '2021-09-14 23:08:28', 3, 0),
(568, 'DQ206', 176, 'Reductor sinfÃ­n-corona', NULL, 206, 0, 1, '2021-09-14 23:09:37', 3, 0),
(569, 'DQ207', 176, 'Cadena de transmisiÃ³n', NULL, 207, 0, 1, '2021-09-14 23:11:35', 3, 0),
(570, 'DQ208', 176, 'Chumaceras eje conductor', NULL, 208, 0, 1, '2021-09-14 23:14:10', 3, 0),
(571, 'DQ209', 176, 'Chumaceras eje conducido', NULL, 209, 0, 1, '2021-09-14 23:15:18', 3, 0),
(572, 'DQ210', 175, 'Reductor', NULL, 210, 0, 1, '2021-09-14 23:18:54', 3, 0),
(573, 'DQ211', 175, 'Chumaceras eje conductor', NULL, 211, 0, 1, '2021-09-14 23:22:42', 3, 0),
(574, 'DQ212', 175, 'Chumaceras eje conducido', NULL, 212, 0, 1, '2021-09-14 23:25:08', 3, 0),
(575, 'DQ213', 177, 'Centralizado de lubricaciÃ³n', NULL, 213, 0, 1, '2021-09-14 23:26:40', 3, 0),
(576, 'DQ214', 178, 'Centralizado de lubricaciÃ³n', NULL, 214, 0, 1, '2021-09-15 00:05:36', 3, 0),
(577, 'DQ215', 179, 'Unidad de mantenimiento', NULL, 215, 0, 1, '2021-09-15 00:07:14', 3, 0),
(578, 'DQ216', 182, 'Reductor sinfÃ­n-corona', NULL, 216, 0, 1, '2021-09-15 00:09:11', 3, 0),
(579, 'DQ217', 182, 'Bujes guÃ­as', NULL, 217, 0, 1, '2021-09-15 00:09:55', 3, 0),
(580, 'DQ218', 182, 'Centralizado de lubricaciÃ³n', NULL, 218, 0, 1, '2021-09-15 00:10:57', 3, 0),
(581, 'DQ219', 180, 'Reductor sinfÃ­n-corona', NULL, 219, 0, 1, '2021-09-15 00:12:03', 3, 0),
(582, 'DQ220', 180, 'Chumacera', NULL, 220, 0, 1, '2021-09-15 00:12:38', 3, 0),
(583, 'DQ221', 180, 'Unidad de mantenimiento', NULL, 221, 0, 1, '2021-09-15 00:13:33', 3, 0),
(584, 'DQ222', 183, 'Reductor', NULL, 222, 0, 1, '2021-09-15 00:23:13', 3, 0),
(585, 'DQ223', 183, 'Chumaceras eje conductor', NULL, 223, 0, 1, '2021-09-15 00:23:57', 3, 0),
(586, 'DQ224', 183, 'Chumaceras eje conducido', NULL, 224, 0, 1, '2021-09-15 00:25:02', 3, 0),
(587, 'DQ225', 184, 'Reductor', NULL, 225, 0, 1, '2021-09-15 00:26:18', 3, 0),
(588, 'DQ226', 184, 'Chumaceras eje conducido', NULL, 226, 0, 1, '2021-09-15 00:26:54', 3, 0),
(589, 'DQ227', 184, 'Chumaceras eje conductor', NULL, 227, 0, 1, '2021-09-15 00:28:25', 3, 0),
(590, 'DQ228', 185, 'Rodamiento', NULL, 228, 0, 1, '2021-09-15 00:29:18', 3, 0),
(591, 'DQ229', 186, 'Rodamiento', NULL, 229, 0, 1, '2021-09-15 00:33:45', 3, 0),
(592, 'DQ230', 187, 'Rodamiento', NULL, 230, 0, 1, '2021-09-15 00:35:01', 3, 0),
(593, 'DQ231', 188, 'Rodamiento', NULL, 231, 0, 1, '2021-09-15 00:36:02', 3, 0),
(594, 'DQ232', 189, 'Rodamiento', NULL, 232, 0, 1, '2021-09-15 00:38:18', 3, 0),
(595, 'DQ233', 190, 'Chumaceras', NULL, 233, 0, 1, '2021-09-15 00:39:13', 3, 0),
(596, 'DQ234', 191, 'Chumaceras', NULL, 234, 0, 1, '2021-09-15 00:40:29', 3, 0),
(597, 'DQ184', 165, 'Carter', NULL, 184, 0, 1, '2021-09-22 19:53:07', 3, 0),
(598, 'DQ186', 166, 'Carter', NULL, 186, 0, 1, '2021-09-22 19:58:49', 3, 0),
(599, '1', 1, '1', NULL, 1, 0, 1, '2022-02-22 00:45:52', 3, 0),
(600, '1', 113, '1', NULL, 1, 0, 1, '2022-03-02 22:43:02', 3, 0),
(696, 'GA-001', 267, 'ENGRANAJES', NULL, 1, 0, 1, '2023-06-01 01:13:50', 0, 0),
(697, 'GA-002', 267, 'CADENA DE TRANSMISION', NULL, 2, 0, 1, '2023-06-01 01:13:50', 0, 0),
(698, 'GA-003', 267, 'COJINETES ENGRANAJES', NULL, 3, 0, 1, '2023-06-01 01:13:50', 0, 0),
(699, 'GA-004', 268, 'RODAMIENTOS', NULL, 4, 0, 1, '2023-06-01 01:13:50', 0, 0),
(700, 'GA-005', 268, 'CAJA DE ENGRANAJES', NULL, 5, 0, 1, '2023-06-01 01:13:50', 0, 0),
(701, 'GA-006', 268, 'CADENA DE TRANSMISION', NULL, 6, 0, 1, '2023-06-01 01:13:50', 0, 0),
(702, 'GA-007', 268, 'ENGRANAJES', NULL, 7, 0, 1, '2023-06-01 01:13:50', 0, 0),
(703, 'GA-008', 269, 'COJINETE', NULL, 8, 0, 1, '2023-06-01 01:13:50', 0, 0),
(704, 'GA-009', 270, 'COJINETES', NULL, 9, 0, 1, '2023-06-01 01:13:50', 0, 0),
(705, 'GA-010', 270, 'COJINETES SEGUIDORES DE LEVA', NULL, 10, 0, 1, '2023-06-01 01:13:50', 0, 0),
(706, 'GA-011', 270, 'GUIA SEGUIDORES DE LEVA', NULL, 11, 0, 1, '2023-06-01 01:13:50', 0, 0),
(707, 'GA-012', 271, 'COJINETE', NULL, 12, 0, 1, '2023-06-01 01:13:50', 0, 0),
(708, 'GA-013', 272, 'COJINETE SUPERIOR', NULL, 13, 0, 1, '2023-06-01 01:13:50', 0, 0),
(709, 'GA-014', 272, 'COJINETES SEGURO', NULL, 14, 0, 1, '2023-06-01 01:13:50', 0, 0),
(710, 'GA-015', 273, 'DEPOSITO', NULL, 15, 0, 1, '2023-06-01 01:13:50', 0, 0),
(711, 'GA-016', 273, 'RODAMIENTOS', NULL, 16, 0, 1, '2023-06-01 01:13:50', 0, 0),
(712, 'GA-017', 274, 'DEPOSITO', NULL, 17, 0, 1, '2023-06-01 01:13:50', 0, 0),
(713, 'GA-018', 274, 'RODAMIENTOS', NULL, 18, 0, 1, '2023-06-01 01:13:50', 0, 0),
(714, 'GA-019', 275, 'REDUCTOR ENTRADA', NULL, 19, 0, 1, '2023-06-01 01:13:50', 0, 0),
(715, 'GA-020', 275, 'CHUMACERAS', NULL, 20, 0, 1, '2023-06-01 01:13:50', 0, 0),
(716, 'GA-021', 275, 'CADENA DE TRANSMISION', NULL, 21, 0, 1, '2023-06-01 01:13:50', 0, 0),
(717, 'GA-022', 275, 'REDUCTOR SALIDA', NULL, 22, 0, 1, '2023-06-01 01:13:50', 0, 0),
(718, 'GA-023', 276, 'UNIDAD DE MANTENIMIENTO', NULL, 23, 0, 1, '2023-06-01 01:13:50', 0, 0),
(719, 'GA-024', 277, 'REDUCTOR ENTRADA', NULL, 24, 0, 1, '2023-06-01 01:13:50', 0, 0),
(720, 'GA-025', 277, 'REDUCTOR SALIDA', NULL, 25, 0, 1, '2023-06-01 01:13:50', 0, 0),
(721, 'GA-026', 277, 'CHUMACERA', NULL, 26, 0, 1, '2023-06-01 01:13:50', 0, 0),
(722, 'GA-027', 277, 'COJINETES', NULL, 27, 0, 1, '2023-06-01 01:13:50', 0, 0),
(723, 'GA-028', 278, 'REDUCTOR', NULL, 28, 0, 1, '2023-06-01 01:13:50', 0, 0),
(724, 'GA-029', 278, 'CADENA DE TRANSMISION', NULL, 29, 0, 1, '2023-06-01 01:13:50', 0, 0),
(725, 'GA-030', 278, 'CHUMACERAS', NULL, 30, 0, 1, '2023-06-01 01:13:50', 0, 0),
(726, 'GA-031', 279, 'REDUCTOR ENTRADA LD Y LI', NULL, 31, 0, 1, '2023-06-01 01:13:50', 0, 0),
(727, 'GA-032', 279, 'REDUCTOR SALIDA LD Y LI', NULL, 32, 0, 1, '2023-06-01 01:13:50', 0, 0),
(728, 'GA-033', 279, 'COJINETES LD Y LI', NULL, 33, 0, 1, '2023-06-01 01:13:50', 0, 0),
(729, 'GA-034', 280, 'CHUMACERAS LD Y LI', NULL, 34, 0, 1, '2023-06-01 01:13:50', 0, 0),
(730, 'GA-035', 280, 'REDUCTOR', NULL, 35, 0, 1, '2023-06-01 01:13:50', 0, 0),
(731, 'GA-036', 280, 'CADENA DE TRANSMISION', NULL, 36, 0, 1, '2023-06-01 01:13:50', 0, 0),
(732, 'GA-037', 281, 'REDUCTOR ENTRADA', NULL, 37, 0, 1, '2023-06-01 01:13:50', 0, 0),
(733, 'GA-038', 281, 'REDUCTOR SALIDA', NULL, 38, 0, 1, '2023-06-01 01:13:50', 0, 0),
(734, 'GA-039', 281, 'CADENA DE TRANSMISION', NULL, 39, 0, 1, '2023-06-01 01:13:50', 0, 0),
(735, 'GA-040', 281, 'CHUMACERAS', NULL, 40, 0, 1, '2023-06-01 01:13:50', 0, 0),
(736, 'GA-041', 282, 'DEPOSITO', NULL, 41, 0, 1, '2023-06-01 01:13:50', 0, 0),
(737, 'GA-042', 283, 'REDUCTOR ENTRADA', NULL, 42, 0, 1, '2023-06-01 01:13:50', 0, 0),
(738, 'GA-043', 283, 'REDUCTOR', NULL, 43, 0, 1, '2023-06-01 01:13:50', 0, 0),
(739, 'GA-044', 283, 'CADENA DE TRANSMISION', NULL, 44, 0, 1, '2023-06-01 01:13:50', 0, 0),
(740, 'GA-045', 283, 'CHUMACERAS', NULL, 45, 0, 1, '2023-06-01 01:13:50', 0, 0),
(741, 'GA-046', 283, 'ENGRANAJES', NULL, 46, 0, 1, '2023-06-01 01:13:50', 0, 0),
(742, 'GA-047', 284, 'REDUCTOR', NULL, 47, 0, 1, '2023-06-01 01:13:50', 0, 0),
(743, 'GA-048', 284, 'ENGRANAJES', NULL, 48, 0, 1, '2023-06-01 01:13:50', 0, 0),
(744, 'GA-049', 284, 'CHUMACERAS', NULL, 49, 0, 1, '2023-06-01 01:13:50', 0, 0),
(745, 'GA-050', 285, 'CHUMACERAS', NULL, 50, 0, 1, '2023-06-01 01:13:50', 0, 0),
(746, 'GA-051', 286, 'ENGRANAJES', NULL, 51, 0, 1, '2023-06-01 01:13:50', 0, 0),
(747, 'GA-052', 286, 'CADENA DE TRANSMISION', NULL, 52, 0, 1, '2023-06-01 01:13:50', 0, 0),
(748, 'GA-053', 286, 'CHUMACERA', NULL, 53, 0, 1, '2023-06-01 01:13:50', 0, 0),
(749, 'GA-054', 287, 'RODAMIENTO', NULL, 54, 0, 1, '2023-06-01 01:13:50', 0, 0),
(750, 'GA-055', 287, 'REDUCTOR', NULL, 55, 0, 1, '2023-06-01 01:13:50', 0, 0),
(751, 'GA-056', 287, 'CADENAS DE TRANSMISION', NULL, 56, 0, 1, '2023-06-01 01:13:50', 0, 0),
(752, 'GA-057', 288, 'RODAMIENTO', NULL, 57, 0, 1, '2023-06-01 01:13:50', 0, 0),
(753, 'GA-058', 289, 'RODAMIENTO', NULL, 58, 0, 1, '2023-06-01 01:13:50', 0, 0),
(754, 'GA-059', 289, 'REDUCTOR', NULL, 59, 0, 1, '2023-06-01 01:13:50', 0, 0),
(755, 'GA-060', 289, 'CADENAS DE TRANSMISION', NULL, 60, 0, 1, '2023-06-01 01:13:50', 0, 0),
(756, 'GA-061', 289, 'TENSOR DE CADENA', NULL, 61, 0, 1, '2023-06-01 01:13:50', 0, 0),
(757, 'GA-062', 289, 'COJINETE', NULL, 62, 0, 1, '2023-06-01 01:13:50', 0, 0),
(758, 'GA-063', 290, 'RODAMIENTO', NULL, 63, 0, 1, '2023-06-01 01:13:50', 0, 0),
(759, 'GA-064', 291, 'TENSOR DE CADENA', NULL, 64, 0, 1, '2023-06-01 01:13:50', 0, 0),
(760, 'GA-065', 291, 'CADENAS DE TRANSMISION', NULL, 65, 0, 1, '2023-06-01 01:13:50', 0, 0),
(761, 'GA-066', 291, 'RODAMIENTOS', NULL, 66, 0, 1, '2023-06-01 01:13:50', 0, 0),
(762, 'GA-067', 292, 'REDUCTOR', NULL, 67, 0, 1, '2023-06-01 01:13:50', 0, 0),
(763, 'GA-068', 292, 'CADENA DE TRANSMISION', NULL, 68, 0, 1, '2023-06-01 01:13:50', 0, 0),
(764, 'GA-069', 292, 'CHUMACERAS', NULL, 69, 0, 1, '2023-06-01 01:13:50', 0, 0),
(765, 'GA-070', 293, 'REDUCTOR', NULL, 70, 0, 1, '2023-06-01 01:13:50', 0, 0),
(766, 'GA-071', 293, 'ENGRANAJES', NULL, 71, 0, 1, '2023-06-01 01:13:50', 0, 0),
(767, 'GA-072', 293, 'COJINETES', NULL, 72, 0, 1, '2023-06-01 01:13:50', 0, 0),
(768, 'GA-073', 293, 'RODAMIENTO PRINCIPAL', NULL, 73, 0, 1, '2023-06-01 01:13:50', 0, 0),
(769, 'GA-074', 294, 'COJINETE INFERIOR', NULL, 74, 0, 1, '2023-06-01 01:13:50', 0, 0),
(770, 'GA-075', 294, 'CAJA DE ENGRANAJES', NULL, 75, 0, 1, '2023-06-01 01:13:50', 0, 0),
(771, 'GA-076', 294, 'COJINETE SUPERIOR', NULL, 76, 0, 1, '2023-06-01 01:13:50', 0, 0),
(772, 'GA-077', 295, 'DEPOSITO', NULL, 77, 0, 1, '2023-06-01 01:13:50', 0, 0),
(773, 'GA-078', 296, 'SEGUIDORES DE LEVA', NULL, 78, 0, 1, '2023-06-01 01:13:50', 0, 0),
(774, 'GA-079', 297, 'SEGUIDORES DE LEVA', NULL, 79, 0, 1, '2023-06-01 01:13:50', 0, 0),
(775, 'GA-080', 297, 'COJINETES', NULL, 80, 0, 1, '2023-06-01 01:13:50', 0, 0),
(776, 'GA-081', 297, 'GUIA', NULL, 81, 0, 1, '2023-06-01 01:13:50', 0, 0),
(777, 'GA-082', 297, 'CILINDROS', NULL, 82, 0, 1, '2023-06-01 01:13:50', 0, 0),
(778, 'GA-083', 297, 'CAJA DE ENGRANAJES', NULL, 83, 0, 1, '2023-06-01 01:13:50', 0, 0),
(779, 'GA-084', 298, 'CADENA DE TRANSMISION', NULL, 84, 0, 1, '2023-06-01 01:13:50', 0, 0),
(780, 'GA-085', 298, 'CAJA DE ENGRANAJES', NULL, 85, 0, 1, '2023-06-01 01:13:50', 0, 0),
(781, 'GA-086', 299, 'CAJA DE ENGRANAJES', NULL, 86, 0, 1, '2023-06-01 01:13:50', 0, 0),
(782, 'GA-087', 299, 'REDUCTOR', NULL, 87, 0, 1, '2023-06-01 01:13:50', 0, 0),
(783, 'GA-088', 299, 'CADENA DE TRANSMISION', NULL, 88, 0, 1, '2023-06-01 01:13:50', 0, 0),
(784, 'GA-089', 299, 'CHUMACERAS', NULL, 89, 0, 1, '2023-06-01 01:13:50', 0, 0),
(785, 'GA-090', 300, 'CHUMACERAS', NULL, 90, 0, 1, '2023-06-01 01:13:50', 0, 0),
(786, 'GA-091', 300, 'REDUCTORES', NULL, 91, 0, 1, '2023-06-01 01:13:50', 0, 0),
(787, 'GA-092', 300, 'CADENAS DE TRANSMISION', NULL, 92, 0, 1, '2023-06-01 01:13:50', 0, 0),
(788, 'GA-093', 301, 'CHUMACERAS', NULL, 93, 0, 1, '2023-06-01 01:13:50', 0, 0),
(789, 'GA-094', 301, 'REDUCTORES', NULL, 94, 0, 1, '2023-06-01 01:13:50', 0, 0),
(790, 'GA-095', 301, 'CADENAS DE TRANSMISION', NULL, 95, 0, 1, '2023-06-01 01:13:50', 0, 0),
(791, 'GA-096', 283, 'TENSOR DE CADENA', NULL, 96, 0, 1, '2023-06-01 08:02:38', 2, 0);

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
(1, 1, 23, 8, 3, 27, 20, 4, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(2, 2, 21, 11, 3, 7, 10, 2, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(3, 3, 23, 8, 3, 27, 20, 4, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(4, 4, 21, 11, 3, 7, 20, 4, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 140.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(5, 5, 21, 11, 3, 7, 15, 1, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(6, 6, 23, 8, 3, 27, 15, 3, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(7, 7, 23, 8, 3, 27, 10, 2, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(8, 8, 21, 11, 3, 7, 10, 2, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(10, 10, 16, 9, 5, 9, 15, 1, 3, 1917, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(11, 11, 23, 8, 5, 27, 20, 2, 2, 1930, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(12, 12, 21, 11, 3, 7, 10, 2, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(13, 13, 21, 11, 3, 7, 30, 2, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(14, 14, 23, 8, 3, 27, 10, 2, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(15, 15, 16, 9, 3, 9, 5, 1, 3, 1885, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(16, 16, 16, 9, 3, 9, 30, 6, 3, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.2, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(17, 17, 21, 11, 3, 7, 25, 5, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(18, 18, 23, 8, 3, 27, 130, 26, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(19, 19, 21, 8, 3, 27, 90, 18, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(20, 20, 23, 8, 12, 27, 10, 2, 2, 1945, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(21, 21, 16, 9, 3, 9, 15, 1, 3, 1885, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(22, 22, 21, 11, 3, 7, 20, 4, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 80.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(23, 23, 21, 11, 3, 7, 20, 2, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 70.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(24, 24, 22, 12, 3, 27, 15, 1, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(25, 25, 23, 8, 3, 27, 5, 1, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(26, 26, 23, 8, 3, 27, 10, 2, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(27, 27, 16, 9, 3, 9, 15, 1, 4, 1885, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 300.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(28, 28, 16, 9, 3, 9, 10, 2, 3, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(29, 29, 21, 11, 3, 7, 30, 2, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(30, 30, 23, 8, 3, 27, 80, 16, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(31, 31, 23, 8, 3, 27, 20, 4, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(32, 32, 23, 8, 3, 27, 40, 8, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(33, 33, 16, 9, 3, 9, 10, 2, 3, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(34, 34, 21, 11, 3, 7, 30, 2, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(35, 35, 23, 8, 3, 27, 10, 2, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(36, 36, 23, 8, 3, 23, 55, 11, 2, 1893, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(37, 37, 16, 9, 3, 9, 25, 3, 3, 1885, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(38, 38, 21, 11, 3, 7, 15, 1, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(39, 39, 23, 8, 3, 23, 5, 1, 2, 1893, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 14.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(40, 40, 21, 13, 3, 23, 5, 1, 2, 1895, 52, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 150.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(41, 41, 23, 8, 3, 27, 10, 2, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(42, 42, 16, 9, 3, 9, 5, 1, 3, 1885, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(43, 43, 21, 11, 3, 7, 5, 1, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(44, 44, 23, 8, 3, 23, 10, 2, 2, 1894, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(45, 45, 23, 8, 3, 23, 20, 2, 2, 1894, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(46, 46, 21, 8, 3, 23, 20, 4, 2, 1894, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(47, 48, 23, 8, 3, 23, 75, 15, 2, 1893, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 120.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(48, 49, 23, 8, 3, 23, 5, 1, 2, 1893, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(49, 50, 16, 9, 3, 9, 15, 1, 3, 1885, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(50, 51, 21, 11, 3, 7, 35, 5, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 150.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(51, 52, 21, 11, 3, 7, 15, 1, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(52, 53, 16, 9, 3, 9, 15, 1, 4, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(53, 54, 23, 8, 3, 23, 5, 1, 2, 1894, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(54, 55, 16, 9, 5, 9, 20, 2, 3, 1918, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(55, 56, 23, 8, 3, 23, 30, 6, 2, 1894, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(56, 57, 21, 11, 3, 7, 5, 1, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(57, 58, 23, 8, 3, 23, 10, 2, 2, 1893, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(58, 59, 23, 8, 3, 23, 20, 4, 2, 1893, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(59, 60, 16, 9, 5, 9, 5, 1, 4, 1918, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 400.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(60, 61, 21, 11, 3, 7, 5, 1, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(61, 62, 23, 8, 3, 23, 30, 6, 2, 1893, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(62, 63, 21, 11, 3, 7, 10, 4, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(63, 64, 21, 11, 3, 7, 10, 2, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(64, 65, 23, 8, 3, 23, 15, 3, 2, 1894, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(65, 66, 23, 8, 3, 23, 5, 1, 2, 1894, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(66, 67, 21, 11, 3, 7, 10, 2, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(67, 68, 21, 11, 3, 7, 10, 2, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(68, 69, 23, 8, 3, 23, 20, 2, 2, 1894, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(69, 70, 21, 11, 3, 7, 25, 3, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 60.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(70, 71, 21, 13, 3, 23, 25, 5, 2, 1894, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(71, 19, 21, 16, 3, 27, 5, 18, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(72, 20, 21, 16, 3, 27, 5, 2, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(73, 36, 21, 16, 3, 23, 5, 11, 2, 1893, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(74, 46, 21, 16, 3, 23, 5, 4, 2, 1894, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(75, 71, 21, 16, 3, 23, 5, 5, 2, 1894, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(76, 72, 23, 8, 3, 23, 80, 16, 2, 1893, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(77, 73, 23, 8, 3, 23, 40, 8, 2, 1893, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(78, 74, 23, 8, 3, 23, 40, 8, 2, 1893, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 64.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(79, 75, 23, 8, 3, 23, 15, 3, 2, 1893, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(80, 76, 21, 13, 3, 23, 15, 3, 2, 1893, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(81, 77, 16, 9, 3, 9, 5, 1, 4, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(82, 76, 21, 16, 3, 23, 5, 3, 2, 1893, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(83, 78, 23, 8, 3, 23, 20, 4, 2, 1893, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(84, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(86, 79, 21, 11, 3, 7, 30, 4, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(87, 80, 21, 11, 3, 7, 30, 2, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(88, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(89, 81, 23, 8, 12, 21, 60, 12, 2, 1944, 53, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.4, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(90, 82, 23, 8, 3, 21, 10, 2, 2, 1892, 53, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(91, 83, 21, 11, 3, 23, 50, 8, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 120.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(92, 84, 16, 9, 3, 9, 15, 1, 3, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(93, 85, 23, 8, 12, 21, 325, 65, 2, 1944, 53, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(94, 86, 23, 8, 12, 21, 10, 2, 2, 1944, 53, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 17.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(95, 87, 23, 8, 3, 23, 75, 15, 2, 1896, 57, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(96, 88, 23, 8, 3, 23, 300, 60, 2, 1896, 57, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 120.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(97, 89, 21, 9, 3, 7, 5, 2, 3, 1878, 55, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(98, 90, 21, 11, 3, 23, 5, 1, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(99, 91, 23, 8, 3, 21, 20, 4, 2, 1892, 53, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(100, 92, 21, 9, 3, 6, 5, 1, 4, 1872, 56, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(101, 93, 16, 9, 3, 9, 5, 1, 4, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(102, 94, 22, 12, 7, 21, 15, 1, 2, 1937, 53, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(103, 95, 23, 8, 3, 21, 10, 2, 2, 1892, 53, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(104, 96, 21, 9, 3, 6, 5, 1, 4, 1872, 56, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(105, 97, 23, 8, 3, 23, 80, 16, 2, 1896, 57, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 128.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(106, 98, 23, 8, 3, 23, 40, 8, 2, 1896, 57, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(107, 99, 23, 8, 3, 23, 40, 8, 2, 1896, 57, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 64.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(108, 100, 23, 8, 3, 21, 5, 1, 2, 1892, 53, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(109, 101, 23, 8, 3, 21, 40, 8, 2, 1892, 53, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(110, 101, 23, 16, 5, 0, 40, 8, 0, 264, 0, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(111, 102, 23, 8, 3, 21, 15, 1, 2, 1892, 53, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(112, 103, 23, 8, 3, 21, 20, 2, 2, 1892, 53, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(113, 104, 21, 11, 3, 23, 20, 2, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(114, 105, 21, 11, 3, 23, 15, 2, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(115, 106, 23, 8, 3, 21, 35, 5, 2, 1892, 53, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(116, 107, 23, 8, 3, 21, 15, 1, 2, 1892, 53, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(117, 108, 21, 11, 3, 23, 25, 3, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(118, 81, 23, 16, 5, 0, 60, 12, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(119, 109, 16, 9, 5, 9, 25, 5, 3, 1918, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(120, 110, 21, 11, 3, 23, 30, 6, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 300.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(121, 111, 23, 8, 3, 23, 25, 5, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(122, 112, 22, 12, 8, 23, 105, 7, 2, 1940, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1000.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(123, 113, 23, 8, 3, 23, 80, 16, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 400.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(124, 114, 16, 9, 5, 9, 10, 2, 3, 1918, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(125, 115, 23, 8, 3, 23, 75, 15, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(126, 116, 23, 8, 3, 23, 10, 2, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(127, 117, 21, 11, 3, 23, 30, 6, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 300.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(128, 118, 23, 8, 3, 23, 40, 8, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(129, 119, 21, 11, 3, 23, 10, 2, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(130, 120, 21, 11, 3, 23, 10, 2, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(131, 121, 23, 8, 3, 23, 5, 1, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(132, 122, 21, 13, 3, 23, 20, 4, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(133, 123, 16, 9, 3, 9, 5, 1, 4, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 800.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(134, 124, 23, 8, 3, 23, 10, 2, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(135, 125, 16, 9, 3, 9, 5, 1, 3, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(136, 126, 21, 9, 3, 6, 5, 1, 4, 1872, 56, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(138, 128, 23, 8, 3, 23, 10, 2, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(139, 129, 23, 8, 3, 23, 10, 2, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(140, 130, 23, 8, 3, 23, 10, 2, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(141, 131, 12, 9, 3, 8, 45, 7, 1, 1881, 54, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(142, 132, 12, 9, 3, 8, 5, 1, 1, 1882, 55, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(143, 133, 12, 9, 3, 8, 5, 1, 1, 1881, 54, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(144, 134, 23, 8, 3, 23, 30, 6, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(145, 135, 23, 8, 3, 23, 10, 2, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(146, 136, 23, 8, 3, 23, 10, 2, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(147, 137, 23, 8, 3, 23, 20, 4, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(148, 138, 16, 9, 3, 9, 5, 1, 4, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 800.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(149, 139, 21, 11, 3, 23, 5, 1, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(150, 140, 16, 9, 5, 9, 5, 1, 4, 1918, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 800.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(151, 141, 21, 11, 3, 23, 5, 1, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(152, 142, 23, 8, 3, 23, 20, 4, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(153, 143, 16, 9, 3, 9, 5, 1, 3, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(154, 144, 21, 11, 3, 23, 5, 1, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(155, 145, 23, 8, 3, 23, 20, 4, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(156, 146, 16, 9, 3, 9, 5, 1, 3, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(157, 147, 22, 12, 8, 23, 15, 1, 2, 1940, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 42.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(158, 148, 23, 8, 3, 23, 10, 2, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(159, 149, 23, 8, 3, 23, 20, 4, 2, 1897, 58, '0', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(160, 150, 23, 8, 3, 23, 10, 2, 2, 1896, 57, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(161, 151, 16, 9, 3, 9, 15, 1, 4, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(162, 152, 16, 9, 3, 9, 15, 1, 3, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(163, 153, 21, 11, 3, 23, 15, 1, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(164, 154, 23, 8, 3, 23, 10, 2, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(165, 155, 21, 9, 3, 6, 5, 1, 4, 1872, 56, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(166, 156, 16, 9, 3, 9, 5, 1, 3, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(167, 157, 21, 11, 3, 23, 15, 1, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(168, 158, 23, 8, 3, 23, 20, 4, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(169, 159, 16, 9, 5, 9, 15, 3, 3, 1918, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(170, 160, 23, 8, 3, 23, 60, 12, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(171, 161, 23, 8, 3, 23, 25, 5, 2, 1896, 57, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 7.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(172, 162, 21, 9, 3, 6, 5, 1, 4, 1872, 56, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(173, 163, 23, 8, 3, 23, 20, 4, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(174, 164, 16, 9, 5, 9, 5, 1, 4, 1918, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(175, 165, 23, 8, 3, 23, 20, 4, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(176, 166, 21, 11, 3, 23, 10, 2, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(177, 167, 23, 8, 3, 23, 50, 10, 2, 1896, 57, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(178, 168, 21, 9, 3, 6, 5, 1, 4, 1872, 56, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(179, 169, 16, 9, 3, 9, 5, 1, 4, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 120.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(180, 170, 23, 8, 3, 23, 20, 4, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(181, 171, 16, 9, 3, 9, 15, 1, 3, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(182, 172, 16, 9, 3, 9, 15, 1, 3, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(183, 173, 23, 8, 3, 23, 35, 7, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 14.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(184, 173, 23, 16, 5, 0, 35, 7, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(185, 167, 23, 16, 5, 0, 50, 10, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(186, 174, 23, 8, 3, 23, 10, 2, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(187, 175, 23, 8, 3, 23, 10, 2, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(188, 176, 21, 11, 3, 23, 5, 1, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(189, 177, 16, 9, 3, 9, 15, 1, 3, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(190, 178, 21, 11, 5, 23, 15, 1, 2, 1926, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(191, 179, 23, 8, 3, 23, 135, 27, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 54.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(192, 180, 16, 9, 3, 9, 10, 2, 3, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(193, 181, 21, 11, 3, 23, 30, 2, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(194, 182, 23, 8, 3, 23, 40, 8, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(195, 183, 16, 9, 3, 9, 15, 1, 3, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(196, 184, 16, 9, 3, 9, 15, 1, 3, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(197, 185, 23, 8, 3, 23, 35, 7, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 14.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(198, 186, 23, 8, 3, 23, 20, 2, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(199, 187, 21, 11, 3, 23, 15, 1, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(200, 188, 16, 9, 3, 9, 5, 1, 3, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(201, 189, 21, 11, 3, 23, 15, 1, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(202, 190, 23, 8, 3, 23, 135, 27, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 54.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(203, 191, 16, 9, 5, 9, 10, 2, 3, 1918, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(204, 192, 21, 11, 3, 23, 35, 3, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 60.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(205, 193, 23, 8, 3, 23, 40, 8, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(206, 194, 21, 9, 3, 6, 5, 1, 4, 1872, 56, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 300.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(207, 185, 23, 16, 5, 0, 35, 7, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(208, 195, 23, 8, 3, 23, 25, 5, 2, 1896, 57, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 7.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(209, 196, 21, 9, 3, 6, 5, 1, 4, 1872, 56, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 100.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(210, 197, 23, 8, 3, 23, 20, 4, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 4.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(211, 198, 16, 9, 5, 9, 5, 1, 4, 1918, 45, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 500.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(212, 199, 23, 8, 3, 23, 20, 4, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 8.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(213, 200, 21, 11, 3, 23, 10, 2, 2, 1897, 58, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 20.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(214, 201, 23, 8, 4, 23, 500, 100, 2, 1907, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(215, 202, 21, 11, 4, 23, 110, 22, 2, 1907, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 440.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(216, 203, 16, 9, 5, 9, 140, 28, 3, 1918, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 28.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(217, 204, 22, 12, 8, 23, 20, 4, 2, 1940, 58, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 800.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(218, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(219, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(220, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(221, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(222, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(223, 161, 23, 16, 5, 0, 25, 5, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(224, 195, 23, 16, 5, 0, 25, 5, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(225, 131, 12, 10, 7, 8, 35, 1, 4, 1932, 54, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(226, 132, 12, 10, 7, 8, 5, 1, 4, 1933, 55, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(227, 133, 12, 10, 7, 8, 5, 1, 4, 1932, 54, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(228, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(229, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(230, 205, 12, 9, 3, 8, 5, 1, 3, 1883, 59, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(231, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(232, 206, 16, 9, 5, 9, 15, 3, 3, 1918, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(233, 207, 21, 11, 3, 7, 15, 4, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 80.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(234, 208, 23, 8, 3, 23, 70, 16, 2, 1894, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(235, 209, 23, 8, 3, 23, 20, 4, 2, 1894, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 52.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(236, 210, 23, 8, 3, 23, 75, 6, 2, 1894, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(237, 211, 23, 8, 3, 23, 5, 1, 2, 1894, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(238, 212, 16, 9, 3, 9, 5, 1, 4, 1885, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 300.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(239, 213, 16, 9, 3, 9, 5, 1, 3, 1885, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL);
INSERT INTO `mec_met` (`id_mec_met`, `id_mecanismos`, `id_metodos`, `id_tareas`, `id_frecuencias`, `id_aplicacion`, `minutos_ejecucion`, `puntos`, `id_unidad_cant`, `id_simbologia`, `cod_lubricante`, `observaciones`, `ultima_fecha_ejec`, `proxima_fecha_ejec`, `horas_acum_ult_prog`, `horas_acum_prox_prog`, `indnivel`, `indnivel_Diametro`, `indnivel_Longitud`, `tuboventeo`, `valvuladrenaje`, `rotulolubaceite`, `indtemp`, `valvulatomamuestra`, `valvulafiltracionaceite`, `grasera`, `tipograsera`, `protectorplastico`, `rotulolubgrasa`, `tapondrenaje`, `cantidad`, `fecha_registro`, `id_usuario`, `id_migracion`, `dias_ult`, `dias_prox`, `id_simbologia2`, `rotulo`, `id_tareas_alto_riesgo`, `ejecutar_en_parada`, `id_procedimiento`) VALUES
(240, 214, 16, 9, 5, 9, 50, 10, 3, 1918, 45, '1 L c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(241, 215, 23, 8, 3, 23, 260, 52, 2, 1894, 48, '1 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 52.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(242, 216, 21, 11, 3, 7, 70, 14, 4, 1877, 50, '20 Ml c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 280.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(243, 217, 23, 8, 12, 27, 35, 7, 2, 1945, 47, '4 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 28.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(244, 218, 23, 8, 3, 27, 105, 21, 2, 1905, 47, '4 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 84.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(245, 219, 21, 9, 3, 25, 5, 1, 2, 1903, 62, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 120.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(246, 220, 23, 8, 3, 23, 75, 15, 2, 1894, 48, '4 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 60.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(247, 221, 23, 8, 3, 27, 10, 2, 2, 1905, 47, '8 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(248, 223, 23, 8, 3, 27, 10, 2, 2, 1905, 47, '8 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(249, 224, 23, 8, 3, 27, 10, 2, 2, 1905, 47, '1 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(250, 225, 16, 9, 3, 9, 5, 1, 3, 1887, 49, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(251, 226, 23, 8, 12, 27, 5, 1, 2, 1945, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.4, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(252, 227, 23, 8, 3, 27, 5, 1, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(253, 228, 16, 9, 3, 9, 15, 1, 3, 1885, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(254, 229, 16, 9, 5, 9, 15, 1, 4, 1917, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(255, 230, 21, 11, 3, 7, 90, 12, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 240.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(256, 231, 21, 11, 3, 7, 30, 2, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(257, 232, 21, 11, 3, 7, 10, 4, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(258, 233, 16, 9, 5, 9, 20, 4, 3, 1918, 45, '1 L c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(259, 234, 21, 11, 3, 7, 90, 6, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 120.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(260, 235, 23, 8, 3, 27, 100, 20, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(261, 236, 16, 9, 3, 9, 15, 1, 3, 1885, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(262, 237, 21, 11, 3, 7, 85, 9, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 350.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(263, 238, 21, 11, 3, 7, 30, 4, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(264, 239, 23, 8, 3, 27, 60, 8, 2, 1905, 47, '1 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(265, 240, 21, 11, 3, 7, 10, 2, 4, 1877, 50, '20 Ml c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(266, 241, 21, 11, 3, 7, 15, 1, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(267, 242, 21, 11, 3, 7, 10, 2, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(268, 243, 23, 8, 3, 17, 45, 7, 2, 1890, 61, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 7.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(269, 244, 23, 8, 3, 27, 10, 2, 2, 1905, 47, '1 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(270, 245, 16, 9, 5, 9, 10, 2, 3, 1918, 45, '1 L c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(271, 246, 21, 11, 3, 7, 30, 2, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(272, 247, 23, 8, 3, 27, 30, 6, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(273, 248, 23, 8, 3, 27, 25, 5, 2, 1905, 47, '2 gr c/U', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(274, 249, 23, 8, 3, 27, 120, 24, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 48.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(275, 250, 16, 9, 3, 9, 15, 1, 4, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 300.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(276, 251, 16, 9, 3, 9, 5, 1, 3, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(277, 252, 23, 8, 3, 27, 15, 3, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(278, 253, 16, 9, 3, 9, 15, 1, 3, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(279, 254, 21, 11, 3, 7, 5, 1, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(280, 255, 23, 8, 3, 23, 30, 6, 2, 1894, 48, '2 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(281, 256, 21, 11, 3, 7, 5, 1, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(282, 257, 16, 9, 5, 9, 10, 2, 4, 1918, 45, '300 Ml c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 600.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(283, 258, 23, 8, 3, 23, 60, 12, 2, 1894, 48, '1 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(284, 259, 16, 9, 5, 9, 15, 3, 3, 1918, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(285, 260, 23, 8, 3, 23, 40, 8, 2, 1894, 48, '1 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(286, 261, 23, 8, 3, 27, 10, 2, 2, 1905, 47, '1 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(287, 262, 16, 9, 3, 9, 15, 1, 3, 1885, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(288, 263, 16, 9, 3, 9, 5, 1, 3, 1885, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(289, 264, 23, 8, 3, 27, 30, 6, 2, 1905, 47, '8 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 64.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(290, 265, 21, 11, 3, 7, 5, 1, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(291, 266, 23, 8, 3, 27, 10, 2, 2, 1905, 47, '1 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(292, 267, 16, 9, 3, 9, 5, 1, 3, 1885, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(293, 268, 21, 11, 3, 7, 5, 1, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(294, 269, 23, 8, 3, 27, 160, 32, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 65.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(295, 270, 16, 9, 5, 9, 10, 2, 3, 1918, 45, '1L c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(296, 271, 21, 11, 3, 7, 25, 3, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 60.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(297, 272, 23, 8, 3, 27, 50, 10, 2, 1905, 47, '1 r c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(298, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(299, 248, 23, 16, 5, 27, 25, 5, 0, 1930, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(300, 217, 23, 16, 5, 27, 35, 7, 0, 1930, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(301, 218, 23, 16, 5, 27, 105, 21, 0, 1930, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(302, 239, 23, 16, 5, 27, 40, 8, 0, 1930, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(303, 243, 23, 16, 5, 17, 45, 7, 0, 1923, 61, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(304, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(305, 47, 22, 12, 7, 26, 15, 1, 2, 1939, 60, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(306, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(307, 273, 23, 8, 3, 17, 5, 1, 2, 1890, 61, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(308, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(309, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(310, 274, 23, 8, 3, 27, 5, 1, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(311, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(312, 275, 16, 9, 5, 9, 25, 5, 3, 1917, 44, '3 L c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(313, 276, 21, 11, 3, 7, 35, 7, 4, 1877, 50, '50 Ml c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 350.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(314, 277, 21, 11, 3, 7, 50, 10, 4, 1877, 50, '20 Ml c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(315, 278, 23, 8, 3, 23, 25, 5, 2, 1894, 48, '2 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(316, 279, 23, 8, 3, 19, 140, 28, 2, 1891, 68, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 224.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(317, 280, 16, 9, 3, 9, 5, 1, 4, 1886, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(318, 281, 21, 11, 3, 7, 5, 1, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(319, 282, 23, 8, 3, 23, 35, 7, 2, 1894, 48, '2 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 14.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(320, 283, 16, 9, 5, 9, 15, 1, 4, 1918, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 300.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(321, 284, 21, 11, 3, 7, 15, 3, 4, 1877, 50, '50 Ml cadenas largas\r\n20Ml cadena corta', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 120.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(322, 285, 16, 9, 5, 9, 5, 1, 4, 1917, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(323, 286, 23, 8, 3, 23, 10, 2, 2, 1894, 48, '1 gr c/p', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(324, 287, 23, 8, 3, 23, 25, 5, 2, 1894, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(325, 288, 23, 8, 3, 23, 5, 1, 2, 1894, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(326, 289, 23, 8, 3, 23, 10, 2, 2, 1894, 48, '8 gr c/p', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(327, 290, 23, 8, 3, 23, 5, 1, 2, 1894, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(328, 291, 16, 9, 5, 9, 5, 1, 3, 1917, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(329, 292, 23, 8, 3, 23, 25, 5, 2, 1894, 48, '2 gr c/p', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(330, 293, 21, 11, 3, 7, 20, 4, 4, 1877, 50, '20 Ml c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 80.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(331, 294, 23, 8, 3, 23, 10, 2, 2, 1894, 48, '1 gr c/p', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(332, 295, 23, 8, 3, 23, 10, 2, 2, 1894, 48, '8 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(333, 296, 23, 8, 3, 23, 5, 1, 2, 1894, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(334, 297, 21, 11, 3, 7, 10, 2, 4, 1877, 50, '20 Ml c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(335, 298, 23, 8, 3, 23, 10, 2, 2, 1894, 48, '2 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(336, 299, 23, 8, 3, 23, 10, 2, 2, 1894, 48, '1 gr c/p', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(337, 300, 16, 9, 5, 9, 15, 1, 4, 1918, 45, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 300.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(338, 301, 21, 11, 3, 7, 15, 3, 4, 1877, 50, '50 Ml cadena larga\r\n20 Ml cadenas cortas', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 90.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(339, 302, 23, 8, 3, 23, 5, 1, 2, 1894, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(340, 303, 23, 8, 3, 23, 10, 2, 2, 1894, 48, '2 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(341, 304, 21, 9, 3, 6, 5, 1, 4, 1872, 56, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 150.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(342, 305, 16, 9, 5, 9, 15, 3, 3, 1917, 44, '1 L c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(343, 306, 23, 8, 3, 23, 60, 12, 2, 1894, 48, '1 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(344, 307, 21, 11, 3, 7, 15, 3, 4, 1877, 50, '20 Ml c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 60.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(345, 308, 21, 9, 3, 6, 5, 1, 4, 1872, 56, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 150.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(346, 309, 21, 9, 3, 6, 5, 1, 4, 1872, 56, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 150.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(347, 310, 23, 8, 3, 23, 20, 4, 2, 1894, 48, '2 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(348, 311, 16, 9, 5, 9, 10, 2, 3, 1917, 44, '1 L c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(349, 312, 16, 9, 5, 9, 5, 1, 4, 1917, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 400.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(350, 313, 21, 11, 3, 7, 5, 1, 4, 1877, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(351, 314, 23, 8, 3, 23, 40, 8, 2, 1894, 48, '1 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(352, 315, 16, 9, 5, 9, 5, 1, 4, 1917, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 700.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(353, 316, 23, 8, 3, 23, 20, 4, 2, 1894, 48, '1 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(354, 317, 23, 8, 3, 23, 10, 2, 2, 1893, 46, '2 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(355, 318, 23, 8, 3, 23, 10, 2, 2, 1893, 46, '8 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(356, 319, 12, 9, 3, 6, 5, 1, 3, 1872, 56, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 75.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(357, 319, 12, 10, 7, 6, 5, 1, 4, 1931, 56, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(358, 292, 23, 16, 5, 23, 25, 5, 0, 1924, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(359, 287, 23, 16, 5, 23, 25, 5, 0, 1924, 48, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(360, 320, 16, 9, 3, 9, 5, 1, 3, 1885, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(361, 321, 23, 8, 3, 23, 5, 1, 2, 1893, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(362, 322, 23, 8, 3, 23, 20, 4, 2, 1893, 46, '2 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(363, 323, 23, 8, 3, 23, 5, 1, 2, 1893, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(364, 324, 16, 9, 5, 9, 10, 2, 3, 1916, 42, '1 L c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(365, 325, 23, 8, 3, 23, 20, 4, 2, 1893, 46, '2 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(366, 326, 16, 9, 5, 9, 10, 2, 3, 1916, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(367, 327, 23, 8, 3, 23, 20, 4, 2, 1893, 46, '8 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(368, 328, 23, 8, 3, 23, 20, 4, 2, 1893, 46, '8 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(369, 329, 16, 9, 3, 9, 5, 1, 3, 1884, 42, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(370, 330, 23, 8, 3, 23, 5, 1, 2, 1893, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(371, 331, 23, 8, 3, 23, 20, 4, 2, 1893, 46, '2 gr c/p', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(372, 332, 16, 9, 5, 9, 10, 2, 3, 1916, 42, '3.5 L c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 7.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(373, 333, 23, 8, 3, 23, 10, 2, 2, 1893, 46, '8 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(374, 334, 23, 8, 3, 23, 5, 1, 2, 1893, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(375, 335, 23, 8, 3, 23, 5, 1, 2, 1893, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(376, 336, 23, 8, 3, 23, 5, 1, 2, 1893, 46, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(377, 337, 23, 8, 3, 23, 10, 2, 2, 1898, 64, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(378, 338, 21, 9, 3, 7, 5, 0, 3, 1880, 67, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(379, 339, 16, 9, 3, 9, 15, 3, 3, 1888, 63, '1 L c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(380, 340, 12, 9, 3, 6, 5, 1, 3, 1873, 65, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(381, 338, 21, 16, 5, 7, 15, 0, 0, 1913, 67, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(382, 341, 23, 8, 3, 23, 55, 11, 2, 1898, 64, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 11.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(383, 342, 21, 9, 3, 7, 5, 0, 3, 1879, 66, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(384, 343, 23, 8, 3, 23, 10, 2, 2, 1898, 64, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(385, 344, 23, 8, 3, 23, 15, 3, 2, 1898, 64, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(386, 345, 23, 4, 3, 7, 20, 4, 4, 1880, 67, '20 Ml c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 80.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(387, 346, 21, 9, 3, 7, 5, 0, 3, 1879, 66, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(388, 347, 16, 9, 5, 9, 5, 1, 3, 1919, 67, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(389, 346, 21, 16, 5, 7, 5, 0, 0, 1912, 66, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(390, 348, 21, 9, 3, 7, 5, 0, 3, 1879, 66, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(391, 348, 21, 16, 5, 7, 15, 0, 0, 1912, 66, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(392, 349, 21, 9, 3, 7, 5, 0, 3, 1879, 66, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(393, 349, 21, 16, 5, 7, 15, 0, 0, 1912, 66, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(394, 350, 16, 9, 3, 9, 10, 2, 3, 1888, 63, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(395, 351, 21, 9, 3, 7, 5, 0, 3, 1880, 67, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(396, 351, 21, 16, 5, 7, 15, 0, 0, 1913, 67, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(397, 352, 23, 8, 3, 23, 10, 2, 2, 1898, 64, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(398, 353, 23, 8, 3, 27, 15, 3, 2, 1905, 47, '1 gr c/u', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(399, 354, 23, 8, 3, 27, 40, 8, 2, 1905, 47, '1 gr c/p', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(400, 355, 23, 8, 3, 27, 10, 2, 2, 1905, 47, '2 gr c/p', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(401, 356, 23, 8, 3, 27, 10, 2, 2, 1905, 47, '2 gr c/p', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(402, 357, 23, 8, 3, 27, 5, 1, 2, 1905, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(403, 358, 23, 8, 3, 27, 15, 3, 2, 1905, 47, '1 gr c/p', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(404, 359, 23, 8, 3, 27, 20, 4, 2, 1905, 47, '1 gr c/p', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(405, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(406, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(407, 342, 21, 16, 5, 7, 15, 0, 0, 1912, 66, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(408, 360, 23, 8, 3, 23, 25, 3, 2, 1898, 64, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(409, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(410, 9, 21, 9, 3, 6, 5, 1, 4, 1872, 56, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 150.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(411, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(413, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(414, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(415, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(416, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(417, 362, 23, 8, 4, 23, 5, 2, 2, 1909, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(418, 363, 23, 8, 4, 23, 5, 2, 2, 1909, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(419, 364, 16, 9, 5, 9, 5, 1, 3, 1920, 69, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(420, 365, 21, 11, 4, 7, 5, 1, 4, 1906, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(421, 366, 23, 8, 4, 23, 5, 2, 2, 1909, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(422, 367, 23, 8, 4, 23, 5, 2, 2, 1909, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(423, 368, 21, 11, 4, 7, 5, 1, 4, 1906, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(424, 369, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(425, 370, 23, 8, 4, 23, 5, 2, 2, 1909, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(426, 371, 23, 8, 4, 23, 5, 2, 2, 1909, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(427, 372, 21, 11, 4, 7, 5, 1, 4, 1906, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(428, 373, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(429, 374, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(430, 375, 21, 11, 4, 7, 5, 1, 4, 1906, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(431, 376, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(432, 377, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(433, 378, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(434, 379, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(435, 380, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(436, 381, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(437, 382, 23, 8, 5, 23, 20, 14, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(438, 383, 23, 8, 5, 23, 20, 14, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(439, 384, 16, 9, 5, 9, 5, 1, 3, 1920, 69, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(440, 385, 16, 9, 5, 9, 10, 1, 1, 1920, 69, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(441, 385, 16, 10, 7, 9, 10, 1, 4, 1934, 69, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(442, 386, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(443, 387, 23, 8, 5, 23, 10, 3, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(444, 388, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(445, 389, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(446, 390, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(447, 391, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(448, 392, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(449, 393, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '0', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(450, 394, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(451, 395, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(452, 396, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(453, 397, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(454, 398, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(455, 399, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(456, 400, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(457, 401, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(458, 402, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(459, 403, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(460, 404, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(461, 405, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(462, 406, 16, 9, 5, 9, 5, 1, 3, 1920, 69, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(463, 407, 23, 8, 5, 25, 15, 6, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(464, 408, 16, 9, 5, 9, 5, 1, 3, 1920, 69, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(465, 409, 23, 8, 5, 25, 15, 5, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(466, 410, 16, 9, 5, 9, 5, 1, 3, 1920, 69, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(467, 411, 21, 11, 5, 7, 5, 2, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(468, 412, 21, 11, 5, 7, 5, 2, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(469, 413, 21, 13, 5, 25, 8, 2, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(470, 414, 16, 9, 5, 9, 15, 3, 1, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(471, 415, 21, 11, 4, 7, 30, 6, 4, 1906, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 600.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(472, 416, 23, 8, 5, 25, 15, 6, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(473, 417, 23, 8, 5, 25, 8, 5, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 33.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL);
INSERT INTO `mec_met` (`id_mec_met`, `id_mecanismos`, `id_metodos`, `id_tareas`, `id_frecuencias`, `id_aplicacion`, `minutos_ejecucion`, `puntos`, `id_unidad_cant`, `id_simbologia`, `cod_lubricante`, `observaciones`, `ultima_fecha_ejec`, `proxima_fecha_ejec`, `horas_acum_ult_prog`, `horas_acum_prox_prog`, `indnivel`, `indnivel_Diametro`, `indnivel_Longitud`, `tuboventeo`, `valvuladrenaje`, `rotulolubaceite`, `indtemp`, `valvulatomamuestra`, `valvulafiltracionaceite`, `grasera`, `tipograsera`, `protectorplastico`, `rotulolubgrasa`, `tapondrenaje`, `cantidad`, `fecha_registro`, `id_usuario`, `id_migracion`, `dias_ult`, `dias_prox`, `id_simbologia2`, `rotulo`, `id_tareas_alto_riesgo`, `ejecutar_en_parada`, `id_procedimiento`) VALUES
(474, 418, 23, 8, 5, 25, 5, 3, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(475, 419, 23, 8, 5, 25, 5, 3, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(476, 420, 23, 8, 5, 25, 5, 2, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 17.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(477, 421, 23, 8, 5, 25, 5, 3, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(478, 422, 23, 8, 5, 25, 5, 4, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(479, 423, 23, 8, 5, 25, 8, 8, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(480, 424, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(481, 425, 23, 8, 5, 25, 7, 7, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 34.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(482, 426, 23, 8, 5, 25, 5, 4, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 21.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(483, 427, 23, 8, 5, 25, 5, 3, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 19.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(484, 428, 23, 8, 5, 25, 5, 4, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 34.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(485, 429, 23, 8, 5, 25, 5, 3, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 34.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(486, 430, 23, 8, 5, 25, 5, 10, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 36.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(487, 431, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(488, 432, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(489, 433, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(490, 434, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 60.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(491, 435, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(492, 436, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(493, 437, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(494, 438, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 60.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(495, 439, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(496, 440, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(497, 441, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(498, 442, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 60.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(499, 443, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(500, 444, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(501, 445, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(502, 446, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 60.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(503, 447, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(504, 448, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(505, 449, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 60.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(506, 450, 16, 9, 5, 9, 5, 1, 4, 1920, 69, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(507, 451, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(508, 452, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(509, 453, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(510, 454, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(511, 455, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(512, 456, 16, 9, 5, 9, 5, 1, 4, 1920, 69, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(513, 457, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(514, 458, 16, 9, 5, 9, 5, 1, 3, 1922, 79, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(515, 459, 21, 13, 3, 23, 20, 5, 2, 1900, 73, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 300.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(516, 460, 23, 8, 3, 23, 5, 2, 2, 1901, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(517, 461, 16, 9, 5, 9, 5, 1, 4, 1920, 69, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(518, 462, 23, 8, 3, 23, 10, 11, 2, 1901, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 110.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(519, 463, 23, 8, 3, 23, 45, 75, 2, 1899, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 150.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(520, 464, 23, 8, 3, 23, 30, 65, 2, 1901, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 65.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(521, 465, 21, 11, 3, 6, 20, 65, 4, 1874, 76, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 650.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(522, 466, 21, 9, 5, 6, 5, 1, 4, 1911, 76, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(523, 467, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(524, 468, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(525, 469, 21, 11, 4, 7, 5, 1, 4, 1906, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(526, 470, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(527, 471, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(528, 472, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(529, 473, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(530, 474, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(531, 475, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(532, 476, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(533, 477, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(534, 478, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(535, 479, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(536, 480, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(537, 481, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(538, 482, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(539, 483, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(540, 484, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(541, 485, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(542, 486, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(543, 487, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(544, 488, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(545, 489, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(546, 490, 23, 8, 5, 23, 15, 6, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(547, 491, 16, 9, 5, 9, 5, 1, 3, 1920, 69, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(548, 492, 21, 4, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(549, 493, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(550, 494, 23, 8, 5, 23, 20, 11, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(551, 495, 23, 8, 5, 23, 20, 11, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(552, 496, 16, 9, 5, 9, 5, 1, 3, 1920, 69, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(553, 497, 21, 11, 4, 7, 5, 1, 4, 1906, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(554, 498, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(555, 499, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(556, 500, 16, 9, 5, 9, 5, 1, 3, 1920, 69, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(557, 501, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(558, 502, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(559, 503, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(560, 504, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(561, 505, 16, 9, 5, 9, 5, 1, 3, 1920, 69, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(562, 506, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(563, 507, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(564, 509, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(565, 510, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(566, 511, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(567, 512, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(568, 513, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(569, 514, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(570, 515, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(571, 516, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(572, 517, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(573, 518, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(574, 519, 23, 8, 5, 23, 10, 4, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(575, 520, 23, 8, 5, 23, 5, 4, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(576, 521, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(577, 522, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(578, 523, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(579, 524, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(580, 525, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(581, 526, 23, 8, 5, 23, 5, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(582, 527, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(583, 528, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(584, 529, 23, 8, 5, 23, 40, 8, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(585, 530, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(586, 531, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(587, 532, 23, 8, 5, 23, 10, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(589, 533, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(590, 534, 21, 11, 5, 7, 125, 25, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(591, 535, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(593, 536, 23, 8, 5, 23, 10, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(594, 537, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(595, 538, 23, 8, 5, 23, 10, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 44.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(596, 539, 23, 8, 5, 23, 10, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(597, 540, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(598, 541, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(599, 542, 23, 8, 5, 23, 10, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 44.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(600, 543, 23, 8, 5, 23, 10, 2, 2, 1928, 78, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(601, 544, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(602, 545, 16, 9, 5, 9, 5, 1, 3, 1920, 69, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(603, 547, 23, 8, 5, 25, 5, 2, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(604, 549, 23, 8, 5, 25, 10, 2, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(605, 550, 23, 8, 3, 25, 20, 4, 2, 1904, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(606, 551, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(607, 552, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(608, 553, 23, 8, 3, 23, 25, 5, 2, 1899, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(609, 554, 21, 9, 5, 6, 5, 1, 4, 1911, 76, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(610, 555, 16, 9, 5, 9, 5, 1, 3, 1920, 69, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(611, 556, 21, 11, 5, 7, 5, 1, 4, 1914, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(612, 557, 23, 8, 4, 23, 20, 4, 2, 1908, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(613, 558, 21, 9, 5, 6, 5, 1, 4, 1911, 76, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(614, 559, 23, 8, 3, 23, 20, 4, 2, 1899, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(615, 560, 21, 13, 5, 23, 10, 2, 2, 1927, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(616, 561, 21, 11, 4, 7, 5, 1, 4, 1906, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(617, 562, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(618, 563, 23, 8, 5, 23, 10, 2, 2, 1927, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(619, 564, 23, 8, 5, 23, 10, 2, 2, 1927, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(620, 565, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(621, 566, 23, 8, 5, 23, 10, 2, 2, 1927, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(622, 567, 23, 8, 5, 23, 10, 2, 2, 1927, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(623, 568, 16, 9, 5, 9, 5, 1, 3, 1921, 71, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(624, 569, 21, 11, 4, 7, 5, 1, 4, 1906, 77, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(625, 570, 23, 8, 5, 23, 10, 2, 2, 1927, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(626, 571, 23, 8, 5, 23, 10, 2, 2, 1927, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(627, 572, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(628, 573, 23, 8, 5, 23, 10, 2, 2, 1927, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(629, 574, 23, 8, 5, 23, 10, 2, 2, 1927, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(630, 575, 23, 8, 5, 23, 25, 5, 2, 1927, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(631, 576, 23, 8, 5, 23, 25, 5, 2, 1927, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(632, 577, 21, 9, 5, 6, 5, 1, 4, 1911, 76, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(633, 578, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(634, 579, 23, 8, 5, 23, 10, 2, 2, 1927, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(635, 580, 23, 8, 5, 23, 50, 10, 2, 1927, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(636, 581, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(637, 582, 23, 8, 5, 23, 10, 2, 2, 1927, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(638, 583, 21, 9, 5, 6, 5, 1, 4, 1911, 76, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(639, 584, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(640, 585, 23, 8, 5, 23, 10, 2, 2, 1927, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(641, 586, 23, 8, 5, 23, 10, 2, 2, 1927, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(642, 587, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(643, 588, 23, 8, 5, 23, 10, 2, 2, 1927, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(644, 589, 23, 8, 5, 23, 10, 2, 2, 1927, 72, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(645, 590, 23, 8, 5, 25, 10, 2, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(646, 591, 23, 8, 5, 25, 10, 2, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(647, 592, 23, 8, 5, 25, 10, 2, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(648, 593, 23, 8, 5, 25, 10, 2, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(649, 594, 23, 8, 5, 25, 10, 2, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(650, 595, 23, 8, 5, 25, 10, 2, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(651, 596, 23, 8, 5, 25, 10, 2, 2, 1929, 75, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(652, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(653, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(654, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(655, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(656, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(657, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(658, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(659, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(660, 597, 16, 9, 5, 8, 5, 1, 1, 1915, 54, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(661, 598, 21, 9, 5, 8, 5, 1, 1, 1915, 54, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(662, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(663, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(664, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(665, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(666, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(667, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(668, 599, 12, 4, 7, 26, 1, 1, 7, 1938, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(669, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(670, 600, 12, 4, 9, 9, 1, 1, 3, 1941, 44, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(671, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(672, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(768, 696, 21, 11, 3, 23, 15, 3, 4, 1902, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 60.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(769, 697, 21, 11, 3, 23, 5, 1, 4, 1902, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(770, 698, 23, 8, 5, 23, 30, 8, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(771, 699, 23, 8, 5, 23, 25, 9, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 18.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(772, 700, 23, 8, 5, 23, 5, 1, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(773, 701, 21, 11, 3, 23, 15, 1, 4, 1902, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(774, 702, 21, 11, 3, 23, 15, 2, 4, 1902, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(775, 703, 23, 8, 5, 23, 20, 8, 2, 1925, 57, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(776, 704, 23, 8, 5, 23, 50, 24, 2, 1925, 57, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(777, 705, 23, 8, 5, 23, 20, 8, 2, 1925, 57, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(778, 706, 21, 11, 3, 23, 5, 1, 4, 1902, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(779, 707, 23, 8, 5, 23, 20, 4, 2, 1925, 57, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(780, 708, 23, 8, 5, 23, 10, 3, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 39.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(781, 709, 23, 8, 5, 23, 30, 4, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(782, 710, 12, 9, 3, 8, 5, 1, 1, 1881, 54, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(783, 711, 23, 8, 7, 18, 10, 2, 2, 1936, 81, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(784, 712, 12, 9, 3, 8, 5, 1, 1, 1881, 54, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(785, 713, 23, 8, 7, 18, 10, 2, 2, 1936, 81, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(786, 714, 16, 9, 7, 9, 15, 1, 4, 1935, 85, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 700.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(787, 715, 23, 8, 5, 23, 30, 12, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(788, 716, 21, 11, 3, 23, 5, 2, 4, 1902, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(789, 717, 16, 9, 7, 9, 15, 1, 4, 1935, 85, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 700.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(790, 718, 21, 9, 3, 10, 5, 1, 4, 1889, 84, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(791, 719, 16, 9, 7, 9, 15, 1, 3, 1935, 85, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(792, 720, 16, 9, 7, 9, 15, 1, 1, 1935, 85, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(793, 721, 23, 8, 5, 23, 5, 1, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(794, 722, 23, 8, 5, 23, 70, 28, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 56.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(795, 723, 16, 9, 7, 9, 15, 1, 4, 1935, 85, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 700.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(796, 724, 21, 11, 3, 23, 5, 1, 4, 1902, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(797, 725, 23, 8, 4, 23, 10, 4, 2, 1907, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(798, 726, 16, 9, 7, 9, 30, 2, 3, 1935, 85, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(799, 727, 16, 9, 7, 9, 30, 2, 1, 1935, 85, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(800, 728, 23, 8, 5, 23, 70, 28, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 56.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(801, 729, 23, 8, 4, 23, 20, 8, 2, 1907, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(802, 730, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(803, 731, 21, 11, 3, 23, 5, 1, 4, 1902, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(804, 732, 16, 9, 7, 9, 15, 1, 4, 1935, 85, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 700.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(805, 733, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(806, 734, 21, 11, 3, 23, 5, 2, 4, 1902, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL);
INSERT INTO `mec_met` (`id_mec_met`, `id_mecanismos`, `id_metodos`, `id_tareas`, `id_frecuencias`, `id_aplicacion`, `minutos_ejecucion`, `puntos`, `id_unidad_cant`, `id_simbologia`, `cod_lubricante`, `observaciones`, `ultima_fecha_ejec`, `proxima_fecha_ejec`, `horas_acum_ult_prog`, `horas_acum_prox_prog`, `indnivel`, `indnivel_Diametro`, `indnivel_Longitud`, `tuboventeo`, `valvuladrenaje`, `rotulolubaceite`, `indtemp`, `valvulatomamuestra`, `valvulafiltracionaceite`, `grasera`, `tipograsera`, `protectorplastico`, `rotulolubgrasa`, `tapondrenaje`, `cantidad`, `fecha_registro`, `id_usuario`, `id_migracion`, `dias_ult`, `dias_prox`, `id_simbologia2`, `rotulo`, `id_tareas_alto_riesgo`, `ejecutar_en_parada`, `id_procedimiento`) VALUES
(807, 735, 23, 8, 5, 23, 20, 8, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(808, 736, 21, 9, 3, 6, 5, 1, 4, 1876, 86, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(809, 737, 16, 9, 7, 9, 15, 1, 3, 1935, 85, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(810, 738, 16, 9, 7, 9, 15, 1, 1, 1935, 85, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(811, 739, 21, 11, 4, 23, 5, 1, 4, 1910, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(812, 740, 23, 8, 5, 23, 20, 4, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(813, 741, 21, 11, 4, 23, 5, 2, 4, 1910, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(814, 742, 16, 9, 7, 9, 15, 1, 3, 1935, 85, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(815, 743, 21, 11, 4, 23, 20, 2, 4, 1910, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(816, 744, 23, 8, 5, 23, 20, 8, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(817, 745, 23, 8, 4, 23, 35, 4, 2, 1907, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(818, 746, 21, 11, 4, 23, 25, 5, 4, 1910, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(819, 747, 21, 11, 4, 23, 5, 1, 4, 1910, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(820, 748, 23, 8, 5, 23, 5, 1, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 13.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(821, 749, 23, 8, 5, 23, 30, 6, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 78.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(822, 750, 16, 9, 7, 9, 15, 1, 1, 1935, 85, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(823, 751, 21, 11, 4, 23, 40, 2, 4, 1910, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(824, 752, 23, 8, 5, 23, 5, 2, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 26.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(825, 753, 23, 8, 5, 23, 20, 8, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 104.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(826, 754, 16, 9, 7, 9, 15, 1, 1, 1935, 85, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(827, 755, 21, 11, 4, 23, 45, 3, 4, 1910, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 150.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(828, 756, 23, 8, 5, 23, 5, 1, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(829, 757, 23, 8, 5, 23, 10, 4, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(830, 758, 23, 8, 5, 23, 25, 10, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 130.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(831, 759, 23, 8, 5, 23, 10, 4, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(832, 760, 21, 11, 4, 23, 45, 3, 4, 1910, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 150.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(833, 761, 23, 8, 5, 23, 20, 7, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 28.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(834, 762, 16, 9, 7, 9, 15, 1, 4, 1935, 85, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 700.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(835, 763, 21, 11, 4, 23, 5, 1, 4, 1910, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(836, 764, 23, 8, 5, 23, 10, 4, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(837, 765, 16, 9, 7, 9, 15, 1, 3, 1935, 85, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(838, 766, 21, 11, 4, 23, 35, 7, 4, 1910, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 140.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(839, 767, 23, 8, 5, 23, 25, 10, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 130.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(840, 768, 23, 8, 5, 23, 5, 1, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 23.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(841, 769, 23, 8, 5, 23, 5, 1, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 23.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(842, 770, 23, 8, 5, 23, 5, 1, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(843, 771, 23, 8, 5, 23, 5, 1, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 23.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(844, 772, 21, 9, 3, 6, 5, 1, 4, 1875, 84, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 400.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(845, 773, 23, 8, 5, 23, 185, 65, 2, 1925, 57, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 130.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(846, 774, 23, 8, 5, 23, 40, 16, 2, 1925, 57, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(847, 775, 23, 8, 5, 23, 40, 16, 2, 1925, 57, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 32.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(848, 776, 21, 11, 4, 23, 5, 1, 4, 1910, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(849, 777, 23, 8, 5, 23, 80, 32, 2, 1925, 57, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 64.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(850, 778, 22, 12, 9, 23, 15, 1, 2, 1942, 57, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(851, 779, 21, 11, 4, 23, 5, 1, 4, 1910, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(852, 780, 22, 12, 9, 23, 60, 4, 2, 1943, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(853, 781, 22, 12, 9, 23, 15, 1, 2, 1942, 57, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(854, 782, 16, 9, 7, 9, 15, 1, 3, 1935, 85, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(855, 783, 21, 11, 4, 23, 5, 1, 4, 1910, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(856, 784, 23, 8, 5, 23, 5, 2, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(857, 785, 23, 8, 5, 23, 80, 32, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 64.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(858, 786, 16, 9, 7, 9, 140, 8, 3, 1935, 85, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(859, 787, 21, 11, 4, 23, 45, 9, 4, 1910, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 180.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(860, 788, 23, 8, 5, 23, 30, 12, 2, 1926, 58, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 54.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(861, 789, 16, 9, 7, 9, 45, 3, 3, 1935, 85, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(862, 790, 21, 11, 4, 23, 15, 3, 4, 1910, 82, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 60.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(863, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(864, 791, 23, 8, 5, 23, 5, 1, 2, 1925, 57, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(865, 708, 23, 16, 5, 23, 5, 4, 2, 1926, 58, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(866, 698, 23, 16, 5, 23, 15, 8, 2, 1926, 58, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(867, 725, 23, 16, 4, 23, 5, 2, 2, 1907, 58, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(868, 728, 23, 16, 5, 23, 5, 4, 2, 1926, 58, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(869, 729, 23, 16, 4, 23, 5, 4, 2, 1907, 58, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(871, 749, 23, 16, 5, 23, 5, 3, 2, 1926, 58, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(872, 752, 23, 16, 5, 23, 5, 2, 2, 1926, 58, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(873, 758, 23, 16, 5, 23, 5, 8, 2, 1926, 58, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(874, 753, 23, 16, 5, 23, 5, 8, 2, 1926, 58, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(875, 761, 23, 16, 5, 23, 5, 3, 2, 1926, 58, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(876, 767, 23, 16, 5, 23, 10, 10, 2, 1926, 58, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(877, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL);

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
(1, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0);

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
(1, 'POSTOBON', 'cartas_postobon', 0, 1, 0);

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
(1, 'Guayabal', '0', 1, 1, '2021-06-23 18:04:19', 3, 'Medellin, Antioquia'),
(2, 'Neiva', '0', 2, 1, '2021-07-21 18:58:58', 2, 'Neiva, Huila'),
(3, 'Dosquebradas', '0', 3, 1, '2021-07-30 01:41:58', 2, 'Dosquebradas, Risaralda'),
(5, 'DUITAMA', '0', 0, 1, '2023-06-01 01:13:50', 0, 'DUITAMA');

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
(1, 1, 'Linea 1 no retornable', '0', 1, 1, '2021-06-23 18:09:41', 3),
(2, 1, 'Linea 1 envasado', '0', 2, 1, '2021-06-23 18:10:25', 3),
(3, 2, 'Linea 1', '0', 1, 1, '2021-07-21 19:34:13', 3),
(4, 2, 'Planta de tratamiento de agua (PTAP)', '0', 2, 1, '2021-07-21 19:34:45', 3),
(5, 2, 'Linea 3', '0', 3, 1, '2021-07-21 19:34:58', 3),
(6, 2, 'Linea 4', '0', 4, 1, '2021-07-21 19:35:27', 3),
(7, 2, 'Linea 2', '0', 5, 1, '2021-07-21 19:35:44', 3),
(8, 2, 'Linea 5', '0', 6, 1, '2021-07-21 19:35:57', 3),
(9, 2, 'Equipos auxiliares', '0', 7, 1, '2021-07-21 19:36:15', 3),
(10, 1, 'Linea 1 empacado', '0', 3, 1, '2021-07-29 19:14:24', 3),
(11, 1, 'Linea 1 retornable', '0', 4, 1, '2021-07-29 19:14:50', 3),
(12, 3, 'Gaseosa', '0', 1, 1, '2021-07-30 01:44:18', 2),
(13, 3, 'Agua BotellÃ³n', '0', 2, 1, '2021-08-03 00:46:54', 2),
(14, 3, 'Agua 360 ml', '0', 3, 1, '2021-08-03 00:47:13', 2),
(15, 3, 'Agua 6 litros', '0', 4, 1, '2021-08-03 00:47:31', 2),
(16, 3, 'Servicios', '0', 5, 1, '2021-08-03 00:47:56', 2),
(17, 1, 'Linea 9 Tetra pak', '0', 5, 1, '2021-08-03 20:30:42', 3),
(18, 1, 'Linea 7 Tetra pak', '0', 6, 1, '2021-08-03 20:31:21', 3),
(19, 1, 'Preparacion sistema A', '0', 7, 1, '2021-08-03 20:31:35', 3),
(20, 1, 'Preparacion sistema B', '0', 8, 1, '2021-08-03 20:31:50', 3),
(21, 1, 'Preparacion sistema J', '0', 11, 1, '2021-08-03 20:32:08', 3),
(22, 1, 'Preparacion sistema C', '0', 9, 1, '2021-08-03 20:34:38', 3),
(23, 1, 'Preparacion sistema D', '0', 10, 1, '2021-08-03 20:34:51', 3),
(24, 1, 'Preparacion sistema tetra pak', '0', 12, 1, '2021-08-03 20:35:15', 3),
(25, 1, 'Preparacion sistema E', '0', 13, 1, '2021-08-04 00:36:34', 3),
(27, 1, 'Finisher', '0', 14, 1, '2021-08-04 00:38:16', 3),
(28, 1, 'Residuales', '0', 15, 1, '2021-08-04 17:35:55', 3),
(29, 1, 'Agua de pozo', '0', 16, 1, '2021-08-04 17:36:33', 3),
(30, 1, 'Equipos auxiliares', '0', 17, 1, '2021-08-04 17:37:05', 3),
(31, 1, 'Soda', '0', 18, 1, '2021-08-04 17:38:43', 3),
(32, 1, 'Floculador', '0', 19, 1, '2021-08-04 17:39:19', 3),
(34, 5, 'GASEOSA', NULL, 1, 1, '2023-06-01 01:13:50', 0);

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
(1872, 3, 6, 56, 'Semanal_Amarillo_VERDE CLARO_Circulo_ROJO_ISO 68.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1873, 3, 6, 65, 'Semanal_Amarillo_VERDE CLARO_Circulo_LILA_ISO 32.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1874, 3, 6, 76, 'Semanal_Amarillo_VERDE CLARO_Circulo_AMARILLO_SAE 10W.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1875, 3, 6, 84, 'Semanal_Amarillo_VERDE CLARO_Circulo_NEGRO_ISO 150.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1876, 3, 6, 86, 'Semanal_Amarillo_VERDE CLARO_Circulo_AMARILLO_SAE 10W.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1877, 3, 7, 50, 'Semanal_Amarillo_NEGRO_Circulo_MARRON_ISO 22.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1878, 3, 7, 55, 'Semanal_Amarillo_NEGRO_Circulo_NEGRO_ISO 150.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1879, 3, 7, 66, 'Semanal_Amarillo_NEGRO_Cuadrado_LILA_ISO 32.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1880, 3, 7, 67, 'Semanal_Azul_NEGRO_Cuadrado_GRIS OSCURO_ISO 320.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1881, 3, 8, 54, 'Semanal_Amarillo_AZUL REY_Circulo_ROJO_ISO 68.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1882, 3, 8, 55, 'Semanal_Amarillo_AZUL REY_Circulo_NEGRO_ISO 150.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1883, 3, 8, 59, 'Semanal_Azul_AZUL REY_Circulo_ROJO_ISO 68.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1884, 3, 9, 42, 'Semanal_Azul_ROJO_Cuadrado_AZUL OSCURO_ISO 220.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1885, 3, 9, 44, 'Semanal_Amarillo_ROJO_Circulo_GRIS OSCURO_ISO 320.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1886, 3, 9, 45, 'Semanal_Amarillo_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1887, 3, 9, 49, 'Semanal_Amarillo_ROJO_Circulo_NEGRO_ISO 150.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1888, 3, 9, 63, 'Semanal_Azul_ROJO_Cuadrado_NEGRO_ISO 150.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1889, 3, 10, 84, 'Semanal_Amarillo_MORADO OSCURO_Circulo_NEGRO_ISO 150.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1890, 3, 17, 61, 'Semanal_Azul_MARRON_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1891, 3, 19, 68, 'Semanal_Azul_AMARILLO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1892, 3, 21, 53, 'Semanal_Amarillo_ROJO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1893, 3, 23, 46, 'Semanal_Amarillo_VERDE OSCURO_Cuadrado_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1894, 3, 23, 48, 'Semanal_Amarillo_VERDE OSCURO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1895, 3, 23, 52, 'Semanal_Azul_VERDE OSCURO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1896, 3, 23, 57, 'Semanal_Amarillo_VERDE OSCURO_Cuadrado_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1897, 3, 23, 58, 'Semanal_Amarillo_VERDE OSCURO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1898, 3, 23, 64, 'Semanal_Azul_VERDE OSCURO_Cuadrado_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1899, 3, 23, 72, 'Semanal_Amarillo_VERDE OSCURO_Cuadrado_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1900, 3, 23, 73, 'Semanal_Amarillo_VERDE OSCURO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1901, 3, 23, 78, 'Semanal_Amarillo_VERDE OSCURO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1902, 3, 23, 82, 'Semanal_Amarillo_VERDE OSCURO_Cuadrado_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1903, 3, 25, 62, 'Semanal_Amarillo_AZUL CLARO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1904, 3, 25, 75, 'Semanal_Amarillo_AZUL CLARO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1905, 3, 27, 47, 'Semanal_Amarillo_AZUL OSCURO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1906, 4, 7, 77, 'Quincenal_Azul_NEGRO_Circulo_MARRON_ISO 10.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1907, 4, 23, 58, 'Quincenal_Amarillo_VERDE OSCURO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1908, 4, 23, 72, 'Quincenal_Amarillo_VERDE OSCURO_Cuadrado_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1909, 4, 23, 78, 'Quincenal_Amarillo_VERDE OSCURO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1910, 4, 23, 82, 'Quincenal_Amarillo_VERDE OSCURO_Cuadrado_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1911, 5, 6, 76, 'Mensual_Amarillo_VERDE CLARO_Circulo_AMARILLO_SAE 10W.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1912, 5, 7, 66, 'Mensual_Amarillo_NEGRO_Cuadrado_LILA_ISO 32.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1913, 5, 7, 67, 'Mensual_Azul_NEGRO_Cuadrado_GRIS OSCURO_ISO 320.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1914, 5, 7, 77, 'Mensual_Azul_NEGRO_Circulo_MARRON_ISO 10.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1915, 5, 8, 54, 'Mensual_Amarillo_AZUL REY_Circulo_ROJO_ISO 68.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1916, 5, 9, 42, 'Mensual_Azul_ROJO_Cuadrado_AZUL OSCURO_ISO 220.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1917, 5, 9, 44, 'Mensual_Amarillo_ROJO_Circulo_GRIS OSCURO_ISO 320.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1918, 5, 9, 45, 'Mensual_Amarillo_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1919, 5, 9, 67, 'Mensual_Azul_ROJO_Cuadrado_GRIS OSCURO_ISO 320.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1920, 5, 9, 69, 'Mensual_Amarillo_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1921, 5, 9, 71, 'Mensual_Amarillo_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1922, 5, 9, 79, 'Mensual_Amarillo_ROJO_Circulo_MORADO CLARO_ISO 680.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1923, 5, 17, 61, 'Mensual_Azul_MARRON_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1924, 5, 23, 48, 'Mensual_Amarillo_VERDE OSCURO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1925, 5, 23, 57, 'Mensual_Amarillo_VERDE OSCURO_Cuadrado_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1926, 5, 23, 58, 'Mensual_Amarillo_VERDE OSCURO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1927, 5, 23, 72, 'Mensual_Amarillo_VERDE OSCURO_Cuadrado_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1928, 5, 23, 78, 'Mensual_Amarillo_VERDE OSCURO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1929, 5, 25, 75, 'Mensual_Amarillo_AZUL CLARO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1930, 5, 27, 47, 'Mensual_Amarillo_AZUL OSCURO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1931, 7, 6, 56, 'Trimestral_Amarillo_VERDE CLARO_Circulo_ROJO_ISO 68.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1932, 7, 8, 54, 'Trimestral_Amarillo_AZUL REY_Circulo_ROJO_ISO 68.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1933, 7, 8, 55, 'Trimestral_Amarillo_AZUL REY_Circulo_NEGRO_ISO 150.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1934, 7, 9, 69, 'Trimestral_Amarillo_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1935, 7, 9, 85, 'Trimestral_Amarillo_ROJO_Circulo_GRIS OSCURO_ISO 320.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1936, 7, 18, 81, 'Trimestral_Amarillo_VERDE CLARO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1937, 7, 21, 53, 'Trimestral_Amarillo_ROJO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1938, 7, 26, 47, 'Trimestral_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1939, 7, 26, 60, 'Trimestral_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1940, 8, 23, 58, 'Semestral_Amarillo_VERDE OSCURO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1941, 9, 9, 44, 'Anual_Amarillo_ROJO_Circulo_GRIS OSCURO_ISO 320.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1942, 9, 23, 57, 'Anual_Amarillo_VERDE OSCURO_Cuadrado_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1943, 9, 23, 58, 'Anual_Amarillo_VERDE OSCURO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1944, 12, 21, 53, 'Diario_Amarillo_ROJO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1),
(1945, 12, 27, 47, 'Diario_Amarillo_AZUL OSCURO_Circulo_BLANCO_NLGI 2.png', 'POSTOBON/imagenes/rotulos/', '', '', '2023-06-01 20:25:35', 2, 1);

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
(16, 'Revisar lineas centralizado', 1, '2021-06-25 00:48:14', 3);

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

--
-- Volcado de datos para la tabla `upload_file`
--

INSERT INTO `upload_file` (`id_upload_file`, `FILE`, `TRANSFERIR`, `INVALIDAR`, `DATOSVALIDOOS`, `DATOSINVALIDOS`, `ESTADO`, `CREADO`) VALUES
(1, 'PLANTILLA_CARGUE (14).csv', 95, NULL, 95, 0, 'A', '2023-06-01 01:02:17'),
(2, 'PLANTILLA_CARGUE (14).csv', 95, NULL, 95, 0, 'A', '2023-06-01 01:13:50');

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
(3, NULL, 2, 'practicantemecanica@ingenierosdelubricacion.com', 'Juan Pablo', 'Gallego patiÃ±o', NULL, '1040754363', NULL, 'e10adc3949ba59abbe56e057f20f883e', NULL, NULL, NULL, 1, 0, '0000-00-00 00:00:00', '', 0);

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
  MODIFY `id_componentes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=302;

--
-- AUTO_INCREMENT de la tabla `empresas`
--
ALTER TABLE `empresas`
  MODIFY `id_empresa` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `equipos`
--
ALTER TABLE `equipos`
  MODIFY `id_equipos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=128;

--
-- AUTO_INCREMENT de la tabla `equipos_imagen`
--
ALTER TABLE `equipos_imagen`
  MODIFY `id_equipo_imagen` int NOT NULL AUTO_INCREMENT COMMENT 'codigo imagen', AUTO_INCREMENT=1493;

--
-- AUTO_INCREMENT de la tabla `frecuencias`
--
ALTER TABLE `frecuencias`
  MODIFY `id_frecuencias` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `lubricantes`
--
ALTER TABLE `lubricantes`
  MODIFY `id_lubricantes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=88;

--
-- AUTO_INCREMENT de la tabla `mecanismos`
--
ALTER TABLE `mecanismos`
  MODIFY `id_mecanismos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=792;

--
-- AUTO_INCREMENT de la tabla `mec_met`
--
ALTER TABLE `mec_met`
  MODIFY `id_mec_met` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=878;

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
  MODIFY `id_detalle` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `parametros`
--
ALTER TABLE `parametros`
  MODIFY `id_parametro` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `plantas`
--
ALTER TABLE `plantas`
  MODIFY `id_planta` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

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
  MODIFY `id_secciones` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT de la tabla `simbologia`
--
ALTER TABLE `simbologia`
  MODIFY `id_simbologia` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1946;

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
