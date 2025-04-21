-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 03-02-2025 a las 21:54:24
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
-- Base de datos: `ingenlub_cartas_umo`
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
(1, 1, 'UNIDAD HIDRAULICA', '0', 1, '0', 60, 1, '2019-10-05 00:04:58', 2),
(2, 1, 'PAR CINEMATICO', '0', 2, '0', 50, 1, '2019-10-12 02:00:54', 2),
(3, 1, 'SISTEMA NEUMATICO', '0', 3, '0', 30, 1, '2019-10-12 02:03:27', 2),
(4, 2, 'UNIDAD HIDRAULICA', '0', 1, '0', 60, 1, '2019-10-12 02:04:22', 2),
(5, 2, 'RODILLO RECOLECTOR DE PAPEL', '0', 2, '0', 40, 1, '2019-10-12 02:12:49', 2),
(6, 3, 'TRANSMISION', '0', 1, '0', 60, 1, '2019-10-12 02:15:27', 2),
(7, 3, 'ALIMENTADOR', '0', 2, '0', 40, 1, '2019-10-12 02:18:47', 2),
(8, 3, 'SISTEMA NEUMATICO', '0', 3, '0', 30, 1, '2019-10-12 02:20:09', 2),
(9, 3, 'CILINDRO DISCO DE CORTE', '0', 4, '0', 60, 1, '2019-10-12 02:21:37', 2),
(10, 3, 'CILINDRO DEL ALIMENTADOR', '0', 5, '0', 60, 1, '2019-10-12 02:23:36', 2),
(11, 4, 'SISTEMA DE DESPLAZAMIENTO LONGITUDINAL', '0', 1, '0', 60, 1, '2019-10-12 02:25:18', 2),
(12, 4, 'POLIPASTO SISTEMA DE DESPLAZAMIENTO LONGITUDINAL', '0', 2, '0', 60, 1, '2019-10-12 02:28:03', 2),
(13, 5, 'TRANSMISION', '0', 1, '0', 60, 1, '2019-10-12 02:30:49', 2),
(14, 5, 'CARRO PRINCIPAL', '0', 2, '0', 40, 1, '2019-10-12 02:32:28', 2),
(15, 5, 'UNIDAD HIDRAULICA', '0', 3, '0', 60, 1, '2019-10-12 02:34:49', 2),
(16, 5, 'SISTEMA NEUMATICO', '0', 4, '0', 30, 1, '2019-10-12 02:37:17', 2),
(17, 6, 'TRANSMISION', '0', 1, '0', 45, 1, '2019-10-12 02:42:48', 2),
(18, 7, 'VOLANTE', '0', 1, '0', 50, 1, '2019-10-12 02:46:54', 2),
(19, 8, 'UNIDAD HIDRAULICA', '0', 1, '0', 60, 1, '2019-10-12 02:48:35', 2),
(20, 8, 'CARRO DE ENSAMBLE DERECHO', '0', 2, '0', 45, 1, '2019-10-12 02:50:35', 2),
(21, 8, 'CARRO DE ENSAMBLE IZQUIERDO', '0', 3, '0', 45, 1, '2019-10-12 02:54:09', 2),
(22, 9, 'UNIDAD HIDRAULICA', '0', 1, '0', 60, 1, '2019-10-12 02:55:00', 2),
(23, 9, 'SISTEMA DE ALTURA', '0', 2, '0', 30, 1, '2019-10-12 03:10:07', 2),
(24, 9, 'CILINDRO', '0', 3, '0', 45, 1, '2019-10-12 03:11:24', 2),
(25, 10, 'TRANSMISION', '0', 1, '0', 50, 1, '2019-10-12 03:13:25', 2),
(26, 10, 'CARRO GRAFADORA DERECHO', '0', 2, '0', 40, 1, '2019-10-12 03:17:05', 2),
(27, 10, 'CARRO GRAFADORA IZQUIERDO', '0', 3, '0', 40, 1, '2019-10-12 03:20:28', 2),
(28, 10, 'CILINDRO HIDRONEUMATICO DERECHO', '0', 4, '0', 40, 1, '2019-10-12 03:23:16', 2),
(29, 10, 'CILINDRO HIDRONEUMATICO IZQUIERDO', '0', 5, '0', 40, 1, '2019-10-12 03:26:56', 2),
(30, 10, 'PISADOR', '0', 6, '0', 30, 1, '2019-10-12 03:27:46', 2),
(31, 10, 'SISTEMA NEUMATICO', '0', 7, '0', 30, 1, '2019-10-12 03:28:36', 2),
(32, 11, 'TRANSMISION', '0', 1, '0', 50, 1, '2019-10-12 03:29:54', 2),
(33, 11, 'CARRRO GRAFADORA DERECHO', '0', 2, '0', 45, 1, '2019-10-12 03:31:15', 2),
(34, 11, 'CARRO GRAFADORA IZQUIERDO', '0', 3, '0', 45, 1, '2019-10-12 03:33:20', 2),
(35, 11, 'CILINDRO HIDRONEUMATICO DERECHO', '0', 4, '0', 45, 1, '2019-10-12 03:35:23', 2),
(36, 11, 'CILINDRO HIDRONEUMATICO IZQUIERDO', '0', 5, '0', 40, 1, '2019-10-12 03:38:24', 2),
(37, 11, 'PISADOR', '0', 6, '0', 30, 1, '2019-10-12 03:40:07', 2),
(38, 11, 'SISTEMA NEUMATICO', '0', 7, '0', 30, 1, '2019-10-12 03:49:00', 2),
(39, 12, 'TRANSMISION', '0', 1, '0', 60, 1, '2019-10-12 03:50:17', 2),
(40, 12, 'CILINDRO NEUMATICO', '0', 2, '0', 40, 1, '2019-10-12 03:51:06', 2),
(41, 13, 'SISTEMA TRANSMISION MESA', '0', 1, '0', 60, 1, '2019-10-12 03:52:38', 2),
(42, 13, 'UNIDAD HIDRAULICA', '0', 2, '0', 60, 1, '2019-10-12 03:53:26', 2),
(43, 14, 'SISTEMA DE DOBLEZ', '0', 1, '0', 45, 1, '2019-10-12 04:02:59', 2),
(44, 14, 'SISTEMA DE SUJECION', '0', 2, '0', 40, 1, '2019-10-12 04:05:06', 2),
(45, 14, 'UNIDAD HIDRAULICA', '0', 3, '0', 60, 1, '2019-10-12 04:05:47', 2),
(46, 15, 'SISTEMA DE DOBLEZ', '0', 1, '0', 45, 1, '2019-10-12 04:07:44', 2),
(47, 15, 'SISTEMA DE SUJECION', '0', 2, '0', 40, 1, '2019-10-12 04:09:31', 2),
(48, 15, 'SISTEMA DE SUJECION', '0', 2, '0', 40, 1, '2019-10-12 04:09:31', 2),
(49, 15, 'UNIDAD HIDRAULICA', '0', 3, '0', 60, 1, '2019-10-12 04:10:43', 2),
(50, 16, 'RODILLOS', '0', 1, '0', 60, 1, '2019-10-12 05:00:37', 2),
(51, 17, 'RODILLOS', '0', 2, '0', 45, 1, '2019-10-12 05:01:31', 2),
(52, 17, 'TRANSMISION', '0', 1, '0', 45, 1, '2019-10-12 05:04:40', 2),
(53, 18, 'UNIDAD HIDRAULICA', '0', 1, '0', 60, 1, '2019-10-12 05:12:04', 2),
(54, 19, 'CAJA TRANSMISION VELOCIDADES', '0', 1, '0', 60, 1, '2019-10-12 05:13:36', 2),
(55, 19, 'SISTEMA DE ALTURA CABEZOTE', '0', 2, '0', 30, 1, '2019-10-12 05:14:50', 2),
(56, 19, 'SISTEMA AJUSTE MESA DE PERFORACION', '0', 3, '0', 30, 1, '2019-10-12 05:30:42', 2),
(57, 20, 'UNIDAD HIDRAULICA', '0', 1, '0', 60, 1, '2019-10-12 05:31:38', 2),
(58, 21, 'UNIDAD HIDRAULICA', '0', 1, '0', 60, 1, '2019-10-12 05:32:50', 2),
(59, 22, 'SISTEMA DE LUBRICACION CENTRALIZADO', '0', 1, '0', 30, 1, '2019-10-12 05:34:55', 2),
(60, 22, 'BRAZO DE SUJECION', '0', 2, '0', 40, 1, '2019-10-12 19:51:58', 2),
(61, 22, 'BRAZO DE PRESION', '0', 3, '0', 50, 1, '2019-10-12 19:52:50', 2),
(62, 22, 'BOOSTER DE DOBLEZ', '0', 4, '0', 40, 1, '2019-10-12 19:56:50', 2),
(63, 22, 'MANDRIL', '0', 5, '0', 40, 1, '2019-10-12 19:57:30', 2),
(64, 22, 'UNIDAD HIDRAULICA', '0', 6, '0', 60, 1, '2019-10-12 19:58:01', 2),
(65, 23, 'SISTEMA DE LUBRICACION CENTRALIZADO', '0', 1, '0', 40, 1, '2019-10-12 19:59:46', 2),
(66, 23, 'BRAZO DE SUJECION', '0', 2, '0', 50, 1, '2019-10-12 20:01:29', 2),
(67, 23, 'BRAZO DE PRESION', '0', 3, '0', 45, 1, '2019-10-12 20:03:50', 2),
(68, 22, 'SISTEMA NEUMATICO', '0', 7, '0', 60, 1, '2019-10-12 20:08:37', 2),
(69, 23, 'UNIDAD HIDRAULICA', '0', 5, '0', 60, 1, '2019-10-12 20:09:13', 2),
(70, 24, 'SISTEMA CILINDRO HIDRONEUMATICO', '0', 1, '0', 60, 1, '2019-10-12 20:12:41', 2),
(71, 24, 'TRANSMISION DE DISCO', '0', 2, '0', 60, 1, '2019-10-12 20:13:32', 2),
(72, 24, 'BASE SUJECION', '0', 3, '0', 30, 1, '2019-10-12 20:14:40', 2),
(73, 25, 'SISTEMA DE LUBRICACION CENTRALIZADO', '0', 1, '0', 45, 1, '2019-10-12 20:18:09', 2),
(74, 25, 'CARNERO', '0', 2, '0', 45, 1, '2019-10-12 20:20:07', 2),
(75, 25, 'SISTEMA DE GRADUACION DE ALTURA', '0', 3, '0', 40, 1, '2019-10-12 20:22:12', 2),
(76, 25, 'VOLANTE', '0', 4, '0', 45, 1, '2019-10-12 20:23:07', 2),
(77, 25, 'SISTEMA NEUMATICO', '0', 5, '0', 30, 1, '2019-10-12 20:23:57', 2),
(78, 26, 'SISTEMA CENTRALIZADO DE LUBRICACION', '0', 1, '0', 45, 1, '2019-10-12 20:28:35', 2),
(79, 26, 'BRAZO DE SUJECION', '0', 2, '0', 45, 1, '2019-10-12 20:31:43', 2),
(80, 26, 'BRAZO DE PRESION', '0', 3, '0', 45, 1, '2019-10-12 20:32:32', 2),
(81, 26, 'SISTEMA ELEVACION DE MESA', '0', 4, '0', 60, 1, '2019-10-12 20:34:30', 2),
(82, 26, 'BOOSTER DE DOBLEZ', '0', 5, '0', 60, 1, '2019-10-12 20:35:15', 2),
(83, 26, 'SISTEMA DE DESPLAZAMIENTO HORIZONTAL', '0', 6, '0', 60, 1, '2019-10-12 20:51:29', 2),
(84, 26, 'UNIDAD HIDRAULICA', '0', 7, '0', 60, 1, '2019-10-12 20:52:09', 2),
(85, 26, 'SISTEMA NEUMATICO', '0', 8, '0', 30, 1, '2019-10-12 20:52:49', 2),
(86, 26, 'SISTEMA DE LUBRICACION MANDRIL', '0', 9, '0', 40, 1, '2019-10-12 20:54:11', 2),
(87, 27, 'UNIDAD HIDRAULICA', '0', 1, '0', 60, 1, '2019-10-12 20:55:03', 2),
(88, 27, 'SISTEMA DE DOBLEZ', '0', 2, '0', 50, 1, '2019-10-12 20:55:55', 2),
(89, 28, 'SISTEMA CILINDRO HIDRONEUMATICO', '0', 1, '0', 50, 1, '2019-10-12 20:57:13', 2),
(90, 28, 'TRANSMISION DEL DISCO', '0', 2, '0', 60, 1, '2019-10-12 20:58:00', 2),
(91, 28, 'SISTEMA NEUMATICO', '0', 3, '0', 30, 1, '2019-10-12 20:58:55', 2),
(92, 29, 'UNIDAD HIDRAULICA', '0', 1, '0', 60, 1, '2019-10-12 21:00:43', 2),
(93, 30, 'UNIDAD HIDRAULICA', '0', 1, '0', 60, 1, '2019-10-12 21:01:30', 2),
(94, 31, 'UNIDAD HIDRAULICA', '0', 1, '0', 60, 1, '2019-10-12 21:02:17', 2),
(95, 31, 'UNIDAD HIDRAULICA', '0', 1, '0', 60, 1, '2019-10-12 21:02:17', 2),
(96, 32, 'TRANSMISION VOLANTE', '0', 1, '0', 50, 1, '2019-10-12 21:03:17', 2),
(97, 32, 'EJE PRINCIPAL VOLANTE', '0', 2, '0', 50, 1, '2019-10-12 21:04:25', 2),
(98, 32, 'SISTEMA NEUMATICO', '0', 3, '0', 30, 1, '2019-10-12 21:05:06', 2),
(99, 33, 'TRANSMISION', '0', 1, '0', 60, 1, '2019-10-12 21:06:22', 2),
(100, 33, 'SISTEMA DE ELEVACION', '0', 2, '0', 45, 1, '2019-10-12 21:07:17', 2),
(101, 33, 'RODILLOS', '0', 3, '0', 40, 1, '2019-10-12 21:09:07', 2),
(102, 34, 'UNIDAD HIDRAULICA', '0', 1, '0', 60, 1, '2019-10-12 21:09:51', 2),
(103, 34, 'SISTEMA DE ALTURA', '0', 2, '0', 40, 1, '2019-10-12 21:10:57', 2),
(104, 34, 'CILINDRO', '0', 3, '0', 30, 1, '2019-10-12 21:12:03', 2),
(105, 35, 'UNIDAD HIDRAULICA', '0', 1, '0', 60, 1, '2019-10-12 21:13:04', 2),
(106, 35, 'SISTEMA DE ALTURA', '0', 2, '0', 40, 1, '2019-10-12 21:14:01', 2),
(107, 35, 'CILINDRO', '0', 3, '0', 30, 1, '2019-10-12 21:15:06', 2),
(108, 36, 'UNIDAD HIDRAULICA', '0', 1, '0', 60, 1, '2019-10-12 21:16:02', 2),
(109, 33, 'SISTEMA DE ALTURA', '0', 2, '0', 45, 1, '2019-10-12 21:17:17', 2),
(110, 36, 'CILINDRO', '0', 3, '0', 45, 1, '2019-10-12 21:17:59', 2),
(111, 37, 'GUIAS LONGITUDINAL', '0', 1, '0', 45, 1, '2019-10-12 21:19:04', 2),
(112, 37, 'GUIAS LONGITUDINAL', '0', 1, '0', 45, 1, '2019-10-12 21:19:04', 2),
(113, 37, 'CARRO LONGITUDINAL', '0', 2, '0', 45, 1, '2019-10-12 21:20:30', 2),
(114, 37, 'CILINDRO NEUMATICO', '0', 3, '0', 45, 1, '2019-10-12 21:22:05', 2),
(115, 38, 'GUIAS LONGITUDINAL', '0', 1, '0', 45, 1, '2019-10-12 21:24:22', 2),
(116, 38, 'CARRO LONGITUDINAL', '0', 2, '0', 45, 1, '2019-10-12 21:25:12', 2),
(117, 38, 'CILINDRO NEUMATICO', '0', 3, '0', 50, 1, '2019-10-12 21:26:05', 2),
(118, 39, 'VENTILADOR DERECHO #1', '0', 1, '0', 60, 1, '2019-10-12 21:26:58', 2),
(121, 39, 'VENTILADOR IZQUIERDO #1', '0', 2, '0', 60, 1, '2019-10-12 21:34:52', 2),
(122, 40, 'TRANSMISION', '0', 1, '0', 60, 1, '2019-10-12 21:41:27', 2),
(123, 40, 'SISTEMA DE LUBRICACION CENTRALIZADO', '0', 2, '0', 60, 1, '2019-10-12 21:44:19', 2),
(124, 41, 'TRANSMISION', '0', 1, '0', 60, 1, '2019-10-12 21:45:28', 2),
(125, 42, 'VENTILADOR FRONTAL #1', '0', 1, '0', 60, 1, '2019-10-12 21:47:15', 2),
(126, 42, 'VENTILADOR FRONTAL #2', '0', 2, '0', 60, 1, '2019-10-12 21:48:00', 2),
(127, 42, 'VENTILADOR POSTERIOR #1', '0', 3, '0', 60, 1, '2019-10-12 21:48:53', 2),
(128, 42, 'VENTILADOR POSTERIOR #2', '0', 4, '0', 60, 1, '2019-10-12 21:51:16', 2),
(129, 43, 'TRANSMISION', '0', 1, '0', 60, 1, '2019-10-12 21:52:19', 2),
(130, 44, 'CAJA DE ENGRANAJES NORTON', '0', 1, '0', 60, 1, '2019-10-12 21:54:08', 2),
(131, 44, 'CAJA DE AVANCE', '0', 2, '0', 60, 1, '2019-10-12 21:54:37', 2),
(132, 44, 'CAJA DE VELOCIDADES', '0', 3, '0', 60, 1, '2019-10-12 21:55:07', 2),
(133, 44, 'CARRO TRANSVERSAL', '0', 4, '0', 40, 1, '2019-10-12 21:56:03', 2),
(134, 44, 'CARRO SUPERIOR', '0', 5, '0', 40, 1, '2019-10-12 21:57:21', 2),
(135, 44, 'CONTRA PUNTO', '0', 6, '0', 45, 1, '2019-10-12 21:58:16', 2),
(136, 44, 'CARRO LONGITUDINAL', '0', 7, '0', 40, 1, '2019-10-12 21:59:18', 2),
(137, 45, 'CAJA DE ENGRANAJES NORTON', '0', 1, '0', 60, 1, '2019-10-12 22:00:55', 2),
(138, 45, 'CAJA DE AVANCE', '0', 2, '0', 60, 1, '2019-10-12 22:01:25', 2),
(139, 45, 'CAJA DE VELOCIDADES', '0', 3, '0', 60, 1, '2019-10-12 22:02:06', 2),
(140, 45, 'CARRO TRANSVERSAL', '0', 4, '0', 40, 1, '2019-10-12 22:03:28', 2),
(141, 45, 'CARRO SUPERIOR', '0', 5, '0', 40, 1, '2019-10-12 22:04:48', 2),
(142, 45, 'CONTRA PUNTO', '0', 6, '0', 45, 1, '2019-10-12 22:05:12', 2),
(143, 45, 'CARRO LONGITUDINAL', '0', 7, '0', 40, 1, '2019-10-12 22:06:58', 2),
(144, 46, 'SISTEMA DE LUBRICACION CENTRALIZADO', '0', 1, '0', 40, 1, '2019-10-12 22:07:49', 2),
(145, 46, 'TORRETA', '0', 2, '0', 60, 1, '2019-10-12 22:08:34', 2),
(146, 47, 'SISTEMA DE LUBRICACION CENTRALIZADO', '0', 1, '0', 40, 1, '2019-10-12 22:09:25', 2),
(147, 48, 'UNIDAD HIDRAULICA', '0', 1, '0', 60, 1, '2019-10-12 22:09:50', 2),
(148, 49, 'UNIDAD HIDRAULICA', '0', 1, '0', 60, 1, '2019-10-12 22:12:36', 2),
(149, 50, 'SISTEMA DE LUBRICACION CENTRALIZADO', '0', 1, '0', 40, 1, '2019-10-12 22:13:55', 2),
(150, 51, 'CAJA DE ENGRANAJES NORTON', '0', 1, '0', 60, 1, '2019-10-12 22:15:11', 2),
(152, 51, 'CAJA DE AVANCE', '0', 2, '0', 60, 1, '2019-10-12 22:16:06', 2),
(153, 51, 'CAJA DE VELOCIDADES', '0', 3, '0', 60, 1, '2019-10-12 22:17:29', 2),
(154, 51, 'CARRO SUPERIOR', '0', 4, '0', 40, 1, '2019-10-12 22:19:05', 2),
(155, 51, 'CONTRA PUNTO', '0', 5, '0', 45, 1, '2019-10-12 22:19:45', 2),
(156, 51, 'COPA DE MORDAZAS', '0', 6, '0', 60, 1, '2019-10-12 22:20:32', 2),
(157, 51, 'CARRO LONGITUDINAL', '0', 7, '0', 40, 1, '2019-10-12 22:21:36', 2),
(158, 23, 'BOOSTER DE DOBLEZ', '0', 4, '0', 60, 1, '2019-10-16 01:12:13', 2),
(159, 36, 'SISTEMA DE ALTURA', '0', 2, '0', 60, 1, '2019-10-16 02:48:51', 2),
(160, 44, 'TRANSMISION', '0', 4, '0', 60, 1, '2019-10-25 03:20:17', 2),
(161, 45, 'TRANSMISION', '4', 4, '0', 60, 1, '2019-10-25 03:20:47', 2),
(162, 3, 'SOPORTE CABEZAL', '0', 60, '0', 60, 1, '2019-12-19 02:48:09', 2);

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
(1, 'UMO', 'Guarne', 'Accesorios para vehÃ­culos', 'UMO/imagenes/LOGOILSASJPG.JPG', 'UMO/imagenes/UMO.JPG', 1, 1);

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
(1, 1, '0', 'CIZALLA ADIRA', 'M301', 1, 'M301', 1, 0, '2019-10-05 00:02:49', 2, 0),
(2, 1, '0', 'ALIMENTADOR DE LAMINA', 'M302', 2, 'M302', 1, 0, '2019-10-11 20:43:42', 2, 0),
(3, 1, '0', 'CORTADORA SOCCO', 'M201', 3, 'M201', 1, 0, '2019-10-11 20:44:39', 2, 0),
(4, 1, '0', 'PUENTE GRUA', 'M507', 4, 'M507', 1, 0, '2019-10-11 20:50:50', 2, 0),
(5, 6, '0', 'GRAFADORA CUERPO STOLP', 'M601', 5, 'M601', 1, 0, '2019-10-11 20:52:55', 2, 0),
(6, 6, '0', 'PESTAÃ‘ADORA MANUAL', 'M602', 6, 'M602', 1, 0, '2019-10-11 20:54:06', 2, 0),
(7, 6, '0', 'PERFORADORA CUERPOS', 'M614', 7, 'M614', 1, 0, '2019-10-11 20:56:36', 2, 0),
(8, 6, '0', 'ENSAMBLADORA PESTAÃ‘ADORA HORIZONTAL', 'M607', 8, 'M607', 1, 0, '2019-10-11 20:58:32', 2, 0),
(9, 6, '0', 'ENSAMBLADORA VERTICAL', 'M605', 9, 'M605', 1, 0, '2019-10-11 20:59:38', 2, 0),
(10, 6, '0', 'GRAFADORA DE TAPAS INHER #1', 'M603', 10, 'M603', 1, 0, '2019-10-11 21:13:41', 2, 0),
(11, 6, '0', 'GRAFADORA DE TAPAS INHER #2', 'M604', 11, 'M604', 1, 0, '2019-10-11 21:14:37', 2, 0),
(12, 2, '0', 'ROLADORA DE LAMINA ACROTECH', 'M314', 12, 'M315', 1, 0, '2019-10-11 21:16:07', 2, 0),
(13, 6, '0', 'PRENSA HIDRAULICA', 'M310', 13, 'M310', 1, 0, '2019-10-11 21:16:59', 2, 0),
(14, 6, '0', 'DOBLADORA HUTH #1', 'M205', 14, 'M205', 1, 0, '2019-10-11 21:19:29', 2, 0),
(15, 6, '0', 'DOBLADORA HUTH #2', 'M206', 15, 'M206', 1, 0, '2019-10-11 21:22:10', 2, 0),
(16, 6, '0', 'ROLADORA CUERPOS CAMIONES', 'M324', 16, 'M324', 1, 0, '2019-10-11 21:29:37', 2, 0),
(17, 6, '0', 'ROLADORA CUERPOS #2', '0', 17, 'M314', 1, 0, '2019-10-11 21:30:53', 2, 0),
(18, 2, '0', 'ROSCADOR HIDRAULICO', 'M807', 18, 'M807', 1, 0, '2019-10-11 21:31:41', 2, 0),
(19, 2, '0', 'FLOWDRILL', 'M625', 19, 'M625', 1, 0, '2019-10-11 21:32:56', 2, 0),
(20, 2, '0', 'ENSANCHADORA EAGLE DOBLE CABEZAL', 'M210', 20, 'M210', 1, 0, '2019-10-11 21:34:10', 2, 0),
(21, 2, '0', 'ENSANCHADORA HUTH CON EXPANDER', '0', 21, 'M211', 1, 0, '2019-10-11 21:35:54', 2, 0),
(22, 2, '0', 'DOBLADORA SOCCO', 'M219', 22, 'M219', 1, 0, '2019-10-11 21:38:11', 2, 0),
(23, 2, '0', 'DOBLADORA EAGLE', 'M220', 23, 'M220', 1, 0, '2019-10-11 21:45:41', 2, 0),
(24, 2, '0', 'CORTADORA SOCCO', 'M215', 24, 'M215', 1, 0, '2019-10-11 21:50:08', 2, 0),
(25, 2, '0', 'TROQUELADORA ULECIA', 'M304', 25, 'M304', 1, 0, '2019-10-11 21:50:52', 2, 0),
(26, 3, '0', 'DOBLADORA YLM', 'M934', 26, 'M934', 1, 0, '2019-10-11 21:52:48', 2, 0),
(27, 3, '0', 'DOBLADORA BLUE BOY', 'M203', 27, 'M203', 1, 0, '2019-10-11 21:54:33', 2, 0),
(28, 3, '0', 'CORTADORA SOCCO', 'M328', 28, 'M328', 1, 0, '2019-10-11 22:09:07', 2, 0),
(29, 3, '0', 'ENSANCHADORA EAGLE', 'M209', 29, 'M209', 1, 0, '2019-10-11 22:09:56', 2, 0),
(30, 3, '0', 'ENSANCHADORA HUTH #1 CON EXPANDER', 'M631', 30, 'M631', 1, 0, '2019-10-11 22:11:37', 2, 0),
(31, 3, '0', 'ENSANCHADORA HUTH #2', 'M212', 31, 'M212', 1, 0, '2019-10-11 22:13:25', 2, 0),
(32, 3, '0', 'TROQUELADORA GABA', 'M308', 32, 'M308', 1, 0, '2019-10-11 22:14:26', 2, 0),
(33, 3, '0', 'ROLADORA DE LAMINA ACROTECH', 'M323', 33, 'M323', 1, 0, '2019-10-11 22:15:38', 2, 0),
(34, 3, '0', 'ENSAMBLADORA VERTICAL #5', 'M927', 34, 'M927', 1, 0, '2019-10-11 22:18:20', 2, 0),
(35, 3, '0', 'ENSAMBLADORA VERTICAL #2', 'M606', 35, 'M606', 1, 0, '2019-10-11 22:25:07', 2, 0),
(36, 3, '0', 'ENSAMBLADORA VERTICAL', 'M946', 36, 'M946', 1, 0, '2019-10-11 22:26:55', 2, 0),
(37, 3, '0', 'SOLDADOR LONGITUDINAL TIG PROARC 2', 'M342', 37, 'M342', 1, 0, '2019-10-11 22:27:33', 2, 0),
(38, 3, '0', 'SOLDADOR LONGITUDINAL TIG PROARC 1', 'M341', 38, 'M341', 1, 0, '2019-10-11 22:28:23', 2, 0),
(39, 4, '0', 'HORNO DE SECADO', '0', 39, 'P901', 1, 0, '2019-10-11 22:29:10', 2, 0),
(40, 4, '0', 'SISTEMA ELEVADO DE TRANSPORTE', '0', 40, 'P906', 1, 0, '2019-10-11 22:32:06', 2, 0),
(41, 4, '0', 'EXTRACTOR CABINA DE RETOQUE', '0', 41, 'P907', 1, 0, '2019-10-11 22:33:40', 2, 0),
(42, 4, '0', 'HORNO DE POLIMERIZADO', '0', 42, 'P902', 1, 0, '2019-10-11 22:34:35', 2, 0),
(43, 4, '0', 'EXTRACTOR HORNO POLIMERIZADO', '0', 43, 'P902', 1, 0, '2019-10-11 22:35:17', 2, 0),
(44, 5, '0', 'TORNO CJ6266YC', 'M400', 44, 'M400', 1, 0, '2019-10-11 22:38:03', 2, 0),
(45, 5, '0', 'TORNO CJ6241DX1000', 'M400', 44, 'M422', 1, 0, '2019-10-11 22:40:13', 2, 0),
(46, 5, '0', 'FRESADORA IMATMILL', 'M624', 46, 'M624', 1, 0, '2019-10-11 22:41:16', 2, 0),
(47, 5, '0', 'FRESADORA FIRST', 'M409', 47, 'M409', 1, 0, '2019-10-11 22:42:38', 2, 0),
(48, 5, '0', 'RECTIFICADORA FSG_1632AD', 'M118', 48, 'M118', 1, 0, '2019-10-11 22:44:23', 2, 0),
(49, 5, '0', 'RECTIFICADORA', 'M407', 49, 'M407', 1, 0, '2019-10-11 22:45:13', 2, 0),
(50, 5, '0', 'FRESADORA HARTFORD', 'M404', 50, 'M404', 1, 0, '2019-10-11 22:46:08', 2, 0),
(51, 5, '0', 'TORNO TOS', 'M401', 51, 'M401', 1, 0, '2019-10-11 22:47:03', 2, 0);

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
(2, 'UMO/', 'cizallaadira(1).jpg', 1, 0),
(3, 'UMO/', 'cizallaadira(2).jpg', 1, 0),
(4, 'UMO/', 'cizallaadira(3).jpg', 1, 0),
(6, 'UMO/', 'alimentadordelamina(1).jpg', 2, 0),
(7, 'UMO/', 'alimentadordelamina(2).jpg', 2, 0),
(9, 'UMO/', 'cortadoradetubos(1).jpg', 3, 0),
(10, 'UMO/', 'cortadoradetubos(2).jpg', 3, 0),
(11, 'UMO/', 'cortadoradetubos(3).jpg', 3, 0),
(13, 'UMO/', 'puentegrua(1).jpg', 4, 0),
(14, 'UMO/', 'puentegrua(2).jpg', 4, 0),
(15, 'UMO/', 'puentegrua(3).jpg', 4, 0),
(23, 'UMO/', 'pestaÃ±adoramanual(1).jpg', 6, 0),
(24, 'UMO/', 'pestaÃ±adoramanual(2).jpg', 6, 0),
(79, 'UMO/', 'roscadorhidraulico(1).jpg', 18, 0),
(80, 'UMO/', 'roscadorhidraulico(2).jpg', 18, 0),
(82, 'UMO/', 'flowdrill(1).jpg', 19, 0),
(83, 'UMO/', 'flowdrill(2).jpg', 19, 0),
(86, 'UMO/', 'ensanchadoraeagledoblecabezal(1).jpg', 20, 0),
(87, 'UMO/', 'ensanchadoraeagledoblecabezal(2).jpg', 20, 0),
(89, 'UMO/', 'tuberiaensanchadorahuht(1).jpg', 21, 0),
(90, 'UMO/', 'tuberiaensanchadorahuht(2).jpg', 21, 0),
(92, 'UMO/', 'tuberiadobladorasocco(1).jpg', 22, 0),
(93, 'UMO/', 'tuberiadobladorasocco(2).jpg', 22, 0),
(94, 'UMO/', 'tuberiadobladorasocco(3).jpg', 22, 0),
(95, 'UMO/', 'tuberiadobladorasocco(4).jpg', 22, 0),
(96, 'UMO/', 'tuberiadobladorasocco(5).jpg', 22, 0),
(97, 'UMO/', 'tuberiadobladorasocco(6).jpg', 22, 0),
(98, 'UMO/', 'tuberiadobladorasocco(7).jpg', 22, 0),
(99, 'UMO/', 'tuberiadobladorasocco(8).jpg', 22, 0),
(101, 'UMO/', 'tuberiadobladoraeagle(1).jpg', 23, 0),
(102, 'UMO/', 'tuberiadobladoraeagle(2).jpg', 23, 0),
(103, 'UMO/', 'tuberiadobladoraeagle(3).jpg', 23, 0),
(104, 'UMO/', 'tuberiadobladoraeagle(4).jpg', 23, 0),
(105, 'UMO/', 'tuberiadobladoraeagle(5).jpg', 23, 0),
(106, 'UMO/', 'tuberiadobladoraeagle(6).jpg', 23, 0),
(107, 'UMO/', 'tuberiadobladoraeagle(7).jpg', 23, 0),
(108, 'UMO/', 'tuberiadobladoraeagle(8).jpg', 23, 0),
(109, 'UMO/', 'tuberiadobladoraeagle(9.jpg', 23, 0),
(111, 'UMO/', 'tuberiacortadorasocco(1).jpg', 24, 0),
(112, 'UMO/', 'tuberiacortadorasocco(2).jpg', 24, 0),
(113, 'UMO/', 'tuberiacortadorasocco(3).jpg', 24, 0),
(115, 'UMO/', 'troqueladoraulecia(1).jpg', 25, 0),
(116, 'UMO/', 'troqueladoraulecia(2).jpg', 25, 0),
(117, 'UMO/', 'troqueladoraulecia(3).jpg', 25, 0),
(120, 'UMO/', 'grafadoradecuerposstolp(1).jpg', 5, 0),
(121, 'UMO/', 'grafadoradecuerposstolp(2).jpg', 5, 0),
(126, 'UMO/', 'perforadoradecuerpos(1).jpg', 7, 0),
(127, 'UMO/', 'perforadoradecuerpos(2).jpg', 7, 0),
(129, 'UMO/', 'dobladorahuth1(1).jpg', 14, 0),
(130, 'UMO/', 'dobladorahuth1(2).jpg', 14, 0),
(131, 'UMO/', 'dobladorahuth1(3).jpg', 14, 0),
(132, 'UMO/', 'dobladorahuth1(4).jpg', 14, 0),
(134, 'UMO/', 'dobladorahuth2(1).jpg', 15, 0),
(135, 'UMO/', 'dobladorahuth2(2).jpg', 15, 0),
(136, 'UMO/', 'dobladorahuth2(3).jpg', 15, 0),
(137, 'UMO/', 'dobladorahuth2(4).jpg', 15, 0),
(139, 'UMO/', 'roladoracuerposcamiones(1).jpg', 16, 0),
(140, 'UMO/', 'roladoracuerposcamiones(2).jpg', 16, 0),
(142, 'UMO/', 'roladoradecuerpos2(1).jpg', 17, 0),
(143, 'UMO/', 'roladoradecuerpos2(2).jpg', 17, 0),
(144, 'UMO/', 'roladoradecuerpos2(3).jpg', 17, 0),
(146, 'UMO/', 'prensahidraulica(1).jpg', 13, 0),
(147, 'UMO/', 'prensahidraulica(2).jpg', 13, 0),
(148, 'UMO/', 'prensahidraulica(3).jpg', 13, 0),
(154, 'UMO/', 'grafadoradetapasinher1(1).jpg', 10, 0),
(155, 'UMO/', 'grafadoradetapasinher1(2).jpg', 10, 0),
(156, 'UMO/', 'grafadoradetapasinher1(3).jpg', 10, 0),
(157, 'UMO/', 'grafadoradetapasinher1(4).jpg', 10, 0),
(158, 'UMO/', 'grafadoradetapasinher1(5).jpg', 10, 0),
(160, 'UMO/', 'grafadoradetapasinher2(1).jpg', 11, 0),
(161, 'UMO/', 'grafadoradetapasinher2(2).jpg', 11, 0),
(162, 'UMO/', 'grafadoradetapasinher2(3).jpg', 11, 0),
(163, 'UMO/', 'grafadoradetapasinher2(4).jpg', 11, 0),
(164, 'UMO/', 'grafadoradetapasinher2(5).jpg', 11, 0),
(166, 'UMO/', 'ensambladoraverticalreposicion(1).jpg', 9, 0),
(167, 'UMO/', 'ensambladoraverticalreposicion(2).jpg', 9, 0),
(168, 'UMO/', 'ensambladoraverticalreposicion(3).jpg', 9, 0),
(170, 'UMO/', 'ensambladorapestaÃ±ahorizontal(1).jpg', 8, 0),
(171, 'UMO/', 'ensambladorapestaÃ±ahorizontal(2).jpg', 8, 0),
(172, 'UMO/', 'ensambladorapestaÃ±ahorizontal(3).jpg', 8, 0),
(174, 'UMO/', 'dobladoraylm(1).jpg', 26, 0),
(175, 'UMO/', 'dobladoraylm(2).jpg', 26, 0),
(176, 'UMO/', 'dobladoraylm(3).jpg', 26, 0),
(177, 'UMO/', 'dobladoraylm(4).jpg', 26, 0),
(178, 'UMO/', 'dobladoraylm(5).jpg', 26, 0),
(179, 'UMO/', 'dobladoraylm(6).jpg', 26, 0),
(180, 'UMO/', 'dobladoraylm(7).jpg', 26, 0),
(181, 'UMO/', 'dobladoraylm(8).jpg', 26, 0),
(182, 'UMO/', 'dobladoraylm(9).jpg', 26, 0),
(183, 'UMO/', 'dobladoraylm(10).jpg', 26, 0),
(184, 'UMO/', 'dobladoraylm(11).jpg', 26, 0),
(185, 'UMO/', 'dobladoraylm(12).jpg', 26, 0),
(187, 'UMO/', 'dobladorablueboy(1).jpg', 27, 0),
(188, 'UMO/', 'dobladorablueboy(2).jpg', 27, 0),
(189, 'UMO/', 'cortadorasoccomotos(1).jpg', 28, 0),
(190, 'UMO/', 'cortadorasoccomotos(2).jpg', 28, 0),
(191, 'UMO/', 'cortadorasoccomotos(3).jpg', 28, 0),
(194, 'UMO/', 'ensanchadoraeaglemotos(1).jpg', 29, 0),
(196, 'UMO/', 'ensanchadorahuth1(1).jpg', 30, 0),
(198, 'UMO/', 'ensanchadorahuth2(1).jpg', 31, 0),
(200, 'UMO/', 'troqueladoragaba(1).jpg', 32, 0),
(201, 'UMO/', 'troqueladoragaba(2).jpg', 32, 0),
(203, 'UMO/', 'roladoradelaminaacrotech(1).jpg', 33, 0),
(204, 'UMO/', 'roladoradelaminaacrotech(2).jpg', 33, 0),
(206, 'UMO/', 'ensambladoravertical5(1).jpg', 34, 0),
(207, 'UMO/', 'ensambladoravertical5(2).jpg', 34, 0),
(209, 'UMO/', 'ensambladoravertical2(1).jpg', 35, 0),
(210, 'UMO/', 'ensambladoravertical2(2).jpg', 35, 0),
(212, 'UMO/', 'ensambladoraverticalmotos(1).jpg', 36, 0),
(213, 'UMO/', 'ensambladoraverticalmotos(2).jpg', 36, 0),
(215, 'UMO/', 'soldadorproart(1).jpg', 37, 0),
(216, 'UMO/', 'soldadorproart(2).jpg', 37, 0),
(217, 'UMO/', 'soldadorproart(3).jpg', 37, 0),
(219, 'UMO/', 'soldadorlongitudinaltig(1).jpg', 38, 0),
(220, 'UMO/', 'soldadorlongitudinaltig(2).jpg', 38, 0),
(221, 'UMO/', 'soldadorlongitudinaltig(3).jpg', 38, 0),
(223, 'UMO/', 'flowdrill(3).jpg', 19, 0),
(225, 'UMO/', 'grafadoradecuerposstolp(3).jpg', 5, 0),
(226, 'UMO/', 'grafadoradecuerposstolp(4).jpg', 5, 0),
(227, 'UMO/', 'grafadoradecuerposstolp(5).jpg', 5, 0),
(229, 'UMO/', 'roladoradelaminaacrotechtuberia(1).jpg', 12, 0),
(230, 'UMO/', 'roladoradelaminaacrotechtuberia(2).jpg', 12, 0),
(232, 'UMO/', 'tornocj6266yc(1).jpg', 44, 0),
(233, 'UMO/', 'tornocj6266yc(2).jpg', 44, 0),
(234, 'UMO/', 'tornocj6266yc(3).jpg', 44, 0),
(235, 'UMO/', 'tornocj6266yc(4).jpg', 44, 0),
(237, 'UMO/', 'tornocj6241dx1000(1).jpg', 45, 0),
(238, 'UMO/', 'tornocj6241dx1000(2).jpg', 45, 0),
(239, 'UMO/', 'tornocj6241dx1000(3).jpg', 45, 0),
(240, 'UMO/', 'tornocj6241dx1000(4).jpg', 45, 0),
(241, 'UMO/', 'tornocj6241dx1000(5).jpg', 45, 0),
(242, 'UMO/', 'tornocj6241dx1000(6).jpg', 45, 0),
(243, 'UMO/', 'tornocj6241dx1000(7).jpg', 45, 0),
(245, 'UMO/', 'fresadoraimatmill(1).jpg', 46, 0),
(246, 'UMO/', 'fresadoraimatmill(2).jpg', 46, 0),
(247, 'UMO/', 'fresadoraimatmill(3).jpg', 46, 0),
(249, 'UMO/', 'fresadorafirst(1).jpg', 47, 0),
(250, 'UMO/', 'fresadorafirst(2).jpg', 47, 0),
(252, 'UMO/', 'rectificadorafsg1632ad(1).jpg', 48, 0),
(253, 'UMO/', 'rectificadorafsg1632ad(2).jpg', 48, 0),
(255, 'UMO/', 'rectificadora(1).jpg', 49, 0),
(257, 'UMO/', 'fresadoracmam(1).jpg', 50, 0),
(258, 'UMO/', 'fresadoracmam(2).jpg', 50, 0),
(260, 'UMO/', 'tornotos(1).jpg', 51, 0),
(261, 'UMO/', 'tornotos(2).jpg', 51, 0),
(262, 'UMO/', 'tornotos(3).jpg', 51, 0),
(263, 'UMO/', 'tornotos(4).jpg', 51, 0),
(264, 'UMO/', 'tornotos(5).jpg', 51, 0),
(266, 'UMO/', 'cortadoradetubos(4).jpg', 3, 0),
(268, 'UMO/', 'hornosecado(1).jpg', 39, 0),
(270, 'UMO/', 'sistemaelevadotransporte(1).jpg', 40, 0),
(271, 'UMO/', 'sistemaelevadotransporte(2).jpg', 40, 0),
(272, 'UMO/', 'sistemaelevadotransporte(3).jpg', 40, 0),
(273, 'UMO/', 'sistemaelevadotransporte(4).jpg', 40, 0),
(274, 'UMO/', 'sistemaelevadotransporte(5).jpg', 40, 0),
(276, 'UMO/', 'extractorcabinaretoque(1).jpg', 41, 0),
(278, 'UMO/', 'hornopolimerizado(1).jpg', 42, 0),
(279, 'UMO/', 'hornopolimerizado(2).jpg', 42, 0),
(281, 'UMO/', 'extractorhornopolimerizado(1).jpg', 43, 0);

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
(1, 'INTERFLON FIN SUPER', '', 'Mineral', 'Pelicula Solida', 'H2', 'INTERFLON', 5, 1, '2019-10-04 23:55:51', 2, NULL, NULL),
(2, 'TELLUS S2 M', '', 'Mineral', 'Aceite', 'H2', 'SHELL', 9, 1, '2019-10-05 00:12:54', 2, NULL, NULL),
(3, 'FRIXO F-177', '', 'Sintetico', 'Grasa', 'H2', 'FRIXO', 11, 1, '2019-10-11 21:21:11', 2, NULL, NULL),
(4, 'FRIXO F-315 ISO 46', '', 'Mineral', 'Aceite', 'H2', 'FRIXO', 9, 1, '2019-10-11 22:00:42', 2, NULL, NULL),
(5, 'FRIXO F-365 ISO 320', '', 'Sintetico', 'Aceite', 'H2', 'FRIXO', 7, 1, '2019-10-11 22:05:36', 2, NULL, NULL),
(6, 'FRIXO F-355', '', 'Mineral', 'Aceite', 'H2', 'FRIXO', 17, 1, '2019-10-11 22:10:12', 2, NULL, NULL),
(7, 'FRIXO F-365 ISO 220', '', 'Sintetico', 'Aceite', 'H2', 'FRIXO', 16, 1, '2019-10-11 23:50:43', 2, NULL, NULL),
(8, 'FRIXO F-365 ISO 460', '', 'Sintetico', 'Aceite', 'H2', 'FRIXO', 18, 1, '2019-10-11 23:51:28', 2, NULL, NULL),
(9, 'INTERFLON GREASE MP 2/3', '', 'Mineral', 'Grasa', 'H2', 'INTERFLON', 11, 1, '2019-10-11 23:58:59', 2, NULL, NULL),
(10, 'INTERFLON LUBE HT', '', 'Sintetico', 'Aceite', 'H2', 'INTERFLON', 7, 1, '2019-10-12 00:23:02', 2, NULL, NULL),
(11, 'FRIXO F-315 ISO 32', '', 'Mineral', 'Aceite', 'H2', 'FRIXO', 17, 1, '2019-10-19 21:12:32', 2, NULL, NULL);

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
(1, '0', 1, 'DEPOSITO DE ACEITE', NULL, 1, 0, 1, '2019-10-05 00:06:43', 2, 0),
(2, '0', 2, 'RODAMIENTOS', NULL, 2, 0, 1, '2019-10-13 00:44:38', 2, 0),
(3, '0', 2, 'REDUCTOR', NULL, 3, 0, 1, '2019-10-13 00:59:03', 2, 0),
(4, '0', 2, 'TORNILLO SIN FIN DE TOPE', NULL, 4, 0, 1, '2019-10-13 01:07:14', 2, 0),
(5, '0', 3, 'UNIDAD DE MANTENIMIENTO', NULL, 5, 0, 1, '2019-10-13 01:22:50', 2, 0),
(6, '0', 4, 'DEPOSITO DE ACEITE', NULL, 6, 0, 1, '2019-10-13 01:30:03', 2, 0),
(7, '0', 5, 'CHUMACERAS', NULL, 7, 0, 1, '2019-10-13 02:00:20', 2, 0),
(8, '0', 5, 'CADENA DE PIÃ‘ON', NULL, 8, 0, 1, '2019-10-13 02:06:08', 2, 0),
(9, '0', 6, 'REDUCTOR', NULL, 9, 0, 1, '2019-10-13 02:11:25', 2, 0),
(11, '0', 7, 'RODAMIENTO LINEAL', NULL, 11, 0, 1, '2019-10-13 02:36:23', 2, 0),
(12, '0', 8, 'UNIDAD DE MANTENIMIENTO', NULL, 12, 0, 1, '2019-10-13 02:46:22', 2, 0),
(13, '0', 9, 'DEPOSITO DE ACEITE', NULL, 13, 0, 1, '2019-10-13 02:52:43', 2, 0),
(14, '0', 10, 'DEPOSITO DE ACEITE', NULL, 14, 0, 1, '2019-10-13 02:56:54', 2, 0),
(16, '0', 11, 'MOTORREDUCTOR DERECHO', NULL, 16, 0, 1, '2019-10-13 03:05:57', 2, 0),
(17, '0', 11, 'MOTORREDUCTOR IZQUIERDO', NULL, 17, 0, 1, '2019-10-13 03:13:00', 2, 0),
(18, '0', 12, 'MOTORREDUCTOR PRINCIPAL', NULL, 18, 0, 1, '2019-10-13 03:19:37', 2, 0),
(19, '0', 12, 'CHUMACERA', NULL, 19, 0, 1, '2019-10-13 03:22:56', 2, 0),
(20, '0', 12, 'CHUMACERA', NULL, 20, 0, 1, '2019-10-13 03:28:06', 2, 0),
(21, '0', 13, 'REDUCTOR', NULL, 21, 0, 1, '2019-10-15 19:54:56', 2, 0),
(22, '0', 13, 'CHUMACERA EJE CONDUCTOR', NULL, 22, 0, 1, '2019-10-15 19:56:38', 2, 0),
(23, '0', 13, 'CHUMACERA EJE CONDUCIDO', NULL, 23, 0, 1, '2019-10-15 19:57:31', 2, 0),
(27, '0', 14, 'CADENA DE TRANSMISION DERECHA', NULL, 27, 0, 1, '2019-10-15 20:07:08', 2, 0),
(28, '0', 14, 'CADENA DE TRANSMISION IZQUIERDA', NULL, 28, 0, 1, '2019-10-15 20:10:18', 2, 0),
(29, '0', 14, 'RODAMIENTO LINEAL DERECHO', NULL, 29, 0, 1, '2019-10-15 20:12:06', 2, 0),
(30, '0', 14, 'RODAMIENTO LINEAL IZQUIERDO', NULL, 30, 0, 1, '2019-10-15 20:13:10', 2, 0),
(31, '0', 15, 'DEPOSITO DE ACEITE', NULL, 31, 0, 1, '2019-10-15 20:14:22', 2, 0),
(32, '0', 16, 'UNIDAD DE MANTENIMIENTO', NULL, 32, 0, 1, '2019-10-15 20:16:51', 2, 0),
(33, '0', 17, 'CADENA', NULL, 33, 0, 1, '2019-10-15 20:50:32', 2, 0),
(34, '0', 17, 'ENGRANAJE', NULL, 34, 0, 1, '2019-10-15 20:51:21', 2, 0),
(35, '0', 17, 'RODAMIENTOS RODILLOS', NULL, 35, 0, 1, '2019-10-15 20:52:33', 2, 0),
(36, '0', 17, 'RODAMIENTO EJE SUPERIOR', NULL, 36, 0, 1, '2019-10-15 20:54:33', 2, 0),
(37, '0', 17, 'RODAMIENTO EJE INFERIOR', NULL, 37, 0, 1, '2019-10-15 20:55:29', 2, 0),
(38, '0', 18, 'BUJES', NULL, 38, 0, 1, '2019-10-15 20:56:22', 2, 0),
(39, '0', 19, 'DEPOSITO DE ACEITE', NULL, 39, 0, 1, '2019-10-15 21:00:22', 2, 0),
(40, '0', 20, 'ROTULA', NULL, 40, 0, 1, '2019-10-15 21:01:54', 2, 0),
(41, '0', 20, 'BUJES GUIAS', NULL, 41, 0, 1, '2019-10-15 21:03:27', 2, 0),
(42, '0', 21, 'ROTULA', NULL, 42, 0, 1, '2019-10-15 21:04:10', 2, 0),
(43, '0', 21, 'BUJES GUIAS', NULL, 43, 0, 1, '2019-10-15 21:04:45', 2, 0),
(44, '0', 22, 'DEPOSITO DE ACEITE', NULL, 44, 0, 1, '2019-10-15 21:05:27', 2, 0),
(45, '0', 23, 'PIÃ‘ONES CONICOS', NULL, 45, 0, 1, '2019-10-15 21:06:49', 2, 0),
(46, '0', 23, 'HUSILLO', NULL, 46, 0, 1, '2019-10-15 21:07:55', 2, 0),
(47, '0', 24, 'BUJES GUIAS', NULL, 47, 0, 1, '2019-10-15 21:08:58', 2, 0),
(48, '0', 25, 'RODAMIENTO EJE CONDUCIDO FRONTAL', NULL, 48, 0, 1, '2019-10-15 21:09:51', 2, 0),
(49, '0', 25, 'RODAMIENTO EJE CONDUCIDO POSTERIOR', NULL, 49, 0, 1, '2019-10-15 21:10:42', 2, 0),
(50, '0', 25, 'CAJA REDUCTORA', NULL, 50, 0, 1, '2019-10-15 21:11:18', 2, 0),
(51, '0', 26, 'RODAMIENTOS LINEALES', NULL, 51, 0, 1, '2019-10-15 21:12:15', 2, 0),
(52, '0', 27, 'RODAMIENTOS LINEALES', NULL, 52, 0, 1, '2019-10-15 21:13:12', 2, 0),
(53, '0', 28, 'DEPOSITO DE ACEITE', NULL, 53, 0, 1, '2019-10-15 21:14:15', 2, 0),
(54, '0', 29, 'DEPOSITO DE ACEITE', NULL, 54, 0, 1, '2019-10-15 21:15:35', 2, 0),
(55, '0', 30, 'GUIA', NULL, 55, 0, 1, '2019-10-15 21:16:17', 2, 0),
(56, '0', 30, 'HUSILLO', NULL, 56, 0, 1, '2019-10-15 21:17:34', 2, 0),
(57, '0', 31, 'UNIDAD DE MANTENIMIENTO', NULL, 57, 0, 1, '2019-10-15 21:20:20', 2, 0),
(58, '0', 32, 'RODAMIENTO EJE CONDUCIDO FRONTAL', NULL, 58, 0, 1, '2019-10-15 21:23:13', 2, 0),
(59, '0', 32, 'RODAMIENTO EJE CONDUCIDO POSTERIOR', NULL, 59, 0, 1, '2019-10-15 21:27:44', 2, 0),
(60, '0', 32, 'REDUCTOR', NULL, 60, 0, 1, '2019-10-15 21:28:35', 2, 0),
(61, '0', 33, 'RODAMIENTOS LINEALES', NULL, 61, 0, 1, '2019-10-15 21:29:44', 2, 0),
(62, '0', 34, 'RODAMIENTOS LINEALES', NULL, 62, 0, 1, '2019-10-15 21:30:35', 2, 0),
(63, '0', 35, 'DEPOSITO DE ACEITE', NULL, 63, 0, 1, '2019-10-15 21:31:08', 2, 0),
(64, '0', 36, 'DEPOSITO DE ACEITE', NULL, 64, 0, 1, '2019-10-15 21:32:06', 2, 0),
(65, '0', 37, 'GUIA', NULL, 65, 0, 1, '2019-10-15 21:32:41', 2, 0),
(66, '0', 37, 'HUSILLO', NULL, 66, 0, 1, '2019-10-15 21:33:49', 2, 0),
(67, '0', 38, 'UNIDAD DE MANTENIMIENTO', NULL, 67, 0, 1, '2019-10-15 21:34:58', 2, 0),
(68, '0', 39, 'REDUCTOR', NULL, 68, 0, 1, '2019-10-15 21:35:52', 2, 0),
(69, '0', 39, 'CADENA', NULL, 69, 0, 1, '2019-10-15 21:37:23', 2, 0),
(70, '0', 40, 'BUJE', NULL, 70, 0, 1, '2019-10-15 21:38:13', 2, 0),
(71, '0', 41, 'REDUCTOR', NULL, 71, 0, 1, '2019-10-15 21:39:55', 2, 0),
(72, '0', 41, 'CADENA', NULL, 72, 0, 1, '2019-10-15 21:40:50', 2, 0),
(73, '0', 41, 'ENGRANAJE', NULL, 73, 0, 1, '2019-10-15 21:41:49', 2, 0),
(74, '0', 42, 'DEPOSITO DE ACEITE', NULL, 74, 0, 1, '2019-10-15 21:42:29', 2, 0),
(75, '0', 43, 'BUJE POSTERIOR IZQUIERDO', NULL, 75, 0, 1, '2019-10-15 21:43:45', 2, 0),
(76, '0', 43, 'BUJE FRONTAL IZQUIERDO', NULL, 76, 0, 1, '2019-10-15 21:44:30', 2, 0),
(77, '0', 43, 'BUJE EJE VERTICAL IZQUIERDO', NULL, 77, 0, 1, '2019-10-15 21:45:14', 2, 0),
(78, '0', 43, 'BUJE EJE VERTICAL DERECHO', NULL, 78, 0, 1, '2019-10-15 21:45:46', 2, 0),
(79, '0', 43, 'BUJE FRONTAL DERECHO', NULL, 79, 0, 1, '2019-10-15 21:46:23', 2, 0),
(80, '0', 43, 'BUJE POSTERIOR DERECHO', NULL, 80, 0, 1, '2019-10-15 21:46:55', 2, 0),
(81, '0', 44, 'GUIA', NULL, 81, 0, 1, '2019-10-15 21:47:37', 2, 0),
(82, '0', 45, 'DEPOSITO DE ACEITE', NULL, 82, 0, 1, '2019-10-15 21:48:37', 2, 0),
(83, '0', 46, 'BUJE POSTERIOR IZQUIERDO', NULL, 83, 0, 1, '2019-10-15 21:51:31', 2, 0),
(84, '0', 46, 'BUJE FRONTAL IZQUIERDO', NULL, 84, 0, 1, '2019-10-15 21:52:23', 2, 0),
(85, '0', 46, 'BUJE EJE VERTICAL IZQUIERDO', NULL, 85, 0, 1, '2019-10-15 21:53:06', 2, 0),
(86, '0', 46, 'BUJE EJE VERTICAL DERECHO', NULL, 86, 0, 1, '2019-10-15 21:53:51', 2, 0),
(87, '0', 46, 'BUJE FRONTAL DERECHO', NULL, 87, 0, 1, '2019-10-15 21:54:33', 2, 0),
(88, '0', 46, 'BUJE POSTERIOR DERECHO', NULL, 88, 0, 1, '2019-10-15 21:55:30', 2, 0),
(89, '0', 47, 'GUIA', NULL, 89, 0, 1, '2019-10-15 21:56:09', 2, 0),
(90, '0', 49, 'DEPOSITO DE ACEITE', NULL, 90, 0, 1, '2019-10-15 21:57:27', 2, 0),
(91, '0', 50, 'ENGRANAJE', NULL, 91, 0, 1, '2019-10-15 22:02:32', 2, 0),
(92, '0', 50, 'HUSILLOS', NULL, 92, 0, 1, '2019-10-15 22:04:14', 2, 0),
(93, '0', 52, 'RODAMIENTO POLEA INTERMEDIA', NULL, 93, 0, 1, '2019-10-15 22:05:25', 2, 0),
(94, '0', 52, 'RODAMIENTO POLEA SUPERIOR', NULL, 94, 0, 1, '2019-10-15 22:06:08', 2, 0),
(95, '0', 51, 'ENGRANAJE', NULL, 95, 0, 1, '2019-10-15 22:06:55', 2, 0),
(96, '0', 51, 'RODAMIENTO DERECHO RODILLO SUPERIOR', NULL, 96, 0, 1, '2019-10-15 22:08:04', 2, 0),
(97, '0', 51, 'RODAMIENTO IZQUIERDO RODILLO SUPERIOR', NULL, 97, 0, 1, '2019-10-15 22:08:47', 2, 0),
(98, '0', 51, 'HUSILLOS', NULL, 98, 0, 1, '2019-10-15 22:09:30', 2, 0),
(99, '0', 53, 'DEPOSITO DE ACEITE', NULL, 99, 0, 1, '2019-10-16 00:26:57', 2, 0),
(100, '0', 54, 'ENGRANAJES', NULL, 100, 0, 1, '2019-10-16 00:28:07', 2, 0),
(101, '0', 55, 'PIÃ‘ON CREMALLERA', NULL, 101, 0, 1, '2019-10-16 00:31:14', 2, 0),
(102, '0', 56, 'PIÃ‘ON CREMALLERA', NULL, 102, 0, 1, '2019-10-16 00:32:56', 2, 0),
(103, '0', 56, 'BUJE', NULL, 103, 0, 1, '2019-10-16 00:33:49', 2, 0),
(104, '0', 57, 'DEPOSITO DE ACEITE', NULL, 104, 0, 1, '2019-10-16 00:35:00', 2, 0),
(105, '0', 58, 'DEPOSITO DE ACEITE', NULL, 105, 0, 1, '2019-10-16 00:36:01', 2, 0),
(106, '0', 59, 'VASO DE GRASA', NULL, 106, 0, 1, '2019-10-16 00:38:11', 2, 0),
(107, '0', 59, 'RODAMIENTOS LINEALES', NULL, 107, 0, 1, '2019-10-16 00:44:30', 2, 0),
(108, '0', 60, 'BUJES APOYO CILINDRO', NULL, 108, 0, 1, '2019-10-16 00:46:20', 2, 0),
(109, '0', 60, 'GUIA COLA DE MILANO', NULL, 109, 0, 1, '2019-10-16 00:47:07', 2, 0),
(110, '0', 60, 'HUSILLO', NULL, 110, 0, 1, '2019-10-16 00:47:56', 2, 0),
(111, '0', 61, 'CADENA DE TRANSMISION', NULL, 111, 0, 1, '2019-10-16 00:49:18', 2, 0),
(112, '0', 62, 'CAJA DE ENGRANAJES DESPLAZAMIENTO', NULL, 112, 0, 1, '2019-10-16 00:50:16', 2, 0),
(113, '0', 62, 'CAJA DE ENGRANAJES POSICIONAMIENTO', NULL, 113, 0, 1, '2019-10-16 00:50:46', 2, 0),
(114, '0', 62, 'PIÃ‘ON CREMALLERA', NULL, 114, 0, 1, '2019-10-16 00:51:15', 2, 0),
(115, '0', 62, 'RODAMIENTOS DE CARGA LATERAL', NULL, 115, 0, 1, '2019-10-16 00:52:11', 2, 0),
(116, '0', 62, 'BUJES GUIAS', NULL, 116, 0, 1, '2019-10-16 00:53:38', 2, 0),
(117, '0', 62, 'HUSILLO DE ALINEACION', NULL, 117, 0, 1, '2019-10-16 00:54:32', 2, 0),
(118, '0', 63, 'HUSILLO DE ALINEACION', NULL, 118, 0, 1, '2019-10-16 00:55:22', 2, 0),
(119, '0', 64, 'DEPOSITO DE ACEITE', NULL, 119, 0, 1, '2019-10-16 00:57:06', 2, 0),
(120, '0', 68, 'UNIDAD DE MANTENIMIENTO', NULL, 120, 0, 1, '2019-10-16 00:59:39', 2, 0),
(121, '0', 65, 'VASO DE GRASA', NULL, 121, 0, 1, '2019-10-16 01:00:22', 2, 0),
(122, '0', 65, 'RODAMIENTOS LINEALES', NULL, 122, 0, 1, '2019-10-16 01:01:24', 2, 0),
(123, '0', 66, 'CAJA DE ENGRANAJES', NULL, 123, 0, 1, '2019-10-16 01:02:23', 2, 0),
(124, '0', 66, 'BUJES APOYO CILINDRO', NULL, 124, 0, 1, '2019-10-16 01:03:25', 2, 0),
(125, '0', 66, 'GUIAS COLA DE MILANO', NULL, 125, 0, 1, '2019-10-16 01:04:09', 2, 0),
(126, '0', 66, 'RODAMIENTO EJE DEL BRAZO', NULL, 126, 0, 1, '2019-10-16 01:04:54', 2, 0),
(127, '0', 66, 'RODAMIENTOS DE LOS TENSORES', NULL, 127, 0, 1, '2019-10-16 01:06:11', 2, 0),
(128, '0', 67, 'RODAMIENTOS LINEALES SUPERIORES', NULL, 128, 0, 1, '2019-10-16 01:09:28', 2, 0),
(129, '0', 67, 'RODAMIENTOS LINEALES LATERALES', NULL, 129, 0, 1, '2019-10-16 01:10:12', 2, 0),
(130, '0', 67, 'HUSILLO', NULL, 130, 0, 1, '2019-10-16 01:10:42', 2, 0),
(131, '0', 158, 'REDUCTOR', NULL, 131, 0, 1, '2019-10-16 01:13:33', 2, 0),
(132, '0', 158, 'CAJA DE ENGRANAJES DESPLAZAMIENTO', NULL, 132, 0, 1, '2019-10-16 01:14:23', 2, 0),
(133, '0', 158, 'CAJA DE ENGRANAJES POSICIONAMIENTO', NULL, 133, 0, 1, '2019-10-16 01:14:50', 2, 0),
(134, '0', 158, 'PIÃ‘ON CREMALLERA', NULL, 134, 0, 1, '2019-10-16 01:15:15', 2, 0),
(135, '0', 69, 'DEPOSITO DE ACEITE', NULL, 135, 0, 1, '2019-10-16 01:16:14', 2, 0),
(136, '0', 70, 'DEPOSITO DE ACEITE', NULL, 136, 0, 1, '2019-10-16 01:18:41', 2, 0),
(137, '0', 71, 'REDUCTOR', NULL, 137, 0, 1, '2019-10-16 01:19:23', 2, 0),
(138, '0', 71, 'BUJES SOPORTE MOTOR', NULL, 138, 0, 1, '2019-10-16 01:20:20', 2, 0),
(139, '0', 72, 'HUSILLO', NULL, 139, 0, 1, '2019-10-16 01:21:03', 2, 0),
(140, '0', 73, 'DEPOSITO DE ACEITE', NULL, 140, 0, 1, '2019-10-16 01:21:52', 2, 0),
(141, '0', 73, 'RODAMIENTOS Y GUIAS', NULL, 141, 0, 1, '2019-10-16 01:23:52', 2, 0),
(142, '0', 74, 'EJE SEGUIDOR DE LEVA', NULL, 142, 0, 1, '2019-10-16 01:25:00', 2, 0),
(143, '0', 75, 'TORNILLO SINFIN', NULL, 143, 0, 1, '2019-10-16 01:26:06', 2, 0),
(144, '0', 76, 'RODAMIENTO', NULL, 144, 0, 1, '2019-10-16 01:27:06', 2, 0),
(145, '0', 77, 'UNIDAD DE MANTENIMIENTO', NULL, 145, 0, 1, '2019-10-16 01:27:40', 2, 0),
(146, '0', 78, 'RODAMIENTOS LINEALES', NULL, 146, 0, 1, '2019-10-16 01:28:55', 2, 0),
(147, '0', 79, 'RODAMIENTOS EJE DEL BRAZO', NULL, 147, 0, 1, '2019-10-16 01:31:54', 2, 0),
(148, '0', 79, 'BUJES APOYO CILINDRO', NULL, 148, 0, 1, '2019-10-16 01:32:47', 2, 0),
(149, '0', 79, 'CADENA DE TRANSMISION', NULL, 149, 0, 1, '2019-10-16 01:33:25', 2, 0),
(150, '0', 80, 'RODAMIENTOS LINEALES SUPERIORES', NULL, 150, 0, 1, '2019-10-16 01:34:47', 2, 0),
(151, '0', 80, 'RODAMIENTOS LINEALES LATERALES', NULL, 151, 0, 1, '2019-10-16 01:39:02', 2, 0),
(152, '0', 80, 'BUJES APOYO CILINDRO', NULL, 152, 0, 1, '2019-10-16 01:39:42', 2, 0),
(153, '0', 81, 'HUSILLO', NULL, 153, 0, 1, '2019-10-16 01:40:37', 2, 0),
(154, '0', 81, 'CAJA DE ENGRANAJES', NULL, 154, 0, 1, '2019-10-16 01:41:49', 2, 0),
(155, '0', 82, 'CAJA DE ENGRANAJES DESPLAZAMIENTO', NULL, 155, 0, 1, '2019-10-16 01:42:24', 2, 0),
(156, '0', 82, 'CAJA DE ENGRANAJES POSICIONAMIENTO', NULL, 156, 0, 1, '2019-10-16 01:42:53', 2, 0),
(157, '0', 82, 'CADENA SISTEMA DE POSICIONAMIENTO', NULL, 157, 0, 1, '2019-10-16 01:43:19', 2, 0),
(158, '0', 82, 'BUJES GUIAS', NULL, 158, 0, 1, '2019-10-16 01:45:45', 2, 0),
(159, '0', 82, 'RODAMIENTOS LINEALES GUIAS LONGITUDINALES', NULL, 159, 0, 1, '2019-10-16 01:46:54', 2, 0),
(160, '0', 82, 'RODAMIENTOS LINEALES GUIAS TRANSVERSALES', NULL, 160, 0, 1, '2019-10-16 01:48:01', 2, 0),
(161, '0', 82, 'PIÃ‘ON CREMALLERA', NULL, 161, 0, 1, '2019-10-16 01:48:49', 2, 0),
(162, '0', 82, 'RODAMIENTOS DE CARGA LATERALES', NULL, 162, 0, 1, '2019-10-16 01:49:21', 2, 0),
(163, '0', 83, 'HUSILLO', NULL, 163, 0, 1, '2019-10-16 01:50:06', 2, 0),
(164, '0', 83, 'CAJA DE ENGRANAJES', NULL, 164, 0, 1, '2019-10-16 01:51:20', 2, 0),
(165, '0', 84, 'DEPOSITO DE ACEITE', NULL, 165, 0, 1, '2019-10-16 01:51:47', 2, 0),
(166, '0', 85, 'UNIDAD DE MANTENIMIENTO', NULL, 166, 0, 1, '2019-10-16 01:52:46', 2, 0),
(167, '0', 86, 'DEPOSITO DE ACEITE', NULL, 167, 0, 1, '2019-10-16 01:53:42', 2, 0),
(168, '0', 87, 'DEPOSITO DE ACEITE', NULL, 168, 0, 1, '2019-10-16 01:54:46', 2, 0),
(169, '0', 88, 'BUJE ARTICULADO DERECHO', NULL, 169, 0, 1, '2019-10-16 01:58:00', 2, 0),
(170, '0', 88, 'BUJES ARTICULADOS IZQUIERDOS', NULL, 170, 0, 1, '2019-10-16 01:58:42', 2, 0),
(171, '0', 89, 'DEPOSITO DE ACEITE', NULL, 171, 0, 1, '2019-10-16 02:00:17', 2, 0),
(172, '0', 90, 'CAJA REDUCTORA', NULL, 172, 0, 1, '2019-10-16 02:00:59', 2, 0),
(173, '0', 90, 'BUJES SOPORTE MOTOR', NULL, 173, 0, 1, '2019-10-16 02:01:52', 2, 0),
(174, '0', 91, 'UNIDAD DE MANTENIMIENTO', NULL, 174, 0, 1, '2019-10-16 02:27:16', 2, 0),
(175, '0', 92, 'DEPOSITO DE ACEITE', NULL, 175, 0, 1, '2019-10-16 02:29:22', 2, 0),
(176, '0', 93, 'DEPOSITO DE ACEITE', NULL, 176, 0, 1, '2019-10-16 02:30:30', 2, 0),
(177, '0', 94, 'DEPOSITO DE ACEITE', NULL, 177, 0, 1, '2019-10-16 02:31:33', 2, 0),
(178, '0', 96, 'RODAMIENTO', NULL, 178, 0, 1, '2019-10-16 02:32:24', 2, 0),
(179, '0', 97, 'BUJES', NULL, 179, 0, 1, '2019-10-16 02:33:13', 2, 0),
(181, '0', 98, 'UNIDAD DE MANTENIMIENTO', NULL, 181, 0, 1, '2019-10-16 02:34:36', 2, 0),
(182, '0', 99, 'REDUCTOR', NULL, 182, 0, 1, '2019-10-16 02:35:23', 2, 0),
(183, '0', 100, 'BUJE ARTICULACION', NULL, 183, 0, 1, '2019-10-16 02:38:00', 2, 0),
(184, '0', 101, 'RODAMIENTO', NULL, 184, 0, 1, '2019-10-16 02:39:56', 2, 0),
(185, '0', 102, 'DEPOSITO DE ACEITE', NULL, 185, 0, 1, '2019-10-16 02:40:47', 2, 0),
(186, '0', 103, 'PIÃ‘ON CONICO', NULL, 186, 0, 1, '2019-10-16 02:42:02', 2, 0),
(187, '0', 103, 'HUSILLO', NULL, 187, 0, 1, '2019-10-16 02:42:42', 2, 0),
(188, '0', 104, 'BUJES GUIAS', NULL, 188, 0, 1, '2019-10-16 02:43:28', 2, 0),
(189, '0', 105, 'DEPOSITO DE ACEITE', NULL, 189, 0, 1, '2019-10-16 02:44:23', 2, 0),
(190, '0', 106, 'PIÃ‘ONES', NULL, 190, 0, 1, '2019-10-16 02:45:14', 2, 0),
(191, '0', 106, 'HUSILLO', NULL, 191, 0, 1, '2019-10-16 02:45:48', 2, 0),
(192, '0', 107, 'BUJES GUIAS', NULL, 192, 0, 1, '2019-10-16 02:46:33', 2, 0),
(193, '0', 108, 'DEPOSITO DE ACEITE', NULL, 193, 0, 1, '2019-10-16 02:47:25', 2, 0),
(194, '0', 159, 'PIÃ‘ONES', NULL, 194, 0, 1, '2019-10-16 02:49:13', 2, 0),
(195, '0', 159, 'HUSILLO', NULL, 195, 0, 1, '2019-10-16 02:49:56', 2, 0),
(196, '0', 110, 'BUJES GUIAS', NULL, 196, 0, 1, '2019-10-16 02:50:31', 2, 0),
(197, '0', 115, 'RODAMIENTOS LINEALES', NULL, 197, 0, 1, '2019-10-16 02:51:26', 2, 0),
(198, '0', 116, 'PIÃ‘ON CREMALLERA', NULL, 198, 0, 1, '2019-10-16 02:52:28', 2, 0),
(199, '0', 117, 'RODAMIENTO ROTULA', NULL, 199, 0, 1, '2019-10-16 02:54:24', 2, 0),
(200, '0', 111, 'RODAMIENTOS LINEALES', NULL, 200, 0, 1, '2019-10-16 02:55:20', 2, 0),
(201, '0', 113, 'PIÃ‘ON CREMALLERA', NULL, 201, 0, 1, '2019-10-16 02:56:32', 2, 0),
(202, '0', 114, 'RODAMIENTO ROTULA', NULL, 202, 0, 1, '2019-10-16 02:57:25', 2, 0),
(203, '0', 118, 'RODAMIENTOS EJE', NULL, 203, 0, 1, '2019-10-16 02:58:22', 2, 0),
(204, '0', 121, 'RODAMIENTOS EJE', NULL, 204, 0, 1, '2019-10-16 02:58:55', 2, 0),
(205, '0', 122, 'CADENA DOBLE', NULL, 205, 0, 1, '2019-10-16 03:00:49', 2, 0),
(206, '0', 122, 'CADENA SENCILLA', NULL, 206, 0, 1, '2019-10-16 03:02:57', 2, 0),
(207, '0', 122, 'RODAMIENTOS EJE CONDUCTOR ENGRANAJE 1', NULL, 207, 0, 1, '2019-10-16 03:04:16', 2, 0),
(208, '0', 122, 'RODAMIENTOS EJE CONDUCTOR ENGRANAJE 2', NULL, 208, 0, 1, '2019-10-16 03:05:42', 2, 0),
(209, '0', 123, 'DEPOSITO DE ACEITE', NULL, 209, 0, 1, '2019-10-16 03:06:30', 2, 0),
(210, '0', 124, 'RODAMIENTOS EJE VENTILADOR', NULL, 210, 0, 1, '2019-10-16 03:10:16', 2, 0),
(211, '0', 125, 'RODAMIENTOS EJE', NULL, 211, 0, 1, '2019-10-16 03:11:02', 2, 0),
(212, '0', 126, 'RODAMIENTOS EJE', NULL, 212, 0, 1, '2019-10-16 03:11:38', 2, 0),
(213, '0', 127, 'RODAMIENTOS EJE', NULL, 213, 0, 1, '2019-10-16 03:12:11', 2, 0),
(214, '0', 128, 'RODAMIENTOS EJE', NULL, 214, 0, 1, '2019-10-16 03:12:51', 2, 0),
(215, '0', 129, 'RODAMIENTOS EJE VENTILADOR', NULL, 215, 0, 1, '2019-10-16 03:13:47', 2, 0),
(216, '0', 130, 'DEPOSITO DE ACEITE', NULL, 216, 0, 1, '2019-10-16 06:41:42', 2, 0),
(217, '0', 131, 'DEPOSITO DE ACEITE', NULL, 217, 0, 1, '2019-10-16 06:43:26', 2, 0),
(218, '0', 132, 'DEPOSITO DE ACEITE', NULL, 218, 0, 1, '2019-10-16 06:44:17', 2, 0),
(219, '0', 133, 'GUIA', NULL, 219, 0, 1, '2019-10-16 06:45:26', 2, 0),
(220, '0', 134, 'GUIA', NULL, 220, 0, 1, '2019-10-16 06:46:15', 2, 0),
(221, '0', 135, 'EJE', NULL, 221, 0, 1, '2019-10-16 06:46:53', 2, 0),
(222, '0', 136, 'HUSILLO', NULL, 222, 0, 1, '2019-10-16 06:47:44', 2, 0),
(223, '0', 137, 'DEPOSITO DE ACEITE', NULL, 223, 0, 1, '2019-10-16 06:48:32', 2, 0),
(224, '0', 138, 'DEPOSITO DE ACEITE', NULL, 224, 0, 1, '2019-10-16 06:49:31', 2, 0),
(225, '0', 139, 'DEPOSITO DE ACEITE', NULL, 225, 0, 1, '2019-10-16 06:51:03', 2, 0),
(226, '0', 140, 'HUSILLO', NULL, 226, 0, 1, '2019-10-16 06:51:48', 2, 0),
(227, '0', 140, 'GUIAS', NULL, 227, 0, 1, '2019-10-16 06:52:36', 2, 0),
(228, '0', 141, 'HUSILLO', NULL, 228, 0, 1, '2019-10-16 06:53:59', 2, 0),
(229, '0', 142, 'EJE', NULL, 229, 0, 1, '2019-10-16 06:54:43', 2, 0),
(230, '0', 143, 'HUSILLO', NULL, 230, 0, 1, '2019-10-16 06:55:49', 2, 0),
(231, '0', 143, 'EJES GUIAS LONGITUDINALES', NULL, 231, 0, 1, '2019-10-16 06:56:52', 2, 0),
(232, '0', 143, 'GUIAS SUPERIORES', NULL, 232, 0, 1, '2019-10-16 07:00:28', 2, 0),
(233, '0', 144, 'DEPOSITO DE ACEITE', NULL, 233, 0, 1, '2019-10-16 07:01:33', 2, 0),
(234, '0', 145, 'RODAMIENTO', NULL, 234, 0, 1, '2019-10-16 07:04:14', 2, 0),
(235, '0', 146, 'DEPOSITO DE ACEITE', NULL, 235, 0, 1, '2019-10-16 07:05:02', 2, 0),
(236, '0', 147, 'DEPOSITO DE ACEITE', NULL, 236, 0, 1, '2019-10-16 07:06:22', 2, 0),
(237, '0', 148, 'DEPOSITO DE ACEITE', NULL, 237, 0, 1, '2019-10-16 07:07:03', 2, 0),
(238, '0', 149, 'DEPOSITO DE ACEITE', NULL, 238, 0, 1, '2019-10-16 07:07:46', 2, 0),
(239, '0', 150, 'DEPOSITO DE ACEITE', NULL, 239, 0, 1, '2019-10-16 07:09:55', 2, 0),
(240, '0', 152, 'DEPOSITO DE ACEITE', NULL, 240, 0, 1, '2019-10-16 07:10:47', 2, 0),
(241, '0', 153, 'DEPOSITO DE ACEITE', NULL, 241, 0, 1, '2019-10-16 07:11:28', 2, 0),
(242, '0', 154, 'HUSILLO', NULL, 242, 0, 1, '2019-10-16 07:12:13', 2, 0),
(243, '0', 154, 'GUIAS COLA DE MILANO', NULL, 243, 0, 1, '2019-10-16 07:13:14', 2, 0),
(244, '0', 155, 'EJE', NULL, 244, 0, 1, '2019-10-16 07:14:06', 2, 0),
(245, '0', 156, 'GUIAS', NULL, 245, 0, 1, '2019-10-16 07:14:51', 2, 0),
(246, '0', 157, 'HUSILLO', NULL, 246, 0, 1, '2019-10-16 07:15:29', 2, 0),
(247, '0', 157, 'EJE GUIA HEXAGONAL', NULL, 247, 0, 1, '2019-10-16 07:16:13', 2, 0),
(248, '0', 160, 'ENGRANAJES EXTERNOS', NULL, 248, 0, 1, '2019-10-25 03:21:41', 2, 0),
(249, '0', 161, 'ENGRANAJES EXTERNOS', NULL, 249, 0, 1, '2019-10-25 03:22:42', 2, 0),
(250, '0', 162, 'BUJES', NULL, 95, 0, 1, '2019-12-19 02:48:44', 2, 0);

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
(1, 1, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 28.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(2, 1, 12, 10, 11, 6, 5, 1, 1, 591, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 28.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(5, 2, 23, 8, 5, 23, 5, 1, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(6, 3, 16, 9, 5, 9, 5, 1, 3, 575, 5, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(7, 4, 23, 11, 4, 25, 5, 2, 2, 571, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(8, 5, 21, 9, 5, 10, 8, 1, 4, 578, 6, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(9, 6, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(10, 7, 23, 8, 7, 23, 0, 1, 2, 593, 3, '0', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(11, 8, 21, 11, 5, 7, 5, 1, 2, 574, 1, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(12, 9, 16, 9, 5, 9, 5, 1, 3, 577, 8, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(14, 11, 23, 8, 5, 23, 5, 2, 2, 579, 3, '0', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(15, 9, 16, 5, 9, 9, 30, 1, 3, 590, 8, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(16, 12, 21, 9, 5, 10, 8, 1, 4, 578, 6, '0', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(17, 13, 12, 9, 5, 6, 5, 1, 3, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(18, 14, 12, 9, 5, 6, 5, 1, 3, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(19, 16, 16, 9, 9, 9, 5, 1, 3, 589, 5, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(20, 17, 16, 9, 9, 9, 30, 1, 1, 589, 5, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(21, 18, 16, 9, 9, 9, 30, 1, 3, 589, 5, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(22, 19, 23, 8, 8, 23, 15, 1, 2, 587, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(23, 20, 22, 12, 8, 23, 30, 1, 2, 587, 3, '0', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(25, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(26, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(27, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(28, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(29, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(30, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(31, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(32, 0, 0, 0, 9, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(33, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(35, 21, 16, 9, 5, 9, 1, 1, 3, 575, 5, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(36, 22, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(37, 23, 23, 8, 5, 23, 8, 3, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(41, 27, 21, 11, 5, 7, 5, 1, 4, 574, 1, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(42, 28, 21, 11, 5, 7, 5, 1, 4, 574, 1, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(43, 29, 23, 8, 5, 23, 10, 3, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(44, 30, 23, 8, 5, 23, 10, 3, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(45, 31, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(46, 32, 21, 9, 5, 10, 5, 1, 4, 578, 6, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(47, 33, 21, 11, 7, 7, 5, 1, 4, 592, 1, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(48, 34, 21, 13, 7, 25, 5, 1, 2, 594, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(49, 35, 23, 8, 5, 23, 5, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(50, 36, 23, 8, 7, 23, 5, 1, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(51, 37, 23, 8, 7, 23, 5, 1, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(52, 38, 23, 8, 7, 23, 4, 2, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(53, 39, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(54, 39, 12, 10, 11, 6, 10, 1, 4, 591, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(55, 40, 23, 8, 7, 23, 5, 1, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(56, 41, 23, 8, 7, 23, 5, 2, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(57, 42, 23, 8, 7, 23, 5, 1, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(58, 43, 23, 8, 7, 23, 5, 2, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(59, 44, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(60, 44, 12, 10, 11, 6, 10, 1, 4, 591, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(61, 45, 21, 13, 5, 25, 5, 2, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(62, 46, 21, 13, 5, 25, 5, 1, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(63, 47, 23, 8, 7, 23, 5, 2, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(64, 48, 23, 8, 5, 23, 5, 1, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(65, 49, 23, 8, 5, 23, 5, 1, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(66, 50, 16, 9, 5, 9, 5, 1, 1, 575, 5, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(67, 51, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(68, 52, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(69, 53, 12, 9, 5, 6, 3, 1, 3, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(70, 54, 12, 8, 5, 6, 5, 1, 3, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(71, 55, 21, 13, 5, 25, 8, 1, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(72, 56, 21, 13, 5, 25, 8, 1, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(73, 57, 21, 9, 5, 10, 8, 1, 4, 578, 6, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(74, 58, 23, 8, 5, 23, 5, 1, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(75, 59, 23, 8, 5, 23, 5, 1, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(76, 60, 16, 9, 5, 9, 5, 1, 1, 575, 5, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(77, 61, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(78, 62, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(79, 63, 12, 9, 5, 6, 3, 1, 3, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(80, 64, 12, 9, 5, 6, 3, 1, 3, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(81, 65, 21, 13, 5, 25, 5, 1, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(82, 66, 21, 13, 5, 25, 5, 1, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(83, 67, 21, 9, 5, 10, 8, 1, 4, 578, 6, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(84, 68, 16, 9, 5, 9, 5, 1, 3, 575, 5, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.9, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(85, 69, 21, 11, 5, 7, 5, 1, 4, 574, 1, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(86, 70, 23, 8, 7, 23, 5, 1, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(87, 71, 16, 9, 5, 9, 5, 1, 3, 575, 5, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(88, 72, 21, 11, 5, 7, 5, 1, 4, 574, 1, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(89, 73, 21, 13, 5, 25, 8, 1, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(90, 74, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(91, 74, 12, 10, 11, 6, 10, 1, 4, 591, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(92, 75, 23, 8, 7, 23, 5, 1, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(93, 76, 23, 8, 7, 23, 5, 1, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(94, 77, 23, 8, 7, 23, 5, 1, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(95, 78, 23, 8, 7, 23, 5, 1, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(96, 79, 23, 8, 7, 23, 5, 1, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(97, 80, 23, 8, 7, 23, 5, 1, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(98, 81, 21, 13, 5, 25, 15, 2, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(99, 82, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(100, 82, 12, 10, 11, 6, 10, 1, 4, 591, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(101, 83, 23, 8, 7, 23, 5, 1, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(102, 84, 23, 8, 7, 23, 5, 1, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(103, 85, 23, 8, 7, 23, 5, 1, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(104, 86, 23, 8, 7, 23, 5, 1, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(105, 87, 23, 8, 7, 23, 5, 1, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(106, 88, 23, 8, 7, 23, 5, 1, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(107, 89, 21, 13, 5, 25, 10, 2, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(108, 90, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(109, 90, 12, 10, 11, 6, 10, 1, 4, 591, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(110, 91, 21, 13, 6, 25, 15, 3, 2, 583, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(112, 92, 21, 4, 6, 25, 10, 2, 2, 583, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(114, 93, 23, 8, 7, 23, 5, 1, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(115, 94, 23, 8, 7, 23, 5, 1, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(116, 95, 21, 13, 7, 25, 15, 3, 2, 594, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(117, 96, 23, 8, 7, 23, 5, 1, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(118, 97, 23, 8, 7, 23, 5, 1, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(119, 98, 21, 13, 7, 25, 10, 2, 2, 594, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(120, 99, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(121, 100, 23, 8, 8, 23, 3, 1, 2, 587, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(122, 101, 21, 13, 8, 25, 10, 1, 2, 588, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(123, 102, 21, 13, 8, 25, 10, 1, 2, 588, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(124, 103, 23, 8, 8, 23, 5, 1, 2, 587, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(125, 104, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(126, 104, 12, 10, 11, 6, 10, 1, 4, 591, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(127, 105, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(128, 105, 12, 10, 11, 6, 10, 1, 4, 591, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(129, 106, 21, 9, 5, 23, 3, 1, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(130, 107, 21, 16, 5, 23, 40, 19, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(131, 108, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(132, 109, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(133, 110, 21, 13, 5, 25, 5, 1, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(135, 111, 21, 11, 7, 7, 5, 1, 4, 592, 1, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(136, 112, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(137, 113, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(138, 114, 21, 13, 5, 25, 5, 1, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(139, 115, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(140, 116, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(141, 117, 21, 13, 5, 25, 5, 1, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(142, 118, 21, 13, 5, 25, 5, 1, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(143, 119, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 100.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(144, 119, 12, 10, 11, 6, 10, 1, 4, 591, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(145, 120, 21, 9, 5, 10, 8, 1, 4, 578, 6, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(146, 121, 21, 9, 5, 23, 5, 1, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(147, 122, 21, 16, 5, 23, 40, 10, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(148, 123, 16, 9, 5, 9, 8, 1, 1, 575, 5, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(149, 124, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(150, 125, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(151, 126, 23, 8, 5, 23, 5, 1, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(152, 127, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(153, 128, 23, 8, 5, 23, 10, 4, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(154, 129, 23, 8, 5, 23, 10, 4, 2, 579, 3, 'Sistema centralizado en mal estado. No tiene graseras', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(155, 130, 21, 13, 5, 25, 5, 1, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(156, 131, 16, 9, 5, 9, 5, 1, 1, 575, 5, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(157, 132, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(158, 133, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(159, 134, 21, 13, 5, 25, 5, 1, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(160, 135, 12, 9, 5, 6, 5, 1, 1, 572, 4, 'Sistema de enfriamiento deshabilitado, alta temperatura de operaciÃ³n', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 120.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(161, 135, 12, 10, 11, 6, 10, 1, 4, 591, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(162, 136, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(163, 137, 16, 9, 5, 9, 5, 1, 3, 575, 5, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(164, 138, 23, 8, 7, 23, 12, 3, 2, 593, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(165, 139, 21, 13, 7, 25, 5, 1, 2, 594, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(166, 140, 21, 9, 4, 9, 5, 1, 3, 568, 7, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(167, 141, 21, 16, 5, 9, 20, 5, 4, 576, 7, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(168, 142, 23, 8, 4, 23, 3, 1, 2, 570, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(169, 143, 23, 8, 5, 23, 5, 1, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(170, 144, 23, 8, 5, 23, 5, 1, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(171, 145, 21, 9, 4, 10, 8, 1, 4, 569, 6, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(172, 146, 23, 8, 5, 23, 5, 10, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(173, 146, 23, 16, 5, 23, 30, 10, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(174, 147, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(175, 148, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(176, 149, 21, 13, 5, 25, 15, 1, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(177, 150, 23, 8, 5, 23, 16, 4, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(178, 151, 23, 8, 5, 23, 16, 4, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(179, 152, 23, 8, 5, 23, 6, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(180, 153, 23, 8, 5, 25, 5, 1, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(181, 154, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(182, 155, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(183, 156, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(184, 157, 21, 11, 5, 7, 15, 1, 4, 574, 1, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(185, 158, 23, 8, 5, 23, 10, 4, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(186, 159, 23, 8, 5, 23, 10, 4, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(187, 160, 23, 8, 5, 23, 10, 4, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(188, 161, 21, 13, 5, 25, 5, 1, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(189, 162, 23, 8, 5, 23, 5, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(190, 163, 23, 8, 5, 25, 5, 1, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(191, 164, 18, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(192, 165, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(193, 165, 12, 10, 11, 6, 10, 1, 4, 591, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(194, 166, 21, 9, 5, 10, 8, 1, 4, 578, 6, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(195, 167, 12, 8, 5, 6, 5, 1, 1, 572, 4, 'Deshabilitado', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(196, 168, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 110.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(197, 168, 12, 10, 11, 6, 10, 1, 4, 591, 4, '', '0000-00-00', '0201-01-01', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(198, 169, 23, 8, 5, 23, 5, 3, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(199, 170, 23, 8, 5, 23, 5, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(200, 171, 12, 9, 5, 6, 5, 1, 3, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(201, 172, 16, 9, 5, 9, 5, 1, 3, 575, 5, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(202, 173, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(203, 174, 21, 9, 5, 10, 8, 1, 4, 578, 6, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(204, 175, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 80.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(205, 175, 12, 10, 11, 6, 10, 1, 4, 591, 4, '', '0000-00-00', '0201-01-01', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(206, 176, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(207, 176, 12, 10, 11, 6, 10, 1, 4, 591, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(208, 177, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(209, 177, 12, 10, 11, 6, 10, 1, 4, 591, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(210, 178, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(211, 179, 23, 8, 5, 23, 12, 3, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(213, 181, 21, 9, 5, 10, 8, 1, 4, 578, 6, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(214, 182, 16, 9, 5, 9, 5, 1, 3, 575, 5, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(215, 183, 23, 8, 5, 23, 5, 1, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(216, 184, 23, 8, 5, 23, 5, 1, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(217, 185, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(218, 185, 12, 10, 11, 6, 10, 1, 4, 591, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(219, 186, 23, 8, 5, 23, 5, 1, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(220, 187, 21, 13, 5, 25, 5, 1, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(221, 188, 21, 13, 5, 25, 10, 2, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(222, 189, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(223, 189, 12, 10, 11, 6, 10, 1, 4, 591, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(224, 190, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(225, 191, 21, 13, 5, 25, 5, 1, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(226, 192, 21, 4, 5, 25, 10, 2, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(227, 193, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(228, 193, 12, 10, 11, 6, 10, 1, 4, 591, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(229, 194, 23, 8, 5, 23, 5, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(230, 195, 21, 13, 5, 25, 5, 1, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(231, 196, 21, 13, 5, 25, 5, 2, 2, 580, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(232, 197, 23, 8, 6, 23, 12, 3, 2, 582, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(233, 198, 21, 4, 6, 25, 10, 2, 2, 583, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(234, 199, 23, 8, 6, 23, 5, 1, 2, 582, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(235, 200, 23, 8, 6, 23, 12, 3, 2, 582, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(237, 201, 21, 4, 6, 25, 5, 1, 2, 583, 9, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(238, 202, 23, 8, 6, 23, 5, 1, 2, 582, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(239, 203, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(240, 204, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(241, 205, 21, 11, 6, 7, 5, 1, 4, 581, 10, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(242, 206, 21, 11, 6, 7, 5, 2, 4, 581, 10, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(243, 207, 23, 8, 4, 23, 5, 2, 2, 570, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(244, 208, 23, 8, 4, 23, 5, 2, 2, 570, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(245, 209, 13, 9, 4, 7, 10, 1, 1, 567, 6, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(246, 209, 13, 16, 4, 7, 20, 2, 4, 567, 6, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(247, 210, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(248, 211, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL);
INSERT INTO `mec_met` (`id_mec_met`, `id_mecanismos`, `id_metodos`, `id_tareas`, `id_frecuencias`, `id_aplicacion`, `minutos_ejecucion`, `puntos`, `id_unidad_cant`, `id_simbologia`, `cod_lubricante`, `observaciones`, `ultima_fecha_ejec`, `proxima_fecha_ejec`, `horas_acum_ult_prog`, `horas_acum_prox_prog`, `indnivel`, `indnivel_Diametro`, `indnivel_Longitud`, `tuboventeo`, `valvuladrenaje`, `rotulolubaceite`, `indtemp`, `valvulatomamuestra`, `valvulafiltracionaceite`, `grasera`, `tipograsera`, `protectorplastico`, `rotulolubgrasa`, `tapondrenaje`, `cantidad`, `fecha_registro`, `id_usuario`, `id_migracion`, `dias_ult`, `dias_prox`, `id_simbologia2`, `rotulo`, `id_tareas_alto_riesgo`, `ejecutar_en_parada`, `id_procedimiento`) VALUES
(249, 212, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(250, 213, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(251, 214, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(252, 215, 23, 8, 5, 23, 8, 2, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(253, 216, 16, 9, 5, 6, 5, 1, 3, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(254, 217, 16, 9, 5, 6, 5, 1, 3, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(255, 218, 16, 9, 5, 6, 5, 1, 3, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(256, 219, 21, 11, 4, 9, 5, 1, 4, 568, 7, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(257, 220, 21, 11, 4, 9, 5, 1, 4, 568, 7, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(258, 221, 21, 4, 4, 9, 5, 2, 4, 568, 7, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(259, 222, 21, 11, 5, 7, 5, 1, 4, 574, 1, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(260, 223, 16, 9, 5, 6, 5, 1, 3, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(261, 224, 16, 9, 5, 6, 5, 1, 3, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(262, 225, 16, 9, 5, 6, 5, 1, 3, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(263, 226, 21, 4, 4, 9, 5, 1, 4, 568, 7, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(264, 227, 21, 4, 4, 9, 15, 3, 4, 568, 7, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(265, 228, 21, 4, 4, 9, 5, 1, 4, 568, 7, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(266, 229, 21, 4, 4, 9, 5, 1, 4, 568, 7, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(267, 230, 21, 11, 5, 7, 10, 2, 4, 574, 1, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(268, 231, 21, 11, 5, 7, 10, 2, 4, 574, 1, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(269, 232, 21, 4, 4, 9, 12, 3, 4, 568, 7, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 15.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(270, 233, 21, 9, 5, 6, 5, 1, 3, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(271, 233, 21, 16, 5, 6, 30, 12, 3, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(272, 234, 23, 8, 5, 23, 5, 1, 2, 579, 3, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(273, 235, 21, 9, 5, 6, 5, 1, 3, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(274, 235, 21, 16, 5, 6, 20, 5, 4, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 300.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(275, 236, 12, 9, 5, 6, 5, 1, 1, 573, 11, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(276, 237, 12, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(277, 238, 21, 9, 5, 6, 5, 1, 3, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(278, 238, 21, 16, 5, 6, 30, 12, 3, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(279, 239, 16, 9, 5, 6, 5, 1, 1, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(280, 240, 16, 9, 5, 6, 5, 1, 3, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.5, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(281, 241, 16, 9, 5, 6, 5, 1, 3, 572, 4, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(282, 242, 21, 4, 4, 9, 10, 2, 4, 568, 7, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(283, 243, 21, 4, 4, 9, 15, 3, 4, 568, 7, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 30.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(284, 244, 21, 4, 4, 9, 5, 2, 4, 568, 7, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(285, 245, 21, 4, 4, 9, 5, 1, 4, 568, 7, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(286, 246, 21, 11, 5, 7, 5, 1, 4, 574, 1, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(287, 247, 21, 4, 4, 9, 5, 1, 4, 568, 7, '', '0000-00-00', '0000-00-00', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 20.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(288, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(289, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(290, 6, 12, 10, 11, 6, 10, 1, 4, 591, 4, '', NULL, '2019-01-01', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 200.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(291, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(292, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(293, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(294, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(295, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(296, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(297, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(298, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(299, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(300, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(301, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(302, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(303, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(304, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(305, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(306, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(307, 248, 21, 11, 5, 7, 10, 1, 4, 574, 1, '', NULL, '2019-01-01', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(308, 249, 21, 11, 5, 7, 10, 1, 4, 574, 1, '', NULL, '2019-01-01', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(309, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(310, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(311, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(312, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(313, 250, 23, 8, 7, 23, 5, 2, 2, 593, 3, '', NULL, '2019-01-01', 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10.0, NULL, 2, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(314, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL),
(315, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0.0, NULL, 0, 0, 0, 0, 0, NULL, NULL, 'NO', NULL);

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
(2, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0),
(3, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0);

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
(1, 'UMO', 'cartas_umo', 0, 1, 0);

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
(1, 'GUARNE', '0', 1, 1, '2019-10-04 23:58:15', 2, 'Guarne, Antioquia');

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
(1, 1, 'CORTE', '0', 1, 1, '2019-10-05 00:00:30', 2),
(2, 1, 'TUBERIA', '0', 1, 1, '2019-10-11 20:30:36', 2),
(3, 1, 'MOTOS', '0', 4, 1, '2019-10-11 20:32:38', 2),
(4, 1, 'PREXA', '0', 5, 1, '2019-10-11 20:33:21', 2),
(5, 1, 'TALLER', '0', 6, 1, '2019-10-11 20:34:32', 2),
(6, 1, 'REPOSICION', '0', 3, 1, '2019-10-18 03:14:30', 2);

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
(567, 4, 7, 6, 'Quincenal_Amarillo_NEGRO_Circulo_LILA_ISO 32.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(568, 4, 9, 7, 'Quincenal_Azul_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(569, 4, 10, 6, 'Quincenal_Amarillo_MORADO OSCURO_Circulo_LILA_ISO 32.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(570, 4, 23, 3, 'Quincenal_Azul_VERDE OSCURO_Circulo_BLANCO_NLGI 2.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(571, 4, 25, 9, 'Quincenal_Amarillo_AZUL CLARO_Circulo_BLANCO_NLGI 2.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(572, 5, 6, 4, 'Mensual_Amarillo_VERDE CLARO_Circulo_AZUL CLARO_ISO 46.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(573, 5, 6, 11, 'Mensual_Amarillo_VERDE CLARO_Circulo_LILA_ISO 32.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(574, 5, 7, 1, 'Mensual_Amarillo_NEGRO_Circulo_AZUL OSCURO_ISO 15.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(575, 5, 9, 5, 'Mensual_Azul_ROJO_Circulo_GRIS OSCURO_ISO 320.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(576, 5, 9, 7, 'Mensual_Azul_ROJO_Circulo_AZUL OSCURO_ISO 220.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(577, 5, 9, 8, 'Mensual_Azul_ROJO_Circulo_VERDE OSCURO_ISO 460.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(578, 5, 10, 6, 'Mensual_Amarillo_MORADO OSCURO_Circulo_LILA_ISO 32.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(579, 5, 23, 3, 'Mensual_Azul_VERDE OSCURO_Circulo_BLANCO_NLGI 2.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(580, 5, 25, 9, 'Mensual_Amarillo_AZUL CLARO_Circulo_BLANCO_NLGI 2.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(581, 6, 7, 10, 'Bimestral_Azul_NEGRO_Circulo_GRIS OSCURO_ISO 320.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(582, 6, 23, 3, 'Bimestral_Azul_VERDE OSCURO_Circulo_BLANCO_NLGI 2.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(583, 6, 25, 9, 'Bimestral_Amarillo_AZUL CLARO_Circulo_BLANCO_NLGI 2.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(584, 7, 7, 1, 'Trimestral_Amarillo_NEGRO_Circulo_AZUL OSCURO_ISO 15.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(585, 7, 23, 3, 'Trimestral_Azul_VERDE OSCURO_Circulo_BLANCO_NLGI 2.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(586, 7, 25, 9, 'Trimestral_Amarillo_AZUL CLARO_Circulo_BLANCO_NLGI 2.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(587, 8, 23, 3, 'Semestral_Azul_VERDE OSCURO_Circulo_BLANCO_NLGI 2.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(588, 8, 25, 9, 'Semestral_Amarillo_AZUL CLARO_Circulo_BLANCO_NLGI 2.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(589, 9, 9, 5, 'Anual_Azul_ROJO_Circulo_GRIS OSCURO_ISO 320.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(590, 9, 9, 8, 'Anual_Azul_ROJO_Circulo_VERDE OSCURO_ISO 460.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(591, 11, 6, 4, 'Predictiva_Amarillo_VERDE CLARO_Circulo_AZUL CLARO_ISO 46.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:39', 2, 1),
(592, 7, 7, 1, 'Trimestral_Amarillo_NEGRO_Circulo_AZUL OSCURO_ISO 15.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:44', 2, 1),
(593, 7, 23, 3, 'Trimestral_Azul_VERDE OSCURO_Circulo_BLANCO_NLGI 2.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:44', 2, 1),
(594, 7, 25, 9, 'Trimestral_Amarillo_AZUL CLARO_Circulo_BLANCO_NLGI 2.png', 'UMO/imagenes/rotulos/', '', '', '2019-12-19 02:56:44', 2, 1);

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
(16, 'Revisar puntos de aplicacion', 1, '2019-10-16 00:40:28', 2);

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
(3, NULL, 3, 'nicanor.mancilla@umo.com.co', 'Nicanor', 'Mancilla', NULL, '15171862', NULL, 'e10adc3949ba59abbe56e057f20f883e', NULL, NULL, NULL, 1, 0, '0000-00-00 00:00:00', '', 0);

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
  MODIFY `id_componentes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=163;

--
-- AUTO_INCREMENT de la tabla `empresas`
--
ALTER TABLE `empresas`
  MODIFY `id_empresa` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `equipos`
--
ALTER TABLE `equipos`
  MODIFY `id_equipos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT de la tabla `equipos_imagen`
--
ALTER TABLE `equipos_imagen`
  MODIFY `id_equipo_imagen` int NOT NULL AUTO_INCREMENT COMMENT 'codigo imagen', AUTO_INCREMENT=282;

--
-- AUTO_INCREMENT de la tabla `frecuencias`
--
ALTER TABLE `frecuencias`
  MODIFY `id_frecuencias` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `lubricantes`
--
ALTER TABLE `lubricantes`
  MODIFY `id_lubricantes` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `mecanismos`
--
ALTER TABLE `mecanismos`
  MODIFY `id_mecanismos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=251;

--
-- AUTO_INCREMENT de la tabla `mec_met`
--
ALTER TABLE `mec_met`
  MODIFY `id_mec_met` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=316;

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
  MODIFY `id_detalle` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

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
  MODIFY `id_simbologia` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=595;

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
