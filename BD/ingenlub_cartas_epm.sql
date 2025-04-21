-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 03-02-2025 a las 21:52:01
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
-- Base de datos: `ingenlub_cartas_epm`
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
(2, 'Aceite', 'ACEITE DE CORTE, MAQUINARIA Y HERRAMIENTAS', 20, '2017-07-28 20:36:02', 2, 1),
(3, 'Aceite', 'ACEITE DE REFRIGERACION', 21, '2017-07-28 20:36:02', 2, 1),
(4, 'Aceite', 'ACEITE DE TRANSFERENCIA DE CALOR', 12, '2017-07-28 20:36:02', 2, 1),
(5, 'Aceite', 'ACEITE DIELECTRICOS', 5, '2017-07-28 20:36:02', 2, 1),
(6, 'Aceite', 'ACEITE HIDRAULICOS', 10, '2017-07-28 20:36:02', 2, 1),
(7, 'Aceite', 'ACEITE PARA CADENAS Y RODAMIENTOS', 8, '2017-07-28 20:36:02', 2, 1),
(8, 'Aceite', 'ACEITE PARA COMPRESORES', 19, '2017-07-28 20:36:02', 2, 1),
(9, 'Aceite', 'ACEITE PARA ENGRANAJES', 6, '2017-07-28 20:36:02', 2, 1),
(10, 'Aceite', 'ACEITE PARA SISTEMAS NEUMATICOS', 19, '2017-07-28 20:36:02', 2, 1),
(11, 'Aceite', 'ACEITE PARA TURBINAS DE GAS', 18, '2017-07-28 20:36:02', 2, 1),
(12, 'Aceite', 'ACEITE PARA TURBINAS DE VAPOR', 3, '2017-07-28 20:36:02', 2, 1),
(13, 'Aceite', 'ACEITE PARA TURBINAS HIDRAULICAS', 13, '2017-07-28 20:36:02', 2, 1),
(14, 'Aceite', 'ACEITE PARA MAQUINAS TEXTILES', 17, '2017-07-28 20:36:02', 2, 1),
(15, 'Aceite', 'ACEITES PARA MOTORES A GAS O PETROLEO', 20, '2017-07-28 20:36:02', 2, 1),
(16, 'Aceite', 'BOMBAS DE VACIO, BOMBAS CENTRIFUGAS', 21, '2017-07-28 20:36:02', 2, 1),
(17, 'Grasa', 'ARCILLA', 24, '2017-07-28 20:36:02', 2, 1),
(18, 'Grasa', 'BARIO', 10, '2017-07-28 20:36:02', 2, 1),
(19, 'Grasa', 'BENTONITA', 3, '2017-07-28 20:36:02', 2, 1),
(20, 'Grasa', 'CALCIO', 14, '2017-07-28 20:36:02', 2, 1),
(21, 'Grasa', 'SULFANATO DE CALCIO', 6, '2017-07-28 20:36:02', 2, 1),
(22, 'Grasa', 'CALCIO/LITIO', 9, '2017-07-28 20:36:02', 2, 1),
(23, 'Grasa', 'COMPLEJO DE ALUMINIO', 17, '2017-07-28 20:36:02', 2, 1),
(24, 'Grasa', 'COMPLEJO DE CALCIO', 11, '2017-07-28 20:36:02', 2, 1),
(25, 'Grasa', 'COMPLEJO DE LITIO', 23, '2017-07-28 20:36:02', 2, 1),
(26, 'Grasa', 'LITIO', 5, '2017-07-28 20:36:02', 2, 1),
(27, 'Grasa', 'LITIO - 12 HIDROXIESTEARICO', 18, '2017-07-28 20:36:02', 2, 1),
(28, 'Grasa', 'POLIUREA', 8, '2017-07-28 20:36:02', 2, 1),
(29, 'Grasa', 'OLEATO DE CALCIO', 5, '2017-07-28 20:36:02', 2, 1),
(30, 'Aceite', 'ACEITE PARA MOTORES COMBUSTION INTERNA', 18, '2017-08-24 12:00:00', 2, 1),
(31, 'Aceite', 'ACEITE DE ENGRANAJES AUTOMOTRICES', 6, '2017-08-24 12:00:00', 2, 1),
(32, 'Grasa', 'PTFE', 16, '2020-06-04 18:03:34', 2, 1),
(33, 'Grasa', 'GRAFITO', 13, '2020-06-04 18:03:34', 2, 1),
(34, 'Grasa', 'BISULFURO DE MOLIBDENO', 19, '2020-06-04 18:05:39', 2, 1),
(35, 'Aceite', 'ACEITE PARA MOTOR DIESEL O GASOLINA', 18, '2020-06-04 18:05:39', 2, 1),
(36, 'Aceite', 'COJINETES LISOS Y BASTAGO Y SELLO', 8, '2020-06-04 18:05:39', 2, 1);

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
(7, 'ISO 320 EP1', 'ISO 320', 13, 1, '2017-07-28 21:03:34', 2),
(8, 'SAE 40', 'SAE 40', 11, 1, '2017-07-28 21:03:49', 2),
(9, 'ISO 46 AW', 'ISO 46', 10, 1, '2017-07-28 03:09:15', 2),
(10, 'ISO 68', 'ISO 68', 6, 1, '2017-07-28 21:05:31', 2),
(11, 'NLGI 2', 'NLGI 2', 11, 1, '2017-07-28 03:10:33', 2),
(12, 'SAE 15W40', 'SAE 15W40', 18, 1, '2017-07-28 03:11:04', 2),
(13, 'N/A', 'N/A', 15, 1, '2017-07-27 12:00:00', 2),
(14, 'NLGI 00', 'NLGI 00', 10, 1, '2018-04-14 12:00:00', 2),
(15, 'ISO 10', 'ISO 10', 20, 1, '2018-04-14 12:00:00', 2),
(16, 'ISO 220', 'ISO 220', 18, 1, '2018-04-14 12:00:00', 2),
(17, 'ISO 32', 'ISO 32', 4, 1, '2018-04-14 12:00:00', 2),
(18, 'ISO 460', 'ISO 460', 17, 1, '2018-04-14 12:00:00', 2),
(19, 'ISO 680 EP1', 'ISO 680', 5, 1, '2018-04-22 18:57:49', 2),
(20, 'NLGI 1 EP1', 'NLGI 1', 6, 1, '2018-05-04 18:03:25', 2),
(21, 'ISO 68 AW', 'ISO 68 AW', 6, 1, '2020-06-05 05:41:57', 2),
(22, 'ISO 32 AW', 'ISO 32 AW', 12, 1, '2020-06-05 05:42:52', 2),
(23, 'NLGI 2 EP2', 'NLG1 2', 11, 1, '2020-06-05 05:43:53', 2),
(24, 'NLGI 2 AW', 'NLGI 2', 11, 1, '2020-06-05 05:44:16', 2),
(25, 'NLGI 00 EP1', 'NLGI 00', 17, 1, '2020-06-05 05:50:47', 2),
(26, 'NLGI 2 EP1', 'NLGI 2 EP', 11, 1, '2020-06-05 05:51:22', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `colores`
--

CREATE TABLE `colores` (
  `id_colores` int NOT NULL,
  `descripcion` varchar(100) NOT NULL,
  `hexadecimal` varchar(50) NOT NULL,
  `color_texto` varchar(50) DEFAULT NULL,
  `activo` tinyint NOT NULL DEFAULT '1',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `colores`
--

INSERT INTO `colores` (`id_colores`, `descripcion`, `hexadecimal`, `color_texto`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(3, 'AMARILLO', '#ffff00', '#000000', 1, '2018-02-08 23:55:05', 2),
(4, 'LILA', '#e082ee', '#000000', 1, '2018-04-14 00:59:02', 2),
(5, 'MORADO CLARO', '#e100e1', '#000000', 1, '2018-04-14 00:59:20', 2),
(6, 'ROJO', '#ff0000', '#000000', 1, '2017-07-28 03:01:57', 2),
(7, 'AZUL REY', '#0000ff', '#000000', 1, '2017-07-28 20:06:15', 2),
(8, 'NEGRO', '#000000', '#ffffff', 1, '2017-07-28 03:02:10', 2),
(9, 'NARANJA', '#ff8000', '#000000', 1, '2017-07-28 20:08:13', 2),
(10, 'VERDE CLARO', '#00ff80', '#000000', 1, '2017-07-28 20:06:33', 2),
(11, 'BLANCO', '#ffffff', '#000000', 1, '2018-04-14 00:59:33', 2),
(12, 'ROSADO', '#ff80c0', '#000000', 1, '2017-07-28 20:11:13', 2),
(13, 'GRIS CLARO', '#c0c0c0', '#000000', 1, '2017-07-28 20:07:28', 2),
(14, 'AZUL CLARO', '#5e5eff', '#000000', 1, '2018-04-14 01:01:58', 2),
(15, 'SIN COLOR', '', NULL, 1, '2017-07-28 03:09:43', 2),
(16, 'MORADO OSCURO', '#800080', '#ffffff', 1, '0000-00-00 00:00:00', 2),
(17, 'VERDE OSCURO', '#008000', '#ffffff', 1, '0000-00-00 00:00:00', 2),
(18, 'AZUL OSCURO', '#0054a8', '#ffffff', 1, '2018-04-14 01:02:15', 2),
(19, 'GRIS OSCURO', '#808080', '#ffffff', 1, '2018-04-14 01:02:26', 2),
(20, 'MARRON CLARO', '#d56a00', '#000000', 1, '2018-04-14 01:02:37', 2),
(21, 'PIEL', '#ffd7ae', '#000000', 1, '2018-06-12 04:51:07', 2),
(22, 'FUCSIA', '#ff4aa5', '#000000', 1, '2020-06-04 17:50:46', 2),
(23, 'CELESTE', '#95c8f2', '#000000', 1, '2020-06-04 17:50:46', 2),
(24, 'MARRON OSCURO', '#800000', '#ffffff', 1, '2020-06-04 17:51:31', 2);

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
(1, 1, 'Motor elÃ©ctrico 800 HP 850 rpm', '00', 1, 'NA', 0, 1, '2020-06-04 16:29:36', 2),
(2, 1, 'Impulsor', '00', 2, 'NA', 0, 1, '2020-06-04 16:30:07', 2),
(3, 2, 'Motor elÃ©ctrico 800 HP 850 rpm', '00', 1, 'NA', 0, 1, '2020-06-04 16:30:49', 2),
(4, 2, 'Impulsor', '00', 2, 'NA', 0, 1, '2020-06-04 16:31:10', 2),
(5, 3, 'Motor elÃ©ctrico 800 HP 850 rpm', '00', 1, 'NA', 0, 1, '2020-06-04 16:31:54', 2),
(6, 3, 'Impulsor', '00', 2, 'NA', 0, 1, '2020-06-04 16:32:13', 2),
(7, 5, 'Motor elÃ©ctrico 800 HP 850 rpm', '00', 1, 'NA', 0, 1, '2020-06-04 16:34:52', 2),
(8, 5, 'Impulsor', '00', 2, 'NA', 0, 1, '2020-06-04 16:35:13', 2),
(9, 6, 'Motor elÃ©ctrico 800 HP 850 rpm', '00', 1, 'NA', 0, 1, '2020-06-04 16:35:52', 2),
(10, 6, 'Impulsor', '00', 2, 'NA', 0, 1, '2020-06-04 16:36:18', 2),
(11, 7, 'Sistema hidrÃ¡ulico', '00', 1, 'NA', 0, 1, '2020-06-04 16:37:03', 2),
(12, 7, 'Eje de la vÃ¡lvula esfÃ©rica', '00', 2, 'NA', 0, 1, '2020-06-04 16:37:40', 2),
(13, 8, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2020-06-04 16:38:19', 2),
(14, 8, 'Reductor de velocidad 1', '00', 2, 'NA', 0, 1, '2020-06-04 16:38:44', 2),
(15, 8, 'Reductor de velocidad 2', '00', 3, 'NA', 0, 1, '2020-06-04 16:39:09', 2),
(16, 8, 'Eje tambores cables', '00', 4, 'NA', 0, 1, '2020-06-04 16:39:32', 2),
(17, 8, 'Acople', '00', 5, 'NA', 0, 1, '2020-06-04 16:39:48', 2),
(18, 8, 'Brazos compuerta', '00', 6, 'NA', 0, 1, '2020-06-04 16:40:10', 2),
(19, 9, 'Motor diesel', '00', 1, 'NA', 0, 1, '2020-06-04 16:40:30', 2),
(20, 4, 'Sistema hidrÃ¡ulico', '00', 1, 'NA', 0, 1, '2020-06-04 17:08:34', 2),
(21, 4, 'Eje de la vÃ¡lvula esfÃ©rica', '00', 2, 'NA', 0, 1, '2020-06-04 17:09:07', 2),
(22, 8, 'Cable tambor lado derecho', '00', 7, 'NA', 0, 1, '2020-06-11 16:59:31', 2),
(23, 8, 'Cable tambor lado izquierdo', '00', 8, 'NA', 0, 1, '2020-06-11 16:59:54', 2),
(24, 10, 'Motor elÃ‰ctrico 3300 HP, 893 rpm', '00', 1, 'NA', 0, 1, '2020-06-20 16:41:45', 2),
(25, 10, 'Sistema centralizado de lubricaciÃ³n', '00', 2, 'NA', 0, 1, '2020-06-20 16:42:23', 2),
(26, 10, 'Bomba centrÃ­fuga', '00', 3, 'NA', 0, 1, '2020-06-20 16:42:52', 2),
(27, 13, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2020-06-20 16:43:35', 2),
(29, 13, 'Bomba centrÃ­fuga', '00', 3, 'NA', 0, 1, '2020-06-20 16:44:23', 2),
(30, 15, 'Motor elÃ©ctrico 4800 HP, 1790 rpm', '00', 1, 'NA', 0, 1, '2020-06-20 16:45:28', 2),
(31, 15, 'Sistema centralizado de lubricaciÃ³n', '00', 2, 'NA', 0, 1, '2020-06-20 16:45:55', 2),
(32, 15, 'Bomba centrÃ­fuga', '00', 3, 'NA', 0, 1, '2020-06-20 16:46:21', 2),
(33, 18, 'Sistema hidraÃºlico', '00', 1, 'NA', 0, 1, '2020-06-20 16:49:38', 2),
(34, 18, 'Eje de la vÃ¡lvula esfÃ©rica', '00', 2, 'NA', 0, 1, '2020-06-20 16:50:08', 2),
(35, 19, 'Reductor sinfÃ­n corona', '00', 1, 'NA', 0, 1, '2020-06-20 16:52:33', 2),
(36, 19, 'Caja de engranajes', '00', 2, 'NA', 0, 1, '2020-06-20 16:53:05', 2),
(37, 20, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2020-06-20 16:54:48', 2),
(39, 20, 'Compresor de pistÃ³n de 3 etapas', '00', 3, 'NA', 0, 1, '2020-06-20 16:56:14', 2),
(40, 23, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2020-06-20 16:56:45', 2),
(41, 23, 'Reductor de velocidad 1', '00', 2, 'NA', 0, 1, '2020-06-20 16:57:13', 2),
(42, 23, 'Reductor de velocidad 2', '00', 3, 'NA', 0, 1, '2020-06-20 16:57:49', 2),
(43, 23, 'Engranajes abiertos  lado derecho', '00', 4, 'NA', 0, 1, '2020-06-20 16:58:17', 2),
(44, 23, 'Engranajes abiertos  lado izquierdo', '00', 5, 'NA', 0, 1, '2020-06-20 16:58:45', 2),
(45, 23, 'Brazos compuerta', '00', 6, 'NA', 0, 1, '2020-06-20 16:59:17', 2),
(46, 23, 'Cable tambor lado derecho', '00', 7, 'NA', 0, 1, '2020-06-20 16:59:55', 2),
(47, 23, 'Cable tambor lado izquierdo', '00', 8, 'NA', 0, 1, '2020-06-20 17:00:11', 2),
(48, 23, 'Freno hidraÃºlico', '00', 9, 'NA', 0, 1, '2020-06-20 17:00:44', 2),
(49, 24, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2020-06-20 17:09:08', 2),
(50, 24, 'Reductor de velocidad', '00', 2, 'NA', 0, 1, '2020-06-20 17:09:40', 2),
(51, 24, 'Cable tambor lado derecho', '00', 3, 'NA', 0, 1, '2020-06-20 17:10:11', 2),
(52, 24, 'Cable tambor lado izquierdo', '00', 4, 'NA', 0, 1, '2020-06-20 17:10:29', 2),
(53, 25, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2020-06-20 17:11:10', 2),
(54, 31, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2020-06-20 17:13:34', 2),
(55, 31, 'Bomba centrÃ­fuga', '00', 2, 'NA', 0, 1, '2020-06-20 17:13:56', 2),
(56, 35, 'Motor diesel', '00', 1, 'NA', 0, 1, '2020-06-20 17:14:50', 2),
(57, 11, 'Motor elÃ‰ctrico 3300 HP, 893 rpm', '00', 1, 'NA', 0, 1, '2020-06-20 19:12:24', 0),
(58, 11, 'Sistema centralizado de lubricaciÃ³n', '00', 2, 'NA', 0, 1, '2020-06-20 19:12:24', 0),
(59, 11, 'Bomba centrÃ­fuga', '00', 3, 'NA', 0, 1, '2020-06-20 19:12:24', 0),
(60, 12, 'Motor elÃ‰ctrico 3300 HP, 893 rpm', '00', 1, 'NA', 0, 1, '2020-06-20 19:12:39', 0),
(61, 12, 'Sistema centralizado de lubricaciÃ³n', '00', 2, 'NA', 0, 1, '2020-06-20 19:12:39', 0),
(62, 12, 'Bomba centrÃ­fuga', '00', 3, 'NA', 0, 1, '2020-06-20 19:12:39', 0),
(63, 14, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2020-06-20 19:13:20', 0),
(65, 14, 'Bomba centrÃ­fuga', '00', 3, 'NA', 0, 1, '2020-06-20 19:13:20', 0),
(66, 16, 'Motor elÃ©ctrico 4800 HP, 1790 rpm', '00', 1, 'NA', 0, 1, '2020-06-20 19:13:53', 0),
(67, 16, 'Sistema centralizado de lubricaciÃ³n', '00', 2, 'NA', 0, 1, '2020-06-20 19:13:53', 0),
(68, 16, 'Bomba centrÃ­fuga', '00', 3, 'NA', 0, 1, '2020-06-20 19:13:53', 0),
(69, 17, 'Motor elÃ©ctrico 4800 HP, 1790 rpm', '00', 1, 'NA', 0, 1, '2020-06-20 19:14:00', 0),
(70, 17, 'Sistema centralizado de lubricaciÃ³n', '00', 2, 'NA', 0, 1, '2020-06-20 19:14:00', 0),
(71, 17, 'Bomba centrÃ­fuga', '00', 3, 'NA', 0, 1, '2020-06-20 19:14:00', 0),
(72, 21, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2020-06-20 19:14:27', 0),
(74, 21, 'Compresor de pistÃ³n de 3 etapas', '00', 3, 'NA', 0, 1, '2020-06-20 19:14:27', 0),
(75, 22, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2020-06-20 19:14:34', 0),
(77, 22, 'Compresor de pistÃ³n de 3 etapas', '00', 3, 'NA', 0, 1, '2020-06-20 19:14:34', 0),
(78, 26, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2020-06-20 19:14:56', 0),
(79, 27, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2020-06-20 19:15:01', 0),
(80, 28, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2020-06-20 19:15:06', 0),
(81, 29, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2020-06-20 19:15:09', 0),
(82, 30, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2020-06-20 19:15:13', 0),
(83, 32, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2020-06-20 19:15:26', 0),
(84, 32, 'Bomba centrÃ­fuga', '00', 2, 'NA', 0, 1, '2020-06-20 19:15:26', 0),
(85, 33, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2020-06-20 19:15:30', 0),
(86, 33, 'Bomba centrÃ­fuga', '00', 2, 'NA', 0, 1, '2020-06-20 19:15:30', 0),
(87, 34, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2020-06-20 19:15:35', 0),
(88, 34, 'Bomba centrÃ­fuga', '00', 2, 'NA', 0, 1, '2020-06-20 19:15:35', 0),
(89, 36, 'Sistema hidraÃºlico', '00', 1, 'NA', 0, 1, '2020-06-22 19:10:37', 0),
(90, 36, 'Eje de la vÃ¡lvula esfÃ©rica', '00', 2, 'NA', 0, 1, '2020-06-22 19:10:37', 0),
(91, 37, 'Sistema hidraÃºlico', '00', 1, 'NA', 0, 1, '2020-06-22 19:10:43', 0),
(92, 37, 'Eje de la vÃ¡lvula esfÃ©rica', '00', 2, 'NA', 0, 1, '2020-06-22 19:10:43', 0),
(93, 38, 'Reductor sinfÃ­n corona', '00', 1, 'NA', 0, 1, '2020-06-22 19:10:58', 0),
(94, 38, 'Caja de engranajes', '00', 2, 'NA', 0, 1, '2020-06-22 19:10:58', 0),
(95, 39, 'Reductor sinfÃ­n corona', '00', 1, 'NA', 0, 1, '2020-06-22 19:11:03', 0),
(96, 39, 'Caja de engranajes', '00', 2, 'NA', 0, 1, '2020-06-22 19:11:03', 0),
(97, 19, 'VÃ¡stago', '00', 3, 'NA', 0, 1, '2020-06-23 21:36:06', 2),
(98, 38, 'VÃ¡stago', '00', 3, 'NA', 0, 1, '2020-06-23 21:36:34', 2),
(99, 39, 'VÃ¡stago', '00', 3, 'NA', 0, 1, '2020-06-23 21:37:20', 2),
(100, 40, 'VÃ¡stago', '00', 1, 'NA', 0, 1, '2020-06-23 21:44:13', 2),
(101, 40, 'Caja de engranajes', '00', 2, 'NA', 0, 1, '2020-06-23 21:44:39', 2),
(102, 41, 'VÃ¡stago', '00', 1, 'NA', 0, 1, '2020-06-23 21:49:33', 0),
(103, 41, 'Caja de engranajes', '00', 2, 'NA', 0, 1, '2020-06-23 21:49:33', 0),
(104, 42, 'VÃ¡stago', '00', 1, 'NA', 0, 1, '2020-06-23 21:49:38', 0),
(105, 42, 'Caja de engranajes', '00', 2, 'NA', 0, 1, '2020-06-23 21:49:38', 0),
(106, 43, 'VÃ¡stago', '00', 1, 'NA', 0, 1, '2020-06-23 21:49:44', 0),
(107, 43, 'Caja de engranajes', '00', 2, 'NA', 0, 1, '2020-06-23 21:49:44', 0),
(108, 44, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2022-09-21 02:57:47', 2),
(109, 44, 'Bomba centrÃ­fuga', '00', 2, 'NA', 0, 1, '2022-09-21 02:58:24', 2),
(110, 45, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2022-09-21 02:58:59', 2),
(111, 45, 'Bomba centrÃ­fuga', '00', 2, 'NA', 0, 1, '2022-09-21 02:59:50', 2),
(112, 47, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2022-09-21 03:00:52', 2),
(113, 47, 'Bomba centrÃ­fuga', '00', 2, 'NA', 0, 1, '2022-09-21 03:01:21', 2),
(114, 48, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2022-09-21 03:01:52', 2),
(115, 48, 'Bomba centrÃ­fuga', '00', 2, 'NA', 0, 1, '2022-09-21 03:02:17', 2),
(116, 49, 'Turbina Francis', '00', 1, 'NA', 0, 1, '2022-09-21 03:03:01', 2),
(117, 49, 'Generador', '00', 2, 'NA', 0, 1, '2022-09-21 03:03:23', 2),
(118, 50, 'Generador', '00', 1, 'NA', 0, 1, '2022-09-21 03:03:51', 2),
(119, 46, 'Motor elÃ©ctrico', '00', 1, 'NA', 0, 1, '2022-09-21 03:28:43', 2),
(120, 46, 'Bomba centrÃ­fuga', '00', 2, 'NA', 0, 1, '2022-09-21 03:29:08', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresas`
--

CREATE TABLE `empresas` (
  `id_empresa` int NOT NULL,
  `NOMBRE` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `TIPOACTIVIDAD` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `LOGO` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `LOGO2` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `activo` smallint NOT NULL DEFAULT '1',
  `ubicacion` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `empresas`
--

INSERT INTO `empresas` (`id_empresa`, `NOMBRE`, `TIPOACTIVIDAD`, `LOGO`, `LOGO2`, `activo`, `ubicacion`) VALUES
(1, 'EPM', 'Servicios pÃºblicos', 'EPM/imagenes/LOGOS_SOFTWARE_01.jpg', 'EPM/imagenes/LOGOS_SOFTWARE_02.jpg', 1, 'MEDELLIN');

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
(1, 1, 'NA', 'Grupo 1 0W 970', '', 1, '1', 1, 0, '2020-06-04 16:19:09', 2, 0),
(2, 1, 'NA', 'Grupo 2 0W 971', '', 2, '2', 1, 0, '2020-06-04 16:19:45', 2, 0),
(3, 1, 'NA', 'Grupo 3 0W 972', '', 3, '3', 1, 0, '2020-06-04 16:22:37', 2, 0),
(4, 1, 'NA', 'VÃ¡lvula esfÃ©rica', '', 4, '4', 1, 0, '2020-06-04 16:23:31', 2, 0),
(5, 2, 'NA', 'Grupo 4 0W 973', '', 1, '1', 1, 0, '2020-06-04 16:24:52', 2, 0),
(6, 2, 'NA', 'Grupo 5 0W 974', '', 2, '2', 1, 0, '2020-06-04 16:25:52', 2, 0),
(7, 2, 'NA', 'VÃ¡lvula esfÃ©rica', '', 3, '3', 1, 0, '2020-06-04 16:26:27', 2, 0),
(8, 3, 'NA', 'Sistema de transmisiÃ³n', '', 1, '1', 1, 0, '2020-06-04 16:27:15', 2, 0),
(9, 4, 'NA', 'Motogenerador', '', 1, '1', 1, 0, '2020-06-04 16:27:39', 2, 0),
(10, 5, 'NA', 'Grupo 1 Antebomba', '', 1, '', 1, 0, '2020-06-20 16:29:53', 2, 0),
(11, 5, 'NA', 'Grupo 2 Antebomba', '', 2, '', 1, 0, '2020-06-20 16:30:26', 2, 0),
(12, 5, 'NA', 'Grupo 3 Antebomba', '', 3, '', 1, 0, '2020-06-20 16:30:48', 2, 0),
(13, 5, 'NA', 'Sistema de llenado de tuberÃ­a', '00', 4, '', 1, 0, '2020-06-20 16:31:32', 2, 0),
(14, 5, 'NA', 'Bombeo respaldo sistema de refrigeraciÃ³n', '', 5, '', 1, 0, '2020-06-20 16:31:56', 2, 0),
(15, 8, 'NA', 'Grupo 1 Motobomba', '', 1, '', 1, 0, '2020-06-20 16:32:27', 2, 0),
(16, 8, 'NA', 'Grupo 2 Motobomba', '', 2, '', 1, 0, '2020-06-20 16:32:52', 2, 0),
(17, 8, 'NA', 'Grupo 3 Motobomba', '', 3, '', 1, 0, '2020-06-20 16:33:11', 2, 0),
(18, 8, 'NA', 'VÃ¡lvula esfÃ©rica 1 Motobomba 1', '', 4, '', 1, 0, '2020-06-20 16:33:56', 2, 0),
(19, 8, 'NA', 'VÃ¡lvula de compuerta 1 Motobomba 1', '', 7, '', 1, 0, '2020-06-20 16:34:20', 2, 0),
(20, 8, 'NA', 'Sistema de aire comprimido 1 tanque hidrotratamiento 1', '', 10, '', 1, 0, '2020-06-20 16:34:53', 2, 0),
(21, 8, 'NA', 'Sistema de aire comprimido 2 tanque hidrotratamiento 2', '', 11, '', 1, 0, '2020-06-20 16:35:10', 2, 0),
(22, 8, 'NA', 'Sistema de aire comprimido 3 tanque hidrotratamiento 3', '', 12, '', 1, 0, '2020-06-20 16:35:36', 2, 0),
(23, 9, 'NA', 'Sistema de transmisiÃ³n', '', 1, '', 1, 0, '2020-06-20 16:36:22', 2, 0),
(24, 10, 'NA', 'Sistema de transmisiÃ³n', '', 1, '', 1, 0, '2020-06-20 16:36:49', 2, 0),
(25, 11, 'NA', 'Ventilador 1', '', 5, '', 1, 0, '2020-06-20 16:37:21', 2, 0),
(26, 11, 'NA', 'Ventilador 2', '', 6, '', 1, 0, '2020-06-20 16:37:38', 2, 0),
(27, 11, 'NA', 'Ventilador 3', '', 7, '', 1, 0, '2020-06-20 16:37:55', 2, 0),
(28, 11, 'NA', 'Ventilador 4', '', 8, '', 1, 0, '2020-06-20 16:38:10', 2, 0),
(29, 11, 'NA', 'Ventilador 5', '', 9, '', 1, 0, '2020-06-20 16:38:29', 2, 0),
(30, 11, 'NA', 'Ventilador 6', '', 10, '', 1, 0, '2020-06-20 16:38:44', 2, 0),
(31, 11, 'NA', 'Sistema de bombeo 1', '', 1, '', 1, 0, '2020-06-20 16:39:09', 2, 0),
(32, 11, 'NA', 'Sistema de bombeo 2', '', 2, '', 1, 0, '2020-06-20 16:39:23', 2, 0),
(33, 11, 'NA', 'Sistema de bombeo 3', '', 3, '', 1, 0, '2020-06-20 16:39:36', 2, 0),
(34, 11, 'NA', 'Sistema de bombeo 4', '', 4, '', 1, 0, '2020-06-20 16:39:47', 2, 0),
(35, 12, 'NA', 'Motogenerador', '', 1, '', 1, 0, '2020-06-20 16:40:10', 2, 0),
(36, 8, 'NA', 'VÃ¡lvula esfÃ©rica 2 Motobomba 2', '', 5, '', 1, 0, '2020-06-22 19:04:04', 2, 0),
(37, 8, 'NA', 'VÃ¡lvula esfÃ©rica 3 Motobomba 3', '', 6, '', 1, 0, '2020-06-22 19:04:29', 2, 0),
(38, 8, 'NA', 'VÃ¡lvula de compuerta 2 Motobomba 2', '', 8, '', 1, 0, '2020-06-22 19:05:41', 2, 0),
(39, 8, 'NA', 'VÃ¡lvula de compuerta 3 Motobomba 3', '', 9, '', 1, 0, '2020-06-22 19:06:04', 2, 0),
(40, 11, 'NA', 'VÃ¡lvula de compuerta 1', '00', 11, '00', 1, 0, '2020-06-23 21:43:36', 2, 0),
(41, 11, 'NA', 'VÃ¡lvula de compuerta 2', '00', 12, '00', 1, 0, '2020-06-23 21:48:39', 2, 0),
(42, 11, 'NA', 'VÃ¡lvula de compuerta 3', '00', 13, '00', 1, 0, '2020-06-23 21:48:58', 2, 0),
(43, 11, 'NA', 'VÃ¡lvula de compuerta 4', '00', 14, '00', 1, 0, '2020-06-23 21:49:14', 2, 0),
(44, 13, 'NA', 'Sistema de bombeo 4', '00', 1, '1', 1, 0, '2022-09-21 02:50:59', 2, 0),
(45, 14, 'NA', 'Sistema de bombeo 1', '00', 1, '1', 1, 0, '2022-09-21 02:51:31', 2, 0),
(46, 16, 'NA', 'Sistema de bombeo 2', '00', 1, '1', 1, 0, '2022-09-21 02:51:54', 2, 0),
(47, 17, 'NA', 'Sistema de bombeo 1', '00', 1, '1', 1, 0, '2022-09-21 02:52:15', 2, 0),
(48, 20, 'NA', 'Sistema de bombeo 1', '00', 1, '1', 1, 0, '2022-09-21 02:53:15', 2, 0),
(49, 18, 'NA', 'Turbina hidrÃ¡ulica Francis', '00', 1, '1', 1, 0, '2022-09-21 02:53:45', 2, 0),
(50, 19, 'NA', 'Turbina hidrÃ¡ulica Francis', '00', 1, '1', 1, 0, '2022-09-21 02:53:59', 2, 0);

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
  `width` int DEFAULT '700',
  `height` int DEFAULT '500'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `equipos_imagen`
--

INSERT INTO `equipos_imagen` (`id_equipo_imagen`, `description`, `file`, `id_equipos`, `orden`, `width`, `height`) VALUES
(27, 'EPM/', 'torredeenfriamientovent.1.jpg', 25, 1, 461, 497),
(29, 'EPM/', 'torredeenfriamientovent.2.jpg', 26, 1, 461, 497),
(31, 'EPM/', 'torredeenfriamientovent.3.jpg', 27, 1, 461, 497),
(33, 'EPM/', 'torredeenfriamientovent.4.jpg', 28, 1, 461, 497),
(35, 'EPM/', 'torredeenfriamientovent.5.jpg', 29, 1, 461, 497),
(37, 'EPM/', 'torredeenfriamientovent.6.jpg', 30, 1, 461, 497),
(52, 'EPM/', 'grupo1,2,3antebombasgrupo22antebomba.jpg', 11, 2, 463, 515),
(56, 'EPM/', 'grupo1,2,3antebombasgrupo32antebomba.jpg', 12, 2, 542, 513),
(63, 'EPM/', 'compuertaembalseelbueysist.detrans_.jpg', 24, 1, 471, 505),
(65, 'EPM/', 'grupo1,2,3antebomb.sistemallenadotuberia.jpg', 13, 1, 453, 504),
(67, 'EPM/', 'grupo1,2,3antebomb.respaldosist.refrigeracion.jpg', 14, 1, 456, 498),
(91, 'EPM/', 'grupo1,2,3sist.ag.mot.airecomp.1.jpg', 20, 1, 541, 505),
(93, 'EPM/', 'grupo1,2,3sist.ag.mot.airecomp.2.jpg', 21, 1, 541, 505),
(95, 'EPM/', 'grupo1,2,3sist.ag.mot.airecomp.3.jpg', 22, 1, 541, 505),
(100, 'EPM/', 'grupo1,2,3antebombasgrupo12antebomba.jpg', 10, 2, 497, 512),
(106, 'EPM/', 'grupo1,2,3mot.valv.compuerta1mot.1.jpg', 19, 1, 554, 503),
(108, 'EPM/', 'grupo1,2,3mot.valv.compuerta2mot.2.jpg', 38, 1, 564, 505),
(110, 'EPM/', 'grupo1,2,3mot.valv.compuerta3mot.3.jpg', 39, 1, 560, 513),
(112, 'EPM/', 'torredeenfriam.sist.bombeo1.jpg', 31, 1, 454, 493),
(118, 'EPM/', 'torredeenfriam.sist.bombeo4.jpg', 34, 1, 454, 493),
(120, 'EPM/', 'torredeenfriam.valv.comp.1.jpg', 40, 1, 358, 505),
(122, 'EPM/', 'torredeenfriam.valv.comp.2.jpg', 41, 1, 358, 505),
(126, 'EPM/', 'torredeenfriam.valv.comp.4.jpg', 43, 1, 358, 505),
(128, 'EPM/', 'compuertaembalsesist.detrans.2.jpg', 23, 2, 531, 499),
(129, 'EPM/', 'compuertaembalsesist.detrans.3.jpg', 23, 3, 486, 507),
(130, 'EPM/', 'compuertaembalsesist.detrans.1.jpg', 23, 1, 472, 495),
(134, 'EPM/', 'torredeenfriam.sist.bombeo2.jpg', 32, 1, 454, 493),
(136, 'EPM/', 'compuertasistemadetransmision2.jpg', 8, 2, 523, 492),
(138, 'EPM/', 'grupo1,2,3antebombasgrupo11antebomba.jpg', 10, 1, 496, 506),
(140, 'EPM/', 'grupo1,2,3antebombasgrupo13antebomba.jpg', 10, 3, 562, 511),
(143, 'EPM/', 'grupo1,2,3antebombasgrupo21antebomba.jpg', 11, 1, 517, 503),
(144, 'EPM/', 'grupo1,2,3antebombasgrupo23antebomba.jpg', 11, 3, 709, 501),
(146, 'EPM/', 'grupo1,2,3antebombasgrupo31antebomba.jpg', 12, 1, 517, 502),
(147, 'EPM/', 'grupo1,2,3antebombssgrupo33antebomba.jpg', 12, 3, 598, 514),
(149, 'EPM/', 'grupo1,2,3motob.valv.esf.1mot.1.jpg', 18, 1, 487, 500),
(151, 'EPM/', 'grupo1,2,3motob.valv.esf.2mot.2.jpg', 36, 1, 487, 500),
(153, 'EPM/', 'grupo1,2,3motob.valv.esf.3mot.3.jpg', 37, 1, 488, 500),
(155, 'EPM/', 'grupo1,2,3motobombasgrupo11motobomba.jpg', 15, 1, 491, 510),
(156, 'EPM/', 'grupo1,2,3motobombasgrupo12motobomba.jpg', 15, 2, 491, 500),
(157, 'EPM/', 'grupo1,2,3motobombasgrupo13motobomba.jpg', 15, 3, 538, 507),
(159, 'EPM/', 'grupo1,2,3motobombasgrupo21motobomba.jpg', 16, 1, 510, 497),
(160, 'EPM/', 'grupo1,2,3motobombasgrupo22motobomba.jpg', 16, 2, 467, 499),
(161, 'EPM/', 'grupo1,2,3motobombasgrupo23motobomba.jpg', 16, 3, 512, 495),
(163, 'EPM/', 'grupo1,2,3motobombasgrupo31motobomba.jpg', 17, 1, 448, 496),
(164, 'EPM/', 'grupo1,2,3motobombasgrupo32motobomba.jpg', 17, 2, 475, 510),
(165, 'EPM/', 'grupo1,2,3motobombasgrupo33motobomba.jpg', 17, 3, 546, 512),
(169, 'EPM/', 'grupo1,2,3grupo10w9701.jpg', 1, 1, 566, 501),
(170, 'EPM/', 'grupo1,2,3grupo10w9702.jpg', 1, 2, 652, 502),
(172, 'EPM/', 'grupo1,2,3grupo20w9711.jpg', 2, 1, 566, 501),
(173, 'EPM/', 'grupo1,2,3grupo20w9712.jpg', 2, 2, 652, 502),
(175, 'EPM/', 'grupo1,2,3grup30w9722.jpg', 3, 2, 652, 502),
(176, 'EPM/', 'grupo1,2,3grupo30w9721.jpg', 3, 1, 566, 501),
(178, 'EPM/', 'grupo4,5grupo40w9731.jpg', 5, 1, 566, 501),
(179, 'EPM/', 'grupo4,5grupo40w9732.jpg', 5, 2, 652, 502),
(181, 'EPM/', 'grupo4,5grupo50w9741.jpg', 6, 1, 566, 501),
(182, 'EPM/', 'grupo4,5grupo50w9742.jpg', 6, 2, 652, 502),
(186, 'EPM/', 'compuertasistemadetransmision1.jpg', 8, 1, 469, 496),
(196, 'EPM/', 'grupo1,2,3valvulaesferica.jpg', 4, 1, 635, 496),
(198, 'EPM/', 'grupo4,5valvulaesferica.jpg', 7, 1, 635, 496),
(203, 'EPM/', 'torredeenfriam.valv.comp.3.jpg', 42, 1, 359, 506),
(205, 'EPM/', 'torredeenfriam.sist.bombeo3.jpg', 33, 1, 454, 494),
(211, 'EPM/', 'pantanillo_plantadeemergenciamotogeneradomotordiesel.jpg', 9, 1, 594, 494),
(215, 'EPM/', 'rio_plantadeemergenciamotogeneradomotordiesel.jpg', 35, 1, 359, 506),
(217, 'EPM/', 'berlingrupo4sistemadebombeo4.jpg', 44, 1, 520, 500),
(219, 'EPM/', 'geronagrupo1sistemadebombeo1.jpg', 45, 1, 500, 500),
(221, 'EPM/', 'moscugrupo2sistemadebombeo2.jpg', 46, 1, 500, 500),
(223, 'EPM/', 'robledogrupo1sistemadebombeo1.jpg', 47, 1, 490, 500),
(225, 'EPM/', 'salvatorianosgrupo1sistemadebombeo1.jpg', 48, 1, 490, 500),
(227, 'EPM/', 'microcentralcampestreturbinahidrÃ¡ulicafrancis.jpg', 49, 1, 560, 500),
(229, 'EPM/', 'minicentralmanantialesturbinahidrÃ¡ulicafrancis.jpg', 50, 1, 530, 500);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `frecuencias`
--

CREATE TABLE `frecuencias` (
  `id_frecuencias` int NOT NULL,
  `descripcion` varchar(100) NOT NULL COMMENT 'Contiene el nombre de la frecuencia',
  `id_unidad` int DEFAULT '0',
  `abreviatura` varchar(15) DEFAULT NULL,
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
(11, 'Por condicion', 7, 'Por condicion', 'Dias', 0, 1, '2017-10-03 02:04:05', 2),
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
  `id_usuario` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `lubricantes`
--

INSERT INTO `lubricantes` (`id_lubricantes`, `descripcion`, `codigo_empresa`, `clase`, `tipo`, `categoria`, `marca`, `cod_clasificacion`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(2, 'CHAINGUARD HI-LOAD SPRAY', '', 'Mineral', 'Aceite', 'H2', 'ROCOL', 7, 1, '2017-08-05 19:08:36', 2),
(3, 'OMALA S2 G', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 9, 1, '2017-08-05 19:08:36', 2),
(4, 'OMALA S4 GX', '', 'Sintetico', 'Aceite', 'H2', 'SHELL', 9, 1, '2017-08-09 01:49:49', 2),
(5, 'TELLUS OIL', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 10, 1, '2017-08-05 19:08:36', 2),
(6, 'ULTRA COOLANT', '', 'Sintetico', 'Aceite', 'H2', 'INGERSOLL RAND', 9, 1, '2017-08-09 01:49:58', 2),
(7, 'GADUS S2 V220', '', 'Mineral', 'Grasa', 'H2', 'SHELL', 11, 1, '2017-08-09 01:48:15', 2),
(8, 'MOBILUX EP', '', 'Mineral', 'Grasa', 'H2', 'MOBIL', 11, 1, '2017-08-09 01:48:47', 2),
(9, 'SAPPHIRE PREMIER', '', 'Sintetico', 'Grasa', 'H2', 'RADCO', 11, 1, '2017-08-09 01:48:51', 2),
(10, 'WIRE ROPE DRESSING', '', 'Mineral', 'Grasa', 'H2', 'ROCOL', 14, 1, '2017-08-09 01:49:00', 2),
(11, 'LUBRICANTE GRAFITO MOLIBDENO', '', 'Mineral', 'Pelicula solida', 'H2', 'ABG', 9, 1, '2017-08-09 01:59:25', 2),
(12, 'Aero HF', '', 'Sintetico', 'Aceite', 'H2', 'Mobil', 5, 1, '2017-08-15 01:57:08', 2),
(13, 'Delvac 15W40', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 12, 1, '2017-08-15 01:57:08', 2),
(14, 'DTE 25', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 9, 1, '2017-08-15 01:57:08', 2),
(15, 'GRAFITO', '', 'Mineral', 'Pelicula solida', 'H2', 'Mobil', 9, 1, '2017-08-15 01:57:08', 2),
(16, 'DTE Heavy medium', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 21, 1, '2017-08-29 23:26:14', 2),
(17, 'Mobilith SHC 220', '', 'Sintetico', 'Grasa', 'H2', 'Mobil', 11, 1, '2017-08-15 01:57:08', 2),
(18, 'NanoLub EP PLUS 2', '', 'Mineral', 'Grasa', 'H2', 'Nanotech', 11, 1, '2017-08-30 00:44:45', 2),
(19, 'NanoLub Synthetic HT 2', '', 'Mineral', 'Grasa', 'H2', 'Nanotech', 11, 1, '2017-08-30 00:45:24', 2),
(20, 'RARUS 427', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 4, 1, '2017-09-06 19:49:27', 2),
(21, 'RARUS 428', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 3, 0, '2017-09-06 20:14:58', 2),
(22, 'RARUS 429', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 3, 0, '2017-09-06 20:15:11', 2),
(23, 'RARUS 430', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 3, 0, '2017-09-06 20:15:18', 2),
(24, 'SAE 40', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 8, 1, '2017-08-15 01:57:08', 2),
(25, 'SHC 629', '', 'Sintetico', 'Aceite', 'H2', 'Mobil', 6, 1, '2017-08-15 01:57:08', 2),
(26, 'SHC 632', '', 'Sintetico', 'Aceite', 'H2', 'Mobil', 7, 1, '2017-08-15 01:57:08', 2),
(27, 'SHC Rarus 1025', '', 'Sintetico', 'Aceite', 'H2', 'Mobil', 9, 1, '2017-08-15 01:57:08', 2),
(28, 'SHC Rarus 1025', 'Cod', 'Mineral', 'Aceite', 'H2', 'Mobil', 3, 0, '2017-09-06 20:16:01', 2),
(31, 'Mobilgrease XHP 222', '', 'Mineral', 'Grasa', 'H2', 'Mobil', 11, 1, '2017-08-30 21:56:19', 3),
(32, 'Gulf Bio Cables', '', 'Vegetal', 'Grasa', 'H2', 'Gulf', 11, 1, '2017-08-30 21:57:18', 3),
(33, 'DTE Medium', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 9, 1, '2017-09-01 19:41:19', 3),
(34, 'DTE Heavy', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 3, 1, '2017-09-02 01:25:47', 3),
(35, 'DTE 15 EXCEL', '', 'Sintetico', 'Aceite', 'H2', 'Mobil', 5, 1, '2017-12-14 20:34:16', 3),
(36, 'Cilynder 600W', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 19, 1, '2018-04-22 18:58:23', 2),
(37, 'SHC 625', '', 'Sintetico', 'Aceite', 'H2', 'Mobil', 9, 1, '2018-04-22 18:59:01', 2),
(38, 'Mobiltemp SHC 100', '', 'Sintetico', 'Grasa', 'H2', 'Mobil', 11, 1, '2018-04-22 18:59:28', 2),
(39, 'Mobiltemp SHC 460 Special', '', 'Sintetico', 'Grasa', 'H2', 'Mobil', 20, 1, '2018-04-22 18:59:52', 2),
(40, 'Polyrex EM 2', '', 'Mineral', 'Grasa', 'H2', 'Mobil', 24, 1, '2018-04-22 19:01:35', 2),
(41, 'Kaiser', '', 'Sintetico', 'Aceite', 'H2', 'Kaiser', 9, 1, '2018-04-23 23:47:35', 2),
(42, 'Mobilgear XP 150 EP1', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 6, 1, '2020-06-05 05:31:32', 2),
(43, 'Mobilgear XP 320 EP1', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 7, 1, '2020-06-05 05:32:09', 2),
(44, 'Bio AW 46', '', 'Sintetico', 'Aceite', 'H2', 'Renewable Lubricants', 9, 1, '2020-06-05 05:33:00', 2),
(45, 'Environ 32 AW', '', 'Mineral', 'Aceite', 'H1', 'PetrocanadÃ¡', 22, 1, '2020-06-05 05:33:53', 2),
(46, 'Beruplex PMC 42F', '', 'Mineral', 'Grasa', 'H2', 'Bechen', 23, 1, '2020-06-05 05:35:03', 2),
(47, 'Purity FG AW2', '', 'Mineral', 'Grasa', 'H1', 'PetrocanadÃ¡', 24, 1, '2020-06-05 05:36:34', 2),
(48, 'Ceritol CS 415 EP1', '', 'Mineral', 'Grasa', 'H2', 'Bechen', 25, 1, '2020-06-05 05:52:10', 2),
(49, 'HI LUB LO 2 MO', '', 'Mineral', 'Grasa', 'H2', 'Bechen', 26, 1, '2020-06-05 05:52:46', 2),
(50, 'Rarus 827', '', 'Sintetico', 'Aceite', 'H2', 'Mobil', 4, 1, '2020-06-22 21:20:16', 2),
(51, 'HI LUB SW2', '', 'Mineral', 'Grasa', 'H2', 'Bechen', 20, 1, '2020-06-22 21:22:22', 2),
(52, 'Hydrex 46', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 9, 1, '2020-06-30 02:31:43', 2),
(53, 'Environ MV 46', '', 'Mineral', 'Aceite', 'H2', 'Petrocanada', 9, 1, '2022-09-21 03:22:17', 2);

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
  `id_usuario` int NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `mecanismos`
--

INSERT INTO `mecanismos` (`id_mecanismos`, `codigoempresa`, `id_componente`, `descripcion`, `tipos_lub`, `consecutivo`, `tempoperacion`, `activo`, `fecha_registro`, `id_usuario`) VALUES
(1, '00', 1, 'Rodamiento superior lado ventilador', NULL, 1, 0, 1, '2020-06-04 16:52:00', 2),
(2, '00', 1, 'Rodamiento inferior lado acople', NULL, 2, 0, 1, '2020-06-04 16:52:39', 2),
(3, '00', 2, 'Cojinetes guÃ­a', NULL, 1, 0, 1, '2020-06-04 16:53:16', 2),
(4, '00', 2, 'Cojinetes guÃ­a impulsor', NULL, 2, 0, 1, '2020-06-04 16:53:39', 2),
(5, '00', 3, 'Rodamiento superior lado ventilador', NULL, 1, 0, 1, '2020-06-04 16:54:19', 2),
(6, '00', 3, 'Rodamiento inferior lado acople', NULL, 2, 0, 1, '2020-06-04 16:54:48', 2),
(7, '00', 4, 'Cojinetes guÃ­a', NULL, 1, 0, 1, '2020-06-04 16:55:09', 2),
(8, '00', 4, 'Cojinetes guÃ­a impulsor', NULL, 2, 0, 1, '2020-06-04 16:55:41', 2),
(9, '00', 5, 'Rodamiento superior lado ventilador', NULL, 1, 0, 1, '2020-06-04 16:56:14', 2),
(10, '00', 5, 'Rodamiento inferior lado acople', NULL, 2, 0, 1, '2020-06-04 16:56:38', 2),
(11, '00', 6, 'Cojinetes guÃ­a', NULL, 1, 0, 1, '2020-06-04 16:57:01', 2),
(12, '00', 6, 'Cojinetes guÃ­a impulsor', NULL, 2, 0, 1, '2020-06-04 16:57:27', 2),
(13, '00', 20, 'ServovÃ¡lvulas y actuadores', NULL, 1, 0, 1, '2020-06-04 17:10:57', 2),
(14, '00', 21, 'MuÃ±on lado izquierdo', NULL, 1, 0, 1, '2020-06-04 17:11:30', 2),
(15, '00', 21, 'MuÃ±on lado derecho', NULL, 2, 0, 1, '2020-06-04 17:11:51', 2),
(16, '00', 7, 'Rodamiento superior lado ventilador', NULL, 1, 0, 1, '2020-06-04 17:12:39', 2),
(17, '00', 7, 'Rodamiento inferior lado acople', NULL, 2, 0, 1, '2020-06-04 17:13:08', 2),
(18, '00', 8, 'Cojinetes guÃ­a', NULL, 1, 0, 1, '2020-06-04 17:13:32', 2),
(19, '00', 8, 'Cojinetes guÃ­a impulsor', NULL, 2, 0, 1, '2020-06-04 17:13:54', 2),
(20, '00', 9, 'Rodamiento superior lado ventilador', NULL, 1, 0, 1, '2020-06-04 17:14:15', 2),
(21, '00', 9, 'Rodamiento inferior lado acople', NULL, 2, 0, 1, '2020-06-04 17:14:35', 2),
(22, '00', 10, 'Cojinetes guÃ­a', NULL, 1, 0, 1, '2020-06-04 17:14:56', 2),
(23, '00', 10, 'Cojinetes guÃ­a impulsor', NULL, 2, 0, 1, '2020-06-04 17:15:22', 2),
(24, '00', 11, 'ServovÃ¡lvulas y actuadores', NULL, 1, 0, 1, '2020-06-04 17:15:53', 2),
(25, '00', 12, 'MuÃ±on lado izquierdo', NULL, 1, 0, 1, '2020-06-04 17:16:16', 2),
(26, '00', 12, 'MuÃ±on lado derecho', NULL, 2, 0, 1, '2020-06-04 17:16:38', 2),
(27, '00', 13, 'Rodamiento lado ventilador', NULL, 1, 0, 1, '2020-06-04 17:17:27', 2),
(28, '00', 0, 'Rodamiento lado acople', NULL, 2, 0, 1, '2020-06-04 17:17:50', 2),
(29, '00', 13, 'Rodamiento lado acople', NULL, 2, 0, 1, '2020-06-04 17:19:10', 2),
(30, '00', 14, 'Rodamientos y engranajes cilÃ­ndricos helicoidales', NULL, 1, 0, 1, '2020-06-04 17:20:26', 2),
(31, '00', 15, 'Rodamientos y engranajes cilÃ­ndricos helicoidales', NULL, 1, 0, 1, '2020-06-04 17:20:48', 2),
(32, '00', 16, 'Rodamiento lado acople', NULL, 1, 0, 1, '2020-06-04 17:21:12', 2),
(33, '00', 16, 'Rodamiento lado libre', NULL, 2, 0, 1, '2020-06-04 17:21:30', 2),
(34, '00', 17, 'PiÃ±ones y carreta', NULL, 1, 0, 1, '2020-06-04 17:22:04', 2),
(35, '00', 18, 'Pivote y cojinete liso lado derecho', NULL, 1, 0, 1, '2020-06-04 17:23:16', 2),
(36, '00', 18, 'Pivote y cojinete liso lado izquierdo', NULL, 2, 0, 1, '2020-06-04 17:23:38', 2),
(37, '00', 19, 'Cilindros, cigÃ¼eÃ±al y levas', NULL, 1, 0, 1, '2020-06-04 17:25:06', 2),
(38, '00', 22, 'Torones', NULL, 1, 0, 1, '2020-06-11 17:08:06', 2),
(39, '00', 23, 'Torones', NULL, 1, 0, 1, '2020-06-11 17:09:40', 2),
(40, '00', 24, 'Cojinete liso lado acople', NULL, 1, 0, 1, '2020-06-20 17:27:44', 2),
(41, '00', 24, 'Cojinete liso lado libre', NULL, 2, 0, 1, '2020-06-20 17:29:09', 2),
(42, '00', 25, 'DepÃ³sito, bomba, filtro, tuberÃ­a', NULL, 1, 0, 1, '2020-06-20 17:30:43', 2),
(43, '00', 26, 'Rodamiento lado acople', NULL, 1, 0, 1, '2020-06-20 17:35:48', 2),
(44, '00', 26, 'Rodamiento lado libre', NULL, 2, 0, 1, '2020-06-20 17:37:18', 2),
(45, '00', 27, 'Rodamiento lado libre', NULL, 1, 0, 1, '2020-06-20 17:41:09', 2),
(46, '00', 27, 'Rodamiento lado acople', NULL, 2, 0, 1, '2020-06-20 17:42:33', 2),
(47, '00', 29, 'Rodamiento lado acople', NULL, 1, 0, 1, '2020-06-20 17:43:29', 2),
(48, '00', 29, 'Rodamiento lado libre', NULL, 2, 0, 1, '2020-06-20 17:43:56', 2),
(49, '00', 30, 'Cojinete liso lado acople', NULL, 1, 0, 1, '2020-06-20 17:45:24', 2),
(50, '00', 30, 'Cojinete liso lado libre', NULL, 2, 0, 1, '2020-06-20 17:46:41', 2),
(51, '00', 31, 'DepÃ³sito, bomba, filtro, tuberÃ­a', NULL, 1, 0, 1, '2020-06-20 17:49:11', 2),
(52, '00', 32, 'Rodamiento lado acople', NULL, 1, 0, 1, '2020-06-20 17:52:45', 2),
(53, '00', 32, 'Rodamiento lado libre', NULL, 2, 0, 1, '2020-06-20 17:55:13', 2),
(54, '00', 33, 'ServovÃ¡lvulas, actuadores', NULL, 1, 0, 1, '2020-06-20 18:01:53', 2),
(55, '00', 34, 'MuÃ±on lado izquierdo', NULL, 1, 0, 1, '2020-06-20 18:05:51', 2),
(56, '00', 34, 'MuÃ±on lado derecho', NULL, 2, 0, 1, '2020-06-20 18:07:16', 2),
(57, '00', 35, 'Rodamientos y engranajes cilÃ­ndricos', NULL, 1, 0, 1, '2020-06-20 18:09:52', 2),
(58, '00', 36, 'Rodamientos y engranajes cilÃ­ndricos', NULL, 1, 0, 1, '2020-06-20 18:12:15', 2),
(59, '00', 37, 'Rodamiento lado libre', NULL, 1, 0, 1, '2020-06-20 18:14:40', 2),
(60, '00', 37, 'Rodamiento lado acople', NULL, 2, 0, 1, '2020-06-20 18:15:33', 2),
(61, '00', 39, 'CigÃ¼eÃ±al, pistÃ³n, casquetes', NULL, 1, 0, 1, '2020-06-20 18:16:49', 2),
(62, '00', 40, 'Rodamiento lado libre', NULL, 1, 0, 1, '2020-06-20 18:20:47', 2),
(63, '00', 40, 'Rodamiento lado acople', NULL, 2, 0, 1, '2020-06-20 18:21:24', 2),
(64, '00', 41, 'Rodamientos y engranajes sinfÃ­n corona', NULL, 1, 0, 1, '2020-06-20 18:22:31', 2),
(65, '00', 42, 'Rodamientos y engranajes cilÃ­ndricos helicoidales', NULL, 1, 0, 1, '2020-06-20 18:25:52', 2),
(66, '00', 43, 'Cojinete liso eje piÃ±Ã³n lado derecho', NULL, 1, 0, 1, '2020-06-20 18:28:41', 2),
(67, '00', 43, 'Cojinete liso eje piÃ±on lado izquierdo', NULL, 2, 0, 1, '2020-06-20 18:30:17', 2),
(68, '00', 43, 'Cojinete liso eje engranaje lado izquierdo', NULL, 3, 0, 1, '2020-06-20 18:31:40', 2),
(69, '00', 43, 'Cojinete liso eje engranaje lado derecho', NULL, 4, 0, 1, '2020-06-20 18:32:55', 2),
(70, '00', 43, 'PiÃ±Ã³n y engranaje', NULL, 5, 0, 1, '2020-06-20 18:34:24', 2),
(71, '00', 44, 'Cojinete liso eje piÃ±Ã³n lado derecho', NULL, 1, 0, 1, '2020-06-20 18:36:03', 2),
(72, '00', 44, 'Cojinete liso eje piÃ±on lado izquierdo', NULL, 2, 0, 1, '2020-06-20 18:37:02', 2),
(73, '00', 44, 'Cojinete liso eje engranaje lado izquierdo', NULL, 3, 0, 1, '2020-06-20 18:38:06', 2),
(74, '00', 44, 'Cojinete liso eje engranaje lado derecho', NULL, 4, 0, 1, '2020-06-20 18:40:40', 2),
(75, '00', 44, 'PiÃ±Ã³n y engranaje', NULL, 5, 0, 1, '2020-06-20 18:47:16', 2),
(76, '00', 45, 'Pivote y cojinete liso lado derecho', NULL, 1, 0, 1, '2020-06-20 18:49:00', 2),
(77, '00', 45, 'Pivote y cojinete liso lado izquierdo', NULL, 2, 0, 1, '2020-06-20 18:50:11', 2),
(78, '00', 46, 'Torones', NULL, 1, 0, 1, '2020-06-20 18:51:15', 2),
(79, '00', 47, 'Torones', NULL, 1, 0, 1, '2020-06-20 18:52:20', 2),
(80, '00', 48, 'SerovÃ¡lvula, actuador', NULL, 1, 0, 1, '2020-06-20 18:53:32', 2),
(81, '00', 49, 'Rodamiento lado acople', NULL, 1, 0, 1, '2020-06-20 18:55:41', 2),
(82, '00', 49, 'Rodamiento lado libre', NULL, 2, 0, 1, '2020-06-20 18:56:05', 2),
(83, '00', 50, 'Rodamientos y engranajes cilÃ­ndricos helicoidales', NULL, 1, 0, 1, '2020-06-20 18:56:51', 2),
(84, '00', 51, 'Torones', NULL, 1, 0, 1, '2020-06-20 18:58:39', 2),
(85, '00', 52, 'Torones', NULL, 1, 0, 1, '2020-06-20 18:59:32', 2),
(86, '00', 53, 'Rodamiento lado libre', NULL, 1, 0, 1, '2020-06-20 19:00:45', 2),
(87, '00', 53, 'Rodamiento lado acople', NULL, 2, 0, 1, '2020-06-20 19:01:13', 2),
(88, '00', 54, 'Rodamiento lado libre', NULL, 1, 0, 1, '2020-06-20 19:05:45', 2),
(89, '00', 54, 'Rodamiento lado acople', NULL, 2, 0, 1, '2020-06-20 19:06:11', 2),
(90, '00', 55, 'Rodamiento lado acople', NULL, 1, 0, 1, '2020-06-20 19:06:54', 2),
(91, '00', 55, 'Rodamiento lado libre', NULL, 2, 0, 1, '2020-06-20 19:07:23', 2),
(92, '00', 56, 'Cilindros, cigÃ¼eÃ±al, levas', NULL, 1, 0, 1, '2020-06-20 19:08:32', 2),
(93, '00', 57, 'Cojinete liso lado acople', NULL, 1, 0, 1, '2020-06-20 19:12:24', 0),
(94, '00', 57, 'Cojinete liso lado libre', NULL, 2, 0, 1, '2020-06-20 19:12:24', 0),
(95, '00', 58, 'DepÃ³sito, bomba, filtro, tuberÃ­a', NULL, 1, 0, 1, '2020-06-20 19:12:24', 0),
(96, '00', 59, 'Rodamiento lado acople', NULL, 1, 0, 1, '2020-06-20 19:12:24', 0),
(97, '00', 59, 'Rodamiento lado libre', NULL, 2, 0, 1, '2020-06-20 19:12:24', 0),
(98, '00', 60, 'Cojinete liso lado acople', NULL, 1, 0, 1, '2020-06-20 19:12:39', 0),
(99, '00', 60, 'Cojinete liso lado libre', NULL, 2, 0, 1, '2020-06-20 19:12:39', 0),
(100, '00', 61, 'DepÃ³sito, bomba, filtro, tuberÃ­a', NULL, 1, 0, 1, '2020-06-20 19:12:39', 0),
(101, '00', 62, 'Rodamiento lado acople', NULL, 1, 0, 1, '2020-06-20 19:12:39', 0),
(102, '00', 62, 'Rodamiento lado libre', NULL, 2, 0, 1, '2020-06-20 19:12:39', 0),
(103, '00', 63, 'Rodamiento lado libre', NULL, 1, 0, 1, '2020-06-20 19:13:20', 0),
(104, '00', 63, 'Rodamiento lado acople', NULL, 2, 0, 1, '2020-06-20 19:13:20', 0),
(105, '00', 65, 'Rodamiento lado acople', NULL, 1, 0, 1, '2020-06-20 19:13:20', 0),
(106, '00', 65, 'Rodamiento lado libre', NULL, 2, 0, 1, '2020-06-20 19:13:20', 0),
(107, '00', 66, 'Cojinete liso lado acople', NULL, 1, 0, 1, '2020-06-20 19:13:53', 0),
(108, '00', 66, 'Cojinete liso lado libre', NULL, 2, 0, 1, '2020-06-20 19:13:53', 0),
(109, '00', 67, 'DepÃ³sito, bomba, filtro, tuberÃ­a', NULL, 1, 0, 1, '2020-06-20 19:13:53', 0),
(110, '00', 68, 'Rodamiento lado acople', NULL, 1, 0, 1, '2020-06-20 19:13:53', 0),
(111, '00', 68, 'Rodamiento lado libre', NULL, 2, 0, 1, '2020-06-20 19:13:53', 0),
(112, '00', 69, 'Cojinete liso lado acople', NULL, 1, 0, 1, '2020-06-20 19:14:00', 0),
(113, '00', 69, 'Cojinete liso lado libre', NULL, 2, 0, 1, '2020-06-20 19:14:00', 0),
(114, '00', 70, 'DepÃ³sito, bomba, filtro, tuberÃ­a', NULL, 1, 0, 1, '2020-06-20 19:14:00', 0),
(115, '00', 71, 'Rodamiento lado acople', NULL, 1, 0, 1, '2020-06-20 19:14:00', 0),
(116, '00', 71, 'Rodamiento lado libre', NULL, 2, 0, 1, '2020-06-20 19:14:00', 0),
(117, '00', 72, 'Rodamiento lado libre', NULL, 1, 0, 1, '2020-06-20 19:14:27', 0),
(118, '00', 72, 'Rodamiento lado acople', NULL, 2, 0, 1, '2020-06-20 19:14:27', 0),
(119, '00', 74, 'CigÃ¼eÃ±al, pistÃ³n, casquetes', NULL, 1, 0, 1, '2020-06-20 19:14:27', 0),
(120, '00', 75, 'Rodamiento lado libre', NULL, 1, 0, 1, '2020-06-20 19:14:34', 0),
(121, '00', 75, 'Rodamiento lado acople', NULL, 2, 0, 1, '2020-06-20 19:14:34', 0),
(122, '00', 77, 'CigÃ¼eÃ±al, pistÃ³n, casquetes', NULL, 1, 0, 1, '2020-06-20 19:14:34', 0),
(123, '00', 78, 'Rodamiento lado libre', NULL, 1, 0, 1, '2020-06-20 19:14:56', 0),
(124, '00', 78, 'Rodamiento lado acople', NULL, 2, 0, 1, '2020-06-20 19:14:56', 0),
(125, '00', 79, 'Rodamiento lado libre', NULL, 1, 0, 1, '2020-06-20 19:15:01', 0),
(126, '00', 79, 'Rodamiento lado acople', NULL, 2, 0, 1, '2020-06-20 19:15:01', 0),
(127, '00', 80, 'Rodamiento lado libre', NULL, 1, 0, 1, '2020-06-20 19:15:06', 0),
(128, '00', 80, 'Rodamiento lado acople', NULL, 2, 0, 1, '2020-06-20 19:15:06', 0),
(129, '00', 81, 'Rodamiento lado libre', NULL, 1, 0, 1, '2020-06-20 19:15:09', 0),
(130, '00', 81, 'Rodamiento lado acople', NULL, 2, 0, 1, '2020-06-20 19:15:09', 0),
(131, '00', 82, 'Rodamiento lado libre', NULL, 1, 0, 1, '2020-06-20 19:15:13', 0),
(132, '00', 82, 'Rodamiento lado acople', NULL, 2, 0, 1, '2020-06-20 19:15:13', 0),
(133, '00', 83, 'Rodamiento lado libre', NULL, 1, 0, 1, '2020-06-20 19:15:26', 0),
(134, '00', 83, 'Rodamiento lado acople', NULL, 2, 0, 1, '2020-06-20 19:15:26', 0),
(135, '00', 84, 'Rodamiento lado acople', NULL, 1, 0, 1, '2020-06-20 19:15:26', 0),
(136, '00', 84, 'Rodamiento lado libre', NULL, 2, 0, 1, '2020-06-20 19:15:26', 0),
(137, '00', 85, 'Rodamiento lado libre', NULL, 1, 0, 1, '2020-06-20 19:15:30', 0),
(138, '00', 85, 'Rodamiento lado acople', NULL, 2, 0, 1, '2020-06-20 19:15:30', 0),
(139, '00', 86, 'Rodamiento lado acople', NULL, 1, 0, 1, '2020-06-20 19:15:30', 0),
(140, '00', 86, 'Rodamiento lado libre', NULL, 2, 0, 1, '2020-06-20 19:15:30', 0),
(141, '00', 87, 'Rodamiento lado libre', NULL, 1, 0, 1, '2020-06-20 19:15:35', 0),
(142, '00', 87, 'Rodamiento lado acople', NULL, 2, 0, 1, '2020-06-20 19:15:35', 0),
(143, '00', 88, 'Rodamiento lado acople', NULL, 1, 0, 1, '2020-06-20 19:15:35', 0),
(144, '00', 88, 'Rodamiento lado libre', NULL, 2, 0, 1, '2020-06-20 19:15:35', 0),
(145, '00', 89, 'ServovÃ¡lvulas, actuadores', NULL, 1, 0, 1, '2020-06-22 19:10:37', 0),
(146, '00', 90, 'MuÃ±on lado izquierdo', NULL, 1, 0, 1, '2020-06-22 19:10:37', 0),
(147, '00', 90, 'MuÃ±on lado derecho', NULL, 2, 0, 1, '2020-06-22 19:10:37', 0),
(148, '00', 91, 'ServovÃ¡lvulas, actuadores', NULL, 1, 0, 1, '2020-06-22 19:10:43', 0),
(149, '00', 92, 'MuÃ±on lado izquierdo', NULL, 1, 0, 1, '2020-06-22 19:10:43', 0),
(150, '00', 92, 'MuÃ±on lado derecho', NULL, 2, 0, 1, '2020-06-22 19:10:43', 0),
(151, '00', 93, 'Rodamientos y engranajes cilÃ­ndricos', NULL, 1, 0, 1, '2020-06-22 19:10:58', 0),
(152, '00', 94, 'Rodamientos y engranajes cilÃ­ndricos', NULL, 1, 0, 1, '2020-06-22 19:10:58', 0),
(153, '00', 95, 'Rodamientos y engranajes cilÃ­ndricos', NULL, 1, 0, 1, '2020-06-22 19:11:03', 0),
(154, '00', 96, 'Rodamientos y engranajes cilÃ­ndricos', NULL, 1, 0, 1, '2020-06-22 19:11:03', 0),
(155, '00', 97, 'Tuerca y tornillo', NULL, 1, 0, 1, '2020-06-23 21:38:12', 2),
(156, '00', 98, 'Tuerca y tornillo', NULL, 1, 0, 1, '2020-06-23 21:39:51', 2),
(157, '00', 99, 'Tuerca y tornillo', NULL, 1, 0, 1, '2020-06-23 21:40:58', 2),
(158, '00', 100, 'Tuerca y tornillo', NULL, 1, 0, 1, '2020-06-23 21:45:43', 2),
(159, '00', 101, 'Rodamientos y engranajes cilÃ­ndricos', NULL, 1, 0, 1, '2020-06-23 21:46:51', 2),
(160, '00', 102, 'Tuerca y tornillo', NULL, 1, 0, 1, '2020-06-23 21:49:33', 0),
(161, '00', 103, 'Rodamientos y engranajes cilÃ­ndricos', NULL, 1, 0, 1, '2020-06-23 21:49:33', 0),
(162, '00', 104, 'Tuerca y tornillo', NULL, 1, 0, 1, '2020-06-23 21:49:38', 0),
(163, '00', 105, 'Rodamientos y engranajes cilÃ­ndricos', NULL, 1, 0, 1, '2020-06-23 21:49:38', 0),
(164, '00', 106, 'Tuerca y tornillo', NULL, 1, 0, 1, '2020-06-23 21:49:44', 0),
(165, '00', 107, 'Rodamientos y engranajes cilÃ­ndricos', NULL, 1, 0, 1, '2020-06-23 21:49:44', 0),
(166, '00', 108, 'Rodamiento de rodillos cilÃ­ndricos NU 324 lado libre', NULL, 1, 0, 1, '2022-09-21 03:17:28', 2),
(167, '00', 109, 'Rodamiento rÃ­gido de bolas 6220 lado acople', NULL, 1, 0, 1, '2022-09-21 03:24:56', 2),
(168, '00', 109, 'Rodamiento de bolas de contacto angular 7220 lado libre', NULL, 2, 0, 1, '2022-09-21 03:26:52', 2),
(169, '00', 110, 'Rodamiento de rodillos cilÃ­ndricos NU 320 lado libre', NULL, 1, 0, 1, '2022-09-21 03:29:42', 2),
(170, '00', 110, 'Rodamiento rÃ­gido de bolas 6320 lado acople', NULL, 1, 0, 1, '2022-09-21 03:31:27', 2),
(171, '00', 111, 'Rodamiento rÃ­gido de bolas 6212 lado acople', NULL, 1, 0, 1, '2022-09-21 03:32:50', 2),
(172, '00', 111, 'Rodamiento rÃ­gido de bolas 6212 lado libre', NULL, 2, 0, 1, '2022-09-21 03:33:50', 2),
(173, '00', 119, 'Rodamiento rÃ­gido de bolas 6316 lado ventilador', NULL, 1, 0, 1, '2022-09-21 03:35:18', 2),
(174, '00', 119, 'Rodamiento rÃ­gido de bolas 6320 lado acople', NULL, 2, 0, 1, '2022-09-21 03:36:15', 2),
(175, '00', 120, 'Rodamiento de rodillos cilÃ­ndricos NU 216E lado acople', NULL, 1, 0, 1, '2022-09-21 03:37:04', 2),
(176, '00', 120, 'Rodamiento de rodillos cilÃ­ndricos NU 216E lado libre', NULL, 2, 0, 1, '2022-09-21 03:37:54', 2),
(177, '00', 112, 'Rodamiento de rodillos cilÃ­ndricos NU 216 lado ventilador', NULL, 1, 0, 1, '2022-09-21 03:39:24', 2),
(178, '00', 112, 'Rodamiento rÃ­gido de bolas 6322 C3 lado acople', NULL, 2, 0, 1, '2022-09-21 04:06:00', 2),
(179, '00', 113, 'Rodamiento rÃ­gido de bolas 6320 lado acople', NULL, 1, 0, 1, '2022-09-21 04:07:07', 2),
(180, '00', 114, 'Rodamiento rÃ­gido de bolas 6324 lado libre', NULL, 1, 0, 1, '2022-09-21 04:09:05', 2),
(181, '00', 114, 'Rodamiento rÃ­gido de bolas 6328 lado acople', NULL, 2, 0, 1, '2022-09-21 04:10:02', 2),
(182, '00', 115, 'Rodamiento de rodillos cilÃ­ndricos NU 320 lado acople', NULL, 1, 0, 1, '2022-09-21 04:12:15', 2),
(183, '00', 115, 'Rodamiento de una hilera de bolas de contacto angular 7320 lado libre', NULL, 2, 0, 1, '2022-09-21 04:13:34', 2),
(184, '00', 116, 'Rodamiento de bolas de contacto angular 7222 lado libre', NULL, 1, 0, 1, '2022-09-21 04:19:23', 2),
(185, '00', 116, 'Rodamiento de bolas de contacto angular 7222 lado acople', NULL, 2, 0, 1, '2022-09-21 04:20:54', 2),
(186, '00', 116, 'Rodamientos (2) axiales de rodillos 29322 lado central', NULL, 3, 0, 1, '2022-09-21 04:22:21', 2),
(187, '00', 116, 'Rodamiento rÃ­gido de bolas 6328 lado acople', NULL, 4, 0, 1, '2022-09-21 04:23:38', 2),
(188, '00', 117, 'Rodamiento de rodillos cilÃ­ndricos NU 320 lado acople', NULL, 1, 0, 1, '2022-09-21 04:24:49', 2),
(189, '00', 117, 'Rodamiento de una hilera de bolas de contacto angular 7320 lado libre', NULL, 2, 0, 1, '2022-09-21 04:26:08', 2),
(190, '00', 118, 'Cojinete liso lado acople', NULL, 1, 0, 1, '2022-09-21 04:27:51', 2),
(191, '00', 118, 'Cojinete liso lado libre', NULL, 2, 0, 1, '2022-09-21 04:29:37', 2);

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
(1, 34, 22, 12, 8, 24, 120, 1, 2, 1014, 46, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(2, 35, 28, 8, 7, 24, 15, 2, 2, 1006, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(3, 36, 28, 8, 7, 24, 15, 2, 2, 1006, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(4, 32, 22, 12, 8, 24, 60, 1, 2, 1014, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(5, 33, 22, 12, 8, 24, 60, 1, 2, 1014, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(6, 29, 23, 8, 7, 28, 5, 1, 2, 1009, 40, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(7, 27, 23, 8, 7, 28, 5, 1, 2, 1009, 40, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(8, 30, 16, 9, 3, 9, 5, 1, 4, 993, 42, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(9, 30, 16, 5, 10, 9, 10, 1, 1, 1019, 42, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(10, 31, 17, 9, 3, 9, 5, 1, 4, 994, 43, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(11, 31, 17, 5, 10, 9, 60, 1, 1, 1020, 43, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(12, 3, 21, 4, 3, 36, 15, 2, 1, 998, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(13, 4, 23, 8, 3, 24, 10, 1, 2, 995, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(14, 2, 15, 10, 7, 7, 10, 1, 4, 1003, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(15, 2, 15, 9, 3, 7, 5, 1, 4, 990, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(16, 2, 15, 5, 11, 7, 30, 1, 1, 1023, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(17, 1, 15, 10, 7, 7, 10, 1, 4, 1003, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(18, 1, 15, 9, 3, 7, 5, 1, 4, 990, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(19, 1, 15, 5, 11, 7, 30, 1, 1, 1023, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(20, 7, 21, 4, 3, 36, 15, 2, 1, 998, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(21, 8, 23, 8, 3, 24, 10, 1, 2, 995, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(22, 6, 15, 10, 7, 7, 10, 1, 4, 1003, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(23, 6, 15, 9, 3, 7, 5, 1, 4, 990, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(24, 6, 15, 5, 11, 7, 30, 1, 1, 1023, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(25, 5, 15, 10, 7, 7, 10, 1, 4, 1003, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(26, 5, 15, 9, 3, 7, 5, 1, 4, 990, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(27, 5, 15, 5, 11, 7, 30, 1, 1, 1023, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(28, 11, 21, 4, 3, 36, 15, 2, 1, 998, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(29, 12, 23, 8, 3, 24, 10, 1, 2, 995, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(30, 10, 15, 10, 7, 7, 10, 1, 4, 1003, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(31, 10, 15, 9, 3, 7, 5, 1, 4, 990, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(32, 10, 15, 5, 11, 7, 30, 1, 1, 1023, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(33, 9, 15, 10, 7, 7, 10, 1, 4, 1003, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(34, 9, 15, 9, 3, 7, 5, 1, 4, 990, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(35, 9, 15, 5, 11, 7, 30, 1, 1, 1023, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(36, 15, 23, 8, 7, 24, 5, 1, 2, 1006, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(37, 14, 23, 8, 7, 24, 5, 1, 2, 1006, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(38, 13, 27, 10, 7, 6, 10, 1, 4, 1001, 52, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(39, 13, 27, 9, 3, 6, 5, 1, 4, 989, 52, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(40, 13, 27, 5, 11, 6, 30, 1, 1, 1022, 52, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(41, 13, 27, 16, 8, 6, 15, 1, 8, 1013, 52, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(42, 18, 21, 4, 3, 36, 15, 2, 1, 998, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(43, 19, 23, 8, 3, 24, 10, 1, 2, 995, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(44, 17, 15, 10, 7, 7, 10, 1, 4, 1003, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(45, 17, 15, 9, 3, 7, 5, 1, 4, 990, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(46, 17, 15, 5, 11, 7, 30, 1, 1, 1023, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(47, 16, 15, 10, 7, 7, 10, 1, 4, 1003, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(48, 16, 15, 9, 3, 7, 5, 1, 4, 990, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(49, 16, 15, 5, 11, 7, 30, 1, 1, 1023, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(50, 22, 21, 4, 3, 36, 15, 2, 1, 998, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(51, 23, 23, 8, 3, 24, 10, 1, 2, 995, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(52, 21, 15, 10, 7, 7, 10, 1, 4, 1003, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(53, 21, 15, 9, 3, 7, 5, 1, 4, 990, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(54, 21, 15, 5, 11, 7, 30, 1, 1, 1023, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(55, 20, 15, 10, 7, 7, 10, 1, 4, 1003, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(56, 20, 15, 9, 3, 7, 5, 1, 4, 990, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(57, 20, 15, 5, 11, 7, 30, 1, 1, 1023, 44, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(58, 26, 23, 8, 7, 24, 5, 1, 2, 1006, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(59, 25, 23, 8, 7, 24, 5, 1, 2, 1006, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(60, 24, 27, 10, 7, 6, 10, 1, 4, 1001, 52, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(61, 24, 27, 9, 3, 6, 5, 1, 4, 989, 52, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(62, 24, 27, 5, 11, 6, 30, 1, 1, 1022, 52, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(63, 24, 27, 16, 8, 6, 15, 1, 8, 1013, 52, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(64, 37, 27, 10, 7, 35, 10, 1, 4, 1010, 13, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(65, 37, 27, 9, 3, 35, 5, 1, 4, 996, 13, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(66, 37, 27, 5, 11, 35, 30, 1, 1, 1025, 13, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(67, 37, 27, 16, 8, 35, 15, 1, 8, 1016, 13, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(68, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(69, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(70, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(71, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(72, 38, 29, 13, 7, 24, 15, 1, 2, 1008, 51, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(73, 39, 29, 13, 7, 24, 15, 1, 2, 1008, 51, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(74, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(75, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(76, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(77, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(78, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(79, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(80, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(82, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(83, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(84, 40, 12, 4, 11, 36, 0, 1, 4, 1026, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(85, 41, 12, 4, 11, 36, 0, 1, 4, 1026, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(86, 42, 12, 10, 7, 36, 10, 1, 4, 1012, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(87, 42, 12, 9, 3, 36, 5, 1, 4, 998, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(88, 42, 12, 5, 11, 36, 60, 1, 1, 1026, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 40.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(89, 42, 12, 16, 8, 36, 15, 1, 4, 1017, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(90, 43, 23, 8, 5, 27, 10, 1, 2, 1000, 49, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(91, 44, 23, 8, 5, 27, 10, 1, 2, 1000, 49, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(92, 45, 23, 8, 7, 28, 10, 1, 2, 1009, 40, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(93, 46, 23, 8, 7, 28, 10, 1, 2, 1009, 40, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(94, 47, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(95, 48, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(96, 49, 12, 4, 11, 36, 0, 1, 4, 1026, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(97, 50, 12, 4, 11, 36, 0, 1, 4, 1026, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(98, 51, 12, 10, 7, 36, 10, 1, 4, 1012, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(99, 51, 12, 9, 3, 36, 5, 1, 4, 998, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(100, 51, 12, 5, 11, 36, 60, 1, 1, 1026, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 110.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(101, 51, 12, 16, 8, 36, 15, 1, 4, 1017, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(102, 52, 30, 10, 7, 7, 10, 1, 4, 1003, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(103, 52, 30, 9, 3, 7, 5, 1, 4, 990, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(104, 52, 30, 5, 11, 7, 30, 1, 1, 1023, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(105, 53, 30, 10, 7, 7, 10, 1, 4, 1003, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(106, 53, 30, 9, 3, 7, 5, 1, 4, 990, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(107, 53, 30, 5, 11, 7, 30, 1, 1, 1023, 44, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(108, 54, 26, 10, 7, 6, 10, 1, 4, 1001, 52, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(109, 54, 26, 9, 3, 6, 5, 1, 4, 989, 52, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(110, 54, 26, 5, 11, 6, 30, 1, 1, 1022, 52, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(111, 54, 26, 16, 8, 6, 15, 1, 4, 1013, 52, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(112, 55, 23, 8, 7, 24, 10, 1, 2, 1006, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(113, 56, 23, 8, 7, 24, 10, 1, 2, 1006, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(114, 57, 16, 5, 10, 9, 30, 1, 1, 1020, 43, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(115, 57, 16, 9, 5, 9, 30, 1, 4, 999, 43, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(116, 58, 22, 12, 10, 24, 30, 1, 2, 1021, 48, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(117, 59, 23, 8, 7, 28, 10, 1, 2, 1009, 40, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(119, 61, 16, 10, 7, 8, 10, 1, 4, 1005, 50, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(120, 61, 16, 9, 3, 8, 5, 1, 4, 992, 50, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(121, 61, 16, 5, 11, 8, 30, 1, 1, 1024, 50, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(122, 62, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(123, 63, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(124, 64, 16, 9, 3, 9, 5, 1, 4, 993, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(125, 64, 16, 5, 10, 9, 10, 1, 1, 1019, 42, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(126, 65, 16, 9, 3, 9, 5, 1, 4, 994, 43, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(127, 65, 16, 5, 10, 9, 60, 1, 1, 1020, 43, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(128, 66, 29, 13, 7, 24, 5, 1, 2, 1006, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(129, 67, 29, 13, 7, 24, 5, 1, 2, 1006, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(130, 68, 29, 13, 7, 24, 5, 1, 2, 1006, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(131, 69, 29, 13, 7, 24, 5, 1, 2, 1006, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(132, 70, 29, 13, 7, 24, 15, 1, 2, 1008, 51, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(133, 71, 29, 13, 7, 24, 5, 1, 2, 1006, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(134, 72, 29, 13, 7, 24, 5, 1, 2, 1006, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(135, 73, 29, 13, 7, 24, 5, 1, 2, 1006, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(136, 74, 29, 13, 7, 24, 5, 1, 2, 1006, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(137, 75, 29, 13, 7, 24, 15, 1, 2, 1008, 51, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(138, 76, 28, 8, 7, 24, 15, 1, 2, 1006, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(139, 77, 28, 8, 7, 24, 15, 1, 2, 1006, 46, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(140, 78, 29, 13, 7, 24, 15, 1, 2, 1008, 51, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(141, 79, 29, 13, 7, 24, 15, 1, 2, 1008, 51, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(142, 80, 26, 9, 3, 6, 5, 1, 4, 989, 52, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(143, 80, 26, 5, 10, 6, 10, 1, 1, 1018, 52, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(144, 81, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(145, 82, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(146, 83, 16, 9, 3, 9, 5, 1, 4, 994, 43, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(147, 83, 16, 5, 10, 9, 60, 1, 1, 1020, 43, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 25.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(148, 84, 29, 13, 7, 24, 15, 1, 2, 1008, 51, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(149, 85, 29, 13, 7, 24, 15, 1, 2, 1008, 51, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(150, 86, 23, 8, 7, 28, 10, 1, 2, 1009, 40, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(151, 87, 23, 8, 7, 28, 10, 1, 2, 1009, 40, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(152, 88, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(153, 89, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(154, 90, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(155, 91, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(156, 92, 26, 10, 7, 35, 10, 1, 4, 1010, 13, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(157, 92, 26, 9, 3, 35, 5, 1, 4, 996, 13, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(158, 92, 26, 5, 11, 35, 30, 1, 1, 1025, 13, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(159, 92, 26, 16, 8, 35, 15, 1, 4, 1016, 13, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(160, 93, 12, 4, 11, 36, 0, 1, 4, 1026, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(161, 94, 12, 4, 11, 36, 0, 1, 4, 1026, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(162, 95, 12, 10, 7, 36, 10, 1, 4, 1012, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(163, 95, 12, 9, 3, 36, 5, 1, 4, 998, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 100.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(164, 95, 12, 5, 11, 36, 60, 1, 1, 1026, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 40.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(165, 95, 12, 16, 8, 36, 15, 1, 4, 1017, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(166, 96, 23, 8, 5, 27, 10, 1, 2, 1000, 49, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(167, 97, 23, 8, 5, 27, 10, 1, 2, 1000, 49, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(168, 98, 12, 4, 11, 36, 0, 1, 4, 1026, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(169, 99, 12, 4, 11, 36, 0, 1, 4, 1026, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(170, 100, 12, 10, 7, 36, 10, 1, 4, 1012, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(171, 100, 12, 9, 3, 36, 5, 1, 4, 998, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 100.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(172, 100, 12, 5, 11, 36, 60, 1, 1, 1026, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 40.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(173, 100, 12, 16, 8, 36, 15, 1, 4, 1017, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(174, 101, 23, 8, 5, 27, 10, 1, 2, 1000, 49, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(175, 102, 23, 8, 5, 27, 10, 1, 2, 1000, 49, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(176, 103, 23, 8, 7, 28, 10, 1, 2, 1009, 40, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 20.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(177, 104, 23, 8, 7, 28, 10, 1, 2, 1009, 40, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 20.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(178, 105, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(179, 106, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(180, 107, 12, 4, 11, 36, 0, 1, 4, 1026, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(181, 108, 12, 4, 11, 36, 0, 1, 4, 1026, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(182, 109, 12, 10, 7, 36, 10, 1, 4, 1012, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(183, 109, 12, 9, 3, 36, 5, 1, 4, 998, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 100.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(184, 109, 12, 5, 11, 36, 60, 1, 1, 1026, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 110.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(185, 109, 12, 16, 8, 36, 15, 1, 4, 1017, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(186, 110, 30, 10, 7, 7, 10, 1, 4, 1003, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(187, 110, 30, 9, 3, 7, 5, 1, 4, 990, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 100.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(188, 110, 30, 5, 11, 7, 30, 1, 1, 1023, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 2.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(189, 111, 30, 10, 7, 7, 10, 1, 4, 1003, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(190, 111, 30, 9, 3, 7, 5, 1, 4, 990, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 100.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(191, 111, 30, 5, 11, 7, 30, 1, 1, 1023, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 2.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(192, 112, 12, 4, 11, 36, 0, 1, 4, 1026, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(193, 113, 12, 4, 11, 36, 0, 1, 4, 1026, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(194, 114, 12, 10, 7, 36, 10, 1, 4, 1012, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(195, 114, 12, 9, 3, 36, 5, 1, 4, 998, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 100.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(196, 114, 12, 5, 11, 36, 60, 1, 1, 1026, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 110.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(197, 114, 12, 16, 8, 36, 15, 1, 4, 1017, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(198, 115, 30, 10, 7, 7, 10, 1, 4, 1003, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(199, 115, 30, 9, 3, 7, 5, 1, 4, 990, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 100.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(200, 115, 30, 5, 11, 7, 30, 1, 1, 1023, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 2.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(201, 116, 30, 10, 7, 7, 10, 1, 4, 1003, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(202, 116, 30, 9, 3, 7, 5, 1, 4, 990, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 100.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(203, 116, 30, 5, 11, 7, 30, 1, 1, 1023, 44, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 2.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(204, 117, 23, 8, 7, 7, 10, 1, 2, 1002, 40, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(205, 118, 23, 8, 7, 7, 10, 1, 2, 1002, 40, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(206, 119, 16, 10, 7, 8, 10, 1, 4, 1005, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(207, 119, 16, 9, 3, 8, 5, 1, 4, 992, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 100.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(208, 119, 16, 5, 11, 8, 30, 1, 1, 1024, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(210, 121, 23, 8, 7, 7, 10, 1, 2, 1002, 40, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(211, 122, 16, 10, 7, 8, 10, 1, 4, 1005, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(212, 122, 16, 9, 3, 8, 5, 1, 4, 992, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 100.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(213, 122, 16, 5, 11, 8, 30, 1, 1, 1024, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(214, 123, 23, 8, 7, 28, 10, 1, 2, 1009, 40, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(215, 124, 23, 8, 7, 28, 10, 1, 2, 1009, 40, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(216, 125, 23, 8, 7, 28, 10, 1, 2, 1009, 40, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(217, 126, 23, 8, 7, 28, 10, 1, 2, 1009, 40, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(218, 127, 23, 8, 7, 28, 10, 1, 2, 1009, 40, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(219, 128, 23, 8, 7, 28, 10, 1, 2, 1009, 40, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(220, 129, 23, 8, 7, 28, 10, 1, 2, 1009, 40, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(221, 130, 23, 8, 7, 28, 10, 1, 2, 1009, 40, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(222, 131, 23, 8, 7, 28, 10, 1, 2, 1009, 40, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(223, 132, 23, 8, 7, 28, 10, 1, 2, 1009, 40, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(224, 133, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(225, 134, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(226, 135, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(227, 136, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(228, 137, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(229, 138, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(230, 139, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(231, 140, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(232, 141, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(233, 142, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(234, 143, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(235, 144, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(236, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(237, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(238, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(239, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(240, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(241, 145, 26, 10, 7, 6, 10, 1, 4, 1001, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(242, 145, 26, 9, 3, 6, 5, 1, 4, 989, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 100.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(243, 145, 26, 5, 11, 6, 30, 1, 1, 1022, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(244, 145, 26, 16, 8, 6, 15, 1, 4, 1013, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(245, 146, 23, 8, 7, 24, 10, 1, 2, 1006, 46, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 100.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(246, 147, 23, 8, 7, 24, 10, 1, 2, 1006, 46, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 100.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(247, 148, 26, 10, 7, 6, 10, 1, 4, 1001, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(248, 148, 26, 9, 3, 6, 5, 1, 4, 989, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 100.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(249, 148, 26, 5, 11, 6, 30, 1, 1, 1022, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 50.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL);
INSERT INTO `mec_met` (`id_mec_met`, `id_mecanismos`, `id_metodos`, `id_tareas`, `id_frecuencias`, `id_aplicacion`, `minutos_ejecucion`, `puntos`, `id_unidad_cant`, `id_simbologia`, `cod_lubricante`, `observaciones`, `ultima_fecha_ejec`, `proxima_fecha_ejec`, `horas_acum_ult_prog`, `horas_acum_prox_prog`, `indnivel`, `indnivel_Diametro`, `indnivel_Longitud`, `tuboventeo`, `valvuladrenaje`, `rotulolubaceite`, `indtemp`, `valvulatomamuestra`, `valvulafiltracionaceite`, `grasera`, `tipograsera`, `protectorplastico`, `rotulolubgrasa`, `tapondrenaje`, `cantidad`, `fecha_registro`, `id_usuario`, `id_migracion`, `dias_ult`, `dias_prox`, `id_simbologia2`, `rotulo`, `id_tareas_alto_riesgo`, `ejecutar_en_parada`, `id_procedimiento`) VALUES
(250, 148, 26, 16, 8, 6, 15, 1, 4, 1013, 52, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(251, 149, 23, 8, 7, 24, 10, 1, 2, 1006, 46, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 100.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(252, 150, 23, 8, 7, 24, 10, 1, 2, 1006, 46, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 100.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(253, 151, 16, 5, 10, 9, 30, 1, 1, 1020, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 2.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(254, 151, 16, 9, 5, 9, 30, 1, 4, 999, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 100.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(255, 152, 22, 12, 10, 24, 30, 1, 2, 1021, 48, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 500.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(256, 153, 16, 5, 10, 9, 30, 1, 1, 1020, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 2.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(257, 153, 16, 9, 5, 9, 30, 1, 4, 999, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 100.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(258, 154, 22, 12, 10, 24, 30, 1, 2, 1021, 48, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 500.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(259, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(260, 60, 23, 8, 7, 7, 10, 1, 2, 1002, 40, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(261, 120, 23, 8, 7, 7, 10, 1, 2, 1002, 40, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(262, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(263, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(264, 155, 29, 13, 7, 24, 15, 1, 2, 1008, 51, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(265, 156, 29, 13, 7, 24, 15, 1, 2, 1008, 51, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(266, 157, 29, 13, 7, 24, 15, 1, 2, 1008, 51, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(267, 158, 29, 13, 7, 24, 15, 1, 2, 1008, 51, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(268, 159, 22, 12, 10, 24, 30, 1, 2, 1021, 48, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 500.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(269, 160, 29, 13, 7, 24, 15, 1, 2, 1008, 51, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 500.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(270, 161, 22, 12, 10, 24, 30, 1, 2, 1021, 48, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 500.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(271, 162, 29, 13, 7, 24, 15, 1, 2, 1008, 51, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 500.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(272, 163, 22, 12, 10, 24, 30, 1, 2, 1021, 48, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 500.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(273, 164, 29, 13, 7, 24, 15, 1, 2, 1008, 51, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 500.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(274, 165, 22, 12, 10, 24, 30, 1, 2, 1021, 48, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 500.0, '0000-00-00 00:00:00', 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(275, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(276, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(277, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(278, 0, 0, 0, 10, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(279, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(280, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(281, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(282, 0, 0, 0, 10, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(283, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(284, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(285, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(286, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(287, 0, 0, 0, 3, 8, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(288, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(289, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(290, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(291, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(292, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(293, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(294, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(297, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(298, 166, 30, 9, 3, 7, 10, 1, 1, 991, 53, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.1, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(299, 166, 30, 10, 7, 7, 10, 1, 1, 1004, 53, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.1, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(300, 167, 23, 13, 7, 24, 5, 1, 2, 1007, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(301, 168, 23, 13, 7, 24, 5, 1, 2, 1007, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(302, 169, 23, 13, 7, 28, 5, 1, 2, 1009, 40, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(303, 170, 23, 13, 7, 28, 5, 1, 2, 1009, 40, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(304, 171, 23, 13, 7, 24, 5, 1, 2, 1007, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(305, 172, 23, 13, 7, 24, 5, 1, 2, 1007, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(306, 173, 23, 13, 7, 28, 5, 1, 2, 1009, 40, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(307, 174, 23, 13, 7, 28, 5, 1, 2, 1009, 40, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(308, 175, 23, 13, 7, 24, 5, 1, 2, 1007, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(309, 176, 23, 13, 7, 24, 5, 1, 2, 1007, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(310, 177, 23, 13, 7, 28, 5, 1, 2, 1009, 40, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(311, 178, 23, 13, 7, 28, 5, 1, 2, 1009, 40, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(312, 179, 21, 4, 3, 7, 10, 1, 1, 991, 53, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.1, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(313, 180, 23, 13, 7, 28, 5, 1, 2, 1009, 40, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(314, 181, 23, 13, 7, 28, 5, 1, 2, 1009, 40, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(315, 182, 30, 9, 3, 7, 10, 1, 1, 991, 53, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.1, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(316, 183, 30, 10, 7, 7, 10, 1, 1, 1004, 53, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.1, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(317, 184, 22, 12, 8, 24, 5, 1, 2, 1015, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(318, 185, 22, 12, 8, 24, 5, 1, 2, 1015, 47, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(319, 186, 12, 9, 3, 7, 5, 2, 1, 991, 53, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.1, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(320, 187, 12, 10, 7, 7, 10, 2, 1, 1004, 53, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.1, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(321, 188, 23, 8, 7, 28, 5, 1, 2, 1009, 40, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(322, 189, 23, 8, 7, 28, 10, 1, 2, 1009, 40, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(323, 190, 12, 9, 3, 36, 5, 2, 1, 997, 34, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.1, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(324, 191, 12, 10, 7, 36, 10, 2, 1, 1011, 34, '', NULL, '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.1, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(325, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(326, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(327, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(328, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(329, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(330, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(331, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(332, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(333, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(334, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(335, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL);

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
(12, 'Preventivo', 1, 'CirculaciÃ³n', 1, '2017-07-28 17:09:38', 2),
(13, 'Preventivo', 1, 'Gota a gota', 1, '2017-07-28 17:09:38', 2),
(15, 'Preventivo', 1, 'InmersiÃ³n', 1, '2017-07-28 17:09:38', 2),
(16, 'Preventivo', 1, 'Salpique', 1, '2017-07-28 17:09:38', 2),
(17, 'Preventivo', 1, 'Salpique y circulaciÃ³n', 1, '2017-07-28 17:09:38', 2),
(18, 'Preventivo', 1, 'Sellado', 1, '2017-07-01 12:00:00', 2),
(20, 'Preventivo', 1, 'Spray', 1, '2017-08-04 12:00:00', 2),
(21, 'Preventivo', 1, 'A pÃ©rdida', 1, '2017-08-04 12:00:00', 2),
(22, 'Preventivo', 1, 'Grasa empacada', 1, '2017-08-04 12:00:00', 2),
(23, 'Preventivo', 1, 'Grasera', 1, '2017-08-04 12:00:00', 2),
(24, 'Preventivo', 1, 'Vaso de lubricaciÃ³n', 1, '2018-04-22 19:19:51', 2),
(25, 'Predictivo', 1, 'Sin lubricaciÃ³n', 1, '2018-04-22 19:45:56', 2),
(26, 'Preventivo', 1, 'A presiÃ³n', 1, '2020-06-04 17:28:24', 2),
(27, 'Preventivo', 1, 'A presiÃ³n', 0, '2020-06-04 17:28:36', 2),
(28, 'Preventivo', 1, 'Grasera centralizado', 1, '2020-06-04 17:29:14', 2),
(29, 'Preventivo', 1, 'Grasa a pÃ©rdida', 1, '2020-06-11 17:01:44', 2),
(30, 'Preventivo', 1, 'Anillo', 1, '2020-06-20 17:16:11', 2);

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
  `lubrimaq` bigint DEFAULT '0',
  `activo` bigint DEFAULT '0',
  `rutas_dependencia` tinyint DEFAULT '0'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `parametros`
--

INSERT INTO `parametros` (`id_parametro`, `empresa`, `ruta`, `lubrimaq`, `activo`, `rutas_dependencia`) VALUES
(1, 'epm', 'cartas_epm', 0, 1, 0);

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
(1, 'Pantanillo', '00', 1, 1, '2020-06-04 16:13:42', 2, 'MedellÃ­n'),
(2, 'Rio Piedras', '00', 2, 1, '2020-06-14 18:11:52', 2, 'MedellÃ­n'),
(3, 'Berlin', '00', 3, 1, '2022-09-21 02:41:46', 2, 'MedellÃ­n'),
(4, 'Gerona', '00', 4, 1, '2022-09-21 02:42:01', 2, 'MedellÃ­n'),
(5, 'Moscu', '00', 5, 1, '2022-09-21 02:42:13', 2, 'MedellÃ­n'),
(6, 'Robledo', '00', 6, 1, '2022-09-21 02:42:45', 2, 'MedellÃ­n'),
(7, 'Salvatorianos', '00', 7, 1, '2022-09-21 02:43:02', 2, 'MedellÃ­n'),
(8, 'Microcentral Campestre', '00', 8, 1, '2022-09-21 02:43:30', 2, 'MedellÃ­n'),
(9, 'Minicentral Manantiales', '00', 9, 1, '2022-09-21 02:47:00', 2, 'MedellÃ­n');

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
(1, 1, 'Grupo 1 2 3 sistema de bombeo de agua', '00', 1, 1, '2020-06-04 16:14:39', 2),
(2, 1, 'Grupo 4, 5 sistema de bombeo de agua', '00', 2, 1, '2020-06-04 16:15:41', 2),
(3, 1, 'Compuerta embalse', '00', 3, 1, '2020-06-04 16:16:06', 2),
(4, 1, 'Planta de emergencia', '00', 4, 1, '2020-06-04 16:16:27', 2),
(5, 2, 'Grupo 1, 2,3 Sistema de bombeo de agua Antebombas', '00', 1, 1, '2020-06-14 18:13:22', 2),
(6, 2, 'Grupo 1, 2,3', '00', 2, 1, '2020-06-14 18:15:48', 2),
(8, 2, 'Grupo 1,2,3 Sistema de bombeo de agua Motobombas', '00', 4, 1, '2020-06-14 18:16:49', 2),
(9, 2, 'Compuerta embalse', '00', 5, 1, '2020-06-14 18:18:04', 2),
(10, 2, 'Compuerta embalse el Buey', '00', 6, 1, '2020-06-14 18:18:20', 2),
(11, 2, 'Torre de enfriamiento', '00', 8, 1, '2020-06-14 18:21:27', 2),
(12, 2, 'Planta de emergencia', '00', 9, 1, '2020-06-14 18:22:03', 2),
(13, 3, 'Grupo 4', '00', 1, 1, '2022-09-21 02:47:57', 2),
(14, 4, 'Grupo 1', '00', 1, 1, '2022-09-21 02:48:23', 2),
(16, 5, 'Grupo 2', '00', 1, 1, '2022-09-21 02:48:37', 2),
(17, 6, 'Grupo 1', '00', 1, 1, '2022-09-21 02:48:53', 2),
(18, 8, 'GeneraciÃ³n de energia', '00', 1, 1, '2022-09-21 02:49:16', 2),
(19, 9, 'GeneraciÃ³n de energia', '00', 1, 1, '2022-09-21 02:49:27', 2),
(20, 7, 'Grupo 1', '00', 1, 1, '2022-09-21 02:52:50', 2);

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
(989, 3, 6, 52, 'Semanal_Amarillo_VERDE CLARO_Circulo_VERDE CLARO_ISO 46.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(990, 3, 7, 44, 'Semanal_Azul_NEGRO_Circulo_VERDE CLARO_ISO 46.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(991, 3, 7, 53, 'Semanal_Amarillo_NEGRO_Circulo_VERDE CLARO_ISO 46.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(992, 3, 8, 50, 'Semanal_Azul_GRIS OSCURO_Circulo_BLANCO_ISO 100AW.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(993, 3, 9, 42, 'Semanal_Amarillo_ROJO_Circulo_NEGRO_ISO 150.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(994, 3, 9, 43, 'Semanal_Amarillo_ROJO_Circulo_GRIS CLARO_ISO 320.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(995, 3, 24, 47, 'Semanal_Amarillo_BLANCO_Cuadrado_BLANCO_NLGI 2.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(996, 3, 35, 13, 'Semanal_Amarillo_AZUL OSCURO_Circulo_AZUL OSCURO_SAE 15W40.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(997, 3, 36, 34, 'Semanal_Amarillo_NEGRO_Circulo_BLANCO_ISO 100.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(998, 3, 36, 44, 'Semanal_Azul_NEGRO_Circulo_VERDE CLARO_ISO 46.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(999, 5, 9, 43, 'Mensual_Amarillo_ROJO_Circulo_GRIS CLARO_ISO 320.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(1000, 5, 27, 49, 'Mensual_Amarillo_AZUL OSCURO_Circulo_BLANCO_NLGI 2 EP.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(1001, 7, 6, 52, 'Trimestral_Amarillo_VERDE CLARO_Circulo_VERDE CLARO_ISO 46.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(1002, 7, 7, 40, 'Trimestral_Amarillo_NEGRO_Circulo_BLANCO_NLGI 2.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(1003, 7, 7, 44, 'Trimestral_Azul_NEGRO_Circulo_VERDE CLARO_ISO 46.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(1004, 7, 7, 53, 'Trimestral_Amarillo_NEGRO_Circulo_VERDE CLARO_ISO 46.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(1005, 7, 8, 50, 'Trimestral_Azul_GRIS OSCURO_Circulo_BLANCO_ISO 100AW.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(1006, 7, 24, 46, 'Trimestral_Amarillo_BLANCO_Circulo_BLANCO_NLG1 2.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(1007, 7, 24, 47, 'Trimestral_Amarillo_BLANCO_Cuadrado_BLANCO_NLGI 2.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(1008, 7, 24, 51, 'Trimestral_Amarillo_BLANCO_Circulo_ROJO_NLGI 1.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(1009, 7, 28, 40, 'Trimestral_Amarillo_NEGRO_Circulo_BLANCO_NLGI 2.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(1010, 7, 35, 13, 'Trimestral_Amarillo_AZUL OSCURO_Circulo_AZUL OSCURO_SAE 15W40.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(1011, 7, 36, 34, 'Trimestral_Amarillo_NEGRO_Circulo_BLANCO_ISO 100.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(1012, 7, 36, 44, 'Trimestral_Azul_NEGRO_Circulo_VERDE CLARO_ISO 46.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(1013, 8, 6, 52, 'Semestral_Amarillo_VERDE CLARO_Circulo_VERDE CLARO_ISO 46.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(1014, 8, 24, 46, 'Semestral_Amarillo_BLANCO_Circulo_BLANCO_NLG1 2.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:19', 2, 1),
(1015, 8, 24, 47, 'Semestral_Amarillo_BLANCO_Cuadrado_BLANCO_NLGI 2.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:20', 2, 1),
(1016, 8, 35, 13, 'Semestral_Amarillo_AZUL OSCURO_Circulo_AZUL OSCURO_SAE 15W40.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:20', 2, 1),
(1017, 8, 36, 44, 'Semestral_Azul_NEGRO_Circulo_VERDE CLARO_ISO 46.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:20', 2, 1),
(1018, 10, 6, 52, 'Bi-anual_Amarillo_VERDE CLARO_Circulo_VERDE CLARO_ISO 46.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:20', 2, 1),
(1019, 10, 9, 42, 'Bi-anual_Amarillo_ROJO_Circulo_NEGRO_ISO 150.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:20', 2, 1),
(1020, 10, 9, 43, 'Bi-anual_Amarillo_ROJO_Circulo_GRIS CLARO_ISO 320.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:20', 2, 1),
(1021, 10, 24, 48, 'Bi-anual_Amarillo_BLANCO_Circulo_VERDE OSCURO_NLGI 00.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:20', 2, 1),
(1022, 11, 6, 52, 'Por condicion_Amarillo_VERDE CLARO_Circulo_VERDE CLARO_ISO 46.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:20', 2, 1),
(1023, 11, 7, 44, 'Por condicion_Azul_NEGRO_Circulo_VERDE CLARO_ISO 46.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:20', 2, 1),
(1024, 11, 8, 50, 'Por condicion_Azul_GRIS OSCURO_Circulo_BLANCO_ISO 100AW.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:20', 2, 1),
(1025, 11, 35, 13, 'Por condicion_Amarillo_AZUL OSCURO_Circulo_AZUL OSCURO_SAE 15W40.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:20', 2, 1),
(1026, 11, 36, 44, 'Por condicion_Azul_NEGRO_Circulo_VERDE CLARO_ISO 46.png', 'EPM/imagenes/rotulos/', '', '', '2022-09-21 05:40:20', 2, 1);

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
(14, 'Chequear Nivel (OperaciÃ³n)', 1, '2017-09-01 23:33:33', 3),
(15, 'Revisar estado del aceite', 1, '2018-02-10 18:56:47', 3),
(16, 'Cambiar filtro de aceite', 1, '2020-06-04 17:30:58', 2);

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
(1, 'Administrador', 1, '2018-06-06 00:55:01', 2);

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
(7, 'Predictiva', 'Predic.', 1, '2017-08-23 12:00:00', 2),
(8, 'N/A', 'N/A', 1, '2020-06-04 18:32:11', 2);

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
(2, NULL, 1, 'amartinezgomez@hotmail.com', 'Agustin', 'Martinez Gomez', 1, '91257236', '3202711435', 'e10adc3949ba59abbe56e057f20f883e', '2018-05-16', 0, 0, 1, 0, '0000-00-00 00:00:00', '', NULL);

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
(1, 2, 0, 1);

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
  MODIFY `id_aplicacion` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT de la tabla `clasificaciones`
--
ALTER TABLE `clasificaciones`
  MODIFY `id_clasificaciones` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT de la tabla `colores`
--
ALTER TABLE `colores`
  MODIFY `id_colores` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de la tabla `componentes`
--
ALTER TABLE `componentes`
  MODIFY `id_componentes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=121;

--
-- AUTO_INCREMENT de la tabla `empresas`
--
ALTER TABLE `empresas`
  MODIFY `id_empresa` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `equipos`
--
ALTER TABLE `equipos`
  MODIFY `id_equipos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT de la tabla `equipos_imagen`
--
ALTER TABLE `equipos_imagen`
  MODIFY `id_equipo_imagen` int NOT NULL AUTO_INCREMENT COMMENT 'codigo imagen', AUTO_INCREMENT=230;

--
-- AUTO_INCREMENT de la tabla `frecuencias`
--
ALTER TABLE `frecuencias`
  MODIFY `id_frecuencias` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `lubricantes`
--
ALTER TABLE `lubricantes`
  MODIFY `id_lubricantes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT de la tabla `mecanismos`
--
ALTER TABLE `mecanismos`
  MODIFY `id_mecanismos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=192;

--
-- AUTO_INCREMENT de la tabla `mec_met`
--
ALTER TABLE `mec_met`
  MODIFY `id_mec_met` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=336;

--
-- AUTO_INCREMENT de la tabla `metodos`
--
ALTER TABLE `metodos`
  MODIFY `id_metodos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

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
  MODIFY `id_planta` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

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
  MODIFY `id_secciones` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `simbologia`
--
ALTER TABLE `simbologia`
  MODIFY `id_simbologia` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1027;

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
  MODIFY `id_unidades` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
