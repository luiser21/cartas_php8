-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 03-02-2025 a las 21:52:37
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
-- Base de datos: `ingenlub_cartas_johnson`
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
(20, 'NLGI 1 EP1', 'NLGI 1', 6, 1, '2018-05-04 18:03:25', 2),
(21, 'ISO 22', 'ISO 22', 21, 1, '2018-07-25 21:21:27', 3);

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
(1, 1, 'BANDA TRANSPORTADORA', 'B1.1.1', 10, '0', 60, 1, '2018-07-23 20:27:18', 3),
(2, 2, 'ORDENADOR DE POTES RIN', 'B1.2.1', 10, '0', 60, 1, '2018-07-23 20:28:34', 3),
(3, 2, 'EMPUJADOR DE POTES', 'B1.2.2', 20, '0', 60, 1, '2018-07-23 20:29:28', 3),
(4, 2, 'POSICIONADOR Y ARRASTRE DE POTES', 'B1.2.3', 30, '0', 60, 1, '2018-07-23 20:30:00', 3),
(5, 3, 'TRANSMISION PRINCIPAL', 'B1.3.1', 10, '0', 60, 1, '2018-07-23 20:30:34', 3),
(6, 3, 'CENTRALIZADO DE LUBRICACION', 'B1.3.2', 20, '0', 60, 1, '2018-07-23 20:31:00', 3),
(7, 3, 'CABEZAL CENTRAL', 'B1.3.3', 30, '0', 60, 1, '2018-07-23 20:31:27', 3),
(8, 3, 'SOPORTE PLASTICO ESTANDAR', 'B1.3.4', 40, '0', 60, 1, '2018-07-23 20:31:47', 3),
(9, 3, 'APERTURA DE GUARDAS', 'B1.3.5', 50, '0', 60, 1, '2018-07-23 20:32:11', 3),
(10, 3, 'RODILLOS DESBOBINADORA', 'B1.3.6', 60, '0', 60, 1, '2018-07-23 20:32:37', 3),
(11, 4, 'SISTEMA DE LLENADO', 'B1.4.1', 10, '0', 60, 1, '2018-07-23 20:33:21', 3),
(12, 5, 'VIBRADOR PLUGS', 'B1.5.1', 10, '0', 60, 1, '2018-07-23 20:33:46', 3),
(13, 6, 'SISTEMA ALTURA DE LA TORRE PLUG', 'B1.6.1', 10, '0', 60, 1, '2018-07-23 20:34:33', 3),
(14, 6, 'SISTEMA ALTURA DE LA TORRE TAPA', 'B1.6.2', 20, '0', 60, 1, '2018-07-24 01:08:21', 3),
(15, 6, 'TRANSMISION', 'B1.6.3', 30, '0', 60, 1, '2018-07-24 01:09:59', 3),
(16, 6, 'ADAPTADOR DE PLUG', 'B1.6.4', 40, '10', 60, 1, '2018-07-24 01:11:47', 3),
(17, 6, 'ADAPTADOR DE TAPAS', 'B1.6.5', 50, '0', 60, 1, '2018-07-24 01:12:20', 3),
(18, 6, 'TRANSMISION TORNILLO SIN FIN ALIMENTADOR', 'B1.6.6', 60, '0', 60, 1, '2018-07-24 01:13:15', 3),
(19, 7, 'CARRUSEL TAPONADO', 'B1.7.1', 10, '0', 60, 1, '2018-07-24 01:14:14', 3),
(20, 7, 'TRANSMISION PRINCIPAL', 'B1.7.3', 20, '0', 60, 1, '2018-07-24 01:14:48', 3),
(21, 7, 'SISTEMA DE LLENADO', 'B1.7.4', 30, '0', 60, 1, '2018-07-24 01:15:25', 3),
(22, 7, 'BANDA TRANSPORTADORA SALIDA', 'B1.7.5', 40, '0', 60, 1, '2018-07-24 01:16:02', 3),
(23, 7, 'ELEVADOR DE TAPAS', 'B1.7.6', 50, '0', 60, 1, '2018-07-24 01:16:38', 3),
(24, 7, 'SORTER DE TAPAS', 'B1.7.7', 60, '0', 60, 1, '2018-07-24 01:47:03', 3),
(25, 7, 'BANDA TRANSPORTADORA ENTRADA  RULETA EMPAQUE', 'B1.7.8', 70, '0', 60, 1, '2018-07-24 01:55:58', 3),
(26, 8, 'TRANSMISION', 'B1.8.1', 10, '0', 60, 1, '2018-07-24 01:56:48', 3),
(27, 7, 'MOTORIZACION MAQUINA', 'B1.7.2', 11, '0', 60, 1, '2018-07-25 19:24:44', 3),
(35, 9, 'BANDA TRANSPORTADORA', 'B2.1.1', 10, '0', 60, 1, '2018-07-26 02:01:36', 0),
(36, 10, 'ORDENADOR DE POTES RIN', 'B2.2.1', 10, '0', 60, 1, '2018-07-26 07:13:29', 0),
(39, 10, 'EMPUJADOR DE POTES', 'B2.2.2', 20, '0', 60, 1, '2018-07-26 17:58:36', 3),
(40, 10, 'POSICIONADOR   Y ARRASTRE DE  POTES', 'B2.2.3', 30, '0', 60, 1, '2018-07-26 17:59:01', 3),
(41, 12, 'SISTEMA DE LLENADO', 'B2.4.1', 10, '0', 60, 1, '2018-07-26 18:11:35', 3),
(42, 13, 'VIBRADOR PLUGS', 'B2.5.1', 10, '0', 60, 1, '2018-07-26 18:25:32', 3),
(43, 14, 'SISTEMA ALTURA DE LA TORRE PLUG', 'B2.6.1', 10, '0', 60, 1, '2018-07-26 18:29:26', 3),
(44, 14, 'SISTEMA ALTURA DE LA TORRE TAPA', 'B2.6.2', 20, '0', 60, 1, '2018-07-26 18:35:03', 3),
(45, 14, 'TRANSMISION', 'B2.6.3', 30, '0', 60, 1, '2018-07-26 18:40:19', 3),
(46, 14, 'ADAPTADOR DE PLUG', 'B2.6.4', 40, '0', 60, 1, '2018-07-26 19:00:18', 3),
(47, 14, 'ADAPTADOR DE TAPAS', 'B2.6.5', 50, '0', 60, 1, '2018-07-26 19:05:13', 3),
(48, 14, 'TRANSMISION TORNILLO SINFIN ALIMENTADOR', 'B2.6.6', 60, '0', 60, 1, '2018-07-26 19:05:45', 3),
(49, 16, 'TRANSMISION', 'B2.8.1', 10, '0', 60, 1, '2018-07-26 19:15:30', 3),
(50, 15, 'CARRUSEL TAPONADO', 'B1.7.1', 10, '0', 60, 1, '2018-07-26 20:35:08', 0),
(51, 15, 'TRANSMISION PRINCIPAL', 'B1.7.3', 20, '0', 60, 1, '2018-07-26 20:35:08', 0),
(52, 15, 'SISTEMA DE LLENADO', 'B1.7.4', 30, '0', 60, 1, '2018-07-26 20:35:08', 0),
(53, 15, 'BANDA TRANSPORTADORA SALIDA', 'B1.7.5', 40, '0', 60, 1, '2018-07-26 20:35:08', 0),
(54, 15, 'ELEVADOR DE TAPAS', 'B1.7.6', 50, '0', 60, 1, '2018-07-26 20:35:08', 0),
(55, 15, 'SORTER DE TAPAS', 'B1.7.7', 60, '0', 60, 1, '2018-07-26 20:35:08', 0),
(56, 15, 'BANDA TRANSPORTADORA ENTRADA  RULETA EMPAQUE', 'B1.7.8', 70, '0', 60, 1, '2018-07-26 20:35:08', 0),
(57, 15, 'MOTORIZACION MAQUINA', 'B1.7.2', 11, '0', 60, 1, '2018-07-26 20:35:08', 0),
(58, 11, 'TRANSMISION PRINCIPAL', 'B1.3.1', 10, '0', 60, 1, '2018-07-26 20:37:35', 0),
(59, 11, 'CENTRALIZADO DE LUBRICACION', 'B1.3.2', 20, '0', 60, 1, '2018-07-26 20:37:35', 0),
(60, 11, 'CABEZAL CENTRAL', 'B1.3.3', 30, '0', 60, 1, '2018-07-26 20:37:35', 0),
(61, 11, 'SOPORTE PLASTICO ESTANDAR', 'B1.3.4', 40, '0', 60, 1, '2018-07-26 20:37:35', 0),
(62, 11, 'APERTURA DE GUARDAS', 'B1.3.5', 50, '0', 60, 1, '2018-07-26 20:37:35', 0),
(63, 11, 'RODILLOS DESBOBINADORA', 'B1.3.6', 60, '0', 60, 1, '2018-07-26 20:37:35', 0),
(64, 11, 'TRANSMISION PRINCIPAL', 'B2.3.1', 10, '0', 60, 1, '2018-07-26 23:32:46', 3),
(65, 11, 'CENTRALIZADO DE LUBRICACION', 'B2.3.2', 20, '0', 60, 1, '2018-07-26 23:33:24', 3),
(66, 11, 'CABEZAL CENTRAL', 'B2.3.3', 30, '0', 60, 1, '2018-07-26 23:33:51', 3),
(67, 11, 'SOPORTE PLASTICO ESTANDAR', 'B2.3.4', 40, '0', 60, 1, '2018-07-26 23:34:27', 3),
(68, 11, 'APERTURA DE GUARDAS', 'B2.3.5', 50, '0', 60, 1, '2018-07-26 23:35:09', 3),
(69, 11, 'RODILLOS DESBOBINADORA', 'B2.3.6', 60, '0', 60, 1, '2018-07-26 23:35:39', 3),
(70, 15, 'CARRUSEL TAPONADO', 'B2.7.1', 10, '0', 60, 1, '2018-07-26 23:36:14', 3),
(71, 15, 'MOTORIZACION MAQUINA', 'B2.7.2', 20, '0', 60, 1, '2018-07-26 23:36:48', 3),
(72, 15, 'MOTORIZACION MAQUINA', 'B2.7.2', 20, '0', 60, 1, '2018-07-26 23:36:48', 3),
(73, 17, 'EJES DE EXTRACCIÃ“N', 'L8.1.1', 10, '0', 60, 1, '2019-01-03 21:45:10', 3),
(74, 17, 'MORDAZAS VERTICALES', 'L8.1.2', 20, '0', 60, 1, '2019-01-03 21:45:35', 3),
(75, 17, 'MORDAZAS HORIZONTALES', 'L8.1.3', 30, '0', 60, 1, '2019-01-03 21:47:15', 3),
(76, 17, 'CUCHILLAS', 'L8.1.4', 40, '0', 60, 1, '2019-01-03 21:47:46', 3),
(77, 17, 'PISTON DE DOSIFICACION', 'L8.1.5', 50, '0', 60, 1, '2019-01-03 21:48:19', 3),
(78, 17, 'DESBOBINADOR DE LAMINA', 'L8.1.6', 60, '0', 60, 1, '2019-01-03 21:49:08', 3),
(79, 17, 'BANDA DE SALIDA', 'L8.1.7', 70, '0', 60, 1, '2019-01-03 21:49:35', 3),
(80, 17, 'SISTEMA NEUMÃTICO', 'L8.1.8', 80, '0', 60, 1, '2019-01-03 21:50:17', 3),
(81, 18, 'BANDA 1', 'L8.2.1', 10, '0', 60, 1, '2019-01-03 21:53:46', 3),
(82, 18, 'BANDA CILINDRO', 'L8.2.2', 20, '0', 60, 1, '2019-01-03 21:54:10', 3),
(83, 18, 'BANDA 2', 'L8.2.3', 30, '0', 60, 1, '2019-01-03 21:54:29', 3),
(84, 21, 'ETIQUETADORA LELA', 'L8.3.1', 10, '0', 60, 1, '2019-01-03 21:56:55', 3),
(85, 21, 'CANGILONES PLEGADIZA', 'L8.3.2', 20, '0', 60, 1, '2019-01-03 21:57:54', 3),
(86, 21, 'BANDA DE ENTRADA', 'L8.3.3', 30, '0', 60, 1, '2019-01-03 21:58:24', 3),
(87, 21, 'SISTEMA NEUMÃTICO', 'L8.3.4', 40, '0', 60, 1, '2019-01-03 21:58:40', 3),
(88, 17, 'CENTRALIZADO DE LUBRICACIÃ“N', 'L8.9', 15, '0', 40, 1, '2019-01-08 04:02:38', 3);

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
(1, 'johnson', 'YUMBO', 'PRODUCCION', 'JOHNSON/imagenes/LOGOS_SOFTWARE_01.jpg', 'JOHNSON/imagenes/LOGOS_SOFTWARE_02.jpg', 1, 1);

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
(1, 1, '0', 'ELEVADOR DE POTES', '0', 0, 'B1.1', 1, 0, '2018-07-23 18:31:48', 3, 0),
(2, 1, '0', 'ORDENADOR DE POTES', '0', 0, 'B1.2', 1, 0, '2018-07-23 18:32:13', 3, 0),
(3, 1, '0', 'ETIQUETADORA KOSME', '0', 0, 'B1.3', 1, 0, '2018-07-23 18:32:51', 3, 0),
(4, 1, '0', 'LLENADORA', '0', 0, 'B1.4', 1, 0, '2018-07-23 18:33:21', 3, 0),
(5, 1, '0', 'VIBRADOR PLUGS', '0', 0, 'B1.5', 1, 0, '2018-07-23 18:33:49', 3, 0),
(6, 1, '0', 'TAPADORA CRC', '0', 0, 'B1.6', 1, 0, '2018-07-23 18:34:20', 3, 0),
(7, 1, '0', 'LLENADORA TAPADORA RONCHI', '0', 0, 'B1.7', 1, 0, '2018-07-23 18:34:50', 3, 0),
(8, 1, '0', 'RULETA EMPAQUE', '0', 0, 'B1.8', 1, 0, '2018-07-23 18:35:24', 3, 0),
(9, 2, '0', 'ELEVADOR DE POTES', '0', 0, 'B2.1', 1, 0, '2018-07-23 18:36:49', 3, 0),
(10, 2, '0', 'ORDENADOR DE POTES', '0', 0, 'B2.2', 1, 0, '2018-07-23 18:37:18', 3, 0),
(11, 2, '0', 'ETIQUETADORA KOSME', '0', 0, 'B2.3', 1, 0, '2018-07-23 18:37:43', 3, 0),
(12, 2, '0', 'LLENADORA', '0', 0, 'B2.4', 1, 0, '2018-07-23 18:38:19', 3, 0),
(13, 2, '0', 'VIBRADOR PLUGS', '0', 0, 'B2.5', 1, 0, '2018-07-23 18:42:18', 3, 0),
(14, 2, '0', 'TAPADORA CRC', '0', 0, 'B2.6', 1, 0, '2018-07-23 18:42:45', 3, 0),
(15, 2, '0', 'TAPADORA RONCHI', '0', 0, 'B2.7', 1, 0, '2018-07-23 18:43:05', 3, 0),
(16, 2, '0', 'RULETA EMPAQUE', '0', 0, 'B2.8', 1, 0, '2018-07-23 18:43:34', 3, 0),
(17, 3, 'Hassia Packaging', 'SACHETEADORA MAGIC', '0', 10, 'L8.1', 1, 0, '2019-01-03 21:36:18', 3, 0),
(18, 3, '', 'BANDAS TRANSPORTADORAS', '0', 20, 'L8.2', 1, 0, '2019-01-03 21:38:14', 3, 0),
(21, 3, 'FESTO-SOLPAK', 'ESTUCHADORA SOLPAK', '0', 70, 'L8.3', 1, 0, '2019-01-03 21:41:22', 3, 0);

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
(4, 'JOHNSON/', 'ordenadordepotes.jpg', 2, 0),
(5, 'JOHNSON/', 'ordenadorpotes2.jpg', 2, 0),
(6, 'JOHNSON/', 'etiquetadorakosme1.jpg', 3, 0),
(7, 'JOHNSON/', 'etiquetadorakosme2.jpg', 3, 0),
(8, 'JOHNSON/', 'etiquetadorakosme3.jpg', 3, 0),
(9, 'JOHNSON/', 'etiquetadorakosme4.jpg', 3, 0),
(10, 'JOHNSON/', 'etiquetadorakosme5.jpg', 3, 0),
(13, 'JOHNSON/', 'llenadora.jpg', 4, 0),
(15, 'JOHNSON/', 'vibradorplugs.jpg', 5, 0),
(17, 'JOHNSON/', 'tapadoracrc1.jpg', 6, 0),
(18, 'JOHNSON/', 'tapadoracrc2.jpg', 6, 0),
(19, 'JOHNSON/', 'tapadoracrc3.jpg', 6, 0),
(20, 'JOHNSON/', 'tapadoracrc4.jpg', 6, 0),
(21, 'JOHNSON/', 'tapadoracrc5.jpg', 6, 0),
(22, 'JOHNSON/', 'tapadoracrc6.jpg', 6, 0),
(23, 'JOHNSON/', 'tapadoracrc7.jpg', 6, 0),
(24, 'JOHNSON/', 'tapadoracrc8.jpg', 6, 0),
(25, 'JOHNSON/', 'tapadoracrc9.jpg', 6, 0),
(40, 'JOHNSON/', 'ruletaempaque.jpg', 8, 0),
(42, 'JOHNSON/', 'b2elevadorpotes.jpg', 9, 0),
(44, 'JOHNSON/', 'b2ordenadordepotes.jpg', 10, 0),
(45, 'JOHNSON/', 'b2ordenadorpotes2.jpg', 10, 0),
(47, 'JOHNSON/', 'b2etiquetadorakosme1.jpg', 11, 0),
(48, 'JOHNSON/', 'b2etiquetadorakosme2.jpg', 11, 0),
(49, 'JOHNSON/', 'b2etiquetadorakosme3.jpg', 11, 0),
(50, 'JOHNSON/', 'b2etiquetadorakosme4.jpg', 11, 0),
(51, 'JOHNSON/', 'b2etiquetadorakosme5.jpg', 11, 0),
(53, 'JOHNSON/', 'b2llenadora.jpg', 12, 0),
(55, 'JOHNSON/', 'b2vibradorplugs.jpg', 13, 0),
(57, 'JOHNSON/', 'b2tapadoracrc1.jpg', 14, 0),
(58, 'JOHNSON/', 'b2tapadoracrc2.jpg', 14, 0),
(59, 'JOHNSON/', 'b2tapadoracrc3.jpg', 14, 0),
(60, 'JOHNSON/', 'b2tapadoracrc4.jpg', 14, 0),
(61, 'JOHNSON/', 'b2tapadoracrc5.jpg', 14, 0),
(62, 'JOHNSON/', 'b2tapadoracrc6.jpg', 14, 0),
(63, 'JOHNSON/', 'b2tapadoracrc7.jpg', 14, 0),
(64, 'JOHNSON/', 'b2tapadoracrc8.jpg', 14, 0),
(65, 'JOHNSON/', 'b2tapadoracrc9.jpg', 14, 0),
(80, 'JOHNSON/', 'b2ruletaempaque.jpg', 16, 0),
(82, 'JOHNSON/', 'elevadorpotes.jpg', 1, 0),
(152, 'JOHNSON/', 'solpak1.jpg', 21, 0),
(153, 'JOHNSON/', 'solpak2.jpg', 21, 0),
(154, 'JOHNSON/', 'solpak3.jpg', 21, 0),
(155, 'JOHNSON/', 'solpak4.jpg', 21, 0),
(170, 'JOHNSON/', 'magic1.jpg', 17, 0),
(171, 'JOHNSON/', 'magic2.jpg', 17, 0),
(172, 'JOHNSON/', 'magic3.jpg', 17, 0),
(173, 'JOHNSON/', 'magic4.jpg', 17, 0),
(174, 'JOHNSON/', 'magic5.jpg', 17, 0),
(175, 'JOHNSON/', 'magic6.jpg', 17, 0),
(176, 'JOHNSON/', 'magic7.jpg', 17, 0),
(177, 'JOHNSON/', 'magic8.jpg', 17, 0),
(178, 'JOHNSON/', 'magic9.jpg', 17, 0),
(179, 'JOHNSON/', 'magic10.jpg', 17, 0),
(180, 'JOHNSON/', 'magic11.jpg', 17, 0),
(181, 'JOHNSON/', 'magic12.jpg', 17, 0),
(183, 'JOHNSON/', 'bandas1.jpg', 18, 0),
(184, 'JOHNSON/', 'bandas2.jpg', 18, 0),
(185, 'JOHNSON/', 'bandas3.jpg', 18, 0),
(187, 'JOHNSON/', 'ronchibaby1(1).jpg', 7, 0),
(188, 'JOHNSON/', 'ronchibaby1(2).jpg', 7, 0),
(189, 'JOHNSON/', 'ronchibaby1(3).jpg', 7, 0),
(190, 'JOHNSON/', 'ronchibaby1(4).jpg', 7, 0),
(191, 'JOHNSON/', 'ronchibaby1(5).jpg', 7, 0),
(192, 'JOHNSON/', 'ronchibaby1(6).jpg', 7, 0),
(193, 'JOHNSON/', 'ronchibaby1(7).jpg', 7, 0),
(194, 'JOHNSON/', 'ronchibaby1(8).jpg', 7, 0),
(195, 'JOHNSON/', 'ronchibaby1(9).jpg', 7, 0),
(196, 'JOHNSON/', 'ronchibaby1(10).jpg', 7, 0),
(197, 'JOHNSON/', 'ronchibaby1(11).jpg', 7, 0),
(198, 'JOHNSON/', 'ronchibaby1(12).jpg', 7, 0),
(203, 'JOHNSON/', 'ronchi1.jpg', 15, 0),
(204, 'JOHNSON/', 'ronchi2.jpg', 15, 0),
(205, 'JOHNSON/', 'ronchi3.jpg', 15, 0),
(206, 'JOHNSON/', 'ronchi4.jpg', 15, 0),
(207, 'JOHNSON/', 'ronchi5.jpg', 15, 0),
(208, 'JOHNSON/', 'ronchi6.jpg', 15, 0),
(209, 'JOHNSON/', 'ronchi7.jpg', 15, 0),
(210, 'JOHNSON/', 'ronchi8.jpg', 15, 0),
(211, 'JOHNSON/', 'ronchi9.jpg', 15, 0),
(212, 'JOHNSON/', 'ronchi10.jpg', 15, 0),
(213, 'JOHNSON/', 'ronchi11.jpg', 15, 0),
(214, 'JOHNSON/', 'ronchi12.jpg', 15, 0);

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
(2, 'CHAINGUARD HI-LOAD SPRAY', '', 'Mineral', 'Aceite', 'H2', 'ROCOL', 7, 1, '2017-08-05 19:08:36', 2, NULL, NULL),
(3, 'OMALA S2 G', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 9, 1, '2017-08-05 19:08:36', 2, NULL, NULL),
(4, 'OMALA S4 GX', '', 'Sintetico', 'Aceite', 'H2', 'SHELL', 9, 1, '2017-08-09 01:49:49', 2, NULL, NULL),
(5, 'TELLUS 10', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 15, 1, '2017-08-05 19:08:36', 2, NULL, NULL),
(6, 'ULTRA COOLANT', '', 'Sintetico', 'Aceite', 'H2', 'INGERSOLL RAND', 9, 1, '2017-08-09 01:49:58', 2, NULL, NULL),
(7, 'ALVANIA EP2', '', 'Mineral', 'Grasa', 'H2', 'SHELL', 11, 1, '2017-08-09 01:48:15', 2, NULL, NULL),
(8, 'MOBILUX EP', '', 'Mineral', 'Grasa', 'H2', 'MOBIL', 11, 1, '2017-08-09 01:48:47', 2, NULL, NULL),
(9, 'SAPPHIRE PREMIER', '', 'Sintetico', 'Grasa', 'H2', 'RADCO', 11, 1, '2017-08-09 01:48:51', 2, NULL, NULL),
(10, 'WIRE ROPE DRESSING', '', 'Mineral', 'Grasa', 'H2', 'ROCOL', 14, 1, '2017-08-09 01:49:00', 2, NULL, NULL),
(11, 'LUBRICANTE GRAFITO MOLIBDENO', '', 'Mineral', 'Pelicula solida', 'H2', 'ABG', 9, 1, '2017-08-09 01:59:25', 2, NULL, NULL),
(12, 'Aero HF', '', 'Sintetico', 'Aceite', 'H2', 'Mobil', 5, 1, '2017-08-15 01:57:08', 2, NULL, NULL),
(13, 'Delvac 15W40', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 12, 1, '2017-08-15 01:57:08', 2, NULL, NULL),
(14, 'DTE 25', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 9, 1, '2017-08-15 01:57:08', 2, NULL, NULL),
(15, 'GRAFITO', '', 'Mineral', 'Pelicula solida', 'H2', 'Mobil', 0, 1, '2017-08-15 01:57:08', 2, NULL, NULL),
(16, 'DTE Heavy medium', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 10, 1, '2017-08-29 23:26:14', 2, NULL, NULL),
(17, 'Mobilith SHC 220', '', 'Sintetico', 'Grasa', 'H2', 'Mobil', 11, 1, '2017-08-15 01:57:08', 2, NULL, NULL),
(18, 'NanoLub EP PLUS 2', '', 'Mineral', 'Grasa', 'H2', 'Nanotech', 11, 1, '2017-08-30 00:44:45', 2, NULL, NULL),
(19, 'NanoLub Synthetic HT 2', '', 'Mineral', 'Grasa', 'H2', 'Nanotech', 11, 1, '2017-08-30 00:45:24', 2, NULL, NULL),
(20, 'RARUS 427', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 3, 1, '2017-09-06 19:49:27', 2, NULL, NULL),
(21, 'RARUS 428', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 3, 0, '2017-09-06 20:14:58', 2, NULL, NULL),
(22, 'RARUS 429', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 3, 0, '2017-09-06 20:15:11', 2, NULL, NULL),
(23, 'RARUS 430', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 3, 0, '2017-09-06 20:15:18', 2, NULL, NULL),
(24, 'SAE 40', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 8, 1, '2017-08-15 01:57:08', 2, NULL, NULL),
(25, 'SHC 629', '', 'Sintetico', 'Aceite', 'H2', 'Mobil', 6, 1, '2017-08-15 01:57:08', 2, NULL, NULL),
(26, 'SHC 632', '', 'Sintetico', 'Aceite', 'H2', 'Mobil', 7, 1, '2017-08-15 01:57:08', 2, NULL, NULL),
(27, 'SHC Rarus 1025', '', 'Sintetico', 'Aceite', 'H2', 'Mobil', 9, 1, '2017-08-15 01:57:08', 2, NULL, NULL),
(28, 'SHC Rarus 1025', 'Cod', 'Mineral', 'Aceite', 'H2', 'Mobil', 3, 0, '2017-09-06 20:16:01', 2, NULL, NULL),
(31, 'Mobilgrease XHP 222', '', 'Mineral', 'Grasa', 'H2', 'Mobil', 11, 1, '2017-08-30 21:56:19', 3, NULL, NULL),
(32, 'Gulf Bio Cables', '', 'Vegetal', 'Grasa', 'H2', 'Gulf', 11, 1, '2017-08-30 21:57:18', 3, NULL, NULL),
(33, 'DTE Medium', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 9, 1, '2017-09-01 19:41:19', 3, NULL, NULL),
(34, 'DTE Heavy', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 3, 1, '2017-09-02 01:25:47', 3, NULL, NULL),
(35, 'DTE 15 EXCEL', '', 'Sintetico', 'Aceite', 'H2', 'Mobil', 5, 1, '2017-12-14 20:34:16', 3, NULL, NULL),
(36, 'Cilynder 600W', '', 'Mineral', 'Aceite', 'H2', 'Mobil', 19, 1, '2018-04-22 18:58:23', 2, NULL, NULL),
(37, 'SHC 625', '', 'Sintetico', 'Aceite', 'H2', 'Mobil', 9, 1, '2018-04-22 18:59:01', 2, NULL, NULL),
(38, 'Mobiltemp SHC 100', '', 'Sintetico', 'Grasa', 'H2', 'Mobil', 11, 1, '2018-04-22 18:59:28', 2, NULL, NULL),
(39, 'Mobiltemp SHC 460 Special', '', 'Sintetico', 'Grasa', 'H2', 'Mobil', 20, 1, '2018-04-22 18:59:52', 2, NULL, NULL),
(40, 'Polyrex EM 2', '', 'Mineral', 'Grasa', 'H2', 'Mobil', 11, 1, '2018-04-22 19:01:35', 2, NULL, NULL),
(41, 'Kaiser', '', 'Sintetico', 'Aceite', 'H2', 'Kaiser', 9, 1, '2018-04-23 23:47:35', 2, NULL, NULL),
(42, 'OMALA 220', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 16, 1, '2018-07-24 07:32:53', 3, NULL, NULL),
(43, 'CASSIDA EPS 2', '', 'Sintetico', 'Grasa', 'H1', 'FUCHS', 11, 1, '2018-07-24 07:45:48', 3, NULL, NULL),
(44, 'MORLINA 10', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 15, 1, '2018-07-24 08:05:09', 3, NULL, NULL),
(45, 'BISULFURO DE MOLIBDENO', '', 'Mineral', 'Pelicula Solida', 'H2', 'OKS', 15, 1, '2018-07-24 08:21:10', 3, NULL, NULL),
(46, 'VASELINA SPRAY', '', 'Mineral', 'Aceite', 'H2', 'CRC', 21, 1, '2018-07-25 20:03:57', 3, NULL, NULL),
(47, 'CASSIDA EPS 00', '', 'Sintetico', 'Grasa', 'H1', 'FUCHS', 14, 1, '2019-01-03 22:14:23', 3, NULL, NULL),
(48, 'OMALA 320', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 7, 1, '2019-01-03 23:17:10', 3, NULL, NULL),
(49, 'TELLUS 68', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 10, 1, '2019-01-04 07:20:23', 3, NULL, NULL),
(50, 'TELLUS 46', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 9, 1, '2019-12-14 00:35:35', 3, NULL, NULL);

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
(2, '1', 1, 'Motorreductor', NULL, 1, 0, 1, '2018-07-24 07:33:23', 3, 0),
(3, '2', 1, 'Chumaceras', NULL, 2, 0, 1, '2018-07-24 07:35:52', 3, 0),
(4, '3', 2, 'Motorreductor', NULL, 3, 0, 1, '2018-07-24 07:39:15', 3, 0),
(5, '4', 2, 'Chumaceras eje principal de transmisiÃ³n', NULL, 4, 0, 1, '2018-07-24 07:40:05', 3, 0),
(6, '5', 2, 'Buje superior del Ordenador de Potes', NULL, 5, 0, 1, '2018-07-24 07:41:00', 3, 0),
(8, '6', 3, 'Husillo', NULL, 6, 0, 1, '2018-07-24 07:48:33', 3, 0),
(9, '7', 4, 'Motorreductor', NULL, 7, 0, 1, '2018-07-24 07:54:22', 3, 0),
(10, '8', 4, 'Husillo ajuste de correas adelante', NULL, 8, 0, 1, '2018-07-24 07:56:13', 3, 0),
(11, '8', 4, 'Husillo ajuste de correas atrÃ¡s', NULL, 8, 0, 1, '2018-07-24 07:58:07', 3, 0),
(12, '28', 11, 'Guias de desplazamiento vertical', NULL, 28, 0, 1, '2018-07-24 07:59:39', 3, 0),
(13, '29', 11, 'Chumaceras', NULL, 29, 0, 1, '2018-07-24 08:01:30', 3, 0),
(15, '30', 11, 'Unidad de mantenimiento', NULL, 30, 0, 1, '2018-07-24 08:06:25', 3, 0),
(16, '31', 11, 'Motorreductor', NULL, 31, 0, 1, '2018-07-24 08:07:57', 3, 0),
(18, '32', 12, 'Motorreductor', NULL, 32, 0, 1, '2018-07-24 08:13:58', 3, 0),
(19, '33', 12, 'Chumacera', NULL, 33, 0, 1, '2018-07-24 08:16:17', 3, 0),
(21, '34', 13, 'PiÃ±on cadena', NULL, 34, 0, 1, '2018-07-24 08:22:20', 3, 0),
(22, '35', 13, 'Chumaceras soporte del eje', NULL, 35, 0, 1, '2018-07-24 08:25:11', 3, 0),
(23, '36', 13, 'Sistema movimiento del husillo', NULL, 36, 0, 1, '2018-07-24 08:27:37', 3, 0),
(24, '37', 13, 'Motorreductor', NULL, 37, 0, 1, '2018-07-24 08:29:39', 3, 0),
(25, '38', 14, 'PiÃ±on cadena', NULL, 38, 0, 1, '2018-07-24 08:32:12', 3, 0),
(26, '39', 14, 'Chumaceras soporte del eje', NULL, 39, 0, 1, '2018-07-24 08:34:36', 3, 0),
(27, '40', 14, 'Sistema de movimiento del husillo', NULL, 40, 0, 1, '2018-07-24 08:35:59', 3, 0),
(28, '41', 14, 'Motorreductor', NULL, 41, 0, 1, '2018-07-24 08:38:31', 3, 0),
(29, '42', 15, 'Motorreductor principal', NULL, 42, 0, 1, '2018-07-24 08:40:45', 3, 0),
(30, '43', 15, 'Arbol de piÃ±ones sistema estrellas transporte', NULL, 43, 0, 1, '2018-07-24 08:43:36', 3, 0),
(31, '44', 15, 'Centralizado lubricacion puntos rojos bujes y rodamientos arbol de piÃ±ones', NULL, 44, 0, 1, '2018-07-24 08:47:26', 3, 0),
(32, '45', 15, 'Centralizado lubricacion puntos azules bujes y rodamientos arbol de piÃ±ones', NULL, 45, 0, 1, '2018-07-24 08:53:46', 3, 0),
(33, '46', 16, 'Bujes inferiores carrusel adaptador de plug', NULL, 46, 0, 1, '2018-07-24 08:59:08', 3, 0),
(34, '47', 16, 'Bujes centrales carrusel adaptador de plug', NULL, 47, 0, 1, '2018-07-24 09:01:31', 3, 0),
(35, '48', 16, 'Bujes superiores carrusel adaptador de plug', NULL, 48, 0, 1, '2018-07-24 09:03:29', 3, 0),
(36, '49', 16, 'Guia movimiento carrusel', NULL, 49, 0, 1, '2018-07-24 09:05:20', 3, 0),
(37, '50', 17, 'Rodamiento piÃ±on superior carrusel de tapado', NULL, 50, 0, 1, '2018-07-24 09:07:52', 3, 0),
(38, '51', 17, 'PiÃ±on superior carrusel de tapado', NULL, 51, 0, 1, '2018-07-24 09:09:12', 3, 0),
(39, '52', 17, 'Guias movimiento carrusel de tapado', NULL, 52, 0, 1, '2018-07-24 09:10:58', 3, 0),
(40, '53', 17, 'Bujes guias superiores carrusel de tapado', NULL, 53, 0, 1, '2018-07-24 09:12:40', 3, 0),
(41, '54', 17, 'Bujes guias inferiores carrusel adaptador de tapas', NULL, 54, 0, 1, '2018-07-24 09:14:09', 3, 0),
(42, '55', 17, 'Bujes guias centrales carrusel adaptador de tapas', NULL, 55, 0, 1, '2018-07-24 09:15:55', 3, 0),
(43, '56', 18, 'Carter', NULL, 56, 0, 1, '2018-07-24 09:17:43', 3, 0),
(44, '57', 18, 'Husillo', NULL, 57, 0, 1, '2018-07-24 09:18:51', 3, 0),
(45, '83', 26, 'Motorreductor impulsion ruleta', NULL, 83, 0, 1, '2018-07-24 09:20:38', 3, 0),
(46, '84', 26, 'Chumacera soporte eje movimiento ruleta', NULL, 84, 0, 1, '2018-07-24 09:23:01', 3, 0),
(47, '9', 5, 'Motorreductor', NULL, 9, 0, 1, '2018-07-25 18:37:43', 3, 0),
(48, '10', 5, 'Arbol piÃ±ones (metal-teflon)', NULL, 10, 0, 1, '2018-07-25 18:38:35', 3, 0),
(49, '17', 7, 'Barra roscada', NULL, 17, 0, 1, '2018-07-25 18:50:24', 3, 0),
(50, '18', 7, 'Motorreductor barra roscada', NULL, 18, 0, 1, '2018-07-25 18:52:45', 3, 0),
(51, '19', 7, 'Columna del cabezal central', NULL, 19, 0, 1, '2018-07-25 18:56:12', 3, 0),
(52, '20', 8, 'Soporte plastico estandar', NULL, 20, 0, 1, '2018-07-25 18:58:09', 3, 0),
(53, '21', 9, 'Cadenas soporte de las pesas', NULL, 21, 0, 1, '2018-07-25 18:59:40', 3, 0),
(54, '22', 9, 'Guias desplazamiento guardas', NULL, 22, 0, 1, '2018-07-25 19:06:09', 3, 0),
(55, '23', 9, 'Chumaceras eje soporte de las pesas', NULL, 23, 0, 1, '2018-07-25 19:07:31', 3, 0),
(56, '24', 10, 'Guia rodillos desbobinadora 1', NULL, 24, 0, 1, '2018-07-25 19:09:03', 3, 0),
(57, '25', 10, 'Husillo rodillos desbobinadora 1', NULL, 25, 0, 1, '2018-07-25 19:11:57', 3, 0),
(58, '26', 10, 'Guia rodillos desbobinadora 2', NULL, 26, 0, 1, '2018-07-25 19:13:15', 3, 0),
(59, '27', 10, 'Husillo rodillos desbobinadora 2', NULL, 27, 0, 1, '2018-07-25 19:14:23', 3, 0),
(60, '59', 19, 'Cojinete central', NULL, 59, 0, 1, '2018-07-25 19:30:21', 3, 0),
(61, '58', 19, 'Motorreductor transmisiÃ³n central', NULL, 58, 0, 1, '2018-07-25 19:31:52', 3, 0),
(62, '81', 27, 'Cojinete', NULL, 81, 0, 1, '2018-07-25 19:33:34', 3, 0),
(63, '82', 27, 'Motorreductor', NULL, 82, 0, 1, '2018-07-25 19:34:55', 3, 0),
(64, '60', 20, 'Arbol piÃ±ones transmision (Metalico-Teflon)', NULL, 60, 0, 1, '2018-07-25 19:37:23', 3, 0),
(65, '61', 21, 'Vastagos deslizantes de mando cabezas de taponado', NULL, 61, 0, 1, '2018-07-25 19:42:50', 3, 0),
(66, '69', 21, 'Vastagos soporte deslizamiento tornillo sinfin entrada contenedores', NULL, 69, 0, 1, '2018-07-25 20:06:44', 3, 0),
(67, '68', 21, 'Vastagos soporte deslizamiento grupo rechazo contenedores', NULL, 68, 0, 1, '2018-07-25 20:07:56', 3, 0),
(68, '67', 21, 'Vastago y crucetas junta de cardan tornillo sinfin', NULL, 67, 0, 1, '2018-07-25 20:09:08', 3, 0),
(69, '66', 21, 'Vastago soporte deslizamiento estrella carga tapones', NULL, 66, 0, 1, '2018-07-25 20:10:12', 3, 0),
(70, '65', 21, 'Centralizado cojinete columna carrusel de taponado', NULL, 65, 0, 1, '2018-07-25 20:12:48', 3, 0),
(71, '64', 21, 'Varillas deslizamiento grupo cabezas de taponado', NULL, 64, 0, 1, '2018-07-25 20:14:29', 3, 0),
(72, '63', 21, 'Tornillos de bolas leva electronica', NULL, 63, 0, 1, '2018-07-25 20:15:41', 3, 0),
(73, '62', 21, 'Varillas de soporte dispositivo expulsion', NULL, 62, 0, 1, '2018-07-25 20:16:39', 3, 0),
(74, '70', 22, 'Motorreductor', NULL, 70, 0, 1, '2018-07-25 20:17:59', 3, 0),
(75, '74', 23, 'Motorreductor banda horizontal', NULL, 74, 0, 1, '2018-07-25 20:18:44', 3, 0),
(76, '73', 23, 'Chumaceras banda horizontal', NULL, 73, 0, 1, '2018-07-25 20:20:20', 3, 0),
(77, '72', 23, 'Motorreductor banda vertical', NULL, 72, 0, 1, '2018-07-25 20:21:59', 3, 0),
(78, '71', 23, 'Chumaceras banda vertical', NULL, 71, 0, 1, '2018-07-25 20:23:16', 3, 0),
(79, '75', 24, 'Motorreductor movimiento circular', NULL, 75, 0, 1, '2018-07-25 20:28:03', 3, 0),
(80, '79', 24, 'Motorreductor movimiento vertical', NULL, 79, 0, 1, '2018-07-25 20:29:19', 3, 0),
(81, '78', 24, 'PiÃ±on-cadena movimiento vertical', NULL, 78, 0, 1, '2018-07-25 20:31:04', 3, 0),
(82, '77', 24, 'Husillos movimiento vertical', NULL, 77, 0, 1, '2018-07-25 20:33:16', 3, 0),
(83, '76', 24, 'Guias movimiento vertical', NULL, 76, 0, 1, '2018-07-25 20:35:42', 3, 0),
(84, '80', 25, 'Motorreductor', NULL, 80, 0, 1, '2018-07-25 20:38:07', 3, 0),
(85, '11', 6, 'DepÃ³sito de grasa', NULL, 11, 0, 1, '2018-07-25 20:40:14', 3, 0),
(86, '12', 6, 'Cojinete cabeza', NULL, 12, 0, 1, '2018-07-25 20:46:28', 3, 0),
(87, '13', 6, 'Cabeza inferior', NULL, 13, 0, 1, '2018-07-25 20:48:46', 3, 0),
(88, '14', 6, 'Soportes estrella entrada', NULL, 14, 0, 1, '2018-07-25 20:51:35', 3, 0),
(89, '15', 6, 'Soportes estrella salida', NULL, 15, 0, 1, '2018-07-25 20:52:27', 3, 0),
(90, '16', 6, 'Cojinete carrusel', NULL, 16, 0, 1, '2018-07-25 20:53:35', 3, 0),
(91, '85', 35, 'Motorreductor', NULL, 85, 0, 1, '2018-07-26 18:00:37', 3, 0),
(92, '86', 35, 'Chumaceras', NULL, 86, 0, 1, '2018-07-26 18:02:14', 3, 0),
(93, '87', 36, 'Motorreductor', NULL, 87, 0, 1, '2018-07-26 18:03:27', 3, 0),
(94, '88', 36, 'Chumaceras eje principal de transmisiÃ³n', NULL, 88, 0, 1, '2018-07-26 18:04:44', 3, 0),
(95, '89', 36, 'Buje superior coronador de potes', NULL, 89, 0, 1, '2018-07-26 18:05:35', 3, 0),
(96, '90', 39, 'Husillo empujador de potes', NULL, 90, 0, 1, '2018-07-26 18:06:16', 3, 0),
(97, '91', 40, 'Motorreductor', NULL, 91, 0, 1, '2018-07-26 18:07:48', 3, 0),
(98, '92', 40, 'Husillo ajuste correas adelante', NULL, 92, 0, 1, '2018-07-26 18:08:20', 3, 0),
(99, '93', 40, 'Husillo ajuste de correas atras', NULL, 93, 0, 1, '2018-07-26 18:09:11', 3, 0),
(100, '113', 41, 'Guias desplazamiento vertical', NULL, 113, 0, 1, '2018-07-26 18:12:47', 3, 0),
(101, '114', 41, 'Chumaceras', NULL, 114, 0, 1, '2018-07-26 18:13:36', 3, 0),
(102, '115', 41, 'Unidad de mantenimiento', NULL, 115, 0, 1, '2018-07-26 18:21:34', 3, 0),
(103, '116', 41, 'Motorreductor', NULL, 116, 0, 1, '2018-07-26 18:23:07', 3, 0),
(104, '117', 42, 'Motorreductor', NULL, 117, 0, 1, '2018-07-26 18:26:13', 3, 0),
(105, '118', 42, 'Chumacera', NULL, 118, 0, 1, '2018-07-26 18:27:30', 3, 0),
(106, '119', 43, 'Sistema piÃ±on-cadena', NULL, 119, 0, 1, '2018-07-26 18:30:20', 3, 0),
(107, '120', 43, 'Chumaceras soporte del eje', NULL, 120, 0, 1, '2018-07-26 18:31:31', 3, 0),
(108, '121', 43, 'Sistema movimiento del husillo', NULL, 121, 0, 1, '2018-07-26 18:32:25', 3, 0),
(109, '122', 43, 'Motorreductor', NULL, 122, 0, 1, '2018-07-26 18:33:21', 3, 0),
(110, '123', 44, 'Sistema piÃ±on-cadena', NULL, 123, 0, 1, '2018-07-26 18:35:38', 3, 0),
(111, '124', 44, 'Chumaceras soporte del eje', NULL, 124, 0, 1, '2018-07-26 18:36:37', 3, 0),
(112, '125', 44, 'Sistema movimiento del husillo', NULL, 125, 0, 1, '2018-07-26 18:37:41', 3, 0),
(113, '126', 44, 'Motorreductor', NULL, 126, 0, 1, '2018-07-26 18:38:44', 3, 0),
(114, '127', 45, 'Motorreductor principal', NULL, 127, 0, 1, '2018-07-26 18:40:59', 3, 0),
(115, '128', 45, 'Arbol piÃ±ones sistema estrellas transporte', NULL, 128, 0, 1, '2018-07-26 18:52:09', 3, 0),
(116, '129', 45, 'Centralizado lubricacion puntos rojos bujes y rodamientos Arbol de PiÃ±ones', NULL, 129, 0, 1, '2018-07-26 18:53:11', 3, 0),
(117, '130', 45, 'Centralizado de lubricacion puntos azules bujes y rodamientos arbol piÃ±ones', NULL, 130, 0, 1, '2018-07-26 18:57:59', 3, 0),
(118, '131', 46, 'Bujes inferiores carrusel', NULL, 131, 0, 1, '2018-07-26 19:01:01', 3, 0),
(119, '132', 46, 'Bujes centrales carrusel', NULL, 132, 0, 1, '2018-07-26 19:02:04', 3, 0),
(120, '133', 46, 'Bujes superiores carrusel', NULL, 133, 0, 1, '2018-07-26 19:03:06', 3, 0),
(121, '134', 46, 'Guia movimiento carrusel', NULL, 134, 0, 1, '2018-07-26 19:04:14', 3, 0),
(122, '135', 47, 'Rodamiento piÃ±on superior carrusel de tapado', NULL, 135, 0, 1, '2018-07-26 19:06:28', 3, 0),
(123, '136', 47, 'PiÃ±on superior carrusel de tapado', NULL, 136, 0, 1, '2018-07-26 19:07:16', 3, 0),
(124, '137', 47, 'Guias movimiento carrusel de tapado', NULL, 137, 0, 1, '2018-07-26 19:07:56', 3, 0),
(125, '138', 47, 'Bujes guias superiores carrusel de tapado', NULL, 138, 0, 1, '2018-07-26 19:09:13', 3, 0),
(126, '139', 47, 'Bujes guias inferiores carrusel', NULL, 139, 0, 1, '2018-07-26 19:10:16', 3, 0),
(127, '140', 47, 'Bujes centrales carrusel', NULL, 140, 0, 1, '2018-07-26 19:11:02', 3, 0),
(128, '142', 48, 'Carter transmision', NULL, 142, 0, 1, '2018-07-26 19:12:00', 3, 0),
(129, '141', 47, 'Husillo', NULL, 141, 0, 1, '2018-07-26 19:14:13', 3, 0),
(130, '168', 49, 'Motorreductor impulsor ruleta', NULL, 168, 0, 1, '2018-07-26 19:16:19', 3, 0),
(131, '169', 49, 'Chumacera soporte eje movimiento ruleta', NULL, 169, 0, 1, '2018-07-26 19:18:18', 3, 0),
(132, '143', 50, 'Cojinete central', NULL, 143, 0, 1, '2018-07-26 20:35:08', 0, 0),
(133, '144', 50, 'Motorreductor transmisiÃ³n central', NULL, 144, 0, 1, '2018-07-26 20:35:08', 0, 0),
(134, '145', 51, 'Arbol piÃ±ones transmision (Metalico-Teflon)', NULL, 145, 0, 1, '2018-07-26 20:35:08', 0, 0),
(135, '146', 52, 'Vastagos deslizantes de mando cabezas de taponado', NULL, 146, 0, 1, '2018-07-26 20:35:08', 0, 0),
(136, '147', 52, 'Vastagos soporte deslizamiento tornillo sinfin entrada contenedores', NULL, 147, 0, 1, '2018-07-26 20:35:08', 0, 0),
(137, '148', 52, 'Vastagos soporte deslizamiento grupo rechazo contenedores', NULL, 148, 0, 1, '2018-07-26 20:35:08', 0, 0),
(138, '149', 52, 'Vastago y crucetas junta de cardan tornillo sinfin', NULL, 149, 0, 1, '2018-07-26 20:35:08', 0, 0),
(139, '150', 52, 'Vastago soporte deslizamiento estrella carga tapones', NULL, 150, 0, 1, '2018-07-26 20:35:08', 0, 0),
(140, '151', 52, 'Cojinete columna carrusel de taponado', NULL, 151, 0, 1, '2018-07-26 20:35:08', 0, 0),
(141, '152', 52, 'Varillas deslizamiento grupo cabezas de taponado', NULL, 152, 0, 1, '2018-07-26 20:35:08', 0, 0),
(142, '153', 52, 'Tornillos de bolas leva electronica', NULL, 153, 0, 1, '2018-07-26 20:35:08', 0, 0),
(143, '154', 52, 'Varillas de soporte dispositivo expulsion', NULL, 154, 0, 1, '2018-07-26 20:35:08', 0, 0),
(144, '155', 53, 'Motorreductor', NULL, 155, 0, 1, '2018-07-26 20:35:08', 0, 0),
(145, '156', 54, 'Motorreductor banda horizontal', NULL, 156, 0, 1, '2018-07-26 20:35:08', 0, 0),
(146, '157', 54, 'Chumaceras banda horizontal', NULL, 157, 0, 1, '2018-07-26 20:35:08', 0, 0),
(147, '158', 54, 'Motorreductor banda vertical', NULL, 158, 0, 1, '2018-07-26 20:35:08', 0, 0),
(148, '159', 54, 'Chumaceras banda vertical', NULL, 159, 0, 1, '2018-07-26 20:35:08', 0, 0),
(149, '160', 55, 'Motorreductor movimiento circular', NULL, 160, 0, 1, '2018-07-26 20:35:08', 0, 0),
(150, '161', 55, 'Motorreductor movimiento vertical', NULL, 161, 0, 1, '2018-07-26 20:35:08', 0, 0),
(151, '162', 55, 'PiÃ±on-cadena movimiento vertical', NULL, 162, 0, 1, '2018-07-26 20:35:08', 0, 0),
(152, '163', 55, 'Husillos movimiento vertical', NULL, 163, 0, 1, '2018-07-26 20:35:08', 0, 0),
(153, '164', 55, 'Guias movimiento vertical', NULL, 164, 0, 1, '2018-07-26 20:35:08', 0, 0),
(154, '165', 56, 'Motorreductor', NULL, 165, 0, 1, '2018-07-26 20:35:08', 0, 0),
(155, '166', 57, 'Cojinete', NULL, 166, 0, 1, '2018-07-26 20:35:08', 0, 0),
(156, '167', 57, 'Motorreductor', NULL, 167, 0, 1, '2018-07-26 20:35:08', 0, 0),
(157, '94', 58, 'Motorreductor', NULL, 94, 0, 1, '2018-07-26 20:37:35', 0, 0),
(158, '95', 58, 'Arbol piÃ±ones (metal-teflon)', NULL, 95, 0, 1, '2018-07-26 20:37:35', 0, 0),
(159, '96', 59, 'DepÃ³sito de grasa', NULL, 96, 0, 1, '2018-07-26 20:37:35', 0, 0),
(160, '97', 59, 'Cojinete cabeza', NULL, 97, 0, 1, '2018-07-26 20:37:35', 0, 0),
(161, '98', 59, 'Cabeza inferior', NULL, 98, 0, 1, '2018-07-26 20:37:35', 0, 0),
(162, '99', 59, 'Soportes estrella entrada', NULL, 99, 0, 1, '2018-07-26 20:37:35', 0, 0),
(163, '100', 59, 'Soportes estrella salida', NULL, 100, 0, 1, '2018-07-26 20:37:35', 0, 0),
(164, '101', 59, 'Cojinete carrusel', NULL, 101, 0, 1, '2018-07-26 20:37:35', 0, 0),
(165, '102', 60, 'Barra roscada', NULL, 102, 0, 1, '2018-07-26 20:37:35', 0, 0),
(166, '103', 60, 'Motorreductor barra roscada', NULL, 103, 0, 1, '2018-07-26 20:37:35', 0, 0),
(167, '104', 60, 'Columna del cabezal central', NULL, 104, 0, 1, '2018-07-26 20:37:35', 0, 0),
(168, '105', 61, 'Soporte plastico estandar', NULL, 105, 0, 1, '2018-07-26 20:37:35', 0, 0),
(169, '106', 62, 'Cadenas soporte de las pesas', NULL, 106, 0, 1, '2018-07-26 20:37:35', 0, 0),
(170, '107', 62, 'Guias desplazamiento guardas', NULL, 107, 0, 1, '2018-07-26 20:37:35', 0, 0),
(171, '108', 62, 'Chumaceras eje soporte de las pesas', NULL, 108, 0, 1, '2018-07-26 20:37:35', 0, 0),
(172, '109', 63, 'Guia rodillos desbobinadora 1', NULL, 109, 0, 1, '2018-07-26 20:37:35', 0, 0),
(173, '110', 63, 'Husillo rodillos desbobinadora 1', NULL, 110, 0, 1, '2018-07-26 20:37:35', 0, 0),
(174, '111', 63, 'Guia rodillos desbobinadora 2', NULL, 111, 0, 1, '2018-07-26 20:37:35', 0, 0),
(175, '112', 63, 'Husillo rodillos desbobinadora 2', NULL, 112, 0, 1, '2018-07-26 20:37:35', 0, 0),
(176, '170', 73, 'Engranajes lado derecho', NULL, 170, 0, 1, '2019-01-04 06:55:33', 3, 0),
(177, '171', 73, 'Engranajes lado izquierdo', NULL, 171, 0, 1, '2019-01-04 07:09:00', 3, 0),
(178, '172', 73, 'Motorreductor', NULL, 172, 0, 1, '2019-01-04 07:14:14', 3, 0),
(179, '173', 74, 'Guia lado dorsal derecho', NULL, 173, 0, 1, '2019-01-04 07:15:25', 3, 0),
(180, '174', 74, 'Guia lado dorsal izquierdo', NULL, 174, 0, 1, '2019-01-04 07:43:14', 3, 0),
(181, '175', 74, 'Guia lado frontal derecho', NULL, 175, 0, 1, '2019-01-04 07:45:09', 3, 0),
(182, '176', 74, 'Guia lado frontal izquierdo', NULL, 176, 0, 1, '2019-01-04 07:47:06', 3, 0),
(183, '177', 75, 'Guia lado mordazas derecho', NULL, 177, 0, 1, '2019-01-04 07:49:24', 3, 0),
(184, '178', 75, 'Guia lado mordazas izquierdo', NULL, 178, 0, 1, '2019-01-04 07:51:14', 3, 0),
(185, '179', 75, 'Guia lado pistÃ³n derecho', NULL, 179, 0, 1, '2019-01-04 07:54:50', 3, 0),
(186, '180', 75, 'Guia lado pistÃ³n izquierdo', NULL, 180, 0, 1, '2019-01-04 07:56:23', 3, 0),
(187, '182', 76, 'Rotula lado derecho', NULL, 182, 0, 1, '2019-01-04 08:05:15', 3, 0),
(188, '183', 76, 'Rotula lado izquierdo', NULL, 183, 0, 1, '2019-01-04 08:15:13', 3, 0),
(189, '184', 77, 'Guia derecha', NULL, 184, 0, 1, '2019-01-04 08:20:40', 3, 0),
(190, '185', 77, 'Guia izquierda', NULL, 185, 0, 1, '2019-01-04 08:21:25', 3, 0),
(191, '186', 77, 'Reductor del piston', NULL, 186, 0, 1, '2019-01-05 02:34:24', 3, 0),
(192, '187', 77, 'Motorreductor del Spool', NULL, 187, 0, 1, '2019-01-05 02:42:22', 3, 0),
(193, '195', 79, 'Motorreductor', NULL, 195, 0, 1, '2019-01-05 02:44:16', 3, 0),
(194, '196', 79, 'Chumacera rodillo conductor lado transmision', NULL, 196, 0, 1, '2019-01-05 02:45:19', 3, 0),
(195, '197', 79, 'Chumacera rodillo conductor lado opuesto transmision', NULL, 197, 0, 1, '2019-01-05 02:48:33', 3, 0),
(196, '188', 78, 'Motorreductor', NULL, 188, 0, 1, '2019-01-05 19:16:03', 3, 0),
(197, '189', 78, 'Guia derecha', NULL, 189, 0, 1, '2019-01-05 19:17:13', 3, 0),
(198, '190', 78, 'PiÃ±on-cremallera guia derecha', NULL, 190, 0, 1, '2019-01-05 19:18:31', 3, 0),
(199, '191', 78, 'Guia izquierda', NULL, 191, 0, 1, '2019-01-05 19:19:57', 3, 0),
(200, '192', 78, 'PiÃ±on-cremallera guia izquierda', NULL, 192, 0, 1, '2019-01-05 19:21:07', 3, 0),
(201, '193', 78, 'Rotula derecha', NULL, 193, 0, 1, '2019-01-05 19:22:29', 3, 0),
(202, '194', 78, 'Rotula izquierda', NULL, 194, 0, 1, '2019-01-05 19:23:31', 3, 0),
(203, '198', 80, 'Unidad de mantenimiento', NULL, 198, 0, 1, '2019-01-05 19:25:11', 3, 0),
(204, '200', 81, 'Motorreductor', NULL, 200, 0, 1, '2019-01-05 19:34:30', 3, 0),
(205, '201', 81, 'Chumacera rodillo conductor lado transmision', NULL, 201, 0, 1, '2019-01-05 19:46:45', 3, 0),
(206, '202', 81, 'Chumacera rodillo conductor lado opuesto transmision', NULL, 202, 0, 1, '2019-01-05 19:50:02', 3, 0),
(207, '203', 82, 'Motorreductor', NULL, 203, 0, 1, '2019-01-05 19:51:34', 3, 0),
(208, '204', 82, 'Chumacera rodillo conductor lado transmision', NULL, 204, 0, 1, '2019-01-05 19:53:04', 3, 0),
(209, '205', 82, 'Chumacera rodillo conductor lado opuesto transmision', NULL, 205, 0, 1, '2019-01-05 19:54:12', 3, 0),
(210, '206', 83, 'Motorreductor', NULL, 206, 0, 1, '2019-01-05 19:56:22', 3, 0),
(211, '207', 83, 'Chumacera rodillo conductor lado transmision', NULL, 207, 0, 1, '2019-01-05 20:03:03', 3, 0),
(212, '208', 83, 'Chumacera rodillo conductor lado opuesto transmision', NULL, 208, 0, 1, '2019-01-05 20:03:36', 3, 0),
(213, '209', 84, 'Tornillo ajuste de posiciÃ³n', NULL, 209, 0, 1, '2019-01-05 20:21:32', 3, 0),
(214, '210', 85, 'Cadena cangilones', NULL, 210, 0, 1, '2019-01-05 20:27:38', 3, 0),
(215, '211', 85, 'Chumacera rodillo conductor lado transmision', NULL, 211, 0, 1, '2019-01-05 20:29:51', 3, 0),
(216, '212', 85, 'Chumacera rodillo conductor lado opuesto transmision', NULL, 212, 0, 1, '2019-01-05 20:33:40', 3, 0),
(218, '213', 86, 'Chumacera rodillo conductor lado transmision', NULL, 213, 0, 1, '2019-01-05 20:35:19', 3, 0),
(219, '214', 86, 'Chumacera rodillo conductor lado opuesto transmision', NULL, 214, 0, 1, '2019-01-05 20:36:21', 3, 0),
(220, '215', 87, 'Unidad de mantenimiento', NULL, 215, 0, 1, '2019-01-05 20:37:19', 3, 0),
(221, '181', 75, 'Motorreductor', NULL, 181, 0, 1, '2019-01-05 23:57:37', 3, 0),
(223, '199', 88, 'Deposito de aceite', NULL, 199, 0, 1, '2019-01-08 04:03:18', 3, 0);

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
(1, 2, 16, 9, 5, 9, 10, 1, 3, 516, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(2, 2, 16, 5, 9, 9, 30, 1, 3, 527, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(3, 3, 23, 8, 5, 26, 10, 4, 2, 520, 7, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(4, 4, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(5, 5, 23, 8, 5, 23, 10, 2, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(6, 6, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(7, 8, 21, 13, 5, 23, 5, 1, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(8, 9, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(9, 10, 21, 13, 5, 23, 5, 1, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(10, 11, 21, 13, 5, 23, 5, 1, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(11, 12, 23, 8, 5, 23, 5, 4, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(12, 13, 23, 8, 5, 23, 5, 14, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(13, 15, 13, 9, 3, 10, 10, 1, 4, 508, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(14, 16, 16, 9, 5, 9, 10, 1, 3, 516, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(15, 16, 16, 5, 9, 9, 30, 1, 3, 527, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(16, 18, 16, 9, 5, 9, 10, 1, 3, 516, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(17, 18, 16, 5, 9, 9, 30, 1, 3, 527, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(18, 19, 23, 8, 5, 23, 6, 1, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(19, 21, 21, 11, 5, 6, 10, 4, 4, 513, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(20, 22, 23, 8, 5, 26, 10, 3, 2, 521, 8, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(21, 23, 23, 8, 5, 26, 10, 3, 2, 520, 7, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(22, 24, 16, 9, 5, 9, 10, 1, 3, 516, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(23, 24, 16, 5, 9, 9, 30, 1, 3, 527, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(24, 25, 21, 11, 5, 6, 10, 4, 4, 513, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(25, 26, 23, 8, 5, 26, 10, 3, 2, 521, 8, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(26, 27, 23, 8, 5, 26, 10, 3, 2, 520, 7, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(27, 28, 16, 9, 5, 9, 10, 1, 3, 516, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(28, 28, 16, 5, 9, 9, 30, 1, 3, 527, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(29, 29, 16, 9, 5, 9, 10, 1, 3, 516, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(30, 29, 16, 5, 9, 9, 30, 1, 3, 527, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(31, 30, 21, 11, 5, 6, 10, 12, 4, 513, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(32, 31, 23, 8, 3, 26, 10, 11, 2, 511, 8, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(33, 31, 23, 16, 5, 26, 10, 11, 2, 521, 8, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(34, 32, 23, 8, 8, 26, 10, 11, 2, 531, 8, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(35, 32, 23, 16, 8, 26, 10, 11, 2, 531, 8, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(36, 33, 23, 8, 5, 23, 10, 4, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(37, 34, 23, 8, 5, 23, 10, 4, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(38, 35, 23, 8, 5, 23, 10, 4, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(39, 36, 21, 13, 5, 23, 10, 1, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(40, 37, 23, 8, 5, 23, 10, 4, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(41, 38, 23, 8, 5, 23, 10, 3, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(42, 39, 23, 8, 5, 23, 10, 1, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(43, 40, 23, 8, 5, 23, 10, 4, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(44, 41, 23, 8, 5, 23, 10, 4, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(45, 42, 23, 8, 5, 23, 10, 4, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(46, 43, 23, 8, 7, 23, 15, 1, 2, 523, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(47, 44, 23, 8, 5, 23, 5, 1, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(48, 45, 16, 9, 5, 9, 10, 1, 3, 516, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(49, 45, 16, 5, 9, 9, 40, 1, 3, 527, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(50, 46, 23, 8, 5, 26, 5, 1, 2, 520, 7, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(51, 47, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(52, 48, 21, 11, 5, 6, 10, 1, 4, 513, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(53, 49, 21, 13, 9, 23, 10, 1, 2, 528, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(54, 50, 23, 8, 7, 26, 20, 1, 2, 524, 8, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(55, 51, 21, 13, 7, 23, 15, 1, 2, 523, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(56, 52, 21, 13, 7, 23, 5, 1, 2, 523, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(57, 53, 21, 11, 5, 6, 5, 12, 4, 513, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(58, 54, 21, 13, 5, 23, 3, 2, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(59, 55, 23, 8, 5, 23, 5, 2, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(60, 56, 21, 13, 5, 23, 2, 1, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(61, 57, 21, 13, 5, 23, 2, 1, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(62, 58, 21, 13, 5, 23, 2, 1, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(63, 59, 21, 13, 5, 23, 2, 1, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(64, 60, 23, 8, 5, 26, 10, 1, 2, 520, 7, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(65, 61, 16, 9, 5, 9, 10, 1, 3, 516, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(66, 61, 16, 5, 9, 9, 30, 1, 3, 527, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(67, 62, 23, 8, 5, 26, 10, 1, 2, 520, 7, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(68, 63, 16, 9, 5, 9, 10, 1, 3, 516, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(69, 63, 16, 5, 9, 9, 30, 1, 3, 527, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(70, 64, 21, 11, 5, 6, 10, 5, 4, 513, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(71, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(72, 65, 21, 11, 3, 7, 20, 8, 4, 507, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(73, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(74, 66, 21, 11, 3, 7, 5, 2, 4, 507, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(75, 67, 21, 11, 3, 7, 5, 2, 4, 507, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(76, 68, 21, 11, 3, 7, 5, 2, 4, 507, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(77, 69, 21, 11, 3, 7, 10, 1, 4, 507, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(78, 70, 23, 8, 3, 23, 10, 2, 2, 509, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(79, 71, 23, 8, 3, 23, 10, 8, 2, 509, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(80, 72, 23, 8, 3, 23, 10, 8, 2, 509, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(81, 73, 21, 11, 3, 7, 5, 1, 4, 507, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(82, 74, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(83, 75, 16, 9, 5, 9, 10, 1, 3, 516, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(84, 75, 16, 5, 9, 9, 30, 1, 3, 527, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(85, 76, 23, 8, 5, 23, 5, 2, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(86, 77, 16, 9, 5, 9, 10, 1, 3, 516, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(87, 77, 16, 5, 9, 9, 30, 1, 3, 527, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(88, 78, 23, 8, 5, 23, 5, 2, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(89, 79, 16, 9, 5, 9, 10, 1, 3, 516, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(90, 79, 16, 5, 9, 9, 30, 1, 3, 527, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(91, 80, 16, 9, 5, 9, 10, 1, 3, 516, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(92, 80, 16, 5, 9, 9, 30, 1, 3, 527, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(93, 81, 21, 4, 5, 6, 5, 5, 4, 513, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(94, 82, 21, 13, 5, 23, 5, 4, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(95, 83, 21, 11, 3, 7, 5, 4, 4, 507, 46, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(96, 84, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(97, 85, 24, 9, 3, 26, 1, 1, 2, 510, 7, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1000.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(98, 86, 24, 16, 5, 26, 5, 1, 2, 520, 7, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(99, 87, 24, 16, 5, 26, 5, 1, 2, 520, 7, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(100, 88, 24, 16, 5, 26, 5, 1, 2, 520, 7, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(101, 89, 24, 16, 5, 26, 5, 1, 2, 520, 7, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(102, 90, 24, 16, 5, 26, 5, 1, 2, 520, 7, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(103, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(104, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(105, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(106, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(107, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(108, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(109, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(110, 0, 0, 0, 9, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(111, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(112, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(113, 91, 16, 9, 5, 9, 10, 1, 3, 516, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(114, 91, 16, 5, 9, 9, 30, 1, 3, 527, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(115, 92, 23, 13, 5, 26, 10, 4, 2, 520, 7, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(116, 93, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(117, 94, 23, 8, 5, 23, 10, 2, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(118, 95, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(119, 96, 21, 13, 5, 23, 5, 1, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(120, 97, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(121, 98, 21, 13, 5, 23, 5, 1, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(122, 99, 21, 13, 5, 23, 5, 1, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(123, 100, 21, 13, 5, 23, 5, 4, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(124, 101, 21, 13, 5, 23, 5, 4, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(125, 102, 13, 9, 3, 10, 10, 1, 4, 508, 44, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(126, 103, 16, 9, 5, 9, 10, 1, 3, 516, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(127, 103, 16, 5, 5, 9, 30, 1, 3, 516, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(128, 104, 16, 9, 5, 9, 10, 1, 3, 516, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(129, 104, 16, 5, 9, 9, 30, 1, 3, 527, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(130, 105, 23, 8, 5, 23, 6, 1, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(131, 106, 21, 11, 5, 6, 10, 4, 4, 513, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(132, 107, 23, 8, 5, 26, 10, 3, 2, 521, 8, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(133, 108, 23, 8, 5, 26, 10, 3, 2, 520, 7, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(134, 109, 16, 9, 5, 9, 10, 1, 3, 516, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(135, 109, 16, 5, 9, 9, 30, 1, 3, 527, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(136, 110, 21, 11, 5, 7, 10, 4, 4, 515, 45, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(137, 111, 23, 8, 5, 26, 10, 3, 2, 521, 8, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(138, 112, 23, 8, 5, 26, 10, 3, 2, 520, 7, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(139, 113, 16, 9, 5, 9, 10, 1, 3, 516, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(140, 113, 16, 5, 9, 9, 30, 1, 3, 527, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(141, 114, 16, 9, 5, 9, 10, 1, 3, 516, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(142, 114, 16, 5, 9, 9, 30, 1, 3, 527, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(143, 115, 21, 11, 5, 6, 10, 12, 4, 513, 50, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(144, 116, 23, 8, 3, 26, 10, 11, 2, 511, 8, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(145, 116, 23, 16, 5, 26, 10, 11, 2, 521, 8, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(146, 117, 23, 8, 8, 26, 10, 11, 2, 531, 8, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(147, 117, 23, 16, 8, 26, 10, 11, 2, 531, 8, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(148, 118, 23, 8, 5, 23, 10, 4, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(149, 119, 23, 8, 5, 23, 10, 4, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(150, 120, 23, 8, 5, 23, 10, 4, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(151, 121, 21, 13, 5, 23, 10, 1, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(152, 122, 23, 8, 5, 23, 10, 4, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(153, 123, 23, 8, 5, 23, 10, 3, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(154, 124, 23, 13, 5, 23, 10, 1, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(155, 125, 23, 8, 5, 23, 10, 4, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(156, 126, 23, 8, 5, 23, 10, 4, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(157, 127, 23, 8, 5, 23, 10, 4, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(158, 128, 23, 8, 7, 23, 15, 1, 2, 523, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(159, 129, 23, 8, 5, 23, 5, 1, 2, 518, 43, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(160, 130, 16, 9, 5, 9, 10, 1, 3, 516, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(161, 130, 16, 5, 9, 9, 30, 1, 3, 527, 42, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(162, 131, 23, 8, 5, 26, 5, 1, 2, 520, 7, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(163, 132, 23, 8, 5, 26, 10, 1, 2, 520, 7, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 15.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(164, 133, 16, 9, 5, 9, 10, 1, 3, 516, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 5.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(165, 133, 16, 5, 9, 9, 30, 1, 3, 527, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 5.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(166, 134, 21, 11, 5, 6, 10, 5, 4, 513, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(167, 135, 21, 11, 3, 7, 20, 8, 4, 507, 46, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(168, 136, 21, 11, 3, 7, 5, 2, 4, 507, 46, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(169, 137, 21, 11, 3, 7, 5, 2, 4, 507, 46, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(170, 138, 21, 11, 3, 7, 5, 2, 4, 507, 46, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 10.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(171, 139, 21, 11, 3, 7, 10, 1, 4, 507, 46, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 100.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(172, 140, 23, 8, 3, 23, 10, 2, 2, 509, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 6.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(173, 141, 23, 8, 3, 23, 10, 8, 2, 509, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 6.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(174, 142, 23, 8, 3, 23, 10, 8, 2, 509, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 6.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(175, 143, 21, 11, 3, 7, 5, 1, 4, 507, 46, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(176, 144, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(177, 145, 16, 9, 5, 9, 10, 1, 3, 516, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 3.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(178, 145, 16, 5, 9, 9, 30, 1, 3, 527, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 3.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(179, 146, 23, 8, 5, 23, 5, 2, 2, 518, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 6.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(180, 147, 16, 9, 5, 9, 10, 1, 3, 516, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 3.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(181, 147, 16, 5, 9, 9, 30, 1, 3, 527, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 3.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(182, 148, 23, 8, 5, 23, 5, 2, 2, 518, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 6.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(183, 149, 16, 9, 5, 9, 10, 1, 3, 516, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 3.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(184, 149, 16, 5, 9, 9, 30, 1, 3, 527, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 3.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(185, 150, 16, 9, 5, 9, 10, 1, 3, 516, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 3.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(186, 150, 16, 5, 9, 9, 30, 1, 3, 527, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 3.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(187, 151, 21, 4, 5, 6, 5, 5, 4, 513, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(188, 152, 21, 13, 5, 23, 5, 4, 2, 518, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 3.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(189, 153, 21, 11, 3, 7, 5, 4, 4, 507, 46, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(190, 154, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(191, 155, 23, 8, 5, 26, 10, 1, 2, 520, 7, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 15.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(192, 156, 16, 9, 5, 9, 10, 1, 3, 516, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 5.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(193, 156, 16, 5, 9, 9, 30, 1, 3, 527, 42, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 5.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(194, 157, 18, 0, 0, 0, 0, 0, 0, 0, 0, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(195, 158, 21, 11, 5, 6, 10, 1, 4, 513, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(196, 159, 24, 9, 3, 26, 1, 1, 2, 510, 7, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 1000.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(197, 160, 24, 16, 5, 26, 5, 1, 2, 520, 7, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(198, 161, 24, 16, 5, 26, 5, 1, 2, 520, 7, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(199, 162, 24, 16, 5, 26, 5, 1, 2, 520, 7, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(200, 163, 24, 16, 5, 26, 5, 1, 2, 520, 7, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(201, 164, 24, 16, 5, 26, 5, 1, 2, 520, 7, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 0.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(202, 165, 21, 13, 9, 23, 10, 1, 2, 528, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 9.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(203, 166, 23, 8, 7, 26, 20, 1, 2, 524, 8, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 30.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(204, 167, 21, 13, 7, 23, 15, 1, 2, 523, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 30.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(205, 168, 21, 13, 7, 23, 5, 1, 2, 523, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 2.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(206, 169, 21, 11, 5, 6, 5, 12, 4, 513, 50, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 200.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(207, 170, 21, 13, 5, 23, 3, 2, 2, 518, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 6.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(208, 171, 23, 8, 5, 23, 5, 2, 2, 518, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 6.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(209, 172, 21, 13, 5, 23, 2, 1, 2, 518, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 6.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(210, 173, 21, 13, 5, 23, 2, 1, 2, 518, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 6.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(211, 174, 21, 13, 5, 23, 2, 1, 2, 518, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 6.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(212, 175, 21, 13, 5, 23, 2, 1, 2, 518, 43, '', '0000-00-00', '0000-00-00', 0, 0, '', 0, 0, '', '', '', '', '', '', '', '', '', '', '', 6.0, '0000-00-00 00:00:00', 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(213, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(214, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(215, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(216, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(217, 176, 21, 13, 5, 23, 10, 2, 2, 519, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(218, 177, 21, 13, 5, 23, 10, 2, 2, 519, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(219, 178, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(220, 179, 21, 16, 5, 6, 3, 2, 4, 512, 49, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(221, 180, 21, 16, 5, 6, 3, 2, 4, 512, 49, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(222, 181, 21, 16, 5, 6, 3, 2, 4, 512, 49, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(223, 182, 21, 16, 5, 6, 3, 2, 4, 512, 49, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(224, 183, 21, 16, 5, 6, 3, 2, 4, 512, 49, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(225, 184, 21, 16, 5, 6, 3, 2, 4, 512, 49, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(226, 185, 21, 16, 5, 6, 6, 4, 4, 512, 49, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(227, 186, 21, 16, 5, 6, 6, 4, 4, 512, 49, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(228, 187, 21, 13, 8, 23, 3, 1, 2, 530, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(229, 188, 21, 13, 8, 23, 3, 1, 2, 530, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(230, 189, 21, 16, 5, 6, 3, 1, 4, 512, 49, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(231, 190, 21, 16, 5, 6, 3, 1, 4, 512, 49, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(232, 191, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(233, 192, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(234, 193, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(235, 194, 23, 8, 7, 23, 3, 1, 2, 523, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(236, 195, 23, 8, 7, 23, 3, 1, 2, 523, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(237, 196, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(238, 197, 21, 16, 5, 6, 3, 1, 4, 512, 49, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(239, 198, 21, 13, 5, 23, 5, 1, 2, 519, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL);
INSERT INTO `mec_met` (`id_mec_met`, `id_mecanismos`, `id_metodos`, `id_tareas`, `id_frecuencias`, `id_aplicacion`, `minutos_ejecucion`, `puntos`, `id_unidad_cant`, `id_simbologia`, `cod_lubricante`, `observaciones`, `ultima_fecha_ejec`, `proxima_fecha_ejec`, `horas_acum_ult_prog`, `horas_acum_prox_prog`, `indnivel`, `indnivel_Diametro`, `indnivel_Longitud`, `tuboventeo`, `valvuladrenaje`, `rotulolubaceite`, `indtemp`, `valvulatomamuestra`, `valvulafiltracionaceite`, `grasera`, `tipograsera`, `protectorplastico`, `rotulolubgrasa`, `tapondrenaje`, `cantidad`, `fecha_registro`, `id_usuario`, `id_migracion`, `dias_ult`, `dias_prox`, `id_simbologia2`, `rotulo`, `id_tareas_alto_riesgo`, `ejecutar_en_parada`, `id_procedimiento`) VALUES
(240, 199, 21, 16, 5, 6, 3, 1, 4, 512, 49, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(241, 200, 21, 13, 5, 23, 5, 1, 2, 519, 47, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(242, 201, 21, 13, 8, 23, 3, 1, 2, 530, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(243, 202, 21, 13, 8, 23, 3, 1, 2, 530, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(244, 203, 21, 9, 5, 10, 3, 1, 4, 517, 5, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(245, 204, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(246, 205, 23, 8, 7, 23, 3, 1, 2, 523, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(247, 206, 23, 8, 7, 23, 3, 1, 2, 523, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(248, 207, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(249, 208, 23, 8, 7, 23, 3, 1, 2, 523, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(250, 209, 23, 8, 7, 23, 3, 1, 2, 523, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(251, 210, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(252, 211, 23, 8, 7, 23, 3, 1, 2, 523, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(253, 212, 23, 8, 7, 23, 3, 1, 2, 523, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(254, 213, 21, 11, 7, 7, 3, 1, 4, 522, 11, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(255, 214, 21, 11, 5, 7, 5, 4, 4, 514, 11, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 80.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(256, 215, 23, 8, 7, 23, 3, 1, 2, 523, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(257, 216, 23, 8, 7, 23, 3, 1, 2, 523, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(259, 218, 23, 8, 7, 23, 3, 1, 2, 523, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(260, 219, 23, 8, 7, 23, 3, 1, 2, 523, 43, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(261, 220, 21, 9, 5, 10, 3, 1, 4, 517, 5, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(262, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(263, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(264, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(265, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(266, 221, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(267, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(268, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(270, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(271, 223, 21, 9, 3, 6, 5, 1, 3, 506, 49, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.7, NULL, 3, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(272, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(273, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(274, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(275, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(276, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(277, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(278, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(279, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(280, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(281, 0, 0, 0, 9, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(282, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(283, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL);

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
(21, 'Preventivo', 1, 'A perdida', 1, '2017-08-04 12:00:00', 2),
(22, 'Preventivo', 1, 'Grasa empacada', 1, '2017-08-04 12:00:00', 2),
(23, 'Preventivo', 1, 'Grasera', 1, '2017-08-04 12:00:00', 2),
(24, 'Preventivo', 1, 'Vaso de lubricaciÃ³n', 1, '2018-04-22 19:19:51', 2),
(25, 'Predictivo', 1, 'Sin lubricaciÃ³n', 1, '2018-04-22 19:45:56', 2);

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
  `lubrimaq` tinyint NOT NULL,
  `activo` tinyint NOT NULL,
  `rutas_dependencia` tinyint DEFAULT '0'
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;

--
-- Volcado de datos para la tabla `parametros`
--

INSERT INTO `parametros` (`id_parametro`, `empresa`, `ruta`, `lubrimaq`, `activo`, `rutas_dependencia`) VALUES
(1, 'johnson', 'cartas_johnson', 1, 1, 0);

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
(1, 'YUMBO', '0', 1, 1, '2018-07-23 18:27:37', 3, NULL);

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
(1, 1, 'BABY 1', '0', 1, 1, '2018-07-23 18:28:16', 3),
(2, 1, 'BABY 2', '0', 2, 1, '2018-07-23 18:28:27', 3),
(3, 1, 'LLENADO - LINEA 8', 'L8', 30, 1, '2019-01-03 21:30:49', 3);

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
(506, 3, 6, 49, 'Semanal_Amarillo_VERDE CLARO_Circulo_ROJO_ISO 68.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(507, 3, 7, 46, 'Semanal_Amarillo_NEGRO_Circulo_PIEL_ISO 22.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(508, 3, 10, 44, 'Semanal_Amarillo_MORADO OSCURO_Circulo_MARRON_ISO 10.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(509, 3, 23, 43, 'Semanal_Azul_VERDE OSCURO_Cuadrado_BLANCO_NLGI 2.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(510, 3, 26, 7, 'Semanal_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(511, 3, 26, 8, 'Semanal_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(512, 5, 6, 49, 'Mensual_Amarillo_VERDE CLARO_Circulo_ROJO_ISO 68.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(513, 5, 6, 50, 'Mensual_Amarillo_VERDE CLARO_Circulo_AZUL CLARO_ISO 46.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(514, 5, 7, 11, 'Mensual_Amarillo_NEGRO_Circulo_AZUL CLARO_ISO 46.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(515, 5, 7, 45, 'Mensual_Amarillo_NEGRO_Circulo_MARRON_ISO 10.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(516, 5, 9, 42, 'Mensual_Amarillo_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(517, 5, 10, 5, 'Mensual_Amarillo_MORADO OSCURO_Circulo_MARRON_ISO 10.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(518, 5, 23, 43, 'Mensual_Azul_VERDE OSCURO_Cuadrado_BLANCO_NLGI 2.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(519, 5, 23, 47, 'Mensual_Azul_VERDE OSCURO_Cuadrado_VERDE CLARO_NLGI 00.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(520, 5, 26, 7, 'Mensual_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(521, 5, 26, 8, 'Mensual_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(522, 7, 7, 11, 'Trimestral_Amarillo_NEGRO_Circulo_AZUL CLARO_ISO 46.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(523, 7, 23, 43, 'Trimestral_Azul_VERDE OSCURO_Cuadrado_BLANCO_NLGI 2.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(524, 7, 26, 8, 'Trimestral_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(525, 8, 23, 43, 'Semestral_Azul_VERDE OSCURO_Cuadrado_BLANCO_NLGI 2.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(526, 8, 26, 8, 'Semestral_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(527, 9, 9, 42, 'Anual_Amarillo_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(528, 9, 23, 43, 'Anual_Azul_VERDE OSCURO_Cuadrado_BLANCO_NLGI 2.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(529, 9, 26, 8, 'Anual_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 04:10:54', 3, 1),
(530, 8, 23, 43, 'Semestral_Azul_VERDE OSCURO_Cuadrado_BLANCO_NLGI 2.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 21:04:15', 3, 1),
(531, 8, 26, 8, 'Semestral_Amarillo_MORADO CLARO_Circulo_BLANCO_NLGI 2.png', 'JOHNSON/imagenes/rotulos/', '', '', '2019-12-14 21:04:15', 3, 1);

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
(16, 'Revisar sistema punto a punto', 1, '2018-07-24 08:51:05', 3);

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
(2, 'Administrador', 1, '2018-06-06 00:55:01', 2),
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
(2, 'Bombazos', 'Bz', 1, '2017-07-28 02:05:13', 2),
(3, 'Litros', 'Lt', 1, '2017-08-05 19:19:14', 2),
(4, 'Mililitro', 'Ml', 1, '2017-08-05 12:00:00', 2),
(5, 'Dias', 'Dias', 1, '2017-08-05 12:00:00', 2),
(6, 'Horas', 'Horas', 1, '2017-08-05 12:00:00', 2),
(7, 'Predictiva', 'Predic.', 1, '2017-08-23 12:00:00', 2),
(8, 'Bombazo', 'Bz', 1, '2019-08-13 20:33:02', 3);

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
(2, NULL, 1, 'amartinezgomez@hotmail.com', 'Agustin', 'Martinez Gomez', 1, '91257236', '3202711435', '2935471bff0bbb6c9fb13f0aa91af74a', '2018-05-16', 0, 0, 1, 0, '0000-00-00 00:00:00', '', NULL),
(3, NULL, 2, 'confiabilidad1@ingenierosdelubricacion.com', 'Alejandro', 'Garcia', NULL, '4514852', NULL, 'e10adc3949ba59abbe56e057f20f883e', NULL, NULL, NULL, 1, 0, '0000-00-00 00:00:00', '', 0);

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
  MODIFY `id_componentes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=89;

--
-- AUTO_INCREMENT de la tabla `empresas`
--
ALTER TABLE `empresas`
  MODIFY `id_empresa` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `equipos`
--
ALTER TABLE `equipos`
  MODIFY `id_equipos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `equipos_imagen`
--
ALTER TABLE `equipos_imagen`
  MODIFY `id_equipo_imagen` int NOT NULL AUTO_INCREMENT COMMENT 'codigo imagen', AUTO_INCREMENT=215;

--
-- AUTO_INCREMENT de la tabla `frecuencias`
--
ALTER TABLE `frecuencias`
  MODIFY `id_frecuencias` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `lubricantes`
--
ALTER TABLE `lubricantes`
  MODIFY `id_lubricantes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT de la tabla `mecanismos`
--
ALTER TABLE `mecanismos`
  MODIFY `id_mecanismos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=224;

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
  MODIFY `id_secciones` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `simbologia`
--
ALTER TABLE `simbologia`
  MODIFY `id_simbologia` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=532;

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
